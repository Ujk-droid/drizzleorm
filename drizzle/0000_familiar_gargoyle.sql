CREATE TABLE "Author" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"firstName" varchar(100) NOT NULL,
	"lastName" varchar(100),
	"email" varchar(255) NOT NULL,
	CONSTRAINT "Author_email_unique" UNIQUE("email")
);
--> statement-breakpoint
CREATE TABLE "bookLibrary" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"title" varchar(255) NOT NULL,
	"description" text NOT NULL,
	"authorId" uuid NOT NULL
);
--> statement-breakpoint
ALTER TABLE "bookLibrary" ADD CONSTRAINT "bookLibrary_authorId_Author_id_fk" FOREIGN KEY ("authorId") REFERENCES "public"."Author"("id") ON DELETE no action ON UPDATE no action;