Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374360;
	b=uESMjc/FKWRdokDcfcKMKv8cgTSuPp35R20BYp14mBzXFw9V9ZD8GmHSkMHpxAeDIkFe
	 oGF5xFxSaX2QR96xazGTL7CD1OfVkYCMWygfaFeJFUI0IXJQHnfQhv93huqktItNl+CQy
	 P/oL3iOfIYUbIOiYaVtRHhH2vjIjuv8jcp67KzRgoteuoauRa1xxs25q+qPS10c6KrOPj
	 MNAJPF8BeKFAhp68KzeOI1mLuri6e71YS6GSZgIlciatxLCtRHF/aDpOJvj90KfHanpQo
	 xs2kfeupfDnO8ISrFKvk3qdPy3wWHsRxLHj18Mqhby4+UiFls6XQtl91CqGx94ZF2/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zl9IrKsVWIrLSW3o1YcoFkj0sPLVnqWILSGiAleoZ/0=;
	b=D4PUKYunx0q8xTr80mYQe7WjG6u8h/w/3ZOqFVZD3YTSmWcyy9rZ2C5upgyWsiTvpTta
	 JId7DnjFOlOuq7ZKTvPDyaY7ZLETX3WAWmGg8a9AKnnyf6CjiYYrKRMD+aqYrsI/hqXs4
	 jszgZsusZAQ9HVy2PzIEkKfbXVRnuNOqDdcZJtlQYm35pl4WIemyA6ONz5E26DXnx3/nz
	 jvttdXWxZyGpfWIGq2wowrooRNdeDfca8WNZ/Dg2LjqqOSnodNPSTdoejxEsAuC9EJfB4
	 2NqzCvdgPkTHw5Yhi5Vpr2ZdtlZD2F3C1R+LLnkV0o7OP9nAUIlOM8oQDvFYInm0yKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oGrZDA1o;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CBC860A2606
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:39:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CBC860A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oGrZDA1o
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so10546905e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:39:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374358; x=1797979158; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zl9IrKsVWIrLSW3o1YcoFkj0sPLVnqWILSGiAleoZ/0=;
        b=oGrZDA1ozt73fKlDocFrtbQJhBZUbSTntyBoVJ/mcDqsTKuEvxFyPSTTS/w3zbfdVf
         XeQj6pjsCKZTZyUPlCeSYIC31KvyVzt6RFu3lSMOl/u4BwXCLkZmNVhOTwQxApKwwIIi
         lxF3d13mlBnpl2/H/2xvjgJrxNLQeqLALeWcdkoGhjj2aimRCvM1RDtxfgOKdonB2NK2
         29Swlsk/gMf83rx6Ml087qAh+t4Z5aNvUcs7F0XqNcNkRRpbpgJRP+7QCA2PeSBh9MeS
         ULg5R6izW8WSnETpVD2Mhep5I0PCwGPu3yUC/PpoSmJQRJkagm8ZdsCKhuXZMV841lyn
         8PbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374358; x=1797979158;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zl9IrKsVWIrLSW3o1YcoFkj0sPLVnqWILSGiAleoZ/0=;
        b=D4+/EXodyicH3nfMoKmmax85UqNUqyktmiuZ/B+xJC+/y57FihZgI9X7IneT0eSKVo
         07Hts/LBZbHTgtH1eDYw4FN5F4bQYajuVSN3l3iBf46G1OjeSg3IZK9TT0++8WBEWbpF
         haBeZmK5A63dm5a7UvWIIkfkPzizQ0e2V8MSk/NW7paAxxJoH51UzJ1OivJ0GbefuBLs
         Q/wFSlMsfJC+Jvcok+FW9odGRS7PcNB+toEIwaEJCicrWiro7HQNXRwlytTuMsoXh9Ww
         4Yxp3sC2Q/aEvy2UjboceO7kbETTHoaixOPiZHqry6cG9LT3N2cwILH8gAiXVxvCC7Ze
         r8Dg==
X-Forwarded-Encrypted: i=1; AL+hErEosf2l+JIC1ycAj5BdNrKjps4SEtrbB/QtarQVE12HbAhXE2SrCxO0h/HORv+PzOfqGkp2f5g0F+FyCmM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcxE/cdaM04gNHAcPYXh9seFY2WXA+DmAbEBnxLksFNPb4JFVq
	882f9aYoNqtQZDetAprW93W20jTQPOySQPAlj3QuNCfK3x1BcZAxjWKa
X-Gm-Gg: AZFdTZdtQEfe9tnE8Cca3VW/q4ioU09mcLj5bmCSxCV8iOw1M41qB5YA5ICf4FcLXR/
	Nj+5LMf0ZF9VDra78h4wvMx/G2BYBXezwVGGIKFkZ4q7lPxBzumnYBsDr9B2icR9w6q3Qa+Buly
	RcfUgqefZSHF0ZoR7zMtLnC1MB5rJOeF0fkDsL4X/y7aeL6hKkful82VDi/8StwW/ApslKLt6pn
	bYfjHidPhEN2kYaB+yqAixNBi8s/IkX35/x9T5yE6bkv7jm2C0r7KFDuWnmZP+/TyPORrkERB5J
	32f2EPAlXlulWM7tnnrw+ac4BEze89wVudLVjw4DN3BG/JOYLPwekOJ+vbOcjPGe9PMwTIh1vR4
	FDNoe+SSHOAg9j9u3Sm3lIzIxdpajEAOnu62mnG59pthfz5M2aQFQJ7fXxsCxi8OcpASh2Z76fM
	H6VijrJHklPJ74P6IsgNlS+7Srxz8wJLKPot4pk+EWHDnfpOp3IiMNXFudKCmx+kC8MAq6r5qTW
	qi/U838yElEwZoi79PCFNPp9CzOFURoWWOOChGgiXp6KonQzT0i2eiMYJGq9IORtM1bafH3IY+a
	ZqmmrmR85ik3CnQDuwovyjYOTl42IJQd5ZoRVOiDOa4vBuOF
X-Received: by 2002:a05:600c:3e8d:b0:4a4:3a2d:15da with SMTP id 5b1f17b1804b1-4bd9349ad72mr7762775e9.15.1797374358378;
        Tue, 15 Dec 2026 14:39:18 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm70506405e9.9.2026.12.15.14.39.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:17 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH wireless-next v2 06/10] bcma: scan: Skip cores with slave port at address 0
Date: Tue, 15 Dec 2026 23:39:03 +0100
Message-ID: <20261215223908.177979-7-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215223908.177979-1-wafgo01@gmail.com>
References: <20261215223908.177979-1-wafgo01@gmail.com>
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

On the BCM47622 WLAN bus core 0x090 (UBUS bridge) has slave port 0 at
address 0 with size 0x84000000. This is the path into the SoC address
space, not a register block, and no bridge descriptor follows. bcma
stopped the whole scan with -EILSEQ there. Skip such a core instead.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/scan.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/bcma/scan.c b/drivers/bcma/scan.c
index 8b00b0d142cf..1a771c2cc966 100644
--- a/drivers/bcma/scan.c
+++ b/drivers/bcma/scan.c
@@ -390,7 +390,15 @@ static int bcma_get_next_core(struct bcma_bus *bus, u32 __iomem **eromptr,
 	 * the main register space for the core
 	 */
 	tmp = bcma_erom_get_addr_desc(bus, eromptr, SCAN_ADDR_TYPE_SLAVE, 0);
-	if (tmp == 0 || IS_ERR_VALUE_U32(tmp)) {
+	if (tmp == 0) {
+		/*
+		 * A slave port at address 0 is not a register block (e.g. the
+		 * BCM47622 UBUS bridge), skip it.
+		 */
+		bcma_erom_skip_component(bus, eromptr);
+		return -ENXIO;
+	}
+	if (IS_ERR_VALUE_U32(tmp)) {
 		/* Try again to see if it is a bridge */
 		tmp = bcma_erom_get_addr_desc(bus, eromptr,
 					      SCAN_ADDR_TYPE_BRIDGE, 0);
-- 
2.56.1

