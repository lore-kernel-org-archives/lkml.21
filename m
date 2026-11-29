Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795963432;
	b=y8i7R8/x+5R2CnCNmCzhXW/p3q++hgr02kw7ntjLYjxKLEbmOJG7d5fYX1ZwPnK/1lFy
	 6Jx/J6Q4UyolNrlOIyA3XnINx4fcoi5idi++1j1TP8jefBUkfFHeXyvpSTD5H1DcCa3bm
	 BqAsBqC0aMwQ5iH8yWmKQEG323Qn6yNAO2/y51NBjFBtRGfwNZDGO9pLI1bH/92/WvnLt
	 moTR+tGDWU2mpeLwqX1ij1+tZewDZk0+lg5dh2KCqKIU1of/fsj4MHRwnaai8Uyo2ornL
	 AHS456SMsZ+ttcfHUkTVOb9C0gTl7s2EZnrrVp86P+fh8Kqmu79z12LMEjfaKoWMQgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DKNZ4FA9n71vxl5dAyKGKEPfS7UIBORd5VhRkz+ic4o=;
	b=K71t716PGsM135m3SLC6/quAnTmFTQbHY1RBMBpr23FcwpBkK82b4aIQ2hHaklrkq81f
	 A0uHJKmymEcU/LzRSbxA9/to3KtQoXBbBiZ6lgbfnIIPEk5Z2cUKXKQVUb/A4xiItpa2q
	 zYfX7BU+Wc3hj1215I1toy0LGvTlTB18h1zjxvJ9C6S388gjiGE/DT4suHO4o+S3lwozb
	 rr4z5Yb9GxH0hoh10GZ6a8MtONWtq9zuXEmwkgwVWe0yP6N1KHyeac5wHHu6BowGTHTyz
	 X2Dy7yWXlNZ+klN4MP1DY5YFxbtWJffMHXAISmaetMI2waYsBBsssOEAsVh/tcmrayA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IwgGfoSG;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B54A606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 14:43:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B54A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IwgGfoSG
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386ab9ab619so14048902eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 06:43:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795963431; x=1796568231; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DKNZ4FA9n71vxl5dAyKGKEPfS7UIBORd5VhRkz+ic4o=;
        b=IwgGfoSGnggdZrQTpzsOSfIyRodCEMEz6NZsn2hqnDRdG+WeMniK3UuNWUWiXNQsxF
         cXuxzjbudX+WYz8Irn/imu0Lv0XmiFzkv+wfhlSieYlwUkTEOo1YXgEkFfm3tZnGloH0
         dpmwm9lGiPp6z4lf+/4/MCFb1muPF1gQhw0i6asnMkxF953OMFmJrIYX9mKKcguIxQGl
         FQba7RIYhCeg2eL1CjUI3xbp1T2FYYL2meo2ss2521DR1YTryKWv3L6h8VktO/fmw5zW
         b31T711oe+sMQnB/M3fl4ZizDyWIzWMVq+ybqA5j9qZaMfdhgbDtCZXkfC7/mYjLsVAC
         JN+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795963431; x=1796568231;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DKNZ4FA9n71vxl5dAyKGKEPfS7UIBORd5VhRkz+ic4o=;
        b=rMH2n2Rq/rFAXq1tcILCpfm9Sswowh19xHRUcrOSG+4pG1rDYQyqDJTbtN6vMN0FZ8
         nMQg2XmOzE3VSbuF0odn2FlqlXh4siqlLMCF9H3hjpesnrn13lNQUrzfxJxpvXSN3HIa
         OMUChURb8aivsJtiacdd19szCckDt5wm+snGUx+pZINDnWIYEAbu23LbICb3KTo1SG84
         IdCp1wFS0CRtNzBV1gcPJPWzJaaO/JLLPi8U5Nd1G8q5F0oTQWTjYI/5D1H+21Lk8VRL
         XTySutENH+gygrycEnWDVIuxEfOonjzOwViN7gkUIyFMlYnmQ74MqsFJASYcINGq+yk9
         0/YQ==
X-Forwarded-Encrypted: i=1; AL+hErElpm60XR9Sh6KPGoKAH7s5MW/K523JjMZYOJfstUXuuAePWf7QOchvxUXSpwWFDtoKpqBlALnmI/+Vusk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8kIprc/lkWiI6qtaFeLK9BuLAA6cgbdTvjTb+Df5YCEsl/arXf
	9Q/3ZlG1akqWSt+fCRaXMq2oRIahby31F9hu5M9vsVAW3x9giX1TjznH
X-Gm-Gg: AZFdTZcFudF/VLpwURZZ2PYz+wNk0U0kzypMYACUDIdjli+hLmU9dEr1PtRj9V6qkPQ
	biuCCcg/okhj7Cl+DyDmu+cuwOzv3pC7IZkjewsadygw7vHImLWv0pwBiCI+UTTpmRaccqUkKcA
	ke6vv7fNjzML6v4HVfOmh8Pr0sb8HWEqR3Us92gNc0PbCgg8g4ofRkTHPPEXIm9WxZV1dT13fw8
	dbItiEFER8wJ/7pOt16RmW2InKF5DjAtnRWsRn1PMt8RWF8Bn2UVk6GQ6yw4nag6qOKB91P/zlj
	Q2A+nm72pW+LKmc9w7tVGdWPu+JN4us5hTE5F6uFagUrLr+NXAHCoWUg73s+5jxaC/7GSTqV/R3
	rhvhS5IOwsy1L6+1hVYFrrX3AQGQPpilktmVPjPjR8Tfm0kdMyk01yMmYALTcjEpzJgop4VMT/j
	bcQd1xNHy/2A8nAJqx6M4I8s8lGhud74D6K8h/8Er9I3akP990NWZ1PI5nY8YUBFA4HEaStoGBi
	TNKQYMqwMAOsrt31/uQDsBAf5ltHhlH1IThjLDgZ0/FKULOsAVfn7RFmoZZcKgv9/soS3fBmjTw
	TPKG3M1OTl8MvKZLI8jI6aOgGDdXtls=
X-Received: by 2002:a05:7301:6e9a:b0:37b:e01b:9f15 with SMTP id 5a478bee46e88-3857025f802mr31099912eec.24.1795963430559;
        Sun, 29 Nov 2026 06:43:50 -0800 (PST)
Received: from duge-G3-3500.lan ([138.199.21.246])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm17465018eec.27.2026.11.29.06.43.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:43:50 -0800 (PST)
From: Jiayu Du <duge1256@gmail.com>
To: srini@kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	dlan@kernel.org,
	troy.mitchell@linux.spacemit.com,
	me@ziyao.cc,
	aurelien@aurel32.net,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	p.zabel@pengutronix.de,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jiayu Du <duge1256@gmail.com>
Subject: [PATCH v4 3/3] riscv: dts: spacemit: Add K3 eFuse and temperature trim cells
Date: Sun, 29 Nov 2026 22:42:50 +0800
Message-ID: <20261129144250.3212056-4-duge1256@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129144250.3212056-1-duge1256@gmail.com>
References: <20261129144250.3212056-1-duge1256@gmail.com>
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

Add the K3 eFuse controller and NVMEM cells for the temperature
calibration data in bank 0 and bank 7.

Signed-off-by: Jiayu Du <duge1256@gmail.com>
Reviewed-by: Aurelien Jarno <aurelien@aurel32.net>
Tested-by: Aurelien Jarno <aurelien@aurel32.net>
---
 arch/riscv/boot/dts/spacemit/k3.dtsi | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
index e89d2cc5ca8c..af1a758788ff 100644
--- a/arch/riscv/boot/dts/spacemit/k3.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
@@ -1439,6 +1439,29 @@ saplic: interrupt-controller@e0804000 {
 
 		/* sec_i2c3: 0xf0614000, not available from Linux */
 
+		efuse: efuse@f0702800 {
+			compatible = "spacemit,k3-efuse";
+			reg = <0x0 0xf0702800 0x0 0x400>;
+			clocks = <&syscon_apmu CLK_APMU_AES_WTM>;
+			resets = <&syscon_apmu RESET_APMU_AES_WTM>;
+
+			nvmem-layout {
+				compatible = "fixed-layout";
+				#address-cells = <1>;
+				#size-cells = <1>;
+
+				soc_rtemp_trim1: temperature-trim@1c {
+					reg = <0x1c 0x1>;
+					bits = <0 8>;
+				};
+
+				soc_rtemp_trim: temperature-trim@ea {
+					reg = <0xea 0x2>;
+					bits = <4 8>;
+				};
+			};
+		};
+
 		mimsic: interrupt-controller@f1000000 {
 			compatible = "spacemit,k3-imsics", "riscv,imsics";
 			reg = <0x0 0xf1000000 0x0 0x10000>;
-- 
2.43.0

