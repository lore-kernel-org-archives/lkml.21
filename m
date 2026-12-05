Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796460161;
	b=vTDIujb/a1SBy2KxUfnR4TsZxSlCbCLrZL5EpePePQPOTEs/CYP5DMlH1ZjC7AIs4qGJ
	 GXgikJxu7reMChmIubFrnizd+ctXGbTL5CmaF0jFr5Csk5Cox4NoppvS1elaMQNnOWnOe
	 RCUDDlDWTqkHQlRJgr6hMCABB0JIaOK2agkB8ZxaKGA39bIQonH4gVsd/2/RDaZzs52Hb
	 VLP1hi5WLGN4JSQ3QUlxxCfyB/f7ikKltn/K/upnQU5IUsTebyRvgcjJJJ/UMUicmijNc
	 Zk9JWG0Ug52BaVU3AHl0eHv2y7dhHaBPZn3y/xfX1CC3iTumaGueHd4HynUQIipyyHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796460161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pnf3FQ3jNhB9+TTfW//r5dY/UMtEkZB5pgFENLjqf1c=;
	b=ODuO5w3hlgb3c+ppFIwVK9x0I5J9ps4BsggIDrI7GtHgShjcIqYXooKJwzHjgXF7DaL/
	 oZbL9j+WuqCLYWMTAQt7L0gqV5iDYxI1tghAJ09H/w2WMRPiGz3hYIssyWrky1g3tU03e
	 RwWwFkeKHeclpAmSbNJIxUeXM01fV1L8Oq6B3CAy/RMEe+PHtGU/1tyEd/kiSiE7rKCOV
	 eAHyfpaNIvr6rE7TfxzusBt7hTiEO3KKMUf5jXlU+leCS1CgQDofV8e26vcZT5667hK2k
	 dF7wNnq/ojo8zdcojRdy4IWAau6mV29zTGWUo9jdceydgjNczjFLhTEJ351xBXGRrCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=leG5CTTT;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08A01606A334
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 08:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08A01606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=leG5CTTT
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso1020372a91.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 00:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796460160; x=1797064960; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pnf3FQ3jNhB9+TTfW//r5dY/UMtEkZB5pgFENLjqf1c=;
        b=leG5CTTTsE+RiSmXgCkJZ37N6uQD79uvYTMQLn2pFxvD/pkjVQQxQR/gd+JPhx10fl
         zgyoK73pkSAKJa0SEM/ScNvc/8WF647Ook2cAyNZC0kRCOF6whM5R7HC6yKpFtRRvqPs
         PGxlS0KCg6EGxRf2NJrfk5eSEBzFveO6eMwm0K7/D0vdXoxlfP7RCJGMnu/9Y4gkBLhk
         IjWBuSA6tZE53hoMR21Q5SHaHmSUYi6wgiYf1wJQzE5G9aJ2E3c0L4HbxOczfhXO2om+
         7wzWnQVr9yCncu+7sY2ZhJqPB0oIQTz458ygiySU2G7uVlHfEybPwaBOrw6HvbaOCUb9
         TJng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460160; x=1797064960;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pnf3FQ3jNhB9+TTfW//r5dY/UMtEkZB5pgFENLjqf1c=;
        b=R5ITMPyHzTZIFWdYYA0Z8uE+ENO2Y3t9lHTYUdxJGx3QNr68Th1WGB7r4/tm1gZUfl
         LwiumIdcI9Y8WTbQ3zwACLTKhJEz2SPaSayFirNHM3SxdIxrludAv3DlQb6VG/xDzkOu
         MMCDsUhLdFZs1Bg5c5lp8v8Z6jFxkNExlBuj/wvVhd7asxQ6bMDtmIsYovZ0oHLJNggx
         gIdLp4z83LD4V0Lxw3xJ3Cmm1NT8TueFLwFP5YzL4k/5jGzh4E5BZDwWJri0FCOVdcka
         cCr4EHq/LDy7i+b3kX0YgvNWAbrk27XPO1CZv1WGh8Z4fzmVJ/CvehQ2UQQDTtK2v3wI
         Ki/Q==
X-Forwarded-Encrypted: i=1; AL+hErGoAiyUcDMej9f/dhHgasRhpbUSiVd0olDAt0HoHVxA20RYqK/B/MiGWSuIOOQv42gTrIgd8FhAoiCa+xU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHG4Q/BZWkWdHZojz5nCE+OjBN4R6j8f3GWZZpcDc71yFhxPjDt
	k2TqJTnqqi7MjnyyuWH6Naz6bKzQe25cXRO2/1pG8Evq6+9VrM55XqKK
X-Gm-Gg: AZFdTZdWt/H7l+1i62A5O8ZQeVf9Ih+GxlVnEfIqwnteR9U81tfket2L2hOOjKCJ5nl
	Ld+oNTBfjRQAHpoFjaBGpK4wJDiJrCZnm6QSbfhL3lQdg46M837jK6H6TR34ikTlifxVCyJYCwG
	dG99nUTeYbMHbyTBDHAwjGaSF3b+GneabHdw+cutH5WNs/BiVtJi8jU7ndJqNJK1/F4ZgdYmwwF
	lA9Z84hrkAAdsWjhRfqCtqHJf/opKY0ybKibCXcTWGGWJxdpoRoIlcZtIe2r5lzhuAUeDkCjksJ
	qVrFHCzh0tHthyXQN+QQMmHocHbLOmuDzRRPsP3Yvm6jKw7Hl3XW2TbZWjIdGQ4Lrxo5n/8Gmvo
	tYkDeHuuk2D2zBinBOi1o0JB9KTGVVnOWbmnr6mhNdHkpVBvajAZpBy+dkcbBqhCck2qN4w0dbT
	fsKmMoplIWgO/ZAHmwBw++sjadHc7+VM4/cXm5zeM6cVN1db48j4G7O1Wcqv+y17++BEttbN6jc
	mJzUpQtqAP7W0zzXo6qtmpnNQ9OYN9wn60fven786dBPiYqWRUADu18NlQHTuLRpp9A2EFH05Mj
	CqZiS5R5zw5QhKk4K5O3NDjWnkb7YbX2X4bEueHOMc8KgleIGay4Oqroje1akm5kGbe9rvjOjMT
	zdGDGJO2RqiMo9br4xJeBubB5M5j2J2Sh2WHSD9jyRVQ=
X-Received: by 2002:a17:90b:2d8e:b0:3ae:533e:7e40 with SMTP id 98e67ed59e1d1-3b5e0649eaamr4101819a91.23.1796460160341;
        Sat, 05 Dec 2026 00:42:40 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:4635:cacc:386:30e9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc15f49sm7753670a91.5.2026.12.05.00.42.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:42:40 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH 1/5] ARM: dts: bcm47622: Add iproc rng
Date: Sat,  5 Dec 2026 16:42:17 +0800
Message-ID: <20261205084221.1564842-2-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205084221.1564842-1-hjf3108@gmail.com>
References: <20261205084221.1564842-1-hjf3108@gmail.com>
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

The BCM47622 has a standard iProc RNG200 block matching the
existing brcm,iproc-rng200 binding.

Add it to the BCM47622 DTSI file.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index 485863f9c4..f7953effc1 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -126,6 +126,12 @@ bus@ff800000 {
 		#size-cells = <1>;
 		ranges = <0 0xff800000 0x800000>;
 
+		rng: rng@b80 {
+			compatible = "brcm,iproc-rng200";
+			reg = <0xb80 0x28>;
+			interrupts = <GIC_SPI 81 IRQ_TYPE_LEVEL_HIGH>;
+		};
+
 		hsspi: spi@1000 {
 			#address-cells = <1>;
 			#size-cells = <0>;
-- 
2.53.0

