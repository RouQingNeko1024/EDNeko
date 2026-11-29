package net.augustus.events;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.function.Consumer;

public class EventBus {
   private final Map<Integer, List<RegisteredListener>> listeners;
   private final Consumer<Throwable> exceptionHandler;

   public EventBus(int initialCapacity, Consumer<Throwable> exceptionHandler) {
      this.listeners = new HashMap<>(Math.max(initialCapacity * 2, 16));
      this.exceptionHandler = exceptionHandler;
   }

   public void subscribe(int id, Object subscriber, Object listener) {
      List<RegisteredListener> list = this.listeners.computeIfAbsent(id, k -> new ArrayList<>());
      list.removeIf(entry -> entry.subscriber == subscriber && entry.listener == listener);
      list.add(new RegisteredListener(subscriber, listener));
   }

   public void unsubscribe(int id, Object subscriber) {
      List<RegisteredListener> list = this.listeners.get(id);
      if (list != null) {
         list.removeIf(entry -> entry.subscriber == subscriber);
      }
   }

   public void post(int id, AbstractEvent event) {
      List<RegisteredListener> list = this.listeners.get(id);
      if (list == null || list.isEmpty()) {
         return;
      }
      Object[] snapshot = list.toArray();
      for (Object entryObj : snapshot) {
         try {
            event.call(((RegisteredListener) entryObj).listener);
         } catch (Throwable t) {
            if (this.exceptionHandler != null) {
               this.exceptionHandler.accept(t);
            }
         }
      }
   }

   private static final class RegisteredListener {
      final Object subscriber;
      final Object listener;

      RegisteredListener(Object subscriber, Object listener) {
         this.subscriber = subscriber;
         this.listener = listener;
      }
   }
}