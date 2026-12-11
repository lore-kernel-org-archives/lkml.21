Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997528;
	b=ybyqc1BXXTsks1nVM4OsVvzAeCHADV4jFviYMKcJ9XmowQZ7BEe4gunL7ju9OjLlX/O+
	 8ACmgyPON9IZin0AWZc9h4h4P3L9VW7yhxMIjTkIQIFQ5zN3vnQWM7Zl3WUKMOaM2I5ZQ
	 PEJGhuwX/pqZECFU0Cb2fZBpbebRsXiep0bFZkjzphibRWaY4fkMtLeyxTkNsWFap0qlO
	 E6GzEpVyegEPx/xZFXZKufNo1+qyWs5LGUEtNlaWp1jnv7IFdfbk75Lra/7iw0FR7fgiR
	 Z2IU76G6PCdQDy/MaIzdFLNkm7NQ3sJ5YF+LqdzwxpUM7tRQlgrSdttkA12ARc135Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wAfhTkJKtKfZKV5P7/YKNwxLOw/dJTSTyj1UnsoIw4o=;
	b=JNH4Y8bSB9/Rur8/BWaqB0U7t8QjIMMRI6aA8qvhXji+xOh3EXSqoKy9VarS40tpJ9ml
	 OF58Lya3XDNy90brP7WX/t/YPOPUP/2Wpptf2uIYMkdsLKh3spIcS9zb8cc0WQCHGdXSD
	 +bufsANGZOlxm3wo0w/UZBQdzqTFqwOkRao9Ykn3XuOXarQi8MsdZPrGU4KH+xsw+IYcD
	 2YFwke41FNj+JPTZYYzuRSGWqHg3dGcoXWvJyGVho+AhIwVK8FRFR4j/ZjbvzU8JRKQYN
	 XVz64LIRApEs/NDH+KbV14cQ5e4/18cWessWnvm7HwHb6X2Xf+nmqOZboNQMX90/U0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zimGLAUt;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5CFC606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:58:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5CFC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zimGLAUt
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-49412eb1474so527836f8f.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:58:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997526; x=1797602326; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wAfhTkJKtKfZKV5P7/YKNwxLOw/dJTSTyj1UnsoIw4o=;
        b=zimGLAUtpXT8oNHqNRCpszz8zCfR6CEOZUsxG6NnYXM0kqL6M0ZbRadYsb2OlANuZt
         dmzc7WruF+boj9Ix57S75m179EMZv+6R+m5mlP+kFTlx8vwTCdDV8uFKLZb02swLTn4f
         tvfrBRREEZO/N/ibgLdoCnwyFw/igYwIpUR0Hb4Q25owmbsgzWuyymONqZH44hXcCINo
         WBvWObgUtzLg4PatHPAJUE2ynFWSRR/CAfpxHJZes5w0Ry2Mhtgz+Efh8s2oaptv8HfO
         +ZPWQxtGUnx8mM8PpTFy3WuvlkJcIW8ds1PKafdmup6RQCT5U/TdrF5oyHXCr22Sm2WS
         oHuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997526; x=1797602326;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wAfhTkJKtKfZKV5P7/YKNwxLOw/dJTSTyj1UnsoIw4o=;
        b=QOhRRfqG/rn9RFzY8uIv4hcQtA6n0pe0k6oDsYPMl3xN5hiUiqXO9BLnEjLQea3n+8
         P+UQtoF+zvxxAJPMXhWBtLYaEmzs8WKfxEDhHdnCLSCHAkO8dn0VxhFrA44SKcCjBUYC
         JOy1IOlS6Zbh4SgDTgu5/iHZCp8OcMC7m608B6drblQmGwN+2BAKanss8R5Qy+HqjbA5
         X5zDN8+L6D6sAvQe/5ceVAjx3jqvnhD4Y7yT3I0ZAwAGoFRYl3075dwCoapbd+efzG+B
         N4Tjw1DEemzZEVgmbmRjexZ1WEcfjAYl3tRwe91rLRRv5Pa0/SlIoGvmwO97rZYN7ayW
         MKrA==
X-Forwarded-Encrypted: i=1; AL+hErGUGF2kdii9EPAPZHUx7+mlGT1syaSzNFcufYkJvMlInuWRQgIPojfMFQtSW3MoWN/r7HSwrf8xpmbmIH4=@vger.kernel.org
X-Gm-Message-State: APuU4Z++Tclw3/pfhYw/3pze2DN+kJYdLIEF5/aTH/SbNZFN5rujP1ss
	vDSIVwnyB6KGUniaNQhWKb8jAW8R3sOgeCmrvUQM10P5yCCF6qLdf0R+
X-Gm-Gg: AZFdTZdCPcsprm+t0QnlndhghpIyfg9lJzW5blzJqFky8fpb0RrJrvrR4PnZeQTTUw1
	d8j9pzhHbCX26qEz42X2KY7v1+V20Pm2L4BD0fRUGBpymNrV5c4Rmz+jm63g9xLUPD4XtJTOnrV
	mlNS1SPPVDvsPVFdyqw2pbkScLKIlJSr1xqgdzY7dY9rAfERIDPRVEH/lMT28AueT4Pa/QOuPn7
	cE61Gdvnz5z5JPQZbxRVPBxXIQWH1SNtE6Ufd/m/SbsaHtJPtYl16Eop3eU5dES8MtW2IzXE3B/
	kgUoAbLgguiR+AKMFO7XTyzQCSB7MphMRIxQc+kY/z3+0MaLfmWx/n4Y8ro8iRZ5AlexAhMr+8R
	xx/CDgDp5QCcCwChE9cFZBOpb9pC7jYVA9QfOwZKBO+bGZytY2YVdpcZMTuENUnbkX/fLQC6KeG
	FzWy0pRYSfhdolJ7urCcX3Y8bYIJNU2dMrzdzdjkpsieQ/QFrCUheyy9FVKTobQQ6fGN0muci6k
	kL+E1xEy0ZZWK46u7EjYLvZSD1MfdamgkzTuz+qVi/ahU2kaT5Xa90783THkScSSCB40rA/3Bhm
	SMqdCXqLJSe0teJvej0N0eXenlzmvW6nnmS324ce0vEBRbXlRKs=
X-Received: by 2002:a05:600c:3111:b0:4bc:309d:86a8 with SMTP id 5b1f17b1804b1-4bc309d88b2mr163985e9.9.1796997526070;
        Fri, 11 Dec 2026 05:58:46 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm42448275e9.4.2026.12.11.05.58.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:45 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@0x0f.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 3/9] ARM: dts: sigmastar: breadbee: Correct LED names
Date: Fri, 11 Dec 2026 14:58:31 +0100
Message-ID: <20261211135837.1216279-4-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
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

From: Daniel Palmer <daniel@0x0f.com>

The dt validation stuff whats the names of the leds to match
a regexp.

Prefix the names with "led-" to make the validation happy.

Signed-off-by: Daniel Palmer <daniel@0x0f.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 .../boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi b/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi
index 99f5a5603dc7d..71da10d9228f7 100644
--- a/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi
+++ b/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi
@@ -33,11 +33,11 @@ vcc_io: regulator-io {
 
 	leds {
 		compatible = "gpio-leds";
-		red {
+		led-red {
 			gpios = <&gpio MSC313_GPIO_SR_IO16 GPIO_ACTIVE_HIGH>;
 			linux,default-trigger = "activity";
 		};
-		yellow {
+		led-yellow {
 			gpios = <&gpio MSC313_GPIO_SR_IO17 GPIO_ACTIVE_HIGH>;
 			linux,default-trigger = "heartbeat";
 		};
-- 
2.53.0

