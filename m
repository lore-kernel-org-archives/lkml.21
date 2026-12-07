Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638467;
	b=qWAADKAYLAfBwMb0Wi/Ay/qbkDzuErgLzWJNlk6xZfm1WBuQxwwayscJXLNlEITflr3q
	 ukbob4ixgHQOukvwyX3Qn0ltP0zssF9Ko6QvfeLnxIfMSzmA/Gii/fIPkJPcg1YXasvDk
	 6bnZHaE7Bjup/4wgAA2xS0S15WzBKxvu/+W3NFP/z2QOb36UIQ3hFktF1/DoNStYzmAWz
	 nBrHQhTjOHxpWH3zscpWMB026FZUUXWSgqdAa5dXpUHEZ4MKeN8BCC9d73qXySgmeGdYd
	 tdlrjRpXY9plOehAHAebuFOA3oBew198d44df17unzGHyfiXQh3G55flNMKF3xlsqZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638467;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=M8bLKgAMzsTcFqaONCBOf8rn+eilB3/pFrdfJITn9R4=;
	b=eru00+CR+hOFqrpV4W6EtpDLBZB1CYa+naiVabytKp2dFZoqa+kuGILjyIoHKxwWs44D
	 1hXf7GLHvUfGYL+oeJBVcnH7KTv3mLd8uOtcRZGbHbsDQ0GeqT8bES6WO2jOMndASQegM
	 Apf3DsdFItEefHXh6BZr7q1wE1w9pkuL4vYg6HLqWYZuBlRihGhq2VOt2U1dX0k0DC00h
	 8XmZ9uABFvLaVI9GbvtPz++WrsZXzF7ANYZEMpdIYVLvNdVyWrujRC4aY+QOoxadpk6Ht
	 oacje2aEIKo75MxtiRvBAHWYshBi5vYG5dmR5TL1RIdtHXnQKUkK0d63BFeaRxbqhmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ZIGW9pP7;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=9DYwkJiP;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64AC0606A321;
	Mon,  7 Dec 2026 10:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64AC0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ZIGW9pP7;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=9DYwkJiP
Date: Mon, 07 Dec 2026 10:14:23 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796638465;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=M8bLKgAMzsTcFqaONCBOf8rn+eilB3/pFrdfJITn9R4=;
	b=ZIGW9pP7PWvXWNzFWFqT0G4VflDTFSU6HrtW7fWfhQcOIq3gWVBVDm39qiragn4M7CagkQ
	qjiegIk5Fw2QhyuXDdXhrxIwGvwqBt0WHcyuOxn19UxX6GlVS+151CHO2Z7mZGRLGowd2e
	KOeb7oRG7LkFAQ4sim6Sm+ji3lDWrh+BqG0RdQcu6H8BRQbPm7dGhQm5w3HMR9uQXVIhB9
	QBCL55h/2YauF/+yH0rxEuT3dqQy5CwP6Az60cc3ZEo6S7lBAVqSzdwq9p9dOBb9KbL8T5
	kQcEzMxNbGLmaew74Q/1a4HeBqapfW4qRp5PnCmNTQZgY/oSHr28JrrRYE6Y4w==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796638465;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=M8bLKgAMzsTcFqaONCBOf8rn+eilB3/pFrdfJITn9R4=;
	b=9DYwkJiPNaljkD7+NXIwx5lSXHE+/A/0mJJquguTbFKrOqX/l8laljqZOw7sVAh5dg/csd
	7cluFY3MppAUQgBg==
From: "tip-bot2 for Hongyan Xia" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: sched/core] arm64: Always inline raw preempt count updates
Cc: Hongyan Xia <hongyan.xia@transsion.com>,
 Karl Mehltretter <kmehltretter@gmail.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Catalin Marinas <catalin.marinas@arm.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: =?utf-8?q?=3C5ba8c2a33188f43f0b1d99d6ba97c8ea2e285f94=2E1795631?=
 =?utf-8?q?277=2Egit=2Ekmehltretter=40gmail=2Ecom=3E?=
References: =?utf-8?q?=3C5ba8c2a33188f43f0b1d99d6ba97c8ea2e285f94=2E17956312?=
 =?utf-8?q?77=2Egit=2Ekmehltretter=40gmail=2Ecom=3E?=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179663846342.2286038.18366593633086651551.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/core branch of tip:

Commit-ID:     3bfe76d718d5f6a97748d8a8a39bf319f26150fd
Gitweb:        https://git.kernel.org/tip/3bfe76d718d5f6a97748d8a8a39bf319f26=
150fd
Author:        Hongyan Xia <hongyan.xia@transsion.com>
AuthorDate:    Thu, 26 Nov 2026 03:30:52 +01:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Mon, 07 Dec 2026 11:00:41 +01:00

arm64: Always inline raw preempt count updates

Raw preempt count updates can be emitted out of line by the compiler.
For a noinstr caller, that puts the update in ordinary instrumentable
text. Force __preempt_count_add() and __preempt_count_sub() inline so
their code stays in the caller's section.

[kmehltretter: split out the arm64 preempt.h hunk and rewrite the changelog]
Fixes: 396244692232 ("arm64: preempt: Provide our own implementation of asm/p=
reempt.h")
Signed-off-by: Hongyan Xia <hongyan.xia@transsion.com>
Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Reviewed-by: Hongyan Xia <hongyan.xia@transsion.com>
Acked-by: Catalin Marinas <catalin.marinas@arm.com>
Link: https://lore.kernel.org/all/c3a90368dd6c096af9d918e036a27728696fb8a4.17=
86603168.git.hongyan.xia@transsion.com/
Link: https://patch.msgid.link/5ba8c2a33188f43f0b1d99d6ba97c8ea2e285f94.17956=
31277.git.kmehltretter@gmail.com
---
 arch/arm64/include/asm/preempt.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/include/asm/preempt.h b/arch/arm64/include/asm/preemp=
t.h
index 75a592b..f3a5c2c 100644
--- a/arch/arm64/include/asm/preempt.h
+++ b/arch/arm64/include/asm/preempt.h
@@ -41,14 +41,14 @@ static inline bool test_preempt_need_resched(void)
 	return !current_thread_info()->preempt.need_resched;
 }
=20
-static inline void __preempt_count_add(int val)
+static __always_inline void __preempt_count_add(int val)
 {
 	u32 pc =3D READ_ONCE(current_thread_info()->preempt.count);
 	pc +=3D val;
 	WRITE_ONCE(current_thread_info()->preempt.count, pc);
 }
=20
-static inline void __preempt_count_sub(int val)
+static __always_inline void __preempt_count_sub(int val)
 {
 	u32 pc =3D READ_ONCE(current_thread_info()->preempt.count);
 	pc -=3D val;
