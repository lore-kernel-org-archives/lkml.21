Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784352;
	b=dDLm7xLA6oYAvD7W14HP6KjWAaj08rIUqtyTlNgBVG7AkXwhpIZLuB+F/O5Y0aMEeu3Y
	 Z+uGbWKumYt4YFBbefkChYYWuW7T39aU0DNEk1u/zTqBRceGbXEjkY2pOmOh5YKOuFbUB
	 Mr8OLkvpf2iPmmibZMGxpokRpNnmwoPA/od4z/7tOnUpf84uJWht1GED9b6/f/cq0aBuv
	 /SVYVsd1rwGQSfc5wf7MH4l7A67WBgEB7Oc75iNJNxsZFvPLEJyaGxY+dOSfvlkhJZAlz
	 2ChcK4BljBeBOPNqsoxVMWAd7Tc3Yq/ODCPaL+OGL9hbePDdhBlIEwMxi17kUXcL5jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=riZXFPrKST/Ip1SegMnh1bBJXtkd4iCF0TBsuoSpEe8=;
	b=xC2kunpYNx/9NUJ3cVkKINCX5yFRjaNUpDenZGMIEJg+WCbUN+Zoup3N2c7UyLMvtRqQ
	 eFuJDR+mEaSrWy8HqskCjc3dSB82maqK1kPAyiNfNA9j7ld4za02VlFy4C0COZl4N8eRg
	 IlEdoUak7KSbpEFMFr9tEIxjHfJdWSoM9LvCD8DyHUvHtfdDZ6KgGbXQKj6ol+ngsvdfT
	 kEsyX/+KwC0PoKbHg0LVM8Ub5NS0cs6VS3ayYpVnrhXeA2lXX+Yyf1jZiQHMKUSHfMB4s
	 8hOdk1IaX+Q58bIUkW1j+ZhN6attM9PEfqzfmv1diZSSpAj69ZV8CSkZIIGQHJjm+Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Qd0IC69/";
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2BDC606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 02:45:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2BDC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qd0IC69/
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f020d0169eso2821825ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 18:45:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796784351; x=1797389151; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=riZXFPrKST/Ip1SegMnh1bBJXtkd4iCF0TBsuoSpEe8=;
        b=Qd0IC69/T8j9lAxu4nAzK45ufaLTzWsUifJ0DZgHgz/S5D+LkEoLgUFDbckAzwMW9n
         LY4w/Z+Z1jT5NkUwkvH0hdA0oGsfgDiGUBp/ftMyEbr05tkG1IdIGLQBr68gBa2X2Yo+
         MHq6bOfLK02x/77TPAL7bvAdAdCEngYJIzs8RmPtIkvTI0HCQ+EPP7drzzWmG6/bNlbx
         02iI1bG/N6ciU0h9V2gIY8Vv+Ao8SMiScLy4VFFNl51Jh8ueuADB+JHMkyMk4GHhsItk
         BXv5hj6j2IEKQwjqiMVMdrP1ZuGoMpeVQvPLmNKf7WJrz61snlPpWqvg00NH3cFshaoj
         1Grg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796784351; x=1797389151;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=riZXFPrKST/Ip1SegMnh1bBJXtkd4iCF0TBsuoSpEe8=;
        b=xIkK4FYb5LbuNsZ0BzIJN0MaSHFyhV2XjCmOSe1mW2nKv3P5VKkvT3p2sUxCwvRA9K
         GdC7rxoxrq+fD+4AidxpkNSOrubAcuksDNLbLXbCNNROguIeD2asWgWJ1M5+B0d9i4Jn
         4N8S6YfSEKVkkaCwCJEP2S3kxOMI5rZX/jZIM0fiwamzC+DyrI0GzOK7eFxzrDkdonqs
         zQbDzjc66kJsWQR+T9iXnWUOKpk8mks7WBHMsq23JGwpWw8W3/GrskWaRMmF3OBWhs50
         U62SInHbwWQFLANcLWzJ2+LvQ8q+GjXapNxCbfTHVQzSl+AGH1p/7GULNzJaUSpG8Pm0
         tPlQ==
X-Forwarded-Encrypted: i=1; AL+hErEho31fs30QU95Fqffr4km2xMKptgqICrZ9vujWDDgh0aBkduDHuqQ+KS15aeKNMw/m3pYap8M/39uxknQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJ/9dCqHY5AqUejwgTJbccJVm/z76aBfGKFCWGT4lfEaGyQIz/
	1awcPmmvm+WnsBhgCTxb/Q1p0e47ybeUFAzN0zoEmBJe6yMViyvlqQARkbcdhjmk
X-Gm-Gg: AZFdTZdMNkz/2hrD441g4edYWjWBX37G1HdAh87Ji2gJTkJeiQYHAbt2yrYhPPozH4+
	vwWRzk3jB2eBUtjVU14AvNraJnvZNiGpcn4FQB1DkU893MHNyXTNmkuN26LrgeobHfE/+VjrKVU
	NbvdaiaHm5oO1py0uyT8/Cw1d4CSyxyk/gAxVWbVXJzzS3wmGy4HuxUFTsI/7OZehFRhHtW1jj4
	qrmHXSWWlyUEHsEBBSuJg8+A/aFAMw4GpaZ3KroOfg9n6keepsckltdBJVopVW3wRUqqk/9xgwu
	iWD7BwTfeap/YsQth7uC4rFDrpQ0XYoqaBPCOjceZ1BW1ggFFHJ4hMRvBeIpYaOzH8J4lL8HXCD
	7G06uw6mwHvx8qHsfcrTUuw+WS7/KrbA6DvIbO+wX8UlBc35DeVsH2BThSuTwgxzTvS9aGH1u1H
	y6a4xNaIt5SEg1mJFy0E58yhM6NEAc++o1HwWExzDIgLVtY8upKtATAguwUB3LbUbPMGUAmYKjG
	+p6Ryl0qMOz+i6ok52Gp6dIiaquWm6kW2CbYF3FpCucFdyVS2rXxTIOtujpZkYafjs1pO0BOsfy
	KA3rzr2El4jiPHkD5itLX7HesSZLNWHjuVGBTBzJ8ZachDDWdU4M7W6EUQ50wQsspTJv3RuifMW
	dLafG
X-Received: by 2002:a17:903:476f:b0:2ef:e946:cdc with SMTP id d9443c01a7336-2f42c56cf0amr14313265ad.56.1796784350946;
        Tue, 08 Dec 2026 18:45:50 -0800 (PST)
Received: from drobotics-thinkpad-t14p-gen-1.. ([183.243.208.134])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5c64sm5508345ad.29.2026.12.08.18.45.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:45:49 -0800 (PST)
From: Baineng Shou <shoubaineng@gmail.com>
To: vkoul@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: Eugeniy.Paltsev@synopsys.com,
	Frank.Li@kernel.org,
	dmaengine@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baineng Shou <shoubaineng@gmail.com>
Subject: [PATCH v2 1/2] dt-bindings: dma: snps,dw-axi-dmac: add snps,axi-max-outstanding-requests
Date: Wed,  9 Dec 2026 10:45:34 +0800
Message-Id: <20261209024535.1817372-2-shoubaineng@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209024535.1817372-1-shoubaineng@gmail.com>
References: <20261209024535.1817372-1-shoubaineng@gmail.com>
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

Add the snps,axi-max-outstanding-requests property (1..16) controlling
the CHx_CFG SRC/DST_OSR_LMT fields for memory-to-memory transfers.

The generic "snps,axi-dma-1.01a" compatible is shared by several SoCs
whose integrations differ (DMAX_MSTIF(i)_OSR_LMT delivery options, the
interconnect and DRAM controller behind the manager ports), so the safe
and optimal limit varies between instances of the same compatible and
cannot be hard-coded per compatible. This mirrors the existing
snps,axi-max-burst-len property, which is the same class of integration
parameter.

Signed-off-by: Baineng Shou <shoubaineng@gmail.com>
---
 .../devicetree/bindings/dma/snps,dw-axi-dmac.yaml     | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml b/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml
index bfd6d67a98e6..2bfe7f3041d3 100644
--- a/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml
+++ b/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml
@@ -134,6 +134,16 @@ properties:
     minimum: 1
     maximum: 256
 
+  snps,axi-max-outstanding-requests:
+    description:
+      Maximum number of outstanding AXI read requests and write requests per
+      channel for memory-to-memory transfers. The same limit applies to both
+      directions and all channels. Peripheral transfers retain a limit of one.
+    $ref: /schemas/types.yaml#/definitions/uint32
+    minimum: 1
+    maximum: 16
+    default: 1
+
 required:
   - compatible
   - reg
@@ -187,4 +197,5 @@ examples:
         snps,block-size = <4096 4096 4096 4096>;
         snps,priority = <0 1 2 3>;
         snps,axi-max-burst-len = <16>;
+        snps,axi-max-outstanding-requests = <8>;
     };
-- 
2.34.1

