Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678458;
	b=jhvLzM9ZrgzkYflbzvBNEV4jmITXdk92F3IEr8ockk3VmXuejGE107U3xP/h21WdL1zd
	 O420+PnJ6wT2IFNVWjLyWcmjFJ0Ulwz0+tp03xhledmA3vKRTzb3SC6RbsD/QyNFnCfoU
	 yRAuhofDhaCIWEZGIUZY55krV36IqyDEmztPe5lxiUuyogspr5Ef3JblzliQNd1Sg/Cz4
	 xSl13ZME0A/8ZiGu2/IFhB+pl52kmLqTJpvPGjUKpYjqcSHXMVilOVCdFA4hyBLOxqO0W
	 CEj8W4sj2kGn0YqxrnZ26XSmVEtFY+z6ROx0detnNgpzK8Gke+97n64t60aFPJOtoXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678458;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=gxEWDRadV+qGpFzHaLIdpgYY8zv4sQCi7oA4nAA8fNc=;
	b=PNwAXFjYWlQr82ry9nEKjfVeFmKUSvG+5THz4VDI109VXk112NuAhDpTFKnThMyP3mEV
	 1gH42y1NMUZqAtKXtJHCFEhL2xqHqVStSfeHQE0C07B+hj+3Mzq445b9XbchwVSL+Xtzq
	 wGP9ZUQ8h1TKmrgk2t3mX5E8rZiy55KE57NFGuXdZFYXzkdh5RGAHGNIOwO5lSTtkbDdg
	 fgfdOfgqyCFxlWhZzbBXxGjeMUbJ6kIMiRj/nyA9/phyqYTQhb44nxjS+cIRDb/7UYo5G
	 qPG21gr2wnsmgBi24OWUH+hVEK51K9OQbuNU6TbB82ILSKlztPncJm2Am68063UKWjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QhsNFBGT;
	arc=none smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4C15606A6A1
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:54:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4C15606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QhsNFBGT
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-59866350c72so587802b6e.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:54:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678456; x=1799283256; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gxEWDRadV+qGpFzHaLIdpgYY8zv4sQCi7oA4nAA8fNc=;
        b=QhsNFBGTOXM6l8U2ud8cTpZdhzx+jqgE8L1ZQeOx2vfeOA8BuE2IvTSb8un4bJQrNl
         irScMaYYXjgunN5jRfbJ9ch+JPIbWyjL0nQYKgzZJ90MJK6sZTfN3g1szL4cte0vA9Wt
         Uv1IfB7laf0iWIa/IK3vLYuwgw5pel40CQrqzMOVG1AqH/boIul9c+sMM6prbu1dTKOt
         4ecCuNPOkD4YpmYvY//SlRLlzuSidfBCrZspmkEeARXipHoVxSrKx33izWmWZIm74N6e
         ATCKcDnvto7xmOyFCmcnLpYwSJPpuUwkWrupfkZqnz3xDQS391Btz3/tVWTgmmawPbFl
         PaTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678456; x=1799283256;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gxEWDRadV+qGpFzHaLIdpgYY8zv4sQCi7oA4nAA8fNc=;
        b=ZCIyIIM0K8+ZhdT/lRETO0TowNV9MgboIrb9loe4oahMSvbYC4TpETghZFSomDxEyT
         KaKSJ8fBBnlP8flWHEcUumw+RqThuBjAs9TFP2QXOXtpwb6+yhXdDWQNGjo2CsrJM/lc
         Oum0aMDJTYpXDZfGIrAJnL8pPVPxEVx+L1w6krgDe+dk1cYh/nB6G+HAf3ufD/oY0ZDp
         zm/WwqnEAwZ3ci/l6RTthMgbQebEOognF5TqPL0zJ3RMgAM/kwabB599nUE359fIeHsC
         qQK0EbjndXF2RaNk1BS7wNP3CHA3QLV26KPMEehjKPYGNvBRJlQnl6h7uzwIggV7l5L1
         iABA==
X-Forwarded-Encrypted: i=1; AL+hErE3/xV77yjl+RkaNoc5Ad6UJtDwNxItTm2BuI0bE034Z90otx2h9dHbV5P9rzpY6HSswPMqHwoEXEF5dC8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGilcVWYIPjHGplJj/bmicqykDXjeT7fRDNTDFLCV1Nb2au3Bee
	v8hLBCBFp6ZEFGFTCEAPclfwf/iTI53aYkWHbTfUyjudsrVg2I4TPZqC
X-Gm-Gg: AZFdTZfrFdNMyqvTjovNmuAtnXBxCy6bABaWaPB/eM5GB6/qV5hwMyyjFsP3hSZRPoj
	z6zoOXmGz1C9fxoILAnP+ezEZM2SuSXTdD10Piv9tEOpxg5cPQ/kuRKzfHCXbWiqdLq1gLlO9xn
	jbHHFnqUCUAXrubLSw53XD+5dtZQywJd05QM4t76x9fhi/7aCpvSlc40Pr2EwyvxOFW2zEr/kAJ
	4ScEkSDk3c7OB+Wsbq5nF2PcPfvYMTBQw/UToPfJdMWhyYnjb2MSMIXhRBpOyr1eJiJ50eLF4Tc
	BopHeOJrOCZaN21NNTe0wvSpqoOdQbAmR1SorOGqNqw1uyV8JJA5zgNWs57uZyJTIROIz/ZPUgV
	xi1n2j5dOLBegsrkKOjkUwSLxBw5Y24PY3OSyJ0xbr2fYFZXGlGN9Jo0U2USMxii7r7XGLTKLmF
	+m4fXo3gnmsSBiviJ1OwCweIu9oN4wyFWYsf5mFaAHjImceVhTvS3AwBTs19FLdQ3rT04XAxrnz
	iq6qY7W5x8Z4P6plq2A8ad57AHbWpKBvtLj2ho0Ovg6IKqUC0HMhEe2kOZqErF7bZG0Xdk43HOE
	Yg0GWu/N/8Emzi677QkSqi24DJWW6KY/hpYI9MQwn2DtiTZ/kGhvu7nW7XsWjQ07BhDVxa1NR7g
	rmqBjDwgbQk+qkGTjwPot6+1BBtmedzwg6W4yCbIn7sRtVba8n1o9/nZWpPg2rvDWt4HlprZaXA
	bMM61wmlNK7NovlUtzPxcF2qaKsTxn1AWAcHBn37e8LLnv7A7K7T8MRRIvYxEDIpuH1/BMSLvhU
	FU=
X-Received: by 2002:a05:6808:2203:b0:4b8:46e3:e223 with SMTP id 5614622812f47-589a2d2b1a0mr17993131b6e.15.1798678455816;
        Wed, 30 Dec 2026 16:54:15 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:15 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:38 -0700
Subject: [PATCH v7 11/25] i2c: cadence: Reject input clocks beyond the
 maximum SCL divisor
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-11-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Michal Simek <michal.simek@amd.com>, Andi Shyti <andi.shyti@kernel.org>, 
 Wolfram Sang <wsa@kernel.org>, 
 Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>, 
 linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org
X-Mailer: b4 0.17-dev

With a 56.4 MHz input clock and a 10 kHz SCL target, the controller
can run the bus at 2.56 MHz. The largest divisor would require an
input clock of at most 56.32 MHz to keep SCL at or below 10 kHz.

The range check rounds the required divider product down to 256,
but the search rounds up and finds no valid pair. It then returns
success with both divider fields set to zero, selecting the fastest
bus speed.

Compare the input clock directly against the limits before searching
for dividers. Reject a zero target before dividing by it as well.

Fixes: df8eb5691c48 ("i2c: Add driver for Cadence I2C controller")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Michal Simek <michal.simek@amd.com>
Cc: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa@kernel.org>
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-i2c@vger.kernel.org
---
 drivers/i2c/busses/i2c-cadence.c | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/drivers/i2c/busses/i2c-cadence.c b/drivers/i2c/busses/i2c-cadence.c
index 0c6887da47d1..336e25ad2fed 100644
--- a/drivers/i2c/busses/i2c-cadence.c
+++ b/drivers/i2c/busses/i2c-cadence.c
@@ -1254,18 +1254,13 @@ static const struct i2c_algorithm cdns_i2c_algo = {
 static int cdns_i2c_calc_divs(unsigned long *f, unsigned long input_clk,
 		unsigned int *a, unsigned int *b)
 {
-	unsigned long fscl = *f, best_fscl = *f, actual_fscl, temp;
+	unsigned long fscl = *f, best_fscl = *f, actual_fscl;
 	unsigned int div_a, div_b, calc_div_a = 0, calc_div_b = 0;
 	unsigned int last_error, current_error;
 
-	/* calculate (divisor_a+1) x (divisor_b+1) */
-	temp = input_clk / (22 * fscl);
-
-	/*
-	 * If the calculated value is negative or 0, the fscl input is out of
-	 * range. Return error.
-	 */
-	if (!temp || (temp > (CDNS_I2C_DIVA_MAX * CDNS_I2C_DIVB_MAX)))
+	/* Check the input clock range before rounding the divisor. */
+	if (!fscl || input_clk < 22 * fscl ||
+	    input_clk > 22 * fscl * CDNS_I2C_DIVA_MAX * CDNS_I2C_DIVB_MAX)
 		return -EINVAL;
 
 	last_error = -1;

-- 
2.53.0

