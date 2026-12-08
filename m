Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741869;
	b=RwgbrE0jWQRcLUT4SHTaiqhj9+/ysPuiuOCKCqkj9JGbklV6pM5nlkTMui9wLSjwsaKZ
	 /Et8qSa0b2o+eSu0i6TUuA0qEfjeXALkTKBL4MwXWFR3FgXRFL8V+SMeYqOc/6l7kYT13
	 YiOp1Xk3+H+iVddU/eP6xg7X85Rd4kL63vq2aS6a0xLu7loag647RnyuAQ5pdwIMQiH5f
	 Y7adgvWoS97cKJ03fVK/PvydXO7JfHeB5XciLQSFIK8tMYb2JfA7Qf2XUzINFNB6SJcoE
	 ZejoYAzzjQBDHkvyCwIow4eNDu2pfGDcYJl656VVQA4LyMJrsvfFK/jy1CIrnB7GVkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=qaNtHiXB7bWGNjaxXToqmnnfjCbnF9cwrTzth/n6NzM=;
	b=X11Btq8Tl9/3zUP/kk1hk6mUXZeRczYZRKomLBw36UhWSZnBOYy5qOm2xP53vL6majzf
	 A6qqF/mVdnLhkiiO1lx8APXNxwL9AEQzOk28fU02DIe1GfGrVHh3QRJKfUE1aLliGrclM
	 oY4zbwaPPdL8y6CSWkK8N+bj36AsPmcSk1Ja+UZniu89UMHppcynfBG2y4Bwbrs87pTsv
	 BD3r5R9Z1uuYYgBEWeZMvl2xpBgyLPv17cyOa4zsvU+cMOAV8mwfY4sSwREk0M1FF8YWd
	 eRqCNI8etD5AlD+C5V7OZF4mPlsuBnGeARygiVCWjm3YE9BoICDpFlOSJ848SGG1u+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BFF+JHFx;
	arc=none smtp.remote-ip=209.85.218.71
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com [209.85.218.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D1CB606A689
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 14:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D1CB606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BFF+JHFx
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c4d288b67ccso353221666b.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 06:57:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796741868; x=1797346668; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qaNtHiXB7bWGNjaxXToqmnnfjCbnF9cwrTzth/n6NzM=;
        b=BFF+JHFxaJdT2lyOUOuTtL46OBrJvDuCNuJFzpOMiK04al9YznRW43QdqiSrJ9qSX4
         eTdvzjPUjl/ZKkZHirB2lQ2kUt2LzcRUOtCRHT81E93ozwajyvS/ZEcvohNbPXKUw/m0
         1DCp3CJLQriuZxXt/KLJm42ymrFfT0AfAWKwAlQIatVWBLAlnBIlfr0Dm17+WTzEA4SF
         CeU7w5UQjYkK1YN65IVBQBCO8Qid7zuEdM/U2V0KFDc8CzGy7EMWrtvgTk+Zb7Q/bgUJ
         XYzPU2nm9h+FfOqysYuQFaulInDp7Cny7MMT1vZDeuLAZDArBS+8sEe9iqtf6cjUaYRG
         orMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796741868; x=1797346668;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qaNtHiXB7bWGNjaxXToqmnnfjCbnF9cwrTzth/n6NzM=;
        b=ZcjCOTpXgEtv2M8kf59LRsaKLw+qxPGJed0UGW7k+cwrMvEV5zJbPQDDZtG7gJ3wP9
         KwWzB/uU/c1kQZ3hjGzgOde6lOk+R6Bzq9hXY8l6qSFUgvh8slH5Rx065KXkA/9GHgym
         /g5Mchfw0ESwLm80BCIC9wjfDdarR+UZB7c7dQLd6bt1cs6jyEhawd/namT7bIoWQ/KK
         Yg/1k+/rx9jW+3ZxJ5BkuqarU4p5tf50bY9uCYz+ischQXoVU3OOgUjMwQpwQCni5Vt4
         accGaPUmtqQ9+Azhglw8b6PnZC56BGO2xWP7u/HNvRkYEAUPfQkG8X+mzzaZcUKfk5W/
         37EQ==
X-Forwarded-Encrypted: i=1; AL+hErEpbZay5J+g0zwB/nWD4jc/Qn0VJZ3+k1dmEFOp5TZ9i8CyPSPs6j5ymHOUQsPF5MBwiOlkcdTubl91iSA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH17bneXJfkq0va/jKL0Nd4aCTTBd8fkeWLEFkrtTRI98X1km3f
	AU/KkTrlPHMTy2StWEOiuiunc7JW9hrXCD0nI6zuzGvp1g6f+WNxNovK6dKj5zty5b76RRC4O6q
	yCg==
X-Received: from edbcc13.prod.google.com ([2002:a05:6402:156d:b0:6b8:5ab4:203b])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6402:42c6:b0:6bc:ab23:98e4
 with SMTP id 4fb4d7f45d1cf-6bd43816548mr3704772a12.6.1796741867442; Tue, 08
 Dec 2026 06:57:47 -0800 (PST)
Date: Tue, 08 Dec 2026 15:56:49 +0100
In-Reply-To: <20261208-mte-better-tco-v1-0-58c53f87610a@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208-mte-better-tco-v1-0-58c53f87610a@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261208-mte-better-tco-v1-3-58c53f87610a@google.com>
Subject: [PATCH 3/8] arm64: Skip redundant TCO clear post-kernel entry
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>
Cc: Vincenzo Frascino <vincenzo.frascino@arm.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

For performance reasons, kernel entry might skip clearing TCO. Still,
tasks expecting synchronous uaccess tag faults to be reported (and
therefore raised) require it to be clear; this is why thread switching
and MTE enabling functions were calling into mte_disable_tco_entry().
However, when the kernel itself uses MTE (for KASAN), it must already
have cleared TCO on kernel entry.

Use that invariant to skip redundantly clearing TCO and/or checking the
task's SCTLR. As kasan_hw_tags_enabled() uses a static branch, TCO
maintenance is completely optimized out the moment HW KASAN is enabled.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/kernel/mte.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kernel/mte.c b/arch/arm64/kernel/mte.c
index a089676e6280..aff4948f5907 100644
--- a/arch/arm64/kernel/mte.c
+++ b/arch/arm64/kernel/mte.c
@@ -5,6 +5,7 @@
=20
 #include <linux/bitops.h>
 #include <linux/cpu.h>
+#include <linux/kasan-enabled.h>
 #include <linux/kernel.h>
 #include <linux/mm.h>
 #include <linux/prctl.h>
@@ -295,7 +296,8 @@ void mte_thread_switch(struct task_struct *next)
 	mte_update_gcr_excl(next);
=20
 	/* TCO may not have been disabled on exception entry for the current task=
. */
-	mte_disable_tco_entry(next);
+	if (!kasan_hw_tags_enabled())
+		mte_disable_tco_entry(next);
=20
 	if (!system_uses_mte_async_or_asymm_mode())
 		return;
@@ -414,7 +416,8 @@ long set_mte_ctrl(struct task_struct *task, unsigned lo=
ng arg)
 		mte_update_sctlr_user(task);
 		mte_update_gcr_excl(task);
 		update_sctlr_el1(task->thread.sctlr_user);
-		mte_disable_tco_entry(task);
+		if (!kasan_hw_tags_enabled())
+			mte_disable_tco_entry(task);
 		preempt_enable();
 	}
=20

--=20
2.56.1.987.g2ec0ab4260-goog

