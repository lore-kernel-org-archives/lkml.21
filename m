Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798730098;
	b=NZyDfTQBI7Jiz9YLBXRhDXnAMPLO83Niyg0syI57yB5RQWSefRD31sc9EUA6EHRvamQK
	 IQ0ZcmTm18bWrunpwCFXM3OCIz+zNEHKMu0oGKVAsflno5FGGkNM9P3XM7gl3PUnNdxRv
	 8jSHcIiWcjqzE3fmxS3VHMOighI7zGWf9L6Vs9yG3SgonQABogF0pXhgGlC1z0FNwQ+7f
	 tlcQSMyn95WZAtFk+62C5MYQhj0vzYa1sno5CMSpe/ij22g70+cnWITEyaVk0Q7Wj1qSH
	 6hDWU6C7tRQfFRpoKk6zDgKottb8O0c7HUWxlMl7a76QIcRSnpJZ8GmlZYfDcsotuMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730098;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HYC/8w4aZxFjREGs4c4af1HaUSF90AI0slGk3bcoCSw=;
	b=bUoTuZJe46CyayCgD8BVKirZFoy7q0wACL34vnmpX1nIpLG7ShGy84MpXKqfmLLH/v21
	 ZGZ8pbKiDBFGWFRX4/7aWKclG3r9Kzcef/5t4ZQBa7sLzKi3kj6roeD5S+LrHdmyCMIn+
	 XcpCk82K8EpY/ryJIGEvtVV6kHJO8Taf0gYCVBEiWtZjZdigPVH9d5a35twKyb/reVEdO
	 wGha15zeRdmEQD2pNm0zsEnLvqDwyfi7s1wlaRLNlNYhv40kf40RgjLcEzZ7tlSzSKUao
	 Nwu7Y1qwjVCaz4qzuPW0Fw4jUoaaM8m9numWZj+scxI4qMCsB5EvgxwelqpFhS3TTFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=buwOUNvo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE88606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 15:14:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=buwOUNvo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798730098;
	b=WJogugfxwdBMwIPKa3551E7lzRKxktKSqY6gp14wxlO5YKTGJbCtaOpKlXw1lCqhJoF3
	 MvH4o1FRb/rNwfPHz+I4JPct+SRbDT8RwhIwYEvW+2dn0ieHiXccoymZB+fGm4CHSWUV+
	 ad8s3Pg2gSXXdeYEeLwaeZRMykPvvOx56PMV1kEmnKXfxV6LQPJh4+kS3/PR6qXmQtjw0
	 vP64fN/qJ0OfEB/nVk26SR7G4MUKkekMqoGKiDgpf7CmUWlX5RFMnBUKLRiD0uc+lZHqh
	 9yzICl1fJuB/WREVevD8tAjHCE26t3L3zAdFvxxyjoU9ijtRiY71i7m4elFmC96lQ5A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798730098;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HYC/8w4aZxFjREGs4c4af1HaUSF90AI0slGk3bcoCSw=;
	b=dKre6f2AvV66ZtA4l6GTZ94XPre+/LWchz3YBTzcKK8QRTyRkmNL2M1pnBOPglXXG5bh
	 shiURgRXIkMp0Vpwm7Xn/dKej+soEEVcrOOTiFqq9wydfe/LvAKt0risB4N18J4h2mJ7f
	 LQn6SMSlm5pmTVQgaeK6ONDJ+toyBkDvPXL+NqXYLp2BBcjYNdyxbwPe6/ibOIsYD9a0C
	 fPI3JyriSxfJpEhNOGCRsECj9DFB+Bbq5vLVmaQClRqGEq0FEYwqoqN+WuK6efJ1eHFQv
	 1F0kBClIFlfYKM/tXhHE8lWfMCqgd9wD52rbNy6EIjnNXuqt7YnZ6ulF9a38CLsYFNA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0431F1F000CA;
	Thu, 31 Dec 2026 15:14:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798730098;
	bh=HYC/8w4aZxFjREGs4c4af1HaUSF90AI0slGk3bcoCSw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=buwOUNvor1nvl2ouQ/XcikSby+Aq4/Z0W9pF/QE2bszqdcmUw9RviynY8l3j/l933
	 a4zsBx/jwviiuvFPXw9RgbZwaIL0bYIP4aURv/ldE0rOWHIqWQN8sQZoEFPuoqANww
	 DCN3MNrKt8xLVUCfYBcjbIL7bJ5zHU7sSn5qFxTw5dLsLCYshI4YjTI60vC5TwcDoX
	 qjjRu7RlcnexkpOCASJ+gLjzsHnzZ6B236tYQ3FanbRr4iZGF5mHFJeVUA4k2es8lp
	 YtE8BZWHv1Ba4VrKLvZXLL2Nf5zC0lsxlRB9QuMvrNM7q16Fe/BFjRO9QKIyj9DCSx
	 f+8aHwGUHh1QQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0363658EEC;
	Thu, 31 Dec 2026 15:05:34 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Date: Thu, 31 Dec 2026 16:05:28 +0100
Subject: [PATCH] ipc/msg: avoid rotating the sender list when no message
 fits
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261231-perf-msg-sender-order-v1-1-f9bb08f0055e@gmail.com>
X-B4-Tracking: v=1; b=H4sIADdvNmsC/yWMwQrCMBBEf6Xs2cUmLSL+inhItps2gmnZVRFK/
 73Zehl4w8xbQVkyK9yaFYS/WfNcKrhTAzSFMjLmoTL41l+c7xwuLAlfOqJyGVhwFkvXp2v0PcW
 WAtTvIpzy7/DeH3/WT3wyvU1mixiUMUooNFllWtedrYVt2wEXm20rlwAAAA==
X-Change-ID: 20261231-perf-msg-sender-order-14f8b24cb0ca
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Manfred Spraul <manfred@colorfullife.com>, 
 Davidlohr Bueso <dave@stgolabs.net>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798729532; l=2383;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=3PIBI9N85do4Gk8JmY3s54NaoBLBNEayIBNYJgooOwQ=;
 b=W/Wc9MH8TB4BBoATORHGGmpG7oqklEfEtkpP/rx1bAJ8aunxyxertPFgMoMS4onrERxNKf9nV
 FFw4XCFu/CHBlLJK+vCflA61uFmxfLkvSgflQD2ioVpaZI/k6tnwGNH
X-Developer-Key: i=peder.bergan@gmail.com; a=ed25519;
 pk=39790pn1YZCulHBoUG1uiQI1Hm01EvhBEa2zVrS/yN0=
X-Endpoint-Received: by B4 Relay for
 peder.bergan@gmail.com/kernel-contributions with auth_id=1395
X-Original-From: Peder Bergan <peder.bergan@gmail.com>
Reply-To: peder.bergan@gmail.com
Content-Transfer-Encoding: 7bit

From: Peder Bergan <peder.bergan@gmail.com>

If a receive frees too little space for any sender, ss_wakeup()
moves every sender to the tail under the queue lock and ends up
with the original list.

Move eligible senders before the first blocked sender instead.
This preserves wakeup order and avoids all moves when none fit.
It can move more entries when only the first sender is blocked.

I filled a 4 KiB queue and repeatedly received and replaced a
one-byte message while larger sends waited. Across 12 pairs of
single-vCPU x86-64 KVM boots, median paired time per receive and
send fell by 12% with 64 senders and 15% with 128.

Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
---
OpenAI Codex assisted with coding and testing.
---
 ipc/msg.c | 30 ++++++++----------------------
 1 file changed, 8 insertions(+), 22 deletions(-)

diff --git a/ipc/msg.c b/ipc/msg.c
index 16311632c8a6f1..056bdb842e56fb 100644
--- a/ipc/msg.c
+++ b/ipc/msg.c
@@ -214,33 +214,19 @@ static void ss_wakeup(struct msg_queue *msq,
 		      struct wake_q_head *wake_q, bool kill)
 {
 	struct msg_sender *mss, *t;
-	struct task_struct *stop_tsk = NULL;
+	struct list_head *first_blocked = NULL;
 	struct list_head *h = &msq->q_senders;
 
 	list_for_each_entry_safe(mss, t, h, list) {
-		if (kill)
+		if (kill) {
 			mss->list.next = NULL;
-
-		/*
-		 * Stop at the first task we don't wakeup,
-		 * we've already iterated the original
-		 * sender queue.
-		 */
-		else if (stop_tsk == mss->tsk)
-			break;
-		/*
-		 * We are not in an EIDRM scenario here, therefore
-		 * verify that we really need to wakeup the task.
-		 * To maintain current semantics and wakeup order,
-		 * move the sender to the tail on behalf of the
-		 * blocked task.
-		 */
-		else if (!msg_fits_inqueue(msq, mss->msgsz)) {
-			if (!stop_tsk)
-				stop_tsk = mss->tsk;
-
-			list_move_tail(&mss->list, &msq->q_senders);
+		} else if (!msg_fits_inqueue(msq, mss->msgsz)) {
+			if (!first_blocked)
+				first_blocked = &mss->list;
 			continue;
+		} else if (first_blocked) {
+			/* Preserve order within each group, eligible first. */
+			list_move_tail(&mss->list, first_blocked);
 		}
 
 		wake_q_add(wake_q, mss->tsk);

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261231-perf-msg-sender-order-14f8b24cb0ca

Best regards,
--  
Peder Bergan <peder.bergan@gmail.com>


