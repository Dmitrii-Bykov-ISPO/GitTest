#include "Calculator.h"
#include <QtMath>
#include <QDebug>

Calculator::Calculator(QObject *parent) : QObject(parent)
{
    history.append({"", 0.0, 0.0});
}

QString Calculator::calculate(const QString &op, double value)
{
    qDebug() << "Calculate:" << op << value << "current:" << current;

    double previousResult = current;
    if (!history.isEmpty()) {
        previousResult = history.last().result;
    }

    double result = previousResult;
    QString error;

    if (op == "+") result += value;
    else if (op == "-") result -= value;
    else if (op == "*") result *= value;
    else if (op == "/") {
        if (value == 0.0) error = "Ошибка ДЕЛЕНИЕ на 0 запрещено";
        else result /= value;
    }
    else if (op == "x!") {
        if (result < 0) error = "Ошибка (факториал < 0)";
        else if (result > 20) error = "Ошибка (слишком большое)";
        else {
            double res = 1;
            int n = static_cast<int>(result);
            for (int i = 1; i <= n; ++i) res *= i;
            result = res;
        }
    }
    else if (op == "|x|") {
        result = qFabs(result);
    }
    else if (op == "x^y") {
        result = qPow(previousResult, value);
    }
    else if (op == "y√x") {
        if (value == 0.0) error = "Ошибка (степень = 0)";
        else result = qPow(previousResult, 1.0 / value);
    }
    else if (op.isEmpty()) {
        result = value;
    }

    if (!error.isEmpty()) {
        qDebug() << "Error:" << error;
        return error;
    }

    if (!op.isEmpty() || history.size() == 1) {
        history.append({op, value, result});
        if (history.size() > 50) history.removeFirst();
    } else {
        history.last().result = result;
    }

    current = result;
    qDebug() << "Result:" << result << "History size:" << history.size();
    emit historyChanged();

    return QString::number(result);
}

QString Calculator::undo()
{
    if (history.size() <= 1) {
        current = 0.0;
        emit historyChanged();
        return "0";
    }

    history.removeLast();
    current = history.last().result;

    qDebug() << "Undo. Current:" << current << "History size:" << history.size();
    emit historyChanged();
    return QString::number(current);
}

QString Calculator::clear()
{
    return "0";
}

QString Calculator::reset()
{
    history.clear();
    current = 0.0;
    history.append({"", 0.0, 0.0});
    qDebug() << "Reset. History cleared";
    emit historyChanged();
    return "0";
}

QString Calculator::rollback(int index)
{
    if (index < 0 || index >= history.size()) {
        qDebug() << "Rollback index out of range:" << index;
        return QString::number(current);
    }

    history = history.mid(0, index + 1);
    current = history.last().result;

    qDebug() << "Rollback to index:" << index << "Current:" << current;
    emit historyChanged();
    return QString::number(current);
}

QStringList Calculator::historyList() const
{
    QStringList list;
    for (int i = 1; i < history.size(); i++) {
        const Entry &e = history[i];
        if (e.op.isEmpty()) {
            list.append(QString("= %1").arg(e.result));
        } else if (e.op == "x!" || e.op == "|x|") {
            list.append(QString("%1(%2) = %3")
                            .arg(e.op)
                            .arg(history[i-1].result)
                            .arg(e.result));
        } else {
            list.append(QString("%1 %2 %3 = %4")
                            .arg(history[i-1].result)
                            .arg(e.op)
                            .arg(e.value)
                            .arg(e.result));
        }
    }
    qDebug() << "History list generated, size:" << list.size();
    return list;
}

int Calculator::historyCount() const
{
    return history.size() - 1;
}
