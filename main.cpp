#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QQmlEngine>
#include <QJSEngine>
#include "Calculator.h"

static QObject *calculatorProvider(QQmlEngine *engine, QJSEngine *scriptEngine)
{
    Q_UNUSED(engine)
    Q_UNUSED(scriptEngine)

    Calculator *calc = new Calculator();
    return calc;
}

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    // Регистрируем тип Calculator в QML
    qmlRegisterType<Calculator>("Calculator", 1, 0, "Calculator");
    QQmlApplicationEngine engine;
    const QUrl url(QStringLiteral("qrc:/qml/Main.qml"));
    QObject::connect(&engine, &QQmlApplicationEngine::objectCreated,
                     &app, [url](QObject *obj, const QUrl &objUrl) {
                         if (!obj && url == objUrl) QCoreApplication::exit(-1); //если ошибка - завершаем работу с кодом -1
                     }, Qt::QueuedConnection);
    engine.load(url);
    return app.exec();
}
