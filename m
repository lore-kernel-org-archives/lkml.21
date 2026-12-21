Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850766;
	b=43J7lfmn+jqR8i+pQAJ/moy+OFGwoqvKVTos4g5/7U6AQwhmEdnID0bvOj9sCEAoga6Y
	 Jb4g+2F+TwMYgkX/sTmT0d3OnyB4TqPgbUiN3c4gBi/95n5PTt/+5vzKvwU4ndoTBTWwl
	 eXNK/srdolc6Iwc9lvi+efkl35CnwPfGbdN7rmEG1uCjOiwUXDb1saPrcxn6Y4L0wOraq
	 qzrlNc4KRURM8tgXwDpv3oYh+zhmFe3vaLMpRVwelr3ibhMQUo8RnB4Tj8pK3GtdJvT5g
	 4X7AYpNKgzqYFGGcr4tcwWo2hJskfe5Tqgl4M02ulcMOipsw+4Ja+erx18rFzxRFnxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=X0oQQC02MOzglA8Vuk+NlFT9apvLFnCHZxZEEPlgLsM=;
	b=mlBUF9stfGESLgs8xQaPh2ihvSMnuKaY3qOBObhQkLk6LOxgR4DjhkzKOvw/+0zfLpJi
	 1rbKO+qxtEfCV6BD1D2pK1VmrNgvZH39fKjOjHqADP9jEHR+vc4TCgpXB+Aq1yHGFFw+C
	 pAB52k05U3nX9fK/z1Bkj0oQea2nRc+I9nGIM2OIQoWSdHxnl/TkQHW8OCfAyFtcSltTQ
	 sSQ2kC192GlU+jhuFjsB0G5hB45g7KHLSQlAPRQ7I0bivAEwfUvIFaN9rsIgajdR2BNcc
	 C97FPIOsdQBDuGIMwfdh5O8t97LSRwhsZKYvdrbL3B2g2vpJnKVrD/RQiOO7bsoesuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--glider.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ii3YAWxE;
	arc=none smtp.remote-ip=209.85.128.69
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F0C606A33F
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00F0C606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--glider.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ii3YAWxE
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4ba01393800so26232325e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:59:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797850764; x=1798455564; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X0oQQC02MOzglA8Vuk+NlFT9apvLFnCHZxZEEPlgLsM=;
        b=ii3YAWxEPrAWUSRCbTUQkkqOrxWNmXgH/qPq1EorQBymYP4OSITOXZNBh956sYJM9o
         7JUbQU5yufQVZt6Tuf0olS/yg7MxMLRlZ1oUrffekflIB7U0li1hm2X0euSP1UjDEM9a
         /1cuk1M+sC49qhRZFvM2XRPSxb+QKZIxXHfFgDVlLPMoBWVSzhmIrwybtsM6sT6STQlH
         E8Prsz0YzTsG3ROSzqELIXFgh0bO8MWGouxtjdcdmGNEiJptnsyD+LCGGVibmLk7SwWx
         qrNGI6r0uyaE7mGkui42LiQivAM3MldVGEfEKs4sunHb4wAf+2V2bx90i1t8FXZAW1qw
         XpWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797850764; x=1798455564;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X0oQQC02MOzglA8Vuk+NlFT9apvLFnCHZxZEEPlgLsM=;
        b=G7sFiKLSHHCN1ll9fuGJ6vIZGYJfNnke84N1qW6edlJskvV7L32nu0g6bprEtJuat1
         S1cyWRAgc9UlW+aC5p3z6sDmRJzf5GkbXovRjrbhlJBSVio+h42JyAye8t3R202A5r8D
         aALmdYfsAmQm01U/3cSpDIyKvIzICnM6q3m0pAD2abtuV5TP3ESRGlNAbZFvBnodbAul
         HnRvEe0GOLWPHg/SdgqSigG7YGBHMfx88iGmZGSNcHEz66RgTk2Vjgu2XrIajM01iSj7
         9MqbReeV4LbBRtLGJeVSJIjXg0ByCs3HxaroOuDHCPvNf7uyXcanbTOzZX0Yh3nJGOnY
         rKKA==
X-Forwarded-Encrypted: i=1; AL+hErEv7f5gWfTFSULfrvsnlyshXj5GTPv8Yj8ifKEST1n3Kks24mLJnbtTX/L/t6JMGNApRtQ9KXVMxoAhLbY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcaraWB3TD/2qZ/qeJf7bFIxeua7EH9P4KYHc9wlkdagIQfU08
	vg8yyL+7PcRjAhK9vyh/GmO1HE1y1WZ8HcW4S1LR+Q68TYftIXOJPGm2n7L1YsblCalQT9uzjkA
	qE6a47w==
X-Received: from wmbgx1.prod.google.com ([2002:a05:600c:8581:b0:4bd:bb04:8236])
 (user=glider job=prod-delivery.src-stubby-dispatcher) by 2002:a05:600c:6303:b0:4bd:b99b:cdc4
 with SMTP id 5b1f17b1804b1-4bdb99bd135mr75249655e9.2.1797850763873; Mon, 21
 Dec 2026 02:59:23 -0800 (PST)
Date: Mon, 21 Dec 2026 10:59:18 +0000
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
Message-ID: <20261221105919.2322182-2-glider@google.com>
Subject: [PATCH 1/2] entry: Do not force-inline exit_to_user_mode_loop()
From: Alexander Potapenko <glider@google.com>
To: Thomas Gleixner <tglx@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Andy Lutomirski <luto@kernel.org>
Cc: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>, Sven Schnelle <svens@linux.ibm.com>, 
	Jinjie Ruan <ruanjinjie@huawei.com>, Mark Rutland <mark.rutland@arm.com>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Marco Elver <elver@google.com>, Dmitry Vyukov <dvyukov@google.com>, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, kasan-dev@googlegroups.com, 
	Alexander Potapenko <glider@google.com>, syzbot+6c23bcc14437c2fecd4f@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

Commit d68019471995 ("entry: Move exit to usermode functions to header
file") left a stray __always_inline on exit_to_user_mode_loop() in
kernel/entry/common.c, even though it is declared extern in
include/linux/irq-entry-common.h and called out of line everywhere else.

Because noinstr irqentry_exit() lives in the same translation unit, the
compiler inlines exit_to_user_mode_loop() (including rseq's
unsafe_put_user() -> kmsan_copy_to_user()) into .noinstr.text.
Inside a noinstr caller, KMSAN does not track stack shadow for
__put_user_size()'s temporary __x, causing boot-blocking
"KMSAN: kernel-infoleak in irqentry_exit" false positives.

Mark exit_to_user_mode_loop() noinline so irqentry_exit() calls it out
of line like every other caller.

Fixes: d68019471995 ("entry: Move exit to usermode functions to header file")
Reported-by: syzbot+6c23bcc14437c2fecd4f@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/6a57ede8.c96faac9.59e0.0009.GAE@google.com/T/
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
Signed-off-by: Alexander Potapenko <glider@google.com>
---
 kernel/entry/common.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/kernel/entry/common.c b/kernel/entry/common.c
index e234b04373fe..c0dae41a5cf4 100644
--- a/kernel/entry/common.c
+++ b/kernel/entry/common.c
@@ -93,9 +93,11 @@ static __always_inline unsigned long __exit_to_user_mode_loop(struct pt_regs *re
  * exit_to_user_mode_loop - do any pending work before leaving to user space
  * @regs:	Pointer to pt_regs on entry stack
  * @ti_work:	TIF work flags as read by the caller
+ *
+ * Must not be inlined into noinstr callers such as irqentry_exit().
  */
-__always_inline unsigned long exit_to_user_mode_loop(struct pt_regs *regs,
-						     unsigned long ti_work)
+noinline unsigned long exit_to_user_mode_loop(struct pt_regs *regs,
+					      unsigned long ti_work)
 {
 	for (;;) {
 		ti_work = __exit_to_user_mode_loop(regs, ti_work);
