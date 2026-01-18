from vnpy.event import EventEngine
from vnpy.trader.engine import MainEngine
from vnpy_ctastrategy import CtaStrategyApp

event_engine = EventEngine()
main_engine = MainEngine(event_engine)

cta_engine = main_engine.add_app(CtaStrategyApp)

event_engine.start()
