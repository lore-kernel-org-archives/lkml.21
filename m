Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845735;
	b=sBzilW0LZN2jtL6mPvbNiQUy+oQfP8q3ix6f1D1RoyfeJA4up/PCpIqsl7AuteINZAU8
	 E6F9SWB9OQ8OCQoAAUPxBYA6iAG1bZJ1y5RJtUBHp8g303VoaZFY+b4F+Y7w9TtE/I26U
	 TOO0zURhvtCzeLkDnIp1DCt/YMT3tkW1V03UHb1QBFQL2QqTlBaYmNk+5x1GxSbjYWpEf
	 KxVdz/tNkURVlvEgiX0aNloYayjnucuG9luvr/GYtlhWuUHYr6YsWoatCPOvfa97s+TSL
	 MfBd8CnkxDrW/sjmfjeMWWQdtabyD3K7sEU85lr4nK8i3vKu9hitSrH9YUz4GIzeaAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DQQo2uWM7Ux6wuMetoIMc9KGLyRD/cCSf4QYaT/X3oA=;
	b=V7WvxPtLjkgRcpvV6qmXCzPFXNHoGaUO95WVKfwQyAjQjyHnA7ieiHWhlZsRQHXFFEwx
	 OpyBgXiUf3pKJV/wWR4ViHABrP4v0uqQybLFZxMw+LFQmnW8AeWDHFndelfwpe+rFNzt4
	 P/S2zBH0L47qrWqk0DZTw+jUCgrWAGyE4AGiJRJFTYGZf0CZa4axKENWF71tcxOTwU8Me
	 8wscSe8/XRRCBks/LE9eeFEOHcgll3IGLPx48FY65VgrWTc3yM64Faxxf9el6+myn5qnm
	 lxcvlcjOmzis/qN7vOwmeGKSqvg2uQxpxBUxAuWv/8RY/PkXc5fJcszAqPtDWbDeE4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="X/62B/2n";
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 001EF606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 001EF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X/62B/2n
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b04c79c9b6so22860331fa.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:35:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797845733; x=1798450533; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DQQo2uWM7Ux6wuMetoIMc9KGLyRD/cCSf4QYaT/X3oA=;
        b=X/62B/2nDrA6ymvK8bDIssDHlqdI6eG6dXdw8odFIUc+1xQBv/qF0HadBy9oCKmBOx
         VuYicb+lgDgzK0rrn0FX7LyqwUXrnEyk3G6bUgzhey9fAjsAp3v+vzj3AKTOjCmbmYeV
         ZB2ppvposPtBZGZtfoIGu/4ZpkOa2KJk/CnoeJ6N3BfJQHUXUGr+adehBqliokMucsLj
         Vvd8Cmx/P3yHpqKR/cwMzCbXCyYmboZZabNEAOuofaR3vt7JicWTotDzEsOmHCF13N1e
         3NaAD4AjDCG2mllUZpGDHtFqbSbUDwp3Hwh8+wSFwwxbXnA6M+pb4f1r+wM4CxVcWMLX
         mwuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845733; x=1798450533;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DQQo2uWM7Ux6wuMetoIMc9KGLyRD/cCSf4QYaT/X3oA=;
        b=TrnCg5Li5sO0cvDyFK8h7MtGv/FduOuYFpi8d1XJTUZCFWk/ZuOIr67EPVeiJP6/cb
         9TxGbCfEpHZj9Cvj6f08nezk4+nJXbNXnVTglcndx8qNF18eoKD/L3xfQoNLsJ4vPf21
         +9ebEqCJl8B9TEURRfWFus5LOiQU06Zuj9Xc4abErvSRx8pBIlUWQVTKPzibsqHmvpVa
         XXiYahc/5C0yZ/7MI/HE6CZFNV7RsAwDwZ14MuUlAZxWghhYDc9ZooHgOgaFoEiQ4jDa
         YCjLC5XV7D17iF9KRlNdNMljUZCb6rcbxRg0b06DWV83FGv1NvSMPGXwTpOcH0VDMrD9
         3SbA==
X-Forwarded-Encrypted: i=1; AL+hErEG4YcxeVTZUeRthXoF2Pvvlz705TaZOkmib6hJFh2ZtiaanULq1wFghvO29kRrBmK7OfxoVgSTwp9grC4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxHZbh0H3IKVuRiYUQ1kXkNVu4Au4CcoIEVxy9pDLeaMqML/Hd
	QWktQDc7ceAZ3HYFgYCwpaYyE8aa38TFPRlTxMMMrvV2be6gng38mR2r
X-Gm-Gg: AZFdTZcCUxNICB6z2ioO1/VxmElIr8eNJlrBMEeEcNue72HOubJSRSUTJY8EB6L6K59
	BKoAsLmm5kmVbGmLGNwUWSSM3zd8jekCxahxMGsltrzDomKxe4InzC/N0SS0xyERRMIB6pvKhcR
	3foreJnOPTboH5Wdd9ZJXqYqo9UVXg9bnmNzoppfCsPwCO+83E8v/6kdOjD5mkDpjQcv90pWTAj
	4ZDAK41Dd/l1e/g3YyneuwxzZ9x06WSHvoxdtoKrTezuA3l7XRpeBkTkb0/CZribPfEIy1MP11T
	eWFgpeOK7ZzhVcA4mQbTTokiz5fUGxnCJ66p3P2fSY/B6nzDu+K/bx8Tt68HdavXl7PHbMLNfZI
	mW6+XXOISArSqianhBJFLl1xPENr/NbB7/qx8YsnEG/vajmUsP65RF9vKJjfh000J8nTppjx4/l
	7seHBSYcj/EXGQFc11XIGFzODBSuC0y7KBPXgwtzR1ZG+hJNd1ffLXKLlljZrUg8VoQH+egRdGK
	zjsrHpTJzA1uB6MQObEOMwhPEaYQaur240YKFuacAOUPIm7nCoSOmaX0Ftp6Ee1dQ8e3TOaMpcT
	pon56WezXwlpjM0Sl9NZCGVCaous3sxZrbdRgiGNimBhX1J6QyoG0vQtJQD27Yj5ZXX1Jfl0Y80
	E3/zaM1Je4x1JR+ncsq2iqsf/nqVeSWcarCh4RgXFjgybBF4Tu5HI2Des2jSpJMg3qUsC/kM5m8
	H3O1m/ab/F7hAcExL3NO1S9jhKbH3cmfwsr/zcmOwvH+6JUqLpwz6mZmN3Cem2pbil8RgNz/XHw
	w==
X-Received: by 2002:a2e:be1a:0:b0:3b0:318e:2c9b with SMTP id 38308e7fff4ca-3be6cab3b7amr13001291fa.0.1797845733147;
        Mon, 21 Dec 2026 01:35:33 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm17744891fa.7.2026.12.21.01.35.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:35:32 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Alexey Minnekhanov <alexeymin@minlexx.ru>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Lee Jones <lee@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH 2/3] usb: typec: qcom: gen1: Leave Try.SNK to TCPM
Date: Mon, 21 Dec 2026 11:35:19 +0200
Message-ID: <20261221093520.3310571-2-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221093520.3310571-1-gabin278@gmail.com>
References: <20260926-typec-v1-6-31adc19f32c6@ixit.cz>
 <20261221093520.3310571-1-gabin278@gmail.com>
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

start_toggling() enables the PMIC's hardware Try.SNK for a DRP port,
and TCPM also runs Try.SNK when the connector has try-power-role =
"sink". In TCPM's TryWait.SRC the PMIC then sees Rd, starts its attach
debounce and leaves DFP mode by itself (EXIT_DFP_MODE in
TYPE_C_STATUS_2). The attach is not reported within tDRPTry, so TCPM
goes back to toggling and attaches only on the next cycle. Hardware
Try.SNK also delays the first attach report by about 300 ms.

Clear hardware Try.SNK and Try.SRC, and leave the role preference to
TCPM and try-power-role.

Signed-off-by: Andrey Derkach <gabin278@gmail.com>
---
 .../typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c   | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
index 84059abe44a0..9f473175b100 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
@@ -397,8 +397,6 @@ static int gen1_typec_start_toggling(struct tcpc_dev *tcpc,
 	struct pmic_typec *tcpm = tcpc_to_tcpm(tcpc);
 	struct gen1_typec_port *port = tcpm->pmic_typec_port;
 	unsigned int role;
-	unsigned int try_src = 0;
-	unsigned int try_snk = 0;
 	unsigned int status4 = 0;
 	int ret;
 
@@ -411,11 +409,6 @@ static int gen1_typec_start_toggling(struct tcpc_dev *tcpc,
 		break;
 	case TYPEC_PORT_DRP:
 		role = 0;
-		/*
-		 * Like the PM8150B backend, keep hardware Try.SNK enabled
-		 * while TCPM owns the policy state machine.
-		 */
-		try_snk = EN_TRYSINK_MODE;
 		break;
 	default:
 		return -EINVAL;
@@ -423,15 +416,19 @@ static int gen1_typec_start_toggling(struct tcpc_dev *tcpc,
 
 	mutex_lock(&port->lock);
 
+	/*
+	 * Leave Try.SNK and Try.SRC to TCPM. With hardware Try.SNK, the PMIC
+	 * leaves DFP mode by itself in TCPM's TryWait.SRC.
+	 */
 	ret = regmap_update_bits(port->regmap,
 				 port->base + TYPEC_CFG_2_REG,
-				 EN_TRY_SOURCE_MODE, try_src);
+				 EN_TRY_SOURCE_MODE, 0);
 	if (ret)
 		goto out;
 
 	ret = regmap_update_bits(port->regmap,
 				 port->base + TYPEC_CFG_3_REG,
-				 EN_TRYSINK_MODE, try_snk);
+				 EN_TRYSINK_MODE, 0);
 	if (ret)
 		goto out;
 
-- 
2.53.0

