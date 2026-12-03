Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307478;
	b=25PZ7HuiY/7KfR4b1MYTTYWbc8KKgFRrz8LGgLXSTI0YvOS4hcBBM0w5ccTwZ0cifar1
	 AEoyU5csa80F/0TymYn9tY1j7R5pfe+daMZbejJJAM/ZMcG5QJ6Jg1XGS5s19YER+qsW1
	 IPopWLPUGzFmfBVvvcJhl6ykRaDzOhe4HgTPmMAYiZhtz430LnajpgN+42vqC6QyhfdqI
	 Sh3YX+CN7QRWPzDuXNPGcWBJ2PB38Eg27qo9E71XcvqohmRo+25a+4PvPpHpljkwU0bwj
	 8lkeYLaMhY31mGdLsiocQoEykI16+V548pqSQyvch6k+kkR+78NBhzfRCAdpARWk7Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307478;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=bqA4IC0DWta7kX/uanXBLOGffczH/+faQBPaHKulqDk=;
	b=jr0h1Ffb38sXgN0CcZhBwuD9GlPLGN3e5uA9vmONx2+JS8QIQlLM9ZU8AANDjg380dN8
	 aSAtOcwoly78EvFWPKV8G/iwQ9+RXIzDkYw34T7bhkfEY7n5FVr8wBpuWzyfim0fbTMew
	 qZpeW3ugb9TWAvxh40oTyCR9gREXYJmtxsgfEXKqJN9mbRuZ7H0b/OKpZK2dJOrIxPFZ2
	 gieM2Ly/r29MJprab1r6MjsT5oET9CSJCXzJ7xQRbIPc0d3viX9Vu1eYnu2kR1pcsvkH0
	 vq5VAiUpwgyZKIk3LciQynuhR5EAEk38B/B9OKeuI0pwb+I6WuIiCe6BG61JqRaGp9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mnGLQvEt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F96B606A690
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:17:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mnGLQvEt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37B851F008A0;
	Thu,  3 Dec 2026 14:17:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796307478;
	bh=bqA4IC0DWta7kX/uanXBLOGffczH/+faQBPaHKulqDk=;
	h=Date:From:To:Cc:Subject:References;
	b=mnGLQvEtuSMOZ+b6VIjPEScGyFXK0BXktGWxZFQe9mXHh95fIu6Xlrmzd4I3Au4zf
	 ATLk/4otxdYuohj+kKgrss7vVuA+fkjfFCnexh6S5CBNVVQzj8EburyhnvZZWT8dgV
	 IS+Dl8zS7HDV7tjaQXkNowMfWpmNP/++Y8FzQT8JR6JuxxNquV8ciaynJ5S5c9OCtM
	 0UIpVn9FZXLY9C38epe2Z6DBRWle4ZYsdh2ITBu5FiFoh1ZcZJW2UTIIZb2OLfRkgS
	 GipPNCqt6OItF1/BrGZpukRdwJJia/u8YksAPWeTpNJl5LvQgdZ8zwFIuKzNOl7inK
	 VvgHpTxdgtLqw==
Received: from rostedt by gandalf with local (Exim 4.100.1)
	(envelope-from <rostedt@kernel.org>)
	id 1xZ7dF-0000000C25G-2PEf;
	Thu, 03 Dec 2026 09:17:57 -0500
Message-ID: <20261203141757.408541509@kernel.org>
User-Agent: quilt/0.69
Date: Thu, 03 Dec 2026 09:17:32 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Carlier <devnexen@gmail.com>
Subject: [for-linus][PATCH 7/8] tracing: Fix trace_event_file leak on read-only instances
References: <20261203141725.845506016@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8

From: David Carlier <devnexen@gmail.com>

event_create_dir() takes a reference on the trace_event_file that is
dropped by the release callback of the "enable" eventfs entry. A
read-only (backup) instance only registers the first
NR_RO_EVENT_ENTRIES entries, so release_ei() never reaches that
callback and every trace_event_file of the instance is leaked when it
is removed.

Move the release callback to the "format" entry, which all instances
have.

Cc: stable@vger.kernel.org # 7.1+
Fixes: 2c79da099aac ("tracing: Make the backup instance non-reusable")
Link: https://patch.msgid.link/20261201215912.723997-1-devnexen@gmail.com
Signed-off-by: David Carlier <devnexen@gmail.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 kernel/trace/trace_events.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index 394d7cde1a70..60720d9236a1 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -3276,7 +3276,7 @@ static int event_callback(const char *name, umode_t *mode, void **data,
 	return 0;
 }
 
-/* The file is incremented on creation and freeing the enable file decrements it */
+/* The file is incremented on creation and freeing the format file decrements it */
 static void event_release(const char *name, void *data)
 {
 	struct trace_event_file *file = data;
@@ -3298,6 +3298,7 @@ event_create_dir(struct eventfs_inode *parent, struct trace_event_file *file)
 		{
 			.name		= "format",
 			.callback	= event_callback,
+			.release	= event_release,
 		},
 #ifdef CONFIG_PERF_EVENTS
 		{
@@ -3317,7 +3318,6 @@ event_create_dir(struct eventfs_inode *parent, struct trace_event_file *file)
 		{
 			.name		= "enable",
 			.callback	= event_callback,
-			.release	= event_release,
 		},
 		{
 			.name		= "filter",
@@ -3380,7 +3380,7 @@ event_create_dir(struct eventfs_inode *parent, struct trace_event_file *file)
 
 	file->ei = ei;
 
-	/* Gets decremented on freeing of the "enable" file */
+	/* Gets decremented on freeing of the "format" file */
 	event_file_get(file);
 
 	return 0;
-- 
2.53.0
