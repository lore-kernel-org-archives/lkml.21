Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720121;
	b=O+LMQ6/m5UDUxEvs92RrnrPV7nFxQ1A+gtTAD/Hc/mNj41ILwgl/3jOOB4C0Pc4bGuA1
	 rYOesvgZe1m7L95t8QYQXXAJ5MABHjZtwgu081UhF/7Rfh8ag0U31lXph+EE6RVcxaI2D
	 y7BB2w1YBeS42ZaDuNnQNEIJZXWZ3rdtJ0ZyBWtXik1W/e1WOkDUzdGyVg4EGAR+fDhOV
	 zklWDQDbEAaRzTxizBKMApdTZ8e8ywcl/X+iu1Fr0cs9DFyjTPDTOiatwsqSArrtWE00C
	 CKKEK63gSr9zv5+M4Z83mME/2FFa8O2ZMVfiQvJOfdWG7HShlZY1y/ObdGw1Nyds1zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=DBZkpGuic5YcE16X0bJr1hcbyoD0KZ8AASD+QVNhgNk=;
	b=z0RdUyklwiiDUmS4gEfYEwZh/j3Get6hgYzrzuo6ZBhjvAYuhN59WYw1eWv9ZiCTkU7k
	 YKjSEKgGY33KBSML+5H+yPwGCf6I8ImAd1uWsDumNdUg536ZjRhCXSMROAPsgOIzwm4OD
	 PUinHQ3BnwdgX4M7j8sX2ER4L/P4bO5p2SfB+Esyr2xG16YoMiMWzM4DLFNlNg9+HUIq5
	 YHsknEzrMvcU5wJZ0OxD//NQCTWAbQsOUQQEViDF0JC3LOmvfNpgEUH4e6Td4IUX8OSaj
	 pPR2t97087NJ4IhuQ8DPr/tL2ze85q9D+yBOj23ZGvPIszKl3oaAVNrUa9HwSnB5BpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tnR7FwxB;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65BFB606A6AB
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:42:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65BFB606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tnR7FwxB
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-50a3033c316so1910110fac.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 14:42:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720119; x=1798324919; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DBZkpGuic5YcE16X0bJr1hcbyoD0KZ8AASD+QVNhgNk=;
        b=tnR7FwxBma98PXSMOhyWjQBnYjFEUix5iNvdKINnlT0VKj5/CpgFUZ5U4iUqRy+OQQ
         OPrIHbqtels8L6iv0sl4ggaUdFM7gh0FWrjAP9DrxBPlPDOVMkAes6AcGRysvH2HzOA9
         b0z7qUX9LS4pyvyUr39HhmHTSYmZk2rk3/BRkiJSiHSkOYtoGX8X8N8s3i7C2JBzS5r8
         P5XIh9EHQ2JpRribnzCBBquYKSBjWsEQbiP9ZWWUajKOmT4RIvst+Y3E+I4LzCP/neRE
         qb6KpuFm1SKEvdkW8qLnBiN4McU5DEE1smKUVfnSgHtJNfYtdkbYJDe4BICcc5l+Ztrp
         o5GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720119; x=1798324919;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DBZkpGuic5YcE16X0bJr1hcbyoD0KZ8AASD+QVNhgNk=;
        b=iux6fqs4rMQqyO1ZWZ57mqsBSLdhwOlwefrm7cgIpMp9DwyaFQGZUnmcqTt3iwBZBG
         2fHX/PUA9hqLx4HYk9UWhgl2ZrE+YAxKvYyHmImEfxc38ouTtIL3rEfyUyR5WoSlVGmS
         Y3IYxlHmtKQJzgQx17DrBMyj61w+Pq8Y8sHFBKUUP1z6z4vDSJO80oP1kGDFW1bAAp69
         j+FXXKJp24CyNRnzcJWGKpMuu+C1dDCZZBej427nfpRmmJmCxRUjjYJ0Bjn4vpGY+yXK
         z4pRksEG5MU+Ko1PP2jfDueC1R4QL8UWVZkb9IZP/bTrpoz8JIAq4T3E+UKGRNkx4oxE
         73Rw==
X-Forwarded-Encrypted: i=1; AL+hErHaYpDJIYanhVlmyiIEUcyNVOKn9Jp5+9XHMZLNrEiPjALVrSeCo2lrVBGFU8Hr60nDswikRhAyMDvZ7NA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFdRbQJ8SnTXdoiNBKiqRnt44dQSU0AwPGbw7UJo6YF2GPrrA9
	ObfctUSHZHA6W0cUcZnGhHi1I4pVnvArhpBjPHJnd6Yd86Gqj97Oa+XY
X-Gm-Gg: AZFdTZcXoR11318rdNyXCzo0XBDMGrUuhTIM5VlLxj74A06BurEJiM+WKGQGVyFv6jN
	12/DKBQogFkvfVswoooUNdoxa06+9N2+qf8AJrLglTYFxqprwYZ5D4J6cbNqqMqMcbVf3GrF6mH
	nULY/1OEuCxYJdfaAwsL5dkeWPdrJrkyd7RuBtMFZ51rXUqxY9W6EL4JnR9a2hgYiKc+0pAS399
	P+umigfwvyIG4rn8RhD0c5fgjTcB76e1ncg5auU86UDhk+IWmR7o3kGo/OMq/wVORkCQw8NON0i
	U/Du5vQSzrUYlPW05/AITuDA07ADv9I2MJ9dqhU2Xa6H8C2bDzZ3tDddia+wgzRoaOieGVE3SPa
	t0ZiTAz91oVjQFrDmbta848WSm+0qY1+Oym0zpI9SNbbxKqoefmmlRAImzv7p4ShPDLm/6TvKHo
	oEuBomOrdSytlT1OpBHbzpksXXSDMfhiNiDZnzIcH4ymtyzb/8GRsUWJXyRT5BpWvYI3DxuOoci
	RIzx2e68jRx4aTieum9i+PlI3CFGinVfo6UdXXwG+uX/UFLTHudNZrRFKJ8qjrqpufWzsLAdTGf
	uF8pR/AVoTEHd/m8k7/flPUhUsdBueh8QXX9b7jKSJ7Ao+hGtbWJxgQrfMuT8SELPomYPeFMfZ4
	lOML634NNcbp7Qc6C2T/ZSkrRt5arpuXblkExHJLhsHXPqM5iL6JQ8GnPmndhC4UdL8f0++cn9Z
	/4uxmW7vSXz7U6JzB8AxnhTucWdD9fdV9piZGcO5fiYVpA+f6QgH5iy2kosMcANQMireUqUn2DZ
	R3Y
X-Received: by 2002:a05:6870:3276:b0:47b:df9f:6c0 with SMTP id 586e51a60fabf-51219ed0778mr2280014fac.4.1797720119474;
        Sat, 19 Dec 2026 14:41:59 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.41.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:41:59 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:42 -0700
Subject: [PATCH v5 11/25] i2c: cadence: Reject input clocks beyond the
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
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-11-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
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
Cc: Michal Simek <michal.simek@amd.com>
Cc: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa@kernel.org>
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-i2c@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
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

