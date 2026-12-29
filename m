Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524024;
	b=V1iqpULYdbDTLFhtACl6+Mi/PdOLWFuXXRBzYI16dSEGGkYXtGhqhiSPJATg18Hfe4ym
	 R3gSC+zGqjHIxBMq/mtnWD+YyRHFh4Akms5i0qeoW8AThAFa1A93k9vgV67FH7M1LyAjh
	 h3Sy6HQhmF7s1P2L2g+2bibTCcD2dcsA/RDuDiuCxBBqiMWLwQUu+2Lcu8mX68Cy3uN7e
	 zKZeo+GshGjpbHAorlYFJoBMKAHnrPPfnPpV9yPNEkXV6+G3zq/FnnwNdtnvNnB9M8JXi
	 FwmAdavSEuqibE/hgirNHObfTKW5OYMGULP4B+JrPLXEyLi5Hl6cyHJB6C0y2TyTIEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h5rLhIEq75U03MGLc8NwKJClkt79/yVs2GfdeQB9qNM=;
	b=z7LnbGFN3jWq0GIj+SqBDTt2zzJ0VvWhH1tsOe80rZg/8tQjtGBwHoWb9CFJ++2lrlvK
	 S7gu2CpeFIFApRHzsEfFCaaz8EO53joR3G9zq0wTO86TrVIiwLXLHYVGgjRY/v4tkN7Ur
	 V8jaMqqzpZBFDtsaEcyjuSqh5OcGbXyT30JfdO1nxYURmL+mrUMwWcztGDXv2LxTK87ck
	 3O8Oq9Gcbpq3kQDNDN/iF27VyB73Ino0WL1prJFe7gIDWp2HfD2hjzSVZcrcCR6Sj6rzs
	 93SUX3AHwfa1htq1pf4mb3qEdX9GllYwi7iSDk7eu44qxPEmq8tRtnOyG9vKOSp8vFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mbm8pjti;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80613606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:00:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80613606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mbm8pjti
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-7576cea030fso516196eaf.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:00:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798524023; x=1799128823; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h5rLhIEq75U03MGLc8NwKJClkt79/yVs2GfdeQB9qNM=;
        b=Mbm8pjtiicXIfuxRA+eSpARHakvmESkhlm4AgKrwlrWqFWHfmf6q2Ie4C+Te+MpL2o
         haYylF58kXqW0Mqx+l+AeDzO7BbWgBn2zURGjNL1DAmY8V1XmixQvzJD3uS0XnOMBVm6
         odw9/N0h/ov0bWqS9UAtf56bMI1Dc1cpK6mlBC6Wrd/UOlm1yAw7Vv2NDwmHLaV3FpRP
         VDBYUfx1coB2O+7UjzR3X5KGNp+xNL4isqfkohyKw3xxzOp4utsa4gWIix05IUCmSyLo
         20wdx8vJnPu138QhnwEXR0lUTrMaUWYcCB9Ic81zbJoW3nTT9g+/kcdDskMYKWvtSAfT
         85aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798524023; x=1799128823;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h5rLhIEq75U03MGLc8NwKJClkt79/yVs2GfdeQB9qNM=;
        b=lIjacucmM+Qtn8+ZaL73dQgv+HR5QvjOe1Ksp20TeeLC94qCPUpnTK/b4NXBMgHhvn
         XarVDiLjjUsI7FHaK6UIqjAW9rWmHI8erUrNwj49pK0k5Qmwv8ISgsMts3IFRIy1kBEO
         XynHSMl56f69UCGRk9lS9k7Hpdxziwc40L9n3QVJaqVvuwuZIvW0P4C66oS4gSjnCCGK
         Z7Lw5Au8oanXFoc1+RUJPG0WdCcJahqCXt1MMu9nBsdOWVJsawn0ef7+j8XdwrVn/iVg
         aqE2wZMaebrsAR4iyQdu9whSlGnPs1AdJRBmwNa1VRjfi8jVY5m7CUIrqQvd/2ZnBZut
         0rRw==
X-Forwarded-Encrypted: i=1; AL+hErFolApRl3bNJbhG0Czeox5/G3UL+0bjFsPT8vgLoaPpZ/FFoKDiD5xjB8/lICqpTFJvsJqcHi6gCc+naB8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrq2vQ1CZOTw9Gk8KHr+FcnxDOvd9+C8r2Vv9/LaCBpAK62B4o
	DwGd7I+iQvlLmQ6OC2GlbBBaz5kWIuEBRyCPTboIG/C7NidABjNyzZSM
X-Gm-Gg: AZFdTZfE1zPCATuKGsPQVhK5yRkbRoQ+fa06F/skelvUn6WmMTXx+K5cew5qwBZSqHX
	FX6S22KhGNU0/2Spb19gbrJEtp7rikkP8jFQm3rHeLklXnd7kJasnVapn1UM2qeAOnNVtqf/qep
	KlCd0VeUqlS5MM00kykT5jNO5s5gTFQwR4OAwBrnqkEuevRc6Nc4GDDZvFVL50eR0LBkFMnUiU1
	ig98Sphz60/POi0vHTUrQgdOSILlAYvgVJ+4KrZOgn+nVFF6Z3UQrhmQqWZpILfWaqTwHBkSQdV
	+AY1RboVvRsCAVS/MqAHj2h7RJ4n/X+IU0t7DpZNRzAk1ArI3yKi8615WlDTG8aIzgwqjwzBfaV
	xHp6n/8IWu9qMckfqCvlsILXj7X8ltVOIYdScXSiyumchLxxBB6o7nCkx1PsBcNBI38lFpD2/3b
	YFQRh/XyoKX21Gn1jK7Pqn601JluxAYy6L+3WD3Uc4cUeVs4kCaE97fUys0Shf/zBOK1n4Vv/UA
	pNernaJND8Ttnb0K3A42Jh2hTmvAzpo8l34+0b+4WRbM/H7nPM39AGj/yor5/Xpa6Y8qbA64bgL
	W/4OSeoRmzJarqVnjwW0grDVea8nvAN7PTVZAEWe3hXT+Nxj6UctG1GDbTNyrBRRTjLvKAcB23C
	Hcn9Jc7FlktLzrJn8/m9Iolk5WHee58wWEFYX1EYgbuiux815OTIzO00rccfwA8g/TlLd7olk60
	Bsx5Ibsz8AzKjlc+nNSbEcd6jdGNOkzXlvoA==
X-Received: by 2002:a05:6820:60a:b0:71a:f390:ae61 with SMTP id 006d021491bc7-73ac807b35bmr14619094eaf.86.1798524023373;
        Mon, 28 Dec 2026 22:00:23 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e60e175bbsm22719018eaf.2.2026.12.28.22.00.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:00:22 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Lee Jones <lee@kernel.org>,
	=?UTF-8?q?Jonathan=20Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>
Cc: Linus Walleij <linusw@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	linux-arm-kernel@lists.infradead.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 2/4] mfd: db8500-prcmu: Free the interrupt when the probe fails
Date: Tue, 29 Dec 2026 05:56:22 +0000
Message-ID: <20261229060013.3907266-8-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229060013.3907266-6-oss.patchbox@gmail.com>
References: <20261229060013.3907266-6-oss.patchbox@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The PRCMU registers are mapped with devm_ioremap(), but the interrupt is
requested without devm. When adding a child device fails, for example
because the DT has no AB850x node, the registers are unmapped and the
handler that reads them stays installed.

Request the interrupt with devm_request_threaded_irq(), so that it is
freed before the registers are unmapped. It prints an error itself, so
drop the message.

Fixes: 05ec260edeca ("mfd: db8500-prcmu: update resource passing")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
Compile-tested only (W=1, no new warnings). The driver only runs on a
db8500 SoC, which QEMU does not have.

 drivers/mfd/db8500-prcmu.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/mfd/db8500-prcmu.c b/drivers/mfd/db8500-prcmu.c
index 6672c55f2ebc..793da390ace0 100644
--- a/drivers/mfd/db8500-prcmu.c
+++ b/drivers/mfd/db8500-prcmu.c
@@ -3032,12 +3032,11 @@ static int db8500_prcmu_probe(struct platform_device *pdev)
 	if (irq <= 0)
 		return irq;
 
-	err = request_threaded_irq(irq, prcmu_irq_handler,
-	        prcmu_irq_thread_fn, IRQF_NO_SUSPEND, "prcmu", NULL);
-	if (err < 0) {
-		pr_err("prcmu: Failed to allocate IRQ_DB8500_PRCMU1.\n");
+	err = devm_request_threaded_irq(&pdev->dev, irq, prcmu_irq_handler,
+					prcmu_irq_thread_fn, IRQF_NO_SUSPEND,
+					"prcmu", NULL);
+	if (err < 0)
 		return err;
-	}
 
 	db8500_irq_init(np);
 
-- 
2.56.1

