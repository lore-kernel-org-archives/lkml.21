Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845737;
	b=D+o9U5oE0NkFy/hfbeZym5sy73sI8DEc0nAAcUfczySa7dJ/Qo/a0+FcrIvRI3dU9CDs
	 w8CKUp2oPYN+k9pXsdB0ekhvLxP046TFAQFZBRiEgj7Obv9oirX7pzvVgD/++WRNRZGCG
	 KbMu97hKvHGzjt89bjCpit0G8exalA64opjjza8t8nWfKMWGWEpfLsC+yFe4OFBXzP6dP
	 XWqPagDVDwXpAIUpNOow5OgIJ+rfifLB90J5xyQJ/IaVAugYkw01fWWkdf8Xvo5DijHXr
	 LtI+pYHdqntd4HnCj8k6dR7YF9MoIT1tzS6xm8k6AAjTTaR3WhpkMTLnbPU9iqYAcFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zZA53MtPEHcj3o6BloZm+5UI+OkSwpXbe+4F2MKXQP4=;
	b=V7eKpfEPJFRYDgmOsiSMKP/msrOiG29YWKzX4hb+wJlBsoAIekJz6PF2C2gru0qqdRoi
	 15b3bnhg7PMHApbNzo6AAU+5RSiV7mBz/57iD6b7wdQzEaKSeKX6+JGpbU+uHFmukzR6J
	 ScqtITJd/yH1HRu6mNUbfKiOMHd8nsbZcIUWB49fY4TlbwFYouWwzs7NlCW4UMaEPr6wm
	 Oor2WJKhGogEAh5KN0uS/wzqK09rbuFYOPItmTUWBop4hvDulNpONB3i9pDmOlBVc+Rn8
	 0Jd18ubUyZl8BXO5sYHSLK+twWeiZv5DqZ6TFj+d+rwYeqf5yPemKj6yE8paGPm7qRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UO3tTyw1;
	arc=none smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74056606A6AB
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:35:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74056606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UO3tTyw1
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3c052d47e9aso6923711fa.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:35:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797845735; x=1798450535; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zZA53MtPEHcj3o6BloZm+5UI+OkSwpXbe+4F2MKXQP4=;
        b=UO3tTyw18fU5nkWJIZtmh+QpZ3DGTpENnD04uC6aWVHkC17VEI7+vhjx/NyxbHYIk7
         j7zPHY3ST+P+Sqsx5prJ6RrF+dCA0WK8/Bnpz8AqKljGxL3xryOSUITGxaHkFkNdIij6
         4qM60L1uglvcFvPsptsdh65LwiB4vtOCzThhp6Lm7wpyBS2RiOyNg/i+5GDShH5VvsaC
         srr7Ntd68hIkNX2jYEddq1ns7gFJlkoag3hWnWF8z801HCF/f6AyJltuyc8PnfmiJJFI
         pVlcJk5068U6++PowKW3tsx22CZb+Sx+7iXjYWikEkuwajJKuqEHVsmGqXRieEcBEIaf
         QDVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845735; x=1798450535;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zZA53MtPEHcj3o6BloZm+5UI+OkSwpXbe+4F2MKXQP4=;
        b=eWQ964qE7Q3i+7MKpT74wzT1A7g+G7UK4qqm2kmynVKbLt34QaL6twG5oP2tW2iyV2
         /Y4gwiMH7ktil+fdON4bW2/5oIpJ/HuZWbqy4JalO/NQfBsyvs8AufPGIcmoh90y7gud
         bkhbigOgweigXepsfXpr4CuvxDayrINhlCwa/S9GAG4PPMr55lbx1akInkR0ntFKZGwv
         fP/iPIbOCdn/agPJY2CVhJQ6oTWiW6dTPKt7WN4DW8rkjregIbADkM82VIVaHINmTx8E
         S9w1xMQ4kcqLjY+zntpZINZNmdPkmuWGVvjcBam4CRmcdfKNrR9+QVW0XTeTYbgRbgy+
         N7rg==
X-Forwarded-Encrypted: i=1; AL+hErHW2KxvqnMyompVHT/xyEZkYiNWvawEy7jnhF2SPlcgz5jPmfHI0kNbxfPZ7tSOTDgq6xhBGNIYtwLSMDk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbCWuVfF/EdKeTYS+tRyamEdgc3rJsVaCfxbkeOxi+sD06ZKRc
	pLD8m3ogZz05W+WkjN+G4GUOyuD8AAuNW2V2llwFCFYIUlvukc9XaAps
X-Gm-Gg: AZFdTZe6yg1UulwdVm98jeeEW7GBvFhPBvRTlwdPec8ty++sdZ/coPsQ7apkjgUjkJX
	/gx3fGSzZvNIV6TDf42s3j5UralToJpxM/Gy/zpaUzv4AP+pM9zzHpyMnPyf3bnQRSlRxCmz+E8
	/TdCTfn4+PgtEDz2VTu2o+oo4vGNxcq6p1jZLQrY65SfeZhmotEztFGCP9N9lmvDtpHs5vG81Fo
	QpZ9cKDqnR5SEzD42GyK3J76cX0KAuXdz6tvqun5CxKvpSMwN9QZTF/GzBjrNATUTtAThc5iClP
	v0Otnu+6Lsxcr7IpsqJZ758B2GMeLqqLrEmKTTovBXUO9iNQgsc3EVyJolFsop3bhnpjZczwDGh
	JUlOKFo7LFaBoopOcaZxuKEUnKca3cUzE9WgSeUKzz0zGNZq/5IKBynPXoPJZX4Xjcc/jdgFWyY
	hfioSiitzO8WZpCsBwV9MBaKpTa8K52vpKUAcbMOEdUhLkZvTrKrGQ6Bbbi69w+4eFI+0K9KT7t
	7YTkx5cLDVnJd8A9Fd6padGUOrtLz92HXkApvkRC2FCjIBgaI2XTt3bT7WeUdgiehHwaL1qYMkM
	azN5UN1mXn/BaqFtkyUx36Adgwx/7bkMmPvmR2jfUycjwhDAPW/O3NqHrgtLbt3Wr6krc4pBnxZ
	rwGsPgCYSLomZ4QAl2wn1S/vmF2d8smEFZeaG7WRM2EIPYBIhzxNPzU+TPc6uSu1UQQFG5pgAHq
	pOQwI6QpBbHS0HAa++vkJAPNVRTQfINBNzZF8FaWorvcHr9zr0Mor1
X-Received: by 2002:a05:651c:a336:b0:3ae:7d51:5e5a with SMTP id 38308e7fff4ca-3be7e60ce34mr15145491fa.26.1797845734401;
        Mon, 21 Dec 2026 01:35:34 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm17744891fa.7.2026.12.21.01.35.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:35:34 -0800 (PST)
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
Subject: [PATCH 3/3] usb: typec: qcom: gen1: Use the 20 ms hardware tCCDebounce
Date: Mon, 21 Dec 2026 11:35:20 +0200
Message-ID: <20261221093520.3310571-3-gabin278@gmail.com>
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

The gen1 Type-C block reports an attach after 120 ms of stable CC by
default. In TryWait.SRC TCPM waits only tDRPTry (100 ms) for Rd, so a
sink is reported too late and TCPM goes back to toggling instead of
attaching.

TCPM debounces CC itself. Select the 20 ms hardware debounce, which
the downstream driver uses during power role swaps.

Signed-off-by: Andrey Derkach <gabin278@gmail.com>
---
Tested on top of RFC 06/12 on the Xiaomi Mi 9 SE (PM660), connector
with power-role "dual" and try-power-role "sink", with a bus-powered
USB-C hub (Rd only). Attach report to VBUS on:

  06/12 + 1/3          1.0 s   TryWait.SRC times out, second toggle
  + 3/3 only           0.95 s  PMIC leaves DFP mode in TryWait.SRC
  + 2/3 only           0.63 s  attach reported after tDRPTry
  + 2/3 and 3/3        0.54 s  hub reported 41 ms into TryWait.SRC

Charger hand-over behind the hub and a PC port (sink) work as before.
Not tested with a dual-role partner.

 .../usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
index 9f473175b100..8c722ae9a406 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
@@ -76,6 +76,9 @@
 #define TM_IO_DTEST4_SEL				0xe9
 #define PBS_CRUDE_SENSOR_ENABLE				0xa5
 
+#define MISC_CFG_REG					0x52
+#define  TCC_DEBOUNCE_20MS				BIT(5)
+
 /* Interrupt numbers */
 #define PMIC_TYPEC_CHANGE_IRQ				0x0
 
@@ -515,6 +518,16 @@ static int gen1_typec_port_start(struct pmic_typec *tcpm,
 	if (ret)
 		return ret;
 
+	/*
+	 * TCPM debounces CC itself. With the default 120 ms hardware
+	 * tCCDebounce, an attach in TryWait.SRC is reported after tDRPTry.
+	 */
+	ret = regmap_update_bits(port->regmap, port->base +
+				 MISC_BASE_OFFSET + MISC_CFG_REG,
+				 TCC_DEBOUNCE_20MS, TCC_DEBOUNCE_20MS);
+	if (ret)
+		return ret;
+
 	/*
 	 * GEN1 exposes a single aggregate type-c-change interrupt, the
 	 * handler re-reads TYPEC_STATUS_4 to find out what changed.
-- 
2.53.0

