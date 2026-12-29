Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506109;
	b=2j3f9zr7DM7tynDitjhhoJiWy1NiVoxCmpkHq0GWOPYxTI8XNlzSz/PejiJ7/6pSyS3E
	 55w8LjfP8/t3OwnOq1fwy7kGSIJu4Zd1fL+oNhjVgl0waTXeBBcLph/p5D9hntWpMY75C
	 rOin2TU16MEjG4gwNlpsy42epqKyD8SVvoGRQQxtKG5pBx9xxhh/hT0jfpf3jRvKjZJcb
	 bsau8aM5lo+tto1JVmnYOMTbq72klMAOlpVke++BC24AFnZzoFMWOwGHZiJarwvyGVdyk
	 0zqcZ6FlBjjibyG72cWcQIMLVqDHVlPLUCtAlFtiaFmd780JrMDUVlwrUb94oHpeK3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=gxEWDRadV+qGpFzHaLIdpgYY8zv4sQCi7oA4nAA8fNc=;
	b=UlvEnV8yQIfD1J5Q1gYtns+JB8xUDI0vijekPsZC1yG8815U6uuNSJr0SAKtbESi47h2
	 P82/iFdSq21Kj6vVvUokpJjVbe3mX6T2fNuDM7jvlyLPwsNI3g3Fd9oukYRO24ndNSZNA
	 tPCAqioeZIBsHTj8si6SSXsUQ8L5BaSN30NtTzTYECDdreg/SVVHIuK/TxaMptjjWsAyK
	 CcRo9eortwnfl1xN3DxX2+fhsV5pETQFVv008bfGtdsbcHUNwAJArUdIFDGJLczlnGPT8
	 iYfoTXK+4ubVNt3+7DX1Kp8CiUu0M8b6RF6aFSQUy5OlooOAJCPNXf+WtSaIXydn9vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xk0DMI+m;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0490C60A261D
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 01:01:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0490C60A261D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xk0DMI+m
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-6b8e2d8df4fso3359794eaf.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:01:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506108; x=1799110908; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gxEWDRadV+qGpFzHaLIdpgYY8zv4sQCi7oA4nAA8fNc=;
        b=Xk0DMI+mrkhGGPKOQtTseYSWcna8ZqYkVmtceDewRlp5NRxYMrLOXFuvmzD7OnbvnZ
         GTYBuR7D4tOca692T3fNQr5ujkhsBmgGnXinnfLoWQ/hDpoVxAjf6j6SzCoaYL9ovOGv
         QdZAjLj79H2TNxwKbVC/QSgBK0PBbljBlTQxWhvYPev8wZqgyRWzmS3eTxaL7Uh1DjqR
         dcLVBuoz3MS2/WyPImeM+PI7QoozqlKCoMNN74K1bRI13eQwSBkC1mDDGsk1usYuCnb8
         r9wHgMYzQ1FM5tePD4k3eFq/d7OLRNjKFcrqDvdAQSm+u30twVsmQmV/0B2F8dLz5d4t
         O9zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506108; x=1799110908;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gxEWDRadV+qGpFzHaLIdpgYY8zv4sQCi7oA4nAA8fNc=;
        b=MRTOcSPZk9LKQi5LivBPH+L5MNGxg91qOvvlfpQHXgL/18LTdFrcHfGfaDGz6vqhmI
         oxwNYYfQtlyiOVtAa6Def36/zlgu6NpodBH4xW35HHwh1oLzynW4YrrWtskbu3z6b9cH
         uasUCF+70xU8bhrEoUJDcUSRMxdQ1Y1J6f+6Q2cVatmz90gig+I9XwlIOKlDRHdMBSVL
         3eGE1tlsEBcQzntgyxiPDIJbS7VWmZAclJiGQFkFmCu1ou01UwVGbMAdklOzvwwLoJzZ
         XBJV5Nyd7zMoeC/DoUeNq78QuWrm98z+Aq87pj6cLxwHWzrXuItCrYloBEK6e63nrgiH
         k6zg==
X-Forwarded-Encrypted: i=1; AL+hErFCTzYw6NwVkqcIQzHaDFszxdRx3uKngg8Mi9nBs8JaGuPXiRhS6d8xcjRMoMpFWCraTuwlKVZN7EdXBzg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7Wtx9IjIUsVz/ZalxYYsyK3+FJ1xGtnUhM4FqGN+hRNWO8Bap
	E88fMg8zyPFZmqIqg7/55sh9NfKrNMfO+9unpYc0l2dlFO+hZoSAhwkU
X-Gm-Gg: AZFdTZcXs98/2Sts1DVIZpJH3zgLhYyM9NuIfj/LiP80M8D1/cUAF/rv+fhIR9FCpYg
	veb6uSDgOZNtgqNSuBIjDrR17cWNukUZPAn2jJOlItnAfwiKTZuQucQIAVsvjZvsD3ibQQ2YpF0
	4htMfbxE3g356IXY7wdGOsBPK6hmhKO73u0uzp0ZiJvJsVgtYVCyCi5M37qWWhEomfBSn4eBBPg
	YR4CxH9pLVXeKM37JZ4M7rGYLqVBp1BLzkBcu9Bk08X24iomK+mzUwcjuuZs00qn+MmsVLCkOD6
	Q/kYq5mxfYqJuFdSnbMF8C/l247KKBI7JZxyDFLSCAVcwR7SaktB5vnSCXh2GnF5gvn/n6luam+
	gaFIGqpwcEYd124QTaaz6smbMsVxknX5/Ge8bseIw/siX+KGCb6yDMjSIGGvEaHX/fA6RuTXh1/
	lKUnJ97BwJxx3H7qgSbm0rqPG901L8dsPo7PnrCilRcpYlFw9Nz2y61YzqmUBGPlGlDrwjpovV1
	WG9jJaSjtTW6xNvdaNPEmFLq5Wi7aJbR7HroAMdSR687VR+8Xjp5T8vbO42v9Us7uXJxlszfxXb
	5Mr4Sx42HHRCGljKvh4+7J89UEF6nmzJHtEupUKXyBYHkXD0GvME+mtoYvriaFpM92PNLHgUBsh
	5sTe09sLyIfvCX86P/Ov/ozQvbMtBUVL0sTxPInoWREr6wC3NEaZZnjuLY0yGwardCiCZ4TvdGY
	G1JtmnUnyNiy8RNerJQiWhuczEJ54KD6N707efvNd6K2UXv2GDQYj8PFAPT6CyYK1/W47QZT8z1
	bSl2w==
X-Received: by 2002:a05:6820:c746:b0:734:6432:7828 with SMTP id 006d021491bc7-73ac400296fmr14736586eaf.31.1798506107898;
        Mon, 28 Dec 2026 17:01:47 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:47 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:18 -0700
Subject: [PATCH v6 11/25] i2c: cadence: Reject input clocks beyond the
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-11-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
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

