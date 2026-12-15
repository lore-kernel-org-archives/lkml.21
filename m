Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374370;
	b=AmoArLYg/PB42hGzov6FdIJ2TjCSd8zQEJZp0pPNWdpf2d+QzfFPHxiQbAVceYOpgFf1
	 Ou1Xs1evrOtzRa9kSqjvUwkl668u7m2Ij82hOvmAVugE+XpmBfknAyfxUqPbBHg1OP7Gk
	 oLDu8DxlLGCP/EcWbl2RWPrZdfttiA3nM5HjhwR8t8AJTDQwAMXpR2onH9qHsCyTkzbae
	 fIii4W7Ev4R8Ix9iDOvfSov0WFmq5UrGRb507dCQtQ2DwjpOmFOXCDHoBlY1aUjT0h6Kc
	 XyGRU8rgsPJBrw7aHdo6hVDf4oja6c7VniwEjpmKWVirvaTIoahwEZbeG2EYD3kL4FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Iu3M1A7No0N+j18QBmkyvjQcyVFpb1uCzam/iGpGwK4=;
	b=TeGCIQJsRcwH3CuahfqWb2ZfeKmB6uObfcswK1p7n9n8tNfsRuW9FnoJj68NjU9IPdI7
	 3OzQqpCgFRG5peYoTeYLPnoWEIEyjpjgC02/h/4ntLFQqlY11ALLid0QAEL5+Zx7n6eIa
	 QCz8+wsmGf2dzWWzhmzJ8M8g1yQhZCzzn1m7imYvqy3W+V4nTHkm3Y6rgYF7NoTOPnvtF
	 GYE4oYFe3qXJDGpkeCh7Y2QJHfLWo27zA+iyPvoCZg5nj0v2gmCjPH1DihyiY9t4l57FQ
	 LveUYbRATcJ3jpa7DNSMqaq7CBIIbaGavUFIDLKu74Hzw+wGks8RBO7HAiC0B7oIiLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ycvrEM3c;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 012C8606A6BF
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:39:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 012C8606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ycvrEM3c
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso12632455e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:39:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374368; x=1797979168; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Iu3M1A7No0N+j18QBmkyvjQcyVFpb1uCzam/iGpGwK4=;
        b=ycvrEM3cT9HY39bxsamVbkB+eVuAviELTFI5x+Zn31OPpfH3JNosNUQYKEJVUVKzQh
         3Tk9jePgHxJ3q8Tpfomw+cWfxKuayHWkr7SZQ+Pp5Gpz0Rg4ZpmZVDmN1uteGk2vcGOa
         cRRm3UeNfdoGLO7QjBhJr7D9vGI9bmzuw/y5PaYLgUZC9mWHVkDmPfR4+IGH1rFa3J3X
         870vmwSlZuO5gU7XatlFiQlOMmaq7PoISae79B80OqZDATcWI6zGxTZ1Y90BZOa+Mo9C
         RpssxNH1rEJQ8oLWGZMouRvETPIB/u6HCVaiOjFO6Qx/gxCBtrrQ6a8Bit3Eq2cxhmC2
         hvUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374368; x=1797979168;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Iu3M1A7No0N+j18QBmkyvjQcyVFpb1uCzam/iGpGwK4=;
        b=03/oFuJ81P5aGsBkZ5etw4X0PBMNhWxH7VGotbfNbxHS4ycS+4DyquonjPOGrI8Ml3
         p+kg7GvihkrERMehHGB0EntE9nv87SC+wZiLxeEjat49CwcdvI3YHKC5uKuzyymdop1y
         4t39kqnMvg2WI7mcxqQlNWx5Kt4Gbga8RVj+6NN6+6DRZkvlgGkAew3qTnjLlPaRBt9W
         uO8u/V7n/csuAuEVLdwByMZsD7QaSLY7896407v+qR2Pgs99NjRB6DgJxYE2NKjpeXlg
         jMH1M6BFbrydBVzG+0U5VNyC4000LoOLQ1fBio8ruGQ5rSK7I9xy7B5QTCDcm/4Cqcd6
         Ieog==
X-Forwarded-Encrypted: i=1; AL+hErEY9uqMEbb6/+Irvxy0q8VHu1ZqnhXSCRicv4EFO+AYxo/JQ+W+/m3jMOCYiB6SYOssI8loak5CSXAwruE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTA1mqp5Om3eVN38E/lvc2WzN2nMGAJEbBG+/9bHyFitKr/cV5
	A6p/imk8D+xo9ODkN2k+/5i4XndcdU6yEh/+T3X/8Zp16WwUaNxxGP4N
X-Gm-Gg: AZFdTZeNu4sRFEWifMRkNfRclYt2VE7sTNZ8wvvABHs7Woe+H03umQwY3OswhdXVf4V
	tkuWYxshJShdS8VqW2+l58D1qy8lSHW5biSGI9+pzjbZ/lif8ibAI2VhKiz5tRSeMlXY/WAh9ZN
	QL0m5gPBuDqxSIFpufJ7cNI3VRwXe4V7h8sKsWLfPudLfUdbDMIN5n6l3RltXyr7TISBXAzxkQo
	z7AoctysHPzcKqXV4ifvXB3cn0VptWTEX3MCbEXWUTc2qESunc3PmL6hlnsJcmOrvGvRvFttvKD
	SfUXVyGGiHEl+Ou+Hml2rKY5KjhwoX3FHGI9CySv6y+dyVfRXluemKoW2E8SC4FEIsCAWuKqr+5
	B4tBlfwxxR00KqM53hOPvR17aiXPgEPBBXRA9kVuu/RJo+NKNjAp4OSW2xeiWqRAVHSm8vutUsb
	c0/THNYIZZwbBVmlV5Ym6rY8i1IsxfQTM+F08W+jA7S1dpzt9GJ6wtikumFJ2JAhibvmfMaPT5P
	izBuLZaADY5gbxUtDTxdV6VWfeziHiSoywtXfSPpQegZTfLnNvg+aw1zJVbtFAd/ySse1lWneI1
	K4UvYTlh81LOK2iIzqK0FHz8AYA=
X-Received: by 2002:a05:600c:8883:b0:4bd:8709:6e8d with SMTP id 5b1f17b1804b1-4bd92d1b9d7mr10356225e9.17.1797374368398;
        Tue, 15 Dec 2026 14:39:28 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c8d4sm134159155e9.4.2026.12.15.14.39.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:28 -0800 (PST)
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
Subject: [PATCH wireless-next v2 10/10] bcma: host_soc: Add BCM47622 WLAN bus
Date: Tue, 15 Dec 2026 23:39:07 +0100
Message-ID: <20261215223908.177979-11-wafgo01@gmail.com>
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

Add the brcm,bcm47622-wlan-axi compatible. It needs the ranges
translation, the fixes for the core revision and the zero address, the
chip ID and the reset changes from the earlier patches. Without them the
scan of the bus fails or reads the wrong addresses, so this patch comes
last.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/host_soc.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/bcma/host_soc.c b/drivers/bcma/host_soc.c
index bfa533305588..49c0bbaeab96 100644
--- a/drivers/bcma/host_soc.c
+++ b/drivers/bcma/host_soc.c
@@ -166,10 +166,6 @@ static const struct bcma_host_ops bcma_host_soc_ops = {
 	.awrite32	= bcma_host_soc_awrite32,
 };
 
-struct bcma_host_soc_data {
-	bool embedded_wlan;
-};
-
 int __init bcma_host_soc_register(struct bcma_soc *soc)
 {
 	struct bcma_bus *bus = &soc->bus;
@@ -205,6 +201,14 @@ int __init bcma_host_soc_init(struct bcma_soc *soc)
 }
 
 #ifdef CONFIG_OF
+struct bcma_host_soc_data {
+	bool embedded_wlan;
+};
+
+static const struct bcma_host_soc_data bcma_host_soc_bcm47622_wlan = {
+	.embedded_wlan = true,
+};
+
 static int bcma_host_soc_parse_ranges(struct bcma_bus *bus,
 				      struct device_node *np)
 {
@@ -297,6 +301,7 @@ static void bcma_host_soc_remove(struct platform_device *pdev)
 
 static const struct of_device_id bcma_host_soc_of_match[] = {
 	{ .compatible = "brcm,bus-axi", },
+	{ .compatible = "brcm,bcm47622-wlan-axi", .data = &bcma_host_soc_bcm47622_wlan, },
 	{},
 };
 MODULE_DEVICE_TABLE(of, bcma_host_soc_of_match);
-- 
2.56.1

