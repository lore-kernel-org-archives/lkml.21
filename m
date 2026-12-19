Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797681952;
	b=1z/A8NhrOlNhQBZDY/cRqZxX43kVUA1tDUdTaltkbz7qpDlFdyommXYJveI0tAMNx5g1
	 c0+vHu5oHJTdW0TdyGxM0/N5DUMRcfCIx5Sdp7q8FQWdm4r63QDR2Jp3XkXwVlVDzkpTS
	 T+wzytrUvFN5XVyfmaR/JeJoHq9f7fZqjJ9RzYN+VS61/YmSow/9JsSjOmsLi9A9YHxz0
	 UFPb4PTpXsIWKd+Fl/Mll3iYb7wbzSDN7dwWJhC6pGFStRn1DEVYk8UrGop15/FEpVvKr
	 AUy2PtHIhmczaYVM1dx1osk5qP6mNhIq08+D2t1PHywjU5T5L7pBTmGyKryrcTAM98Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797681952;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=FeK52dVAnruoSu7tpaFub0Qq9BIIUB5e5bmpZRV190U=;
	b=apUFdgyRD10HmsKjQereWGLZGLd+ahgGe6MtRBVfFr6wmUvhqRQR0yeqg18c8SLycCZh
	 R+O1bLZ5KV+bIUpU4DrtWDxIV1ae31EDPCI6pnzCkHq85rXhD47q5GEigjTzN8y0/Cdwy
	 YvcBidiSF5YLWSkOWuHu7QYjLX0EYMOJbG8XZEpx7msR91EKXG6XepuFBAlSc+YcvuoK3
	 6Y1FgsJhZcwWxjVhvyk75LtEw9CkWUmjRNPiI2faTpjA/A1m0lzmKDd+KZnQH2/nax9j9
	 cF1Ug3aFLFexyEaC3QzKTDlZ3Wk1KXXkoiWudG+KWSw03R0NYhBziPrZnw/b8rd/JnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MS6BLfA/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BFCB60A3819
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 12:05:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MS6BLfA/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECDB71F000DD;
	Sat, 19 Dec 2026 12:05:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797681952;
	bh=FeK52dVAnruoSu7tpaFub0Qq9BIIUB5e5bmpZRV190U=;
	h=Date:From:To:Cc:Subject:References;
	b=MS6BLfA/3S9UWUBkxrkgS/XR/qFVO1rMoP1uVNOAL/j1i95Nea+oMLsOXPb82ivvI
	 10nGkHPjM+/Oy7N4nXYJ5cXG4QlSWKDf7/MOH+UAzi5B+OAz8iN7d9KV0/GQANEztF
	 QMPUzopp+I+8nF5CEA3iGrzMHvXvlMvzil4xlWtTLrEg3YBgywAhXrMe9jGJrAAKNA
	 BY0U2Oy9pwxPPl6DYHtxLINZyBYSkBNOjgguZ03r9tEeiw9Qh8iW8wJnRPPrDicofd
	 dYozXRMXoi3QHtwr6b2P6CSQ9rYm/EGWWRxE1qLHz7HyKyTxfT4ETUSLzywjdbA7VE
	 TZ6FjKxe3+X5w==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xetCB-00000006Mo3-18X4;
	Sat, 19 Dec 2026 07:05:51 -0500
Message-ID: <20261219120551.077151539@kernel.org>
User-Agent: quilt/0.69
Date: Sat, 19 Dec 2026 07:05:36 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Liu Zhenlong <dragonliu2018@gmail.com>
Subject: [for-next][PATCH 12/16] tracing/filter: Avoid redundant strlen() in pointer string filters
References: <20261219120524.122461600@kernel.org>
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

From: Liu Zhenlong <dragonliu2018@gmail.com>

Pointer string filters (char * fields and .ustring) copy the string into
a per-CPU buffer with strncpy_from_kernel_nofault() or
strncpy_from_user_nofault(), and then call strlen() on the copy to get
the length for the regex matcher.

Both helpers already return the number of bytes copied, including the
trailing NUL, so it is exactly the length filter_pchar() needs.
Propagate that value to the matcher and drop the strlen(). This saves one
linear scan of up to USTRING_BUF_SIZE bytes per predicate evaluation.

Link: https://patch.msgid.link/20261217080054.7239-1-dragonliu2018@gmail.com
Signed-off-by: Liu Zhenlong <dragonliu2018@gmail.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 kernel/trace/trace_events_filter.c | 25 ++++++++++++++-----------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index 588215f7252f..a0db7b285831 100644
--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -806,7 +806,7 @@ struct ustring_buffer {
 
 static __percpu struct ustring_buffer *ustring_per_cpu;
 
-static __always_inline char *test_string(char *str)
+static __always_inline char *test_string(char *str, long *len)
 {
 	struct ustring_buffer *ubuf;
 	char *kstr;
@@ -818,12 +818,13 @@ static __always_inline char *test_string(char *str)
 	kstr = ubuf->buffer;
 
 	/* For safety, do not trust the string pointer */
-	if (strncpy_from_kernel_nofault(kstr, str, USTRING_BUF_SIZE) < 0)
+	*len = strncpy_from_kernel_nofault(kstr, str, USTRING_BUF_SIZE);
+	if (*len < 0)
 		return NULL;
 	return kstr;
 }
 
-static __always_inline char *test_ustring(char *str)
+static __always_inline char *test_ustring(char *str, long *len)
 {
 	struct ustring_buffer *ubuf;
 	char __user *ustr;
@@ -837,7 +838,8 @@ static __always_inline char *test_ustring(char *str)
 
 	/* user space address? */
 	ustr = (char __user *)str;
-	if (strncpy_from_user_nofault(kstr, ustr, USTRING_BUF_SIZE) < 0)
+	*len = strncpy_from_user_nofault(kstr, ustr, USTRING_BUF_SIZE);
+	if (*len < 0)
 		return NULL;
 
 	return kstr;
@@ -856,12 +858,11 @@ static int filter_pred_string(struct filter_pred *pred, void *event)
 	return match;
 }
 
-static __always_inline int filter_pchar(struct filter_pred *pred, char *str)
+static __always_inline int filter_pchar(struct filter_pred *pred, char *str,
+					int len)
 {
 	int cmp, match;
-	int len;
 
-	len = strlen(str) + 1;	/* including tailing '\0' */
 	cmp = pred->regex->match(str, pred->regex, len);
 
 	match = cmp ^ pred->not;
@@ -873,12 +874,13 @@ static int filter_pred_pchar(struct filter_pred *pred, void *event)
 {
 	char **addr = (char **)(event + pred->offset);
 	char *str;
+	long len;
 
-	str = test_string(*addr);
+	str = test_string(*addr, &len);
 	if (!str)
 		return 0;
 
-	return filter_pchar(pred, str);
+	return filter_pchar(pred, str, len);
 }
 
 /* Filter predicate for char * pointers in user space*/
@@ -886,12 +888,13 @@ static int filter_pred_pchar_user(struct filter_pred *pred, void *event)
 {
 	char **addr = (char **)(event + pred->offset);
 	char *str;
+	long len;
 
-	str = test_ustring(*addr);
+	str = test_ustring(*addr, &len);
 	if (!str)
 		return 0;
 
-	return filter_pchar(pred, str);
+	return filter_pchar(pred, str, len);
 }
 
 static __always_inline int filter_dyn_string(struct filter_pred *pred,
-- 
2.53.0
