Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317021;
	b=wCvC4flsi2lZkAi6foa2DhwR1LpG3MyR6a4Lll8ZcmnNlUv7H8/uDMSRQ5NpCLQa5zf8
	 YedQjqr1DCO9/oIM5XLBp+F2zub/40hzAfzssrkrGJanSObad3M2OcgjyWE/D0A7n7wmp
	 0R/WuhZNW6f6HrBAvK4wqKKbgy1LpHy8VGKqCjtA+k2/3Cay11mffxbiBM97DXO0vOC18
	 E1AI0qqRuqmvnvlQfuCX5VUNh20DI6EO4wvIkTprD24s4rg//pj6W829P+l9oAURKC9bt
	 /RNOgK2vDNtnHGdKRr6CN7XaOUNvcGAxtGO6hrPqqUl+5qDm27xIRehSF0wDOVsoRJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GnZSqwlaadL4PUZcokgyQtKhCiqmTb5kZKgMwBNaw/w=;
	b=e4OjMVKv1Hx7yjV60E4G/6GPOupw4PTJgoqOXed+9lME8PZd1kJq0Em4gL5espVicjkB
	 e/JVX9HGPsW43xZymfgVBplMQZKZrw8ezjc1RNhJKXWe8behBRAqJfIYaLFYyXsQLlSnt
	 03IecY6oF1aTXheK/RZXFhf1UuzubheCkPK3a7SF5IUuphp2coEe+/PjTrbnRO8sCX45l
	 vSZvjFL0Kjc4+X2FhPysC4nHFS6G2BGfCOyHTn70I57TMdfZonN5M77TP3lDp5Lx9fCh2
	 BnyrTu9dRTKrsbPXGy4tncCcBxtmp3XFPWPNpvaU/cyaM1S/icAk3xiFTiJcIH1LcHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=teslabs.com;
	spf=fail smtp.mailfrom=teslabs.com;
	dkim=pass header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BMljSb1m;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A4B0606A692
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:57:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A4B0606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=teslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=teslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BMljSb1m
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so8625e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:57:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=teslabs-com.20260707.gappssmtp.com; s=20260707; t=1796317019; x=1796921819; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GnZSqwlaadL4PUZcokgyQtKhCiqmTb5kZKgMwBNaw/w=;
        b=BMljSb1mGmY9m8bl17iloTW0J+x5TgPR4kG4JTJU9Prgb40eQ+DOFTkvGiwyPrgjgT
         5xUqXBSAS8ulcYIDbXnx30RcVVbj4AuJcrQSSJlit1lby5eoaAoD1ZMlARO1hcrUlIId
         5MoH3bPMo1slc6FsS19QxoYyFDCOir6fjmU10Jxa/QrgEioeXnXbh10LzOf17+1mNvYn
         AtaPOc/KEi6GSkSV7N3ZRCmzRDVbIH9Kxa6iHUFh9jaidEOPH1tie/Y7ltnrpkZfmPph
         UXTXzJ6GRTOhdJZcar8zcCx1VWbLBJEK0Z1s6BGWsgfbLIN+3hLIww1JirwRP2YLZycf
         EIUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317019; x=1796921819;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GnZSqwlaadL4PUZcokgyQtKhCiqmTb5kZKgMwBNaw/w=;
        b=2IrPMliUFx1L5G2NAV2XsbVqwq8jBGe7gXRIDqg9FbO5hhrwNVQSm1Bg+5ZoNLTbRi
         cNOw4nXxfRtjFCxCixgItJIen9XCq50N+iEYyds0K4v2CK4uKp3ZmkooHaK7esqMjvJJ
         ni4VkBJkfebMSTBOlB3HhYKMvPY4jVkFiQaZ3owWALthvJce0WpEShL7ZEnUPjACDJGQ
         wt5jaxeKXOpkXfLF+aqV/hUL1VpOacen/q+Kfomm8WobkFM2w9lzrR/NLi4Y5nfRD1pN
         I8fdbl4jJNdae87Os66VA22rLdXPyZ04Wu7gMETMyLfKgQq68Q9f1W9ZKVgNMS/Z0n1g
         55Bw==
X-Forwarded-Encrypted: i=1; AL+hErH3+Iyr8IrzFEnvlqn0qhXtAA3u11sAhmhqOE9JQQoYx6JL3H4pcyj6Az+QxRezCX/YOaTwlj0dw3+n3x0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Grie4GtSQooJcnS1PZDawTOmhu22wdTskmG0fpXAf0oWuUlF2
	wlx16rLoNdeGGvKPYKLqALkFw7Z0NsW6tr9K6Eoyo89tFDD+ZsPHV8oqsLT9vOURVSw=
X-Gm-Gg: AZFdTZcjyqG5Cs/z8FNXEJRgF4GknRe6sAJOD6gJZcH3mjyEFZUC7/njaV2nMDGPyN3
	ml1ZHA2RQFwpxJwi1nZlyQ2p0bBgs8iTWOCtByA8ugNyB2HKgms7Ef0CfldtphM3gI6Sc+dIfMJ
	Wh2W/72+EbPE+QvzOoIXGzGAaqpmb/Q3f6v7bjmv8j6Ekdn5yD2Mb0Y/hek7z25nze83njak6he
	1SWry2lpiCv64PqcNgjwhYc9GdfRmdrJdQTvjnM6lmG/eMb3y1WNGd7OXvl9uA2Nxoxuj9wDZPN
	IiX5dTreKttYUFmcQm23cLFlAsSXn+tMia35s2xDF+g/ktkKf305PivPiZVkv4LNew+aRfLf8WT
	laUQZ8aRfJfI9HeYec7NzW2aTCGW9CIDsgBBj5P+MKDIEg0G5xIbjXzbSgSKNkIYxDrROLAvAyB
	t2zmteooQt+Y8dNvOO2N2JCCt5HpUXzO42ysmyKR2MgjWohTVgUMkFnbVYEU2fTNJvI4uLNAKUY
	GBW7cM9P80EzSvnUH2a3R8ZsysUFDAL9G3DOIoPbh5jrqGIE2NmUN/Q0qkUg6xEAShnxKOVCEf5
	CbZWekh0qUrZ4svnHB/ENsF+2x4o1t5tjLp+Wpj3STE5B5PeKYO24hyLn5wwKE1KRmHVIpGctRP
	Yv5Oq8X6BnJRDQMMSgsfQzRNRi+SSoJPM
X-Received: by 2002:a05:600c:c173:b0:4a1:813f:2a60 with SMTP id 5b1f17b1804b1-4bb88800134mr857006785e9.11.1796317019556;
        Thu, 03 Dec 2026 08:56:59 -0800 (PST)
Received: from localhost.localdomain ([139.47.121.129])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff50723sm135425405e9.0.2026.12.03.08.56.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 08:56:59 -0800 (PST)
From: Gerard Marull-Paretas <gerard@teslabs.com>
To: jic23@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	Frank.li@nxp.com,
	andriy.shevchenko@intel.com,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 3/4] iio: magnetometer: mmc5633: Enable the VDD supply
Date: Thu,  3 Dec 2026 17:56:53 +0100
Message-ID: <20261203165654.54866-4-gerard@teslabs.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261203165654.54866-1-gerard@teslabs.com>
References: <20261203165654.54866-1-gerard@teslabs.com>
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

Boards may switch the supply of the sensor, so get and enable it before
initialising the chip, and wait the 5 ms both parts need after VDD is
valid before they can be operated.

Signed-off-by: Gerard Marull-Paretas <gerard@teslabs.com>
---
 drivers/iio/magnetometer/mmc5633.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/iio/magnetometer/mmc5633.c b/drivers/iio/magnetometer/mmc5633.c
index 8142ba741ddc..08bebc8eb5f6 100644
--- a/drivers/iio/magnetometer/mmc5633.c
+++ b/drivers/iio/magnetometer/mmc5633.c
@@ -27,6 +27,7 @@
 #include <linux/mutex.h>
 #include <linux/pm.h>
 #include <linux/regmap.h>
+#include <linux/regulator/consumer.h>
 #include <linux/time.h>
 #include <linux/types.h>
 #include <linux/unaligned.h>
@@ -70,6 +71,13 @@
  * - MMC5633NJL datasheet (Rev. A, page 23)
  */
 #define MMC5633_WAIT_SET_RESET_US	(1 * USEC_PER_MSEC)
+/*
+ * tOp, time to operate the device after VDD is valid, per
+ * Operating Timing Diagram section in
+ * - MMC5603NJ datasheet (Rev. B, page 15)
+ * - MMC5633NJL datasheet (Rev. A, page 23)
+ */
+#define MMC5633_POWER_ON_US		(5 * USEC_PER_MSEC)
 
 #define MMC5633_HDR_CTRL0_MEAS_M	0x01
 #define MMC5633_HDR_CTRL0_MEAS_T	0x03
@@ -474,6 +482,12 @@ static int mmc5633_common_probe(struct regmap *regmap, char *name,
 	if (ret)
 		return ret;
 
+	ret = devm_regulator_get_enable(dev, "vdd");
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to enable VDD regulator\n");
+
+	fsleep(MMC5633_POWER_ON_US);
+
 	indio_dev->info = &mmc5633_info;
 	indio_dev->name = name;
 	indio_dev->channels = mmc5633_channels;
-- 
2.45.2

