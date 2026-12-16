Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430638;
	b=IBDbBOBbccZPnw2/aC9BxZpHVh3hsWiBXMXsF1hjWre34oJCKogrysbM5/ZiWSVM3+B8
	 wUXP9FWOCr+kIV9RFTEzSbebDZmTEURjRkRZYfhT78KJTK0ckNovwDzQtnJ3oQzvbDrKD
	 JNpQTDNpiVY64z1ivM6o0I6AoUCMyks0QP3vCqTcanb8yDYzUJYrWqkQuTRGbFSCaMSy7
	 +UxRpQ7hbqB8Rzg8/31hp40Hc2fmVmku6okmdQaaQlxg13Zivkyk5R/x2qYhYBjtVjPiG
	 EiU6uzIgIfXw8DlUbuFXu+mgKTomczghOAkHL2tWcdrU4rA9KNEcbYttb661ma21MTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mOOWXuy2FuzVeev3aq0McnAdhnX9ycDwtRSD03TdA7o=;
	b=TB4PgWVOaU2Z6P1tQ+Fz9/oJ8WM+Xj2Zpoo41ZmO60wo26cubcO01wDIFVxkNEzx4eun
	 gG/6dQLTb9MzLsN5Ja0BaAaQgzj+c6PDMd7rswriDdv40+fxasIV2W3eSNr9NWS+gFzdc
	 TJ+f2Xy7CpnvbiIljfXVD3jGelF7TJ4+j/yyRnCiewkZ7C6Gjd/LOYirkeAbMPvXNwh+j
	 C8VK21f6X5p8Nw4Q3H7IInYC1Ttc/7xLJ6rMbXz95WW5prCfaYWxfNGxHPBbssCjK6UvK
	 PPB0cu2TuucaajepcXiiRaTAceCgfM7/1egBcEIKWV1yRIMcck2oT+gSpZPVsgIxSbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XUXpYCzH;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F533606A32D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F533606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XUXpYCzH
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c566b9e2899so186898266b.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:17:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797430637; x=1798035437; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mOOWXuy2FuzVeev3aq0McnAdhnX9ycDwtRSD03TdA7o=;
        b=XUXpYCzHlWjX909wG+b+xwpVAuOU9RXYR/rjvpTJXVvKOXbjzsQtUMONj0YDEs+Bst
         tGfz6k6LQBeZLlyuPUCV/NrsIOe/XVQUu6HY1CT3LcYrBPTojGaz+IvaOXeF8gGR9A6Y
         sAy8e3185SuVpTF2x+Eqby4FJnWH5NQAN3zPnw8sqdsgkrluAtm1f0Swp+OwmQY/0HQN
         QneebVBD6kTYf9BU3K+cJ5K44iYrJ1QyVMw2qpPAdzR4TIreHTp9YVVMljVFypCz/hkW
         lwx5wr2kTGicFkFGVAXa6ewlQ1x+p+CBT4RXd1P9+9XqdcQFLk50jQnG2r5MzEMfV9g6
         DJHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430637; x=1798035437;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mOOWXuy2FuzVeev3aq0McnAdhnX9ycDwtRSD03TdA7o=;
        b=QVETRnPn231eUkO6JRa6Y8ZtC68ArR11v5hFIerGACUrE3SS7rQPdoAacz4SQZlgiH
         WWQIeBZ+lH4sap5tEjkQOLg+MvkTwRMTP7iq858+uTimt4izxFzCgqXRMsbo2+ug0EXb
         t2CpYbfrocOczp198opCbvaPmTsNZPWzWiHYlhAmtMrsV0fYr5WF4fFBXAFYGbmfiYGB
         1i2MAUemLbvTF4s2lATpUgS96j8eXW+tI/4wSrULjaeZG7hysAJCarPnzVMDZXPSnytF
         OBmpdsYSuSuh9e+zdPqd4B1okJC5f9cb+NPZNoVcJ6bGdZ7LBfZuwN/VvVvoSViMICwa
         X9gg==
X-Forwarded-Encrypted: i=1; AL+hErH2CHphYV/iQJ7Tw7S6SCD8/JnzhY+CDo4yDDaxqQj4AcLMo9AC3aTky9t1al2RYzaUcWjILUp8YUFdB74=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuyV3hOS//voDQ7Nxjqbd9/tJ2Jl+Cy4H/QwLEEUF8in+33FAc
	MExR5QiAU87nLpnfVf15tg0d4jZSlpE1+skPhqmyQgAyzgx0HgQUUHbFDQB2iCA/3UU=
X-Gm-Gg: AZFdTZcksfT9Z0OODBGk0qYLtHuh5XO5vgPerNMPFhK7Uzd0VE2LWZ1fWN/JasZAR/F
	7wl77xWL9Q/9+bjtyPj6g/DY5kB2ca8axu9w5PwH1nRTtt+uP/c232hV1ca++BVlAJPTGxsg3Kt
	ZbLmA+tL0ziBtWjailye0lbv6cx8JQyXDnIl4sDDz1cym6kvM35kBKCMlDCDG9VT7WXAsDe74xA
	+dtcyUXnH8aERZ11zkTXW4l1QHEdH7saGFctKxa8z4c1Ob8pJDCsnTpuyRkZzKH7lqYEjfgvIQs
	+uPlpDCqzS0m8r1EnIClILfWNqYyaq12WiIPJlPJaL9zpJjUJVymdpkJulv54hwUunBBrjZu0zQ
	WcX1eLMzV4fQYiDAMfu7BtjhbqiGrtzLwsuleuhX5ughhEHEfTuG50TjUK2tBC2RkOtBHglQbCG
	CzlkjxqsAhwWsYwT7T5dZrD8uVDZCne+FDjbGX1ODGt3Qd1H+SS1cpyUEFGqlnLxgD2OQ88MM9m
	14HVBxCzVpgE6UPM5ZPzd3JJbFZfqVyIDC/bca20KiBxG/O+mgYA7eVp1lZQUWck9bAPGCmV218
	9iwJw5w62iKs3P8eCqBQ7EdoA5c3ikdRTcDyzhw8c3Nga+cOg0rZ7/0iXVR2UE78f5bA5DvM1+/
	a4nolS0m2JT9NKEsqK3PZ9Jt76nejXLKf3DhFsxY=
X-Received: by 2002:a17:907:86a4:b0:c52:5592:14c1 with SMTP id a640c23a62f3a-c566e61ef51mr255673566b.46.1797430636661;
        Wed, 16 Dec 2026 06:17:16 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed0da1sm85262166b.61.2026.12.16.06.17.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:17:16 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 16 Dec 2026 14:17:00 +0000
Subject: [PATCH v2 1/2] mfd: sec: Mark s2mpg1x METER_CTRL2 as volatile
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-sec-acpm-fixes-v2-1-6f20d64def7a@linaro.org>
References: <20261216-sec-acpm-fixes-v2-0-6f20d64def7a@linaro.org>
In-Reply-To: <20261216-sec-acpm-fixes-v2-0-6f20d64def7a@linaro.org>
To: Lee Jones <lee@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org, 
 mfd@lists.linux.dev, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

The meter regmaps of the S2MPG10 and S2MPG11 cache the METER_CTRL2
register. METER_CTRL2 contains the ASYNC_RD and ONESHOT_RD bits though.
Setting one of them makes the PMIC transfer measurement data into the
readable data registers, and the PMIC clears the bit afterwards.

With the register cached, regmap doesn't notice that the PMIC has
cleared the bit: it skips the write when the bit is set a second time,
and reads return the stale cached value. Measurement data can therefore
be latched only once.

Mark METER_CTRL2 as volatile.

Fixes: 5338709089b7 ("mfd: sec: Add support for S2MPG10 PMIC")
Fixes: 3a17ba6557e2 ("mfd: sec: Add support for S2MPG11 PMIC via ACPM")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/mfd/sec-acpm.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/mfd/sec-acpm.c b/drivers/mfd/sec-acpm.c
index dfba9e08e09e..b62372235a88 100644
--- a/drivers/mfd/sec-acpm.c
+++ b/drivers/mfd/sec-acpm.c
@@ -187,6 +187,11 @@ static const struct regmap_range s2mpg10_meter_ro_registers[] = {
 	regmap_reg_range(0x40, 0x8a), /* Meter data */
 };
 
+static const struct regmap_range s2mpg10_meter_volatile_registers[] = {
+	regmap_reg_range(0x01, 0x01), /* METER_CTRL2 (self-clearing bits) */
+	regmap_reg_range(0x40, 0x8a), /* Meter data */
+};
+
 static const struct regmap_access_table s2mpg10_meter_wr_table = {
 	.yes_ranges = s2mpg10_meter_registers,
 	.n_yes_ranges = ARRAY_SIZE(s2mpg10_meter_registers),
@@ -200,8 +205,8 @@ static const struct regmap_access_table s2mpg10_meter_rd_table = {
 };
 
 static const struct regmap_access_table s2mpg10_meter_volatile_table = {
-	.yes_ranges = s2mpg10_meter_ro_registers,
-	.n_yes_ranges = ARRAY_SIZE(s2mpg10_meter_ro_registers),
+	.yes_ranges = s2mpg10_meter_volatile_registers,
+	.n_yes_ranges = ARRAY_SIZE(s2mpg10_meter_volatile_registers),
 };
 
 static const struct regmap_config s2mpg10_regmap_config_meter = {
@@ -336,6 +341,11 @@ static const struct regmap_range s2mpg11_meter_ro_registers[] = {
 	regmap_reg_range(0x40, 0x9c), /* Meter data */
 };
 
+static const struct regmap_range s2mpg11_meter_volatile_registers[] = {
+	regmap_reg_range(0x01, 0x01), /* METER_CTRL2 (self-clearing bits) */
+	regmap_reg_range(0x40, 0x9c), /* Meter data */
+};
+
 static const struct regmap_access_table s2mpg11_meter_wr_table = {
 	.yes_ranges = s2mpg11_meter_registers,
 	.n_yes_ranges = ARRAY_SIZE(s2mpg11_meter_registers),
@@ -349,8 +359,8 @@ static const struct regmap_access_table s2mpg11_meter_rd_table = {
 };
 
 static const struct regmap_access_table s2mpg11_meter_volatile_table = {
-	.yes_ranges = s2mpg11_meter_ro_registers,
-	.n_yes_ranges = ARRAY_SIZE(s2mpg11_meter_ro_registers),
+	.yes_ranges = s2mpg11_meter_volatile_registers,
+	.n_yes_ranges = ARRAY_SIZE(s2mpg11_meter_volatile_registers),
 };
 
 static const struct regmap_config s2mpg11_regmap_config_meter = {

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

