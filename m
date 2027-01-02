Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798895898;
	b=AiatAhLZPCQ50DDqPQDXd4BZhSt8rHYCe5JJYkE6vjXU7D60nKyUzgrNbvI3CNAVPMNX
	 su1vZKUP9XTTsJ5O9+GcxY3qUBYKUe+mavQZXDizFx4hRPDbzPE5m7h1RdyKloh9vYbFh
	 Z4EWjT5l3msEx0GE2UYo7PcjUpI7ly4ldl0NJHexXURrMO22k8wfLdq9bemz7fDYUw+2m
	 KpJW3C4cPBGHcuBp101WR+M3A9Gav1Yz1D873dJTp5hH6x4CmbSzbstcyg4EFRDdfeVF5
	 qMopyZ0FvIt2UP1TTzxQE3MNX1j84aQlYDpFs8fNdomnzcVg+Oq3V/toB2Kf+gqWOlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i7iv8NVGzkqOyk5FIkXcBzbj8Etv+wYTEZsLKJ0V+PU=;
	b=0e200mZ8rQFR5SRsWYUZ1p619u5NSxWEjKc/8HN/j8RG8r/WR50wWOLS2TKXlOeNpuGt
	 Aukm+xw4jVn4vaCopbS8mAe6a4Sqzz2g0V2EniBQSy44FFVuNA0H2PaQm8gcAzD3AgB/K
	 bXjCi1YWD1C09JtKNAHeDAdbGxIii2/H9YSe9LDbR7ZLc11AzkDD1cI3xnjJ2XZ+Fg3kH
	 978GXtSUHeCeaoTOdKfK39/WsH6vg2ZBx/+jMW4nY8Dn75KOQb7ve9p98fV0gszZv2Fve
	 U2xMo8vihP/0BxkVJ8lgiL4IMTdE3XcZhfFYBhVWmOODddIujNQSeAWglN2RQYV8vZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JQiD45KD;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FA8C606A684
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 13:18:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FA8C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JQiD45KD
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b7839816d1so14459533c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 05:18:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798895897; x=1799500697; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i7iv8NVGzkqOyk5FIkXcBzbj8Etv+wYTEZsLKJ0V+PU=;
        b=JQiD45KDODfaGQEBbMvN8jsnt45Xyb+DeEWnN/h0y9opT51iSDfv5UHQ6t2MPaOxsW
         ZUyqhLiXVl2rToCWTw/Yh/lbJt+Ux2KMZaKSdsXBH6DlmulInxRlIpN0mghHLZj0fuh2
         bIccT2KOFA91w8jbaXoHCFq1mF+WUNJrEDh3OcOZeblBcNVkaJzjzjBYId509o7DU1eP
         qcul3sUiNZeOAzxrbZN+bLw9E1Aib/Nhh7l9jWIrVahPgn7QrQYHeCnM2OsgfhA8mZIG
         J5FLvLzQRlceyI9TsZF5d2bhR8TFuJtn0vUCs+Mf0Z9bb8lUVbzgSQCJz2yxcOUR5sq8
         vetA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798895897; x=1799500697;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i7iv8NVGzkqOyk5FIkXcBzbj8Etv+wYTEZsLKJ0V+PU=;
        b=0Y8dTOKQdHjRQrAC2uK4G/sX/mpqmZQ5BnGc+jPvcyUQinS7BbBumTqE2tUVtZsIBu
         HwmSRpLrV511VIwBMMrWc5Cc2oJIvRFTlTem/Zve6oofQVjux2NeOj4byEO8j02xp/5C
         jqZzoZCo7OENoIr9MQiBbhjilbKFx2saxeLaHEFFBNtn1I5/I1Hg5bGUKjrervUiki2I
         +7L/r8UYMNlpIDbrAUV7s3kIYe14yHWyJ9BnpWDLTcVxSkbkhNDfbbWtevRNbl3ceepy
         xtcFQxvKZdGhi4Ix/Tpj8ASb/f8VgLmVeAWmIeMt2Zfehg8MGJcLPCmjMwG4GRcj+fHd
         QqKA==
X-Forwarded-Encrypted: i=1; AL+hErFfaZOT0r6gjoQ7P8CSGl6ug9qiIhK91B5fIJl3et9Vz1e9ww0FKBn9z4OHLLnk5Pe1kTKY/MOfW1v8kec=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgfsJbQr2cNjiU+wNwdfZIhsltvtjkLLQIx5q40utbLybaFM2W
	tzIbIQWDq652oRCgJNjaQe7fcsTGqyy4BYkf//W4UqikVyp5Xr6m+YZG
X-Gm-Gg: AZFdTZcRrLta0lQuBXa4saHv2L+OtM8oEbVMB65oJCEzWFETXEvnsaeZendGdRPeduk
	gZQ7D38aR+lvyvwBh7x2seKkle2G6psWW2tug/75bz3fE7BxJlGK9UjeB9hwcOP7e40/SvHesa9
	GWnL71x+9+JvOpB4N1Ae7IZyoQQzQCGpivynd/K81qfn1nR4dgJjrmuuabQ3+NZfIyYiOpNtOoM
	OdwJwpX1C5NWBIIXYA8iOt5E54CAuxeErLfX62fU0+jccT4Y966pq1EIJdKtnjnKuaQzOSsdbsl
	zmes+sOoAr7yzea82Cgfw4TYXUxI6Be81znyZe6lZv+y/BXDbBQ2n5oFfFVHGvUy1aZvxRgd2IV
	xTF7PQLUhZbaTdFG65YD5WW7WRBZ1fVl0oXCyJyyqCYc1pErDnWjBTbpH4m3KVDUinHz+AIHPaW
	f8wdCe7f141yHpjYSmacQTBymfMD9nmaEDLrbZy5yXeWaHu0gnHkyGx8RJ/5wg+Am90KqsD1r//
	djwNOuGu7PTH+Yw563mzl27/KTdVgLh/iRV00EOmLqybtfC2uq/bFMFLALymXDxdFrNdJhnOkdW
	5xsUhQz+jEe4pRkNtZ/QGEYhlVSuP5d9bmK3G7REg0aiU5vyWzEMfukZum8mqTLxkhjaDiITaQ0
	Oa2NrkkwGyLBGLa5z
X-Received: by 2002:a05:701a:cc02:10b0:1c7:592a:50a7 with SMTP id a92af1059eb24-1c9b8c2a1c9mr37916387c88.23.1798895892789;
        Sat, 02 Jan 2027 05:18:12 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm139453099c88.8.2027.01.02.05.18.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:18:12 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vincent Cloutier <vincent.cloutier@icloud.com>,
	Yaohan Li <shunsheng1218@gmail.com>,
	Wentao Liang <vulab@iscas.ac.cn>,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] power: supply: bq25890: Add support for Silergy SY6975
Date: Sat,  2 Jan 2027 18:47:57 +0530
Message-ID: <20270102131748.a6f989f25bd3e0ca@lapis-mainline>
In-Reply-To: <20270102131748.ced79cbb9093a02e@lapis-mainline>
References: <20270102131748.ced79cbb9093a02e@lapis-mainline>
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

The Silergy SY6975 has the register map of the BQ25890 but reports part
number 1 in REG14, so the driver refuses it:

  bq25890-charger 0-006a: Unknown chip ID 1
  bq25890-charger 0-006a: Cannot read chip ID or unknown chip: -19

Accept the ID, which none of the TI chips handled here reports, and name
Silergy as the manufacturer.

Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 drivers/power/supply/bq25890_charger.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/power/supply/bq25890_charger.c b/drivers/power/supply/bq25890_charger.c
index 6af1811909e4..5a7b0653e3fe 100644
--- a/drivers/power/supply/bq25890_charger.c
+++ b/drivers/power/supply/bq25890_charger.c
@@ -21,11 +21,13 @@
 #include <linux/of.h>
 
 #define BQ25890_MANUFACTURER		"Texas Instruments"
+#define SY6975_MANUFACTURER		"Silergy"
 #define BQ25890_IRQ_PIN			"bq25890_irq"
 
 #define BQ25890_ID			3
 #define BQ25895_ID			7
 #define BQ25896_ID			0
+#define SY6975_ID			1
 
 #define PUMP_EXPRESS_START_DELAY	(5 * HZ)
 #define PUMP_EXPRESS_MAX_TRIES		6
@@ -36,6 +38,7 @@ enum bq25890_chip_version {
 	BQ25892,
 	BQ25895,
 	BQ25896,
+	SY6975,
 };
 
 static const char *const bq25890_chip_name[] = {
@@ -43,6 +46,7 @@ static const char *const bq25890_chip_name[] = {
 	"BQ25892",
 	"BQ25895",
 	"BQ25896",
+	"SY6975",
 };
 
 enum bq25890_fields {
@@ -525,7 +529,8 @@ static int bq25890_power_supply_get_property(struct power_supply *psy,
 		break;
 
 	case POWER_SUPPLY_PROP_MANUFACTURER:
-		val->strval = BQ25890_MANUFACTURER;
+		val->strval = bq->chip_version == SY6975 ? SY6975_MANUFACTURER :
+							   BQ25890_MANUFACTURER;
 		break;
 
 	case POWER_SUPPLY_PROP_MODEL_NAME:
@@ -1318,6 +1323,10 @@ static int bq25890_get_chip_version(struct bq25890_device *bq)
 		bq->chip_version = BQ25895;
 		break;
 
+	case SY6975_ID:
+		bq->chip_version = SY6975;
+		break;
+
 	default:
 		dev_err(bq->dev, "Unknown chip ID %d\n", id);
 		return -ENODEV;
-- 
2.98.0

