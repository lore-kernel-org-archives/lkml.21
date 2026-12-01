Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137297;
	b=TIcNrZRaVVUOp/35Iki5eRhJ7jxNlOSzSzmRm7/4psSVgxJhGsBhsTx5YEyHwZaExW8q
	 U3O80DwqmGwI2zbUYiPZQSaYGejave2V6x/Ou1aBKlv1DSH8p1CMb+I9uz5VMbqG/wi1O
	 a26wF2CX3edbAdxp0+74GHvulQwxfho4HUSdryi5zWGx8K1iiFUF6A8kjfDuJuIAggPPN
	 gUmFixbIycQnuC3xzp7k+oSZu+m9NUFA9xHEnIqmwNh7HijsbpcBRuj732pjzULiB7lGm
	 F5TaORIb/KpPqQ7C0T1T/JgO4LaDp6GnkaGvyE9O+JqNC94mXPL79JO8hZbKDlswG5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=CPQWFtYcYOaQyYodnuXxqJlGrnFmb5KL76G7OEJm+Cg=;
	b=fTetLCNxdxC3oh0OhO50oLmbpdCBmxhrLKyTBr66hb17i1frJnJYp6G6f3kO/rD6KPC/
	 26QyCpgWnYPuswDOS+IHsGxkhsTFow6iuQgjMnSlfchP/lfMhlgLuJvCWBZMAoFy28WDY
	 X7MIvv01syPgVOLS0nHKCoJrke2SNQBpxu/UkZTZcOWe6cpJnMni9icaTyPk+ytscZUw1
	 ev/0QUTCt5eb4e8KnDZP6io0nK/4IiaZlg7XmgEBbaNPofcgIDfdF7ahfJ6OSMnpvV052
	 VQkzL4WIoQHP4GgYegQDlQlU2/DixHXbnl9SVUmuenWrzh/ke2OixIpzN5hJy5fmEfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lo578HhH;
	arc=none smtp.remote-ip=209.85.208.70
Received: from mail-ed1-f70.google.com (mail-ed1-f70.google.com [209.85.208.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD8CB606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:01:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD8CB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lo578HhH
Received: by mail-ed1-f70.google.com with SMTP id 4fb4d7f45d1cf-6b897016acbso4713515a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:01:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137295; x=1796742095; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CPQWFtYcYOaQyYodnuXxqJlGrnFmb5KL76G7OEJm+Cg=;
        b=lo578HhHvefomW2oA3yWo3eDUlwUg/mVD4TmFokyZCeZHe2qhOQFAjhuH/w/me2wmf
         tRb0PbkYPTx14gbf5lg8/tw5TQg06M2KW9q8rC1ma8MXiika9O8l6CwgjXMLCnFYBGw8
         oIqapOcV2fdH9zSJz98qctkeAVKVDawZkWQ0bT7qXHjJOpG2EAnNImWWjrYEHDfD2jem
         3RsjjUSlAppcoI3lsjJvffkEGKdraboEKfxIKm3edv25ZrkjLk3Ib/G9I8xjcNFhp+/v
         CywaCz8K7bc3Ghoynemf2uxD3NOm3ZAsmvxJHOKfP5lU2h8DufaWwKXTsQXLmLrgC6Cz
         q2Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137295; x=1796742095;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CPQWFtYcYOaQyYodnuXxqJlGrnFmb5KL76G7OEJm+Cg=;
        b=Eb4wVW/vWnLr3/WGCirSGggz2Kw12wSBuTaDL6EsTddl+YQYNRBhDtTKgGkHkLPViM
         j7escRqMlE+8bFSPTHllKv7H6GXt/+MGvmNOTmQBt80pEuYmJz/jI6thjfzHX4yoOTE5
         nsuCovF/GiA1TgC7dXuX/kN6oGrrqM2QOrgvHue9tFF+XNKs4q3CLNq4CjGqEgE5EYoe
         OcPaCSrI+5fN5Kl/NiEOFiaDWDFZi6Tm/LyXxOiyg7ejwaiJgCCEe2GytlqcyAGHjVAA
         VzpBhPAi7UC/IVFa25scJ1eNQdRrrbZHnyXX1oPOVso1QUwgI7lQgwUulqJUZkRz2U8S
         gR4Q==
X-Forwarded-Encrypted: i=1; AL+hErG9mGHAiy4RD/hXXSX9laPJ09p7iFUVEccn4uh0p3WWEypIhdVIpFR+FgxgD2e5wjfdqAuJmzYaqohwoUU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9iq8x9xV3BvDILiDXPaca844JIpaX1OHKRTrIaHeezO4zgk9Ba
	yHFOOnJbuiD53LH2Q+HE3nXsfn4DCegI2dBZhxT4daohX4O7qVSiH0+SrfBGz03IhuyqonuXXKr
	Fvw==
X-Received: from edc24.prod.google.com ([2002:a05:6402:4618:b0:6ba:7bd5:1cba])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6402:13d6:b0:6ba:857e:ae65
 with SMTP id 4fb4d7f45d1cf-6ba857eb48dmr23473756a12.24.1796137278913; Tue, 01
 Dec 2026 07:01:18 -0800 (PST)
Date: Tue, 01 Dec 2026 16:00:53 +0100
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
Message-ID: <20261201-mte-page-optim-v1-2-322b9e4096c7@google.com>
Subject: [PATCH 2/5] arm64: Use STZGM in __mte_tag_clear_page()
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Prefer STZGM over STZ2G when DC GZVA isn't available (DCZID_EL0.DZP=3D1).

This speeds up mte_clear_page() by ~1.7-2.0x on Cortex-A7xx and C1-Pro
and ~1.85-1.95x on Cortex-X3/X4 with warm caches. With cold caches,
STZGM stalls seem to be slightly worse (~0.90-0.96x) on these.

The big gains are with the C1-Ultra: ~8.15x (!!) with warm caches and
~4-5x (!) when cold, probably because it now enters streaming mode.

Unfortunately, there is a non-negligible regression on Cortex-A5xx of
~0.68-0.75x (warm) and ~0.85-1.03x (cold) but this seems to be worth the
gains on the larger cores.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/include/asm/mte-tagging.h | 4 ++--
 arch/arm64/lib/mte.S                 | 6 ++----
 2 files changed, 4 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/include/asm/mte-tagging.h b/arch/arm64/include/asm/=
mte-tagging.h
index f491682ba418..9c8b39d2dd97 100644
--- a/arch/arm64/include/asm/mte-tagging.h
+++ b/arch/arm64/include/asm/mte-tagging.h
@@ -24,13 +24,13 @@ static __always_inline void mte_tag_pages(void *addr, u=
nsigned long npages,
 	} while (--npages);
 }
=20
-void __mte_tag_clear_page(void *p);
+void __mte_tag_clear_page(void *p, u64 t);
 static __always_inline void mte_tag_clear_pages(void *addr,
 						unsigned long npages, u8 tag)
 {
 	addr =3D mte_tagged(addr, tag);
 	do {
-		__mte_tag_clear_page(addr);
+		__mte_tag_clear_page(addr, tag);
 		addr +=3D PAGE_SIZE;
 	} while (--npages);
 }
diff --git a/arch/arm64/lib/mte.S b/arch/arm64/lib/mte.S
index 1b1b76472f62..0b753db99114 100644
--- a/arch/arm64/lib/mte.S
+++ b/arch/arm64/lib/mte.S
@@ -67,15 +67,13 @@ SYM_FUNC_END(__mte_tag_page)
 /*
  * Tag a page and clear its data.
  *	x0 - page address (pre-tagged)
+ *	x1 - tag
  */
 SYM_FUNC_START(__mte_tag_clear_page)
 	dczid_bs x5, x6, x7, 1f
 	blk_ops	dc, gzva, x0, x5
 1:
-	stz2g	x0, [x0], #(MTE_GRANULE_SIZE * 2)
-	tst	x0, #(PAGE_SIZE - 1)
-	b.ne	1b
-	ret
+	blk_ops	stzgm, x1, x0, x5
 SYM_FUNC_END(__mte_tag_clear_page)
=20
 /*

--=20
2.56.1.839.g22a8290db9-goog

