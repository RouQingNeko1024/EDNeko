package net.augustus.events;

public class CancellableEvent extends AbstractEvent {
   private boolean cancelled;

   public boolean isCancelled() {
      return this.cancelled;
   }

   public void setCancelled(boolean cancelled) {
      this.cancelled = cancelled;
   }

   @Override
   public void call(Object obj) {
   }
}