Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.241
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795990505;
	b=xShGbht2Me23fb01hkyUT4k9rgFQZV8WpXEGxMSwiXxTcOnf02jh72i9mNanP+P20Z/z
	 dEobGuVUREOHDPXPrRCgSTLLbirIU7mjWInqBizsKVhHAsgDzooltI49uEeKPwtBGnGJQ
	 BCAEIEbaRXmctI4qmLJEP6m7M/CMOmwT+5dG5rlyRrvprOmjkqFWMeRqn3MT6Kn20GOY0
	 5HSbFrCDQSW/5sloxSFeyQNitZrcj16X7drEPr4lThDtVzMIi+t9vfDXiZWesQvnNHpYq
	 sWSWrWJpxMzVr/i5fEbsaJJN5CLdebt5wfpbtfzy7vOyPg2rRtBcOclKn8JXUJL9Fnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795990505;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=XnEP5tVApNTnDkt28jfwvTEqBcIL5uqsbKU8jnw2TIw=;
	b=Qkf27C0EmOceaBLD91hnVOdRjBarIwrwJtuzAfYrAUQEC8ETnNGsDexznCMGcTwFF4UY
	 hG3JUgigmegz7naY675DR6yDjXzLomNOtruvQnNmieIeTxD65H6tGntZFfQFfMdyX+pDY
	 8emLQpDJqaTzRTKO0vINOdWNWlWEbcBL/KfNqH9HGbP8Sij3Q8fS4VGbwjQ7NLj5QlV2M
	 hORg4FxX6+NDmV6KpaeinxSsLUSLsgnHFazTZOv4ymN4hz7UxWq48xCZrpmCaE5nwnZdW
	 iOd2ZYVl3creZfLiuGFm5aQ8e21fiwTN2BZUowlHvXzDE1mlLIT81BE51kBGTgFQDUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HEU57C6E;
	arc=none smtp.remote-ip=91.218.175.241
Received: from mta0.migadu.com (out-241.mta0.migadu.com [91.218.175.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 753EB606A327
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:15:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 753EB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HEU57C6E
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=PqIiH6zf4bnuiG8mMPsD+fUlfXeGtUR/dhvHoAzptvA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795990501; v=1; x=1796595301;
 b=HEU57C6E5BpRmG44Qabzmw6g5sVkXHXWITGnQq6LfbM0pBjX0hEnYeE9o8okGqSfzqeju5cV
 iS/cjyOXlOmCK9I4+f3Td1vYydn7nwlTniWWUbmTjJFTmL1Jqc3eOyypodP1zV0geR2x6nEl2o5
 p+KfqKhDyvK+d07P7xMGIDuc=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e1641c9bc1a6da3d;
	Sun, 29 Nov 2026 22:15:00 +0000
X-Mizu-Trace-ID: e1641c9bc1a6da3d
X-Migadu-Flow: FLOW_OUT
Date: Sun, 29 Nov 2026 22:15:00 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: oleg@redhat.com
CC: akpm@linux-foundation.org, brauner@kernel.org, ebiederm@xmission.com,
 linux-kernel@vger.kernel.org, thnkslprpt@gmail.com
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_1/2=5D_signal=3A_fix/simplify_=2Esi=5Fs?=
 =?US-ASCII?Q?igno_checks_in_dequeue=5Fsynchronous=5Fsignal=28=29?=
In-Reply-To: <aww3-2LIfZqiIWMK@redhat.com>
Message-ID: <1B900F51-11F7-4279-BEA1-35988038FA37@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 29 November 2026 14:34:35 GMT, Oleg Nesterov <oleg@redhat.com> wrote:
>- Use SI_FROMKERNEL() instead of the open-coded check.
>
>- Pre-calculate the unblocked synchronous signal "mask" to avoid
>  checking .si_signo twice.
>
>- Use siginmask() instead of sigmask() to avoid shift UB if
>  .si_signo >= SIGRTMIN (on 32-bit, or on MIPS where _NSIG is 128).
>
>  This can only happen if a task sends a SI_FROMKERNEL RT signal to
>  itself and we could probably disallow this, but siginmask() makes
>  the code cleaner anyway.
>
>Signed-off-by: Oleg Nesterov <oleg@redhat.com>
>---
> kernel/signal.c | 18 +++++++-----------
> 1 file changed, 7 insertions(+), 11 deletions(-)
>
>diff --git a/kernel/signal.c b/kernel/signal.c
>index dd770e68faee..482db380a498 100644
>--- a/kernel/signal.c
>+++ b/kernel/signal.c
>@@ -676,21 +676,17 @@ static int dequeue_synchronous_signal(kernel_siginfo_t *info)
> 	struct task_struct *tsk = current;
> 	struct sigpending *pending = &tsk->pending;
> 	struct sigqueue *q, *sync = NULL;
>+	unsigned long mask;
> 
>-	/*
>-	 * Might a synchronous signal be in the queue?
>-	 */
>-	if (!((pending->signal.sig[0] & ~tsk->blocked.sig[0]) & SYNCHRONOUS_MASK))
>+	/* Might a synchronous signal be in the queue? */
>+	mask = (pending->signal.sig[0] & ~tsk->blocked.sig[0]) & SYNCHRONOUS_MASK;
>+	if (!mask)
> 		return 0;
> 
>-	/*
>-	 * Return the first unblocked synchronous signal in the queue.
>-	 */
>+	/* Return the first synchronous signal in the queue. */

I may be stupid here, but why did you drop unblocked?

> 	list_for_each_entry(q, &pending->list, list) {
>-		/* Synchronous signals have a positive si_code */
>-		if ((q->info.si_code > SI_USER) &&
>-		    (sigmask(q->info.si_signo) & SYNCHRONOUS_MASK) &&
>-		    !sigismember(&tsk->blocked, q->info.si_signo)) {
>+		if (SI_FROMKERNEL(&q->info) &&
>+		    siginmask(q->info.si_signo, mask)) {
> 			sync = q;
> 			goto next;
> 		}
>

--- Thanks!
