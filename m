Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137284;
	b=J/oegtRkqxEuiSmVhf2U+mhjGH2r7RKneM9NdlWXYxd3eQ5O9cZI1TPZEPk6i1kB42Yj
	 KdxWbMTPy2lDczyfYp5d0rVdFz8VEAj8yAiFp1DZ4b770RCySgbiITLhBf6IHUGeL7sw1
	 spFjDYjbNBRCaUaZR6JTr0bgFBvgZ0Na9KxalQW+BGjGuEaW0fGIcOl3uF+JjC6TC4zeG
	 QQiRJ3Hjoc5UmJdWhmz2+DdUXXTA46bBKHhimW3F2kE3n26QVCTOkOOWKYn2ZLi4Lv9ae
	 bG2lugigZegYuQumnXxdz0f+wl82QOaztobk9mMHoMDXCsnu7oT31pnATbNJeJkJdzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=mPalRPVR3IJ4YJNNNq5eVaA5wlUUXCOH9z75IR7m3Ww=;
	b=pb+UovLfKsfxUatXiEmQuQaQbP/msZ2QSYH7J6WIfyiqMzbyfAbchua+FOlJN4OfB3jn
	 x99nwNnNBSfN0dshN3q5WJB9WqJzzPQp5MKBBrdErFJFjoippA2GJNAlTZfka1XGFlrpZ
	 /LaRh4XoXWu8gMOGnWs5GEQpUxADltxYvygbr67fNcuzd9IlsYxdoJZt9z3RBSmGpnyVW
	 Ge2Hp34A0YRh5tql9HbaQP93kPnuf3k9nKprV+fY7IB8HZpiyYPY3gEQSncbiPRoMiAZY
	 QgoUptYjVKHYTMW5q20tAT2r/ZvZr5saBikFa8C7GXyAW6uZTDqmX7m+e0jENJIiYXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LgmbjMm5;
	arc=none smtp.remote-ip=209.85.208.72
Received: from mail-ed1-f72.google.com (mail-ed1-f72.google.com [209.85.208.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6126606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:01:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6126606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LgmbjMm5
Received: by mail-ed1-f72.google.com with SMTP id 4fb4d7f45d1cf-6ba62acd927so10664744a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:01:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137282; x=1796742082; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mPalRPVR3IJ4YJNNNq5eVaA5wlUUXCOH9z75IR7m3Ww=;
        b=LgmbjMm5c0HcaM+B+c4p5nOhhFL2/MD4jO9GptJ6cysJe23tS5KdmphaSqsAL2JAVq
         LNh3SAnQ7gu/lEc3XYYKDdJ+FwwTZqbpdANCtCeZ6yHaa0byvdA8bivXUtIAjyp6OtaR
         60eOZaQ4AqvcdoikLi8ySuuPv7s8iaEOyW1UlQX22IFZbub7J8umVTqQCOHB21r9wCbd
         n2yNzVRP3CTc/Ll6xh0/3jsMMd47RzDtpfwh3nrKX+Wy/J/b5NyNkUsYdOOpVkg30mxi
         Htu493fnIbzd1kC0lDo/7v8NbWjD2UOikZNzEcA26eqUttkYvxuli3xvLU+jGP4Zw2d6
         e8PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137282; x=1796742082;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mPalRPVR3IJ4YJNNNq5eVaA5wlUUXCOH9z75IR7m3Ww=;
        b=rWI0C+Pr1tt231fNrE4tkzT7rrrHhe7U4N1WYjGCTP/lSz+RymVgPXjldP9BunWjKj
         TpZ8ZVWwmj7VC3znLni3n6OFC9Vf63UBleAbQTHSdZOj9TjqGqNrpZxMRUyN/VWr0xQu
         CW6tEPNtX6YAzdHuBDdo2Brfvi8Ha1nreQ/WR0Is+Ir9x/XwH1dotHZK8xEhCaUOxaWU
         /RihdWq0jU0lyR7QV8FH3cwASGaamCvvMZdwZjKOpLB9aabL/PW48tk+2mhmbUXl/wGh
         dynuECWYsLoTfA38C5EAfS6FvtdUvI3uQNh0XziMqNmVvOdAi3TxZRK5BmWTGheBBnUR
         YHWg==
X-Forwarded-Encrypted: i=1; AL+hErFLkEMR8+C7FBAwCdFjXWmBDIKYTuJqdaouwRnIHPSe2W0gb6ZLIg43DQmDwfDeVx/t6lSMzbVLUXTzYMM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9q9+uQhZtc5JEztFXGIlGyTEtg0WXi+ha651M3eky7DXpFqVOE
	emlDs8XnS+Dj1i6qob8kiPZtqytwMJPUavkZaSH6kJzz/7+iybGzurbEEOZwJB7PQLSqQj5AyCx
	/HA==
X-Received: from edsb2.prod.google.com ([2002:aa7:c6c2:0:b0:6ba:4c93:a304])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6402:1e92:b0:6b7:d55:87e4
 with SMTP id 4fb4d7f45d1cf-6ba37e831demr26886085a12.25.1796137272198; Tue, 01
 Dec 2026 07:01:12 -0800 (PST)
Date: Tue, 01 Dec 2026 16:00:52 +0100
In-Reply-To: <20261201-mte-page-optim-v1-0-322b9e4096c7@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201-mte-page-optim-v1-0-322b9e4096c7@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261201-mte-page-optim-v1-1-322b9e4096c7@google.com>
Subject: [PATCH 1/5] arm64: Factor out macros in MTE assembly routines
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Factor out extraction of DCZID_EL0.BS and jumping to a DZP=3D1 fallback
into a helper macro, dczid_bs.

Introduce blk_ops (and its blk_op abstraction) to centralize the single
instruction loop pattern used to implement each of the sub-routines.
This will allow future changes to be limited that macro.

No functional change intended.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/lib/mte.S | 56 ++++++++++++++++++++++++++++++++++--------------=
----
 1 file changed, 37 insertions(+), 19 deletions(-)

diff --git a/arch/arm64/lib/mte.S b/arch/arm64/lib/mte.S
index 012577641b6b..1b1b76472f62 100644
--- a/arch/arm64/lib/mte.S
+++ b/arch/arm64/lib/mte.S
@@ -23,18 +23,45 @@
 	lsl	\reg, \tmp, \reg
 	.endm
=20
+/*
+ * dczid_bs - set \bs to DCZID_EL0.BS and branch to \dzp_label when DZP=3D=
1.
+ */
+	.macro	dczid_bs, bs, tmp, dczid, dzp_label
+	mrs	\dczid, dczid_el0
+	and	\bs, \dczid, #DCZID_EL0_BS_MASK
+	mov	\tmp, #4
+	lsl	\bs, \tmp, \bs
+	tbnz	\dczid, #DCZID_EL0_DZP_SHIFT, \dzp_label
+	.endm
+
+/*
+ * blk_ops - execute \insn \arg every \bs over the page at \addr.
+ */
+	.macro	blk_op, insn, arg, addr, step:vararg
+	.ifc	\insn, dc
+	dc	\arg, \addr
+	.else
+	\insn	\arg, [\addr]
+	.endif
+	add	\addr, \addr, \step
+	.endm
+
+	.macro	blk_ops, insn, arg, addr, bs
+.Lblk_loop_\@:
+	blk_op	\insn, \arg, \addr, \bs
+	tst	\addr, #(PAGE_SIZE - 1)
+	b.ne	.Lblk_loop_\@
+	ret
+	.endm
+
 /*
  * Tag a page.
  *	x0 - page address
  *	x1 - tags (pre-populated for every granule in a GMID_EL1.BS block)
  */
 SYM_FUNC_START(__mte_tag_page)
-	multitag_transfer_size x2, x3
-1:	stgm	x1, [x0]
-	add	x0, x0, x2
-	tst	x0, #(PAGE_SIZE - 1)
-	b.ne	1b
-	ret
+	multitag_transfer_size x5, x6
+	blk_ops	stgm, x1, x0, x5
 SYM_FUNC_END(__mte_tag_page)
=20
 /*
@@ -42,22 +69,13 @@ SYM_FUNC_END(__mte_tag_page)
  *	x0 - page address (pre-tagged)
  */
 SYM_FUNC_START(__mte_tag_clear_page)
-	mrs	x1, dczid_el0
-	tbnz	x1, #4, 2f	// Branch if DC GZVA is prohibited
-	and	w1, w1, #0xf
-	mov	x2, #4
-	lsl	x1, x2, x1
-
-1:	dc	gzva, x0
-	add	x0, x0, x1
+	dczid_bs x5, x6, x7, 1f
+	blk_ops	dc, gzva, x0, x5
+1:
+	stz2g	x0, [x0], #(MTE_GRANULE_SIZE * 2)
 	tst	x0, #(PAGE_SIZE - 1)
 	b.ne	1b
 	ret
-
-2:	stz2g	x0, [x0], #(MTE_GRANULE_SIZE * 2)
-	tst	x0, #(PAGE_SIZE - 1)
-	b.ne	2b
-	ret
 SYM_FUNC_END(__mte_tag_clear_page)
=20
 /*

--=20
2.56.1.839.g22a8290db9-goog

