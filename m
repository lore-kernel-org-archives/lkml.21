Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638468;
	b=flE3SkTWocAqj7ZaNDZOcVhLEchEeqxq+kW88NcdK4zYgWWQjXWH+DonYn6KjF6vrFUl
	 hFvqeUEjJK5zCGB+Za5RBE/JUW6Ur0tmqtMVc3ZdFOXCSs8TEbWvC9eG/hInAyzI6dBB3
	 9B0kLt1fzBlsfvSfgVhmzCnJYjiATeZFysQbdYEkv4jeqZUt/8jSy4OaSVN8HD22v9je+
	 RhtoyLH4/3OMx2x+gdCiZQ76dw9fQkHlvON8P3FIjMxpNGZorFXuvu9Htd/W+P+2IGw1/
	 gNg9FBtoAUhvF4qBbgHN0KCqe37agbjU2+GOMSxwz+uHL/rPWjPGnFXLllkhKSQXe1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638468;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=zIw2PJwsr66PT7ZEmk5tbJcCnk+wC8JJOAOnQeYa2bo=;
	b=wD3Ra79chE8sn0CS0HuV1K8NmR++fxOc8AHZOQFPZNywQfxg6eEPjEDtmDfhhDXkPRnn
	 ak16AvtFEx4w3wvH7mZipx3mbvXB6Ot2e8x/z7xd8cPLeds9nebc7wrURsPRWnv4L/F31
	 +PC0zVHThyCvqLmLEeJ1QForIV4U2fQ17bRdd0H5Az7UZsa0LCN+Fu1go2LqyuX/uMaCS
	 qUWNHDerWY3s0GlqScMuQxSDgeTgV87JWmHsWzfYxDjzpH3pmnWoTRHpOUbnZsmLhAQgS
	 GoAaNyLtB4HG103LcGtRNbAK+UNqpjKRqeZUcsKTzcxic0trloB6vB3GCDnWppHAg1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=aawPsF87;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Mle7dXAE;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 591C3606A31D;
	Mon,  7 Dec 2026 10:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 591C3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=aawPsF87;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Mle7dXAE
Date: Mon, 07 Dec 2026 10:14:21 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796638463;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zIw2PJwsr66PT7ZEmk5tbJcCnk+wC8JJOAOnQeYa2bo=;
	b=aawPsF87YObXrjW3ErsbXoep8vc3+T/nFju8ueA1jlaxYvYaQdvDnVdGMzshbBWagSL+zV
	fXpnlgiYiYxmkrAhOZqOdLmGEUKLalW75MbFUz0nVqpTD3OcIc/YW9IdogLMSew+tFOBoe
	5OY5DqNWPqQpgKaME3/bnsinlfMmeerAhfs5OmJsiiLXBIow/Tn3FfpQ93IWpOt5ylgqZf
	a4DP1bIaqVTUe3zlmW1pXQLlom+w7J/uM9RVwoxEvCQjY0eHltyp1IfjH6O4D8yg1mqIvm
	d05HE8XYEeHP2pwBukXfPTFg4SD2fcRhd3ToLfU9hVxJQ0ZrjlJQRMmZpDBsIA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796638463;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zIw2PJwsr66PT7ZEmk5tbJcCnk+wC8JJOAOnQeYa2bo=;
	b=Mle7dXAEs2cWJ4M+ZWOQTkW1U7TVOBn40VKF9cIwCe+D42h78qeWXNm+UFuQHSaesm+wlZ
	8zxckc79/t2L0HCA==
From: "tip-bot2 for Karl Mehltretter" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: sched/core] arm64: Always inline preempt count and reschedule checks
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Hongyan Xia <hongyan.xia@transsion.com>,
 Catalin Marinas <catalin.marinas@arm.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: =?utf-8?q?=3C9546998cffeaf365f8f67901a48ef103945dc342=2E1795631?=
 =?utf-8?q?277=2Egit=2Ekmehltretter=40gmail=2Ecom=3E?=
References: =?utf-8?q?=3C9546998cffeaf365f8f67901a48ef103945dc342=2E17956312?=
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
Message-ID: <179663846171.2286038.1737092541852150141.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/core branch of tip:

Commit-ID:     e73f22eede4ea0492d09e03705a4df0e9f70585c
Gitweb:        https://git.kernel.org/tip/e73f22eede4ea0492d09e03705a4df0e9f7=
0585c
Author:        Karl Mehltretter <kmehltretter@gmail.com>
AuthorDate:    Thu, 26 Nov 2026 03:30:53 +01:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Mon, 07 Dec 2026 11:00:41 +01:00

arm64: Always inline preempt count and reschedule checks

The preempt count and reschedule checks are plain inline functions,
which permits out-of-line copies in instrumentable text. The checked
notrace helpers added by the following patch use preempt_count(), while
preempt_enable_notrace() uses should_resched() with
CONFIG_DEBUG_PREEMPT and __preempt_count_dec_and_test() without it.

Force all three operations inline so noinstr callers keep them in their
own section.

Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Reviewed-by: Hongyan Xia <hongyan.xia@transsion.com>
Acked-by: Catalin Marinas <catalin.marinas@arm.com>
Link: https://patch.msgid.link/9546998cffeaf365f8f67901a48ef103945dc342.17956=
31277.git.kmehltretter@gmail.com
---
 arch/arm64/include/asm/preempt.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/include/asm/preempt.h b/arch/arm64/include/asm/preemp=
t.h
index f3a5c2c..805f7b3 100644
--- a/arch/arm64/include/asm/preempt.h
+++ b/arch/arm64/include/asm/preempt.h
@@ -7,7 +7,7 @@
 #define PREEMPT_NEED_RESCHED	BIT(32)
 #define PREEMPT_ENABLED	(PREEMPT_NEED_RESCHED)
=20
-static inline int preempt_count(void)
+static __always_inline int preempt_count(void)
 {
 	return READ_ONCE(current_thread_info()->preempt.count);
 }
@@ -75,13 +75,13 @@ static inline int __preempt_count_sub_return(int val)
 	return pc;
 }
=20
-static inline bool should_resched(int preempt_offset)
+static __always_inline bool should_resched(int preempt_offset)
 {
 	u64 pc =3D READ_ONCE(current_thread_info()->preempt_count);
 	return unlikely(pc =3D=3D preempt_offset);
 }
=20
-static inline bool __preempt_count_dec_and_test(void)
+static __always_inline bool __preempt_count_dec_and_test(void)
 {
 	/*
 	 * We must load the combined 'preempt_count' after decrementing
