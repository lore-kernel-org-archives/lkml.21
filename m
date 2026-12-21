Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850768;
	b=lAFMvUFUtA7cRPpC5ofQPy19J7Ea1vbAiDCS8Z3zTp6/0Hjpc9AHlFiriii2tT/fFWnE
	 GfmPA3qZQ45NwfBRg7UJkXXAEu+33dnz5dCPRgJ+Lc2dF/RnlLgL49D0OmQHy64o3MFf7
	 1eeKGYfCx9i3bvDDrH+1N2MF5i4SpWYSwJJFLiYpBbG/4W/zFTv5b7bQN3ZlH+QEiJnCc
	 NyISUUNLyc/r4WWItod4HtZGOevNa7ilOhdPuGndKws+/ecBX4RPLeFiERpFPJj4o/83S
	 ymZgSLAKLrB5sJIU0V5rirHpR6HRsHY78PXDHsuINd9ZtjJtC86jCxAdE/lDxOdOawA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Psu/QICJtDL1baiG/Gem6dqrONu6Bq1HNwgzWxFQXBU=;
	b=dD08o/EOEm6HM3yFIprkBrsvP77WZoUSyKrFkRB4amdVj8a1pOtCBgMC7f4zqrNXr3sK
	 q/ATefS6pYlu/LaleuF++EszpeLNlejrnb/o3LtLXzslV4faYs6zlRyo+32VzAA6piQjA
	 /lSdTVmnLMX/dNWNO/fjhC2eqRF7+v7Fvx/pVHQlmmXeYyAj0NQKdakQZ9r/PsHvDWsaX
	 lU/rF+cYdXwLctlsVxracpn6rx50qJJX2OfJsgTvvo52oOQMqoSfRugi4Fvyiq7SE+Wor
	 V4mwszqLqB0cToulnzrTs4W0tgBVSiB7M/v7aHlzgjUQWn6AP9eOeEhJDjSk/kL2k6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--glider.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=j5Mdczz1;
	arc=none smtp.remote-ip=209.85.218.69
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 990E4606A33E
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 990E4606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--glider.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=j5Mdczz1
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c59a141996fso141443666b.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:59:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797850766; x=1798455566; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Psu/QICJtDL1baiG/Gem6dqrONu6Bq1HNwgzWxFQXBU=;
        b=j5Mdczz1k4WTIJAozRTW6hmXlAIHLcK+ijSIqMOKKSRTYwLfl5kRVNbp26W8Mon8JD
         dxcxcuaQOqIr/DvGf4z/8u/WIbQ2X50pQgvIdtinaWHM/Eh7XrmDDWd/BTUb+HZO0N5V
         kmSwHJvqDcSlC73Bg/9CMZOlzKe+tgD3XZl21BfLib0vSA/KBQDvHkdkzArYD6XtLGtR
         3t8EBq8Q5wYnUiuRMFSV3pACJyqlKTeGhZYv+lsvpN67rptxamx2g0IT6f9F5b2BLZzz
         paOKPYfepjDXQPH1/Qy2fA8gj7qBepSENS+Jm6pfBiED53nA3LFt4wMe8Y+L+GsDN1s0
         cC6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797850766; x=1798455566;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Psu/QICJtDL1baiG/Gem6dqrONu6Bq1HNwgzWxFQXBU=;
        b=oBw/8SZR0cAJzAZnBrZEvBiLZ8aH/WrZ7o4fVVp5qWCrX7Ofa7VyfdkCxh9cktKaIZ
         bJZFPX0LQPQQwBUcd/QYNZIHg+N1eLMCbx33eYM4hjiqWm3mCms9qoBY9maj2m0ubNWj
         FmRb5fbUQuTe9ZoDBgElEa4P60qCZqd9VEnybwlwtrDDmpL7vLG9JRPRiajnvqcll8HX
         Y3BGdlCdlYipCgu/qhc0TddWTUxkKdQaLpLk453oQMNhRNMnhtp1oqtLCTBn/cNnpaFt
         6KrpenVwkEvmzw9eQf++u5SE9+RUTnDIM2POgr14GmWEsTCPtTzW/hrplErxQG70n/YZ
         4/RA==
X-Forwarded-Encrypted: i=1; AL+hErEnX5siLQKS+BHQPmFLxUPw0Ot7CNg6iVOiWN6XuCuhUgKINWYTnTKIJvW4vOEPkB9BKqiM0nAwkz/JfFY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwcNd5Qju7tRAli2LGGvTdj/1pjEGWmx4ZoZTOCLjDe9GDKG+w
	a1fi6LbTqCoc6SZ0jH17Ef3ZhpvI8Jsqpg9V3XJewYt7DF9EqICZOvUimLjtzdzCs+Mo971iRTw
	vvHBh7A==
X-Received: from ejblo11.prod.google.com ([2002:a17:906:fa0b:b0:c56:ad0e:3eb2])
 (user=glider job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:2da9:b0:c4c:eb16:4014
 with SMTP id a640c23a62f3a-c599c2199b9mr449035166b.1.1797850765872; Mon, 21
 Dec 2026 02:59:25 -0800 (PST)
Date: Mon, 21 Dec 2026 10:59:19 +0000
In-Reply-To: <20261221105919.2322182-1-glider@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261221105919.2322182-1-glider@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221105919.2322182-3-glider@google.com>
Subject: [PATCH 2/2] entry: Always inline irqentry_exit_to_kernel_mode_preempt()
From: Alexander Potapenko <glider@google.com>
To: Thomas Gleixner <tglx@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Andy Lutomirski <luto@kernel.org>
Cc: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>, Sven Schnelle <svens@linux.ibm.com>, 
	Jinjie Ruan <ruanjinjie@huawei.com>, Mark Rutland <mark.rutland@arm.com>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Marco Elver <elver@google.com>, Dmitry Vyukov <dvyukov@google.com>, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, kasan-dev@googlegroups.com, 
	Alexander Potapenko <glider@google.com>, syzbot+23d7fcd204e3837866ff@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

Commit 041aa7a85390 ("entry: Split preemption from
irqentry_exit_to_kernel_mode()") declared
irqentry_exit_to_kernel_mode_preempt() as static inline, whereas every
sibling helper in include/linux/irq-entry-common.h is static
__always_inline.

Under KMSAN, Clang emits an out-of-line instrumented copy called from
noinstr irqentry_exit(), which reads stale param_tls shadow for the
by-value irqentry_state_t argument and triggers
"KMSAN: uninit-value in irqentry_exit_to_kernel_mode_preempt" reports.

Mark irqentry_exit_to_kernel_mode_preempt() static __always_inline to
match its siblings.

Fixes: 041aa7a85390 ("entry: Split preemption from irqentry_exit_to_kernel_mode()")
Reported-by: syzbot+23d7fcd204e3837866ff@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/69e4ee46.a00a0220.1bd0ca.0058.GAE@google.com/T/
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
Signed-off-by: Alexander Potapenko <glider@google.com>
---
 include/linux/irq-entry-common.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/linux/irq-entry-common.h b/include/linux/irq-entry-common.h
index d5a66f54d70b..c9c2d2eae5dd 100644
--- a/include/linux/irq-entry-common.h
+++ b/include/linux/irq-entry-common.h
@@ -443,8 +443,8 @@ static __always_inline irqentry_state_t irqentry_enter_from_kernel_mode(struct p
  * re-establish the tracing, lockdep and RCU state for returning to the
  * interrupted context.
  */
-static inline void irqentry_exit_to_kernel_mode_preempt(struct pt_regs *regs,
-							irqentry_state_t state)
+static __always_inline void irqentry_exit_to_kernel_mode_preempt(struct pt_regs *regs,
+								 irqentry_state_t state)
 {
 	if (regs_irqs_disabled(regs) || state.exit_rcu)
 		return;
