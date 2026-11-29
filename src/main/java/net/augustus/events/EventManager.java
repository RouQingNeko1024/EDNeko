package net.augustus.events;

import java.io.PrintWriter;
import java.io.StringWriter;

public class EventManager {
   private static long lastExceptionReportTime = 0L;
   private static final EventBus EVENT_BUS;

   public static void reportException(Throwable t) {
      long l = System.currentTimeMillis();

      try {
         if (l - lastExceptionReportTime > 20000L) {
            StringWriter stringWriter = new StringWriter();
            PrintWriter writer = new PrintWriter(stringWriter);
            t.printStackTrace(writer);
            String str = stringWriter.toString();
            stringWriter.close();
            writer.close();
            if (str != null && str.length() > 1) {
               str = str.substring(0, Math.min(str.length() - 1, 1000));
            }
            lastExceptionReportTime = l;
         }
      } catch (Exception e) {
      }
   }

   private static void handleException(Throwable t) {
      reportException(t);
   }

   public static EventBus getEventBus() {
      return EVENT_BUS;
   }

   static {
      EVENT_BUS = new EventBus(32, t -> handleException(t));
   }
}