Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720126;
	b=08bJ4BxqUKYCJY2uAbQlCL5tZZJ6RPfDJXKcdEIwz7cqpqw4xgYLaHgU6L72Dmzw+vuj
	 yzMa7Z6RQgUG2NmC5vQwzE82FXdRQGZQOibzKFMuImIJ16ayNl55TqEK5j+NPOdqRYjFB
	 JbyqNKMF95P7XVVlpYwi4LD8QqbBX1FbOUnaetCSXjELRJON+k1r075B/SSOAICues5sh
	 5UwVnEIhHXYf19swHfDoGSfvlIgpChRQPmY8/J7igEAcKCVbsxCkbVPpH/cDN7sv0kbhK
	 5xE3i5k1mlGARLUMMx0a7Ip328NgffYQIU5c2VnxYc7E9FrbZ2pJzR43eD5xAvIQFHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=jcDyw41QkRewBxSHikZJiKc1QciUZj43pOSuGezMgy8=;
	b=LcIlmJ4Pm/tzu27MRWI5xF72MS2HYE2661yJjI+Hd3A+RghpHrIe7CpJTOJWLvPGzwCT
	 xcLjRY9eL9atWSN/UKZoIs8Hee3twcsgBXz3RIR+3XLMZyCDFyC08BzTO4b739mhJHTFt
	 oHUIcpqBetVDVcJpGQ9BTyPNS6Bwty19tdV0hEEYJ2zkqKqoPoUenyb2pXvCQMWhQ1DfQ
	 9te5+dOLZPQCetl3wtWLHyWp6o0OiYB4n7Z3/nE1u1FYFs/hN8tUAB/5zuKLgFIPqjQHY
	 WSNsmmrbv2qhaYnVQpWiLVOB+cpBO6oWmsBTSMxJPxyp5V1x0NqjxrR5q+st5Oi/58A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z7RjlbX7;
	arc=none smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB19260A2601
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:42:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB19260A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z7RjlbX7
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-50a5ee7e950so1484282fac.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 14:42:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720125; x=1798324925; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jcDyw41QkRewBxSHikZJiKc1QciUZj43pOSuGezMgy8=;
        b=z7RjlbX7B95XCIxXhbOBdL/9CBXbiunGl//6kVGtNGTQRpcwuRfcQTsDGh4w5uDiup
         74zdBHkeX2PbzilFNzn16uovbwG0lacopEtFcZiE8WFTmkVfGA/ZnNZ9NdmzbnobzOL0
         /H7Jqufzb+aRzYQaRBIuyvbzOoL7guPbzWPELgNG/yjP7C3MUDNfkudyeSx5cCi5SMfL
         +MzhyowZsiLJWhlTdbiAy8l7G1jQ+y2h0Rqgy3rKEMBAN/mUN+VJkxswGen0ELgKqruD
         mcM1ZYAoRzJjpGeyviuN/Myj51TcGxFnfZ3kFYVSfcYzbYtEtuovAl85lZZ4dX8dro3N
         oxYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720125; x=1798324925;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jcDyw41QkRewBxSHikZJiKc1QciUZj43pOSuGezMgy8=;
        b=mYX4HY2S13zGl6fjGtC7IFNzlvGwqxEqkUyP5albtDS6aHsUP0Asx17j2upgqW3AfR
         dNj5iZ+bCN/z8M75lQW3Qup2n0eLW9VKfshH9M/KVVV9ZoC5HE7DKDHAJwtTppvzV383
         s60DhLJ6oOyA0lRI0+NyFIQeVVn8moRVxuBU/21zdidtd7gM6MZ6z9qcVBWfY1H5DVAA
         7lsvGqfrjkJ+c6Fd/c2ltGXPsdws+8aGKwCSw3BJu9nydQA6SmDKslEZBY+0aee7olga
         LmOc+9hDDE/c1BNZ7AhK0oETg6wMn/PO6w1vGPXaqIzvQj4RO1m+Ux0phVC0AGmejils
         rEjQ==
X-Forwarded-Encrypted: i=1; AL+hErGFuicom9/GF6wf1jWZGq9XHlBNA9MuTZlOlyy/la7XbNoIXe2/a1j8Qiq0gCos4DJrL29JRiU3GoKy0ec=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+KzbOxfiM2F0Av+w2hJJYUlQEglE7X7oTMMJml22Fkkr9vPHm
	WRlzAZMdCzBzVXnZW/5yekfuAXHgU/Uh8EilYItzgZ1HC1OXAAMErS24
X-Gm-Gg: AZFdTZcIkJj25VKrdG+R37DrkX9dbvcjWNe7gKC3Z8XpjBftO9MXdnT1th2TN+ln7Gv
	Dp7U3pR2yi7XavFqbjcjcexEF8MeEeZH8P5jj+3Go0ki5yXaIY9kM5TAF98sPmsLsjwPZhf6pbV
	PNoVY6MjEs32KtgS+UxHdipDPXzpeSN6nhCzR/q7+QkUJKjhYY3lfX3TEd/F0pboZ1SO6lUCBes
	KirJckjAyqr3XrVo3CodiQ+BZcc8ynk2uFCWAoACiirUmersBdEJGMr+uK8mtr0Qj/3a+Is/KuK
	1MAn9BNByh0pfYw0EhbHe5wSdJa7VQHWVMwtAvq4RhsbWpg/4YfeLg/40ujZ+spn99Ws7L38+eM
	l1b0/+RGRNg5hLZqYsM8SlD6uVhgmQTquJyHLlnUUF2pv8XURHUKGWYjrY7Ppkq/9BLjNPJ4Syv
	VNIC680hdrjNj9iCCgrD1687JbMV4r1RQU2OtD1758NVHXS8rQM5iPJCt8DvhqjrVN7WLqUSxGd
	4hMNCtMg82wGbBK7BQURIix/eKXZXYSUZQXvimPX63W2HP8REc9Ce4ISw0aCpBUrL2eHp5XRTvC
	2KBBXlm/IDeOEWzgSo9IIIBP4BN9xI7ZTjK0rg25d5L8nTnHkGHJwGlemegF5a4CjUaIQBxursv
	Y9J+x4uuOvZs0F1vRuHccpnm9t0lvqRthW1gibdLEgmcMjexBqzBtrknyei/dx3db9TFx+89L3A
	8gFJ3XmWH+OrP/XSL//4qxzHvkrJ1j+Ab/kNUN4w9emWv9Rg/5cM3ko7FIsPsHWdBLjQYwJdgHH
	5Qx
X-Received: by 2002:a05:6871:c017:b0:4ad:5c5e:5e78 with SMTP id 586e51a60fabf-5126e437ef6mr1780659fac.36.1797720124694;
        Sat, 19 Dec 2026 14:42:04 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.42.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:42:04 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:46 -0700
Subject: [PATCH v5 15/25] i2c: rk3x: Restore dividers only for a prepared
 clock increase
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
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-15-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Andi Shyti <andi.shyti@kernel.org>, Wolfram Sang <wsa@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, Doug Anderson <dianders@chromium.org>, 
 Max Schwarz <max.schwarz@online.de>, linux-arm-kernel@lists.infradead.org, 
 linux-i2c@vger.kernel.org, linux-rockchip@lists.infradead.org
X-Mailer: b4 0.17-dev

When a clock rate increase is vetoed before the controller programs
its dividers, ABORT still enables the peripheral clock and rewrites
the tuning and divider registers. An earlier notifier may have vetoed
the change, or this driver may have rejected the proposed timings.

Reject a zero input rate before calculating timings. Reserve each
validated change and track the input rate covered by the dividers.
Only a matching ABORT can undo an increase programmed in PRE.

If another notifier compensates for a faster parent, POST can report
the original input rate. Recalculate the dividers if the result differs
from the rate covered by PRE. Keep an enclosing change's dividers in
place across nested notifications.

Fixes: 249051f49907 ("i2c: rk3x: handle dynamic clock rate changes correctly")
Cc: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>
Cc: Doug Anderson <dianders@chromium.org>
Cc: Max Schwarz <max.schwarz@online.de>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-i2c@vger.kernel.org
Cc: linux-rockchip@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/i2c/busses/i2c-rk3x.c | 26 +++++++++++++++++++++-----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/drivers/i2c/busses/i2c-rk3x.c b/drivers/i2c/busses/i2c-rk3x.c
index 9ec3beced9f9..972378aa4ab1 100644
--- a/drivers/i2c/busses/i2c-rk3x.c
+++ b/drivers/i2c/busses/i2c-rk3x.c
@@ -179,6 +179,8 @@ struct rk3x_i2c_soc_data {
  * @clk: function clk for rk3399 or function & Bus clks for others
  * @pclk: Bus clk for rk3399
  * @clk_rate_nb: i2c clk rate change notify
+ * @clk_guard: clock change that reserved the divider settings
+ * @divider_rate: input rate covered by the dividers after PRE
  * @irq: irq number
  * @t: I2C known timing information
  * @lock: spinlock for the i2c bus
@@ -202,6 +204,8 @@ struct rk3x_i2c {
 	struct clk *clk;
 	struct clk *pclk;
 	struct notifier_block clk_rate_nb;
+	struct clk_notifier_guard clk_guard;
+	unsigned long divider_rate;
 	int irq;
 
 	/* Settings */
@@ -932,6 +936,9 @@ static int rk3x_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 
 	switch (event) {
 	case PRE_RATE_CHANGE:
+		if (!ndata->new_rate || clk_notifier_is_prepared(&i2c->clk_guard, ndata))
+			return NOTIFY_STOP;
+
 		/*
 		 * Try the calculation (but don't store the result) ahead of
 		 * time to see if we need to block the clock change.  Timings
@@ -941,19 +948,28 @@ static int rk3x_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 						&calc) != 0)
 			return NOTIFY_STOP;
 
-		/* scale up */
+		if (!clk_notifier_prepare(&i2c->clk_guard, ndata))
+			return NOTIFY_STOP;
+
+		i2c->divider_rate = max(ndata->old_rate, ndata->new_rate);
 		if (ndata->new_rate > ndata->old_rate)
 			rk3x_i2c_adapt_div(i2c, ndata->new_rate);
 
 		return NOTIFY_OK;
 	case POST_RATE_CHANGE:
-		/* scale down */
-		if (ndata->new_rate < ndata->old_rate)
+		if (clk_notifier_complete(&i2c->clk_guard, ndata)) {
+			if (ndata->new_rate == i2c->divider_rate)
+				return NOTIFY_OK;
+		} else if (clk_notifier_is_prepared(&i2c->clk_guard, ndata) ||
+			   ndata->new_rate >= ndata->old_rate) {
+			return NOTIFY_OK;
+		}
+		if (ndata->new_rate)
 			rk3x_i2c_adapt_div(i2c, ndata->new_rate);
 		return NOTIFY_OK;
 	case ABORT_RATE_CHANGE:
-		/* scale up */
-		if (ndata->new_rate > ndata->old_rate)
+		if (clk_notifier_complete(&i2c->clk_guard, ndata) &&
+		    ndata->old_rate && i2c->divider_rate > ndata->old_rate)
 			rk3x_i2c_adapt_div(i2c, ndata->old_rate);
 		return NOTIFY_OK;
 	default:

-- 
2.53.0

