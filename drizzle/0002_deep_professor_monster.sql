ALTER TABLE "transaction" ADD COLUMN "transfer_to_account_id" text;--> statement-breakpoint
ALTER TABLE "transaction" ADD CONSTRAINT "transaction_transfer_to_account_id_bank_account_id_fk" FOREIGN KEY ("transfer_to_account_id") REFERENCES "public"."bank_account"("id") ON DELETE set null ON UPDATE no action;--> statement-breakpoint
CREATE UNIQUE INDEX "category_userId_name_type_unique" ON "category" USING btree ("user_id","name","type");--> statement-breakpoint
CREATE INDEX "transaction_transferToAccountId_idx" ON "transaction" USING btree ("transfer_to_account_id");--> statement-breakpoint
ALTER TABLE "goal" ADD CONSTRAINT "goal_status_check" CHECK ("goal"."status" IN ('in_progress', 'completed', 'paused'));--> statement-breakpoint
ALTER TABLE "goal" ADD CONSTRAINT "goal_target_amount_positive" CHECK ("goal"."target_amount" > 0);--> statement-breakpoint
ALTER TABLE "goal" ADD CONSTRAINT "goal_current_amount_non_negative" CHECK ("goal"."current_amount" >= 0);--> statement-breakpoint
ALTER TABLE "transaction" ADD CONSTRAINT "transaction_transfer_destination_check" CHECK (
        ("transaction"."type" = 'transfer')
        OR ("transaction"."transfer_to_account_id" IS NULL)
      );--> statement-breakpoint
ALTER TABLE "transaction" ADD CONSTRAINT "transaction_transfer_target_check" CHECK (
        "transaction"."type" != 'transfer'
        OR "transaction"."transfer_to_account_id" IS NOT NULL
        OR "transaction"."goal_id" IS NOT NULL
      );