#pragma once
#include <QObject>
#include <QStringList>

class Calculator : public QObject
{
    Q_OBJECT
    Q_PROPERTY(QStringList historyList READ historyList NOTIFY historyChanged)

public:
    /**
     * @brief Конструктор. Создаёт калькулятор с начальными значениями.
     */
    explicit Calculator(QObject *parent = nullptr);

    /**
     * @brief Выполнить операцию
     * @param op строковый идентификатор операции
     * @param value значение-операнд
     * @return результат вычисления или сообщение об ошибке
     */
    Q_INVOKABLE QString calculate(const QString &op, double value);

    /**
     * @brief Отменяет последнюю операцию
     * @return текущее значение после отмены
     */
    Q_INVOKABLE QString undo();

    /**
     * @brief Очищает поле ввода
     * @return "0" для отображения в UI
     */
    Q_INVOKABLE QString clear();

    /**
     * @brief Полный сброс вычислений и истории
     * @return "0" для отображения в UI
     */
    Q_INVOKABLE QString reset();

    /**
     * @brief Откат к выбранному действию из истории
     * @param index индекс элемента в списке истории
     * @return значение после отката
     */
    Q_INVOKABLE QString rollback(int index);

    /**
     * @brief Возвращает список действий в истории
     */
    Q_INVOKABLE QStringList historyList() const;

    /**
     * @brief Возвращает количество записей в истории
     */
    Q_INVOKABLE int historyCount() const;

signals:
    /**
     * @brief Сигнал об изменении истории
     */
    void historyChanged();

private:
    struct Entry {
        QString op;
        double value;
        double result;
    };

    double current = 0.0;
    QList<Entry> history;
};
