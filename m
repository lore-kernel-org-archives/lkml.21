Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795990578;
	b=kk+4PM5qSwE6fjMhty+ts+R7JLK0Y52iF3dxUp8TM4VAK8h5mHXJGGabqUdPFRBLXkKJ
	 ooYRQjWMQGHdDSyuCex9n9elGP3HWr1nGxNjLOUJ+iuDmVfcgES8EYaOEyHo+DHkz5/W+
	 /ySBQs9FKjJzRfMBzvDsVH96hCoTGpJdQqVpJLPv6P6v88ilNE+Yls2xX+hsXuXHM+5E7
	 8GXmk5RiIpRP77EYyHo7KaveRVOPHUOLBB4xfZwtlG6sJZLcei1ul9mfWz9Gmox7T+Zvh
	 8PgEwFGH3mzOt4ncmWF09xRAz49LXcsSZKEwtVyBcYdffg6iGJhEspZXhcmh2H+nKbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795990578;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=CXFYMiVyzGuXpIT77cB69lhRYNiII6P/flTz5D46eSA=;
	b=I/yq3YkCvj6t+q0IY+zBsz1nbTVXcjIXVqlMEOU+wsQF51y4PH1/uDvPboWBi9dpiMBj
	 AiUxEPtYKH3Il60zx8SKYjhy5Xd4ZaihXfmqb2bAo6zcUDp3K7aoq3muMhdbCfRU9Gr6L
	 GCx9f+ytEtFXo6qegVC8gZX84fgAhtwSkEtwKuOeO+agh9CSsD7fQCY7a5Wdi0R62uRaZ
	 GeP+YEtDRXg9VAUb/HlFet92S81Qbfrc+J0Y/jpHSkUZNf4RUXrmPGfYu8p6CjeoM0vFF
	 Da5U2MSj8t9swvH3/AwLn1T3ojz9671m1sXY6VnitT7onEP2TMSg3H95qXsUaRajhOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=igepWzXM;
	arc=none smtp.remote-ip=95.215.58.171
Received: from mta1.migadu.com (out-171.mta1.migadu.com [95.215.58.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DB8C606A329
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:16:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DB8C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=igepWzXM
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ET/4KZmkVfknD+8WJDv5BeIO2PRF2UxUQkGnjNb2gh8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795990574; v=1; x=1796595374;
 b=igepWzXM06QIl34zkvDXqKXddEVgBfSneCquPmv23KL/BBtWUMnDAwYOMzjwIZHtDmBaPzmg
 R/3akDlS1m7elEgfajGecuB1RvhdD/XgccgVC+aF42rrB9hbiaMYeHnubRtlVeSICQr+Zj8ZZBM
 wsQ75nL0MM5xjDRTuJYWHVtk=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id aa90fe5ee60f39ef;
	Sun, 29 Nov 2026 22:16:14 +0000
X-Mizu-Trace-ID: aa90fe5ee60f39ef
X-Migadu-Flow: FLOW_OUT
Date: Sun, 29 Nov 2026 22:16:13 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: oleg@redhat.com
CC: akpm@linux-foundation.org, brauner@kernel.org, ebiederm@xmission.com,
 linux-kernel@vger.kernel.org, thnkslprpt@gmail.com
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_2/2=5D_signal=3A_explain_the_still=5Fp?=
 =?US-ASCII?Q?ending_check_in_dequeue=5Fsynchronous=5Fsignal=28=29?=
In-Reply-To: <aww4EJVsvlUvzot7@redhat.com>
Message-ID: <053C6FCD-C496-4EAE-BED3-E4E4FD7FD91B@linux.dev>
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

On 29 November 2026 14:34:56 GMT, Oleg Nesterov <oleg@redhat.com> wrote:
>The "still_pending" logic in dequeue_synchronous_signal() is actually
>correct, but looks either unnecessary or incomplete: it is not clear how
>we can find another siginfo with the same .si_signo < SIGRTMIN; and if
>this is possible it is not clear why that siginfo can't be queued before
>"sync".
>
>Add a comment to explain both subtleties.

Good.

>
>Signed-off-by: Oleg Nesterov <oleg@redhat.com>
>---
> kernel/signal.c | 5 +++++
> 1 file changed, 5 insertions(+)
>
>diff --git a/kernel/signal.c b/kernel/signal.c
>index 482db380a498..e744bd146e80 100644
>--- a/kernel/signal.c
>+++ b/kernel/signal.c
>@@ -695,6 +695,11 @@ static int dequeue_synchronous_signal(kernel_siginfo_t *info)
> next:
> 	/*
> 	 * Check if there is another siginfo for the same signal.
>+	 *
>+	 * sync->info.si_signo < SIGRTMIN, but posixtimer_queue_sigqueue()
>+	 * bypasses legacy_queue() and adds non-SI_FROMKERNEL SI_TIMER to
>+	 * the tail. It can't appear before SI_FROMKERNEL "sync" which had
>+	 * to pass legacy_queue() in __send_signal_locked().
> 	 */

I like this.

Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>

Thanks.

> 	list_for_each_entry_continue(q, &pending->list, list) {
> 		if (q->info.si_signo == sync->info.si_signo)
>

--- Thanks!
