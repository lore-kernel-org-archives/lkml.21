Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214665;
	b=kf0KtmFk6BiYo0fB7UeLSY3jYrNYhqlPfDeOsjgsQ64k/kStsFI1xg2HYu4mZk8iMxU4
	 QDxNdMvBqt7du83MiJb2Nfy405acgHapTu9ga2FL85lgLA6ZJLk59kgBz8x0toejvEpSS
	 KAuy3b6MDE9sy5hCx5DEpsD1zAMonsl7S2CGURITkOyCjXmEEvY1ZOeR3AhZBxIvbY8y6
	 jCwBaoE5PfbRfa4XADhq5cbIol5VDbkytaduZ8CVk5EpNUBtTVEuUAYpntUP+OvGNNXA3
	 oTZ9tpU7HQAjHW5EbQQ+ecubM8b/cbM4k0pvrvHgRRPNldtzj/3PmOsTnmyxoNP+0kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7wh1O87Q53nPXjgubz1lPAZOoqRS+nUPBxgZ3ioOR5Y=;
	b=3gXGfIOm/4HbrHgwHZ3YlEyCbh04IkMZf5xxRNJpOP7N7+9xpHy+WWBlur7ihkL/unKy
	 S2j+xr3krtoSdprvIOH/HQOllqTWRAV55JJXQPVHsCBfgYvOYYdNiXt50KyLsrHwca8qq
	 4ocQUg4F8sdhc4V/dR/yRSDMwWpxVaQ7UBqSNpUMlbDXiffK9RHpsVzWspieYbQ8VAm6g
	 L+vKjJU8oPUvC3cq6a7n7ZEUlSerAiZy591QgePzXfncURvYqChqUFuLhqI2CDU+3COIX
	 qGF0HW39XA+R7gl1AolyCMToWQSoslzzTenyCo3zHnK43Jue38mnh1T8E6RS4oYJwJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KSwNO9TH;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E0460A2621
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:17:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8E0460A2621
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KSwNO9TH
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-717080a2d50so3800476eaf.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214664; x=1797819464; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7wh1O87Q53nPXjgubz1lPAZOoqRS+nUPBxgZ3ioOR5Y=;
        b=KSwNO9THr2HdBwXdyCPyR2JxsowyAGlA2OUx4jDBTE48aPbGhUbxDwXXzMvUvraxyz
         OtPP0ulKkCx6nbsLeyZJCRakU+P0dRJm9WFG1WDIYaUsREkBmXkOqDKvqqlhVOhRj67K
         jp2lD8URp9wdtGuRnkTiXlULKfY2N6PLkBMulHi7pvwBQZBxMEMSn2yUNO4U9sr7wNxH
         TPxC4wn+ue3WP/zdNStBRH9D3Ben4Ii632Ty2k2w1GnmAUVGrllH4cauYsreS5cKlf+c
         8DCQTfUrk8x6Y4UmT9NUNwPFTijJP4V75dYik2NNrFyn2opEH6frdtWOh5FaqKmocNbZ
         zUlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214664; x=1797819464;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7wh1O87Q53nPXjgubz1lPAZOoqRS+nUPBxgZ3ioOR5Y=;
        b=yReiQeitFfbDf/stpXcPljWW8qPmmnWr3FJKf2rNB1i3jtWpdsJxyuqz6ykNkuacOU
         Cx1BZNZGXNvh1iyABQArsi6MJ2a+3VOXVEyMfTh5KmBF5iXwqvoaEb+SJNCQbDEtJD3i
         mf2Y4/EpV52M7OA0hg0at40Abiecj8BqkKXFVoNW3n80QwbncRbb+YpYye9dBmPqJ+0z
         /Sh/ZkFT+10XsPIf/7+xdlZ+XO67Zjf1qcJZuC/3CS26L0E9nBvUUzlLarimfeNYPliY
         LK0RLccR3AmWTP/LrRWAkW153mUoIyEI7kvseldjkJ4iQKOZcneONDN4aTXKw3CS7SJS
         hgHA==
X-Forwarded-Encrypted: i=1; AL+hErHw9wUxklLq+Ko39mnetAnJeq5DLDRSLQJ7BODAlzC/Is/yBACqherPwwIfLUXxUQZsMor2Zusnwkq7W6E=@vger.kernel.org
X-Gm-Message-State: APuU4Z/u+zgyPM2dtWSparjX1UikOmE0mOA69fFnvIrkrGa1JwL2ZOvp
	tOtAIMrkcsYlT50fWDyNApWy8u+ZNuCWezAzRch6P/kfUCSS++6cmgihEuxRHjSz
X-Gm-Gg: AZFdTZcldXdsqJxNx4aPw8vIIF6k8J1HDHZvPmrYuZcMZTyKONYag16gDHFnH29UNLX
	opwntdpz9h3Egw5MAzHIpOOcN4WwpUA4EwDchIEuwUj3TSnJIahlnXznMV3s57vbs4wvOA9S+eM
	nPfYmBggYAfmPCB66P+czMRDM+ttBNKzMD7Fjb0wCMgfl5NcRCc9Y8IFlHZep7HDbph0T8eUEuC
	tNvqSuVAhU5z+jMKRPliZqFH1H8/iifrMzNF7sNCnC6oAbzPFjNd9PoXYDt2F0SQTlQm6oowyUd
	ocIAsGdH4CnC4aacj/MlKLC4IJYIAXp7X76k3EQqWLkcC+dwYlsyechtr1GeXRistRyTuIRHqkB
	NABUHNvGqdle0nD/CXlxXd2b7p26oTgvijncT+fHCtcw9tBNj+8Dk5e3YrvcEk8NIgkVGe3VVbx
	b8/mluHFEyb8YHzd39mgA8bEpxIXyOOrQtE7h+T8lYYNuLa5rJiDNbqHuxIhzRAyw+6+dUwL1Ef
	DwTkR7QxbaDL+lhVrTSp9jvebJa4OEUi1IB2Xi79bla3Xz6zIdYWxuahlgDmmtqURTHFH/rQ8sa
	Y2+AYCYZMNbsxoV7qh4ZpiUUkga1g1a1P/9aDkOJTNoNEhOrIhMXvt6Raofuup6Vu/SpZLMSKZE
	mxX6GXGo5RYlUG/TErBwR9lxiAzhiGUkUoRjatE2Of0IvpKbPBebvISqUmfefuURr311tAyMkgT
	ax6zhHK3vpMjGmU61FqTzFwk4wyV2oaXSpnJqprAIQYGDPaPGIYbFHt60gswPvk39Q4bmP+8scY
	8g=
X-Received: by 2002:a05:6820:2016:b0:71b:7deb:6531 with SMTP id 006d021491bc7-71c623939famr5296834eaf.22.1797214663706;
        Sun, 13 Dec 2026 18:17:43 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:12 -0700
Subject: [PATCH v3 13/19] i2c: rk3x: Restore dividers only for a prepared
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
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-13-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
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

Record the change only after validating the timings and before
programming the new dividers. Restore the old settings only for its
matching ABORT. Keep an enclosing change's dividers in place across
nested notifications.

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
 drivers/i2c/busses/i2c-rk3x.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/i2c/busses/i2c-rk3x.c b/drivers/i2c/busses/i2c-rk3x.c
index 9ec3beced9f9..7adeba691168 100644
--- a/drivers/i2c/busses/i2c-rk3x.c
+++ b/drivers/i2c/busses/i2c-rk3x.c
@@ -179,6 +179,7 @@ struct rk3x_i2c_soc_data {
  * @clk: function clk for rk3399 or function & Bus clks for others
  * @pclk: Bus clk for rk3399
  * @clk_rate_nb: i2c clk rate change notify
+ * @clk_guard: clock change that installed temporary dividers
  * @irq: irq number
  * @t: I2C known timing information
  * @lock: spinlock for the i2c bus
@@ -202,6 +203,7 @@ struct rk3x_i2c {
 	struct clk *clk;
 	struct clk *pclk;
 	struct notifier_block clk_rate_nb;
+	struct clk_notifier_guard clk_guard;
 	int irq;
 
 	/* Settings */
@@ -932,6 +934,9 @@ static int rk3x_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 
 	switch (event) {
 	case PRE_RATE_CHANGE:
+		if (clk_notifier_is_prepared(&i2c->clk_guard, ndata))
+			return NOTIFY_STOP;
+
 		/*
 		 * Try the calculation (but don't store the result) ahead of
 		 * time to see if we need to block the clock change.  Timings
@@ -942,18 +947,24 @@ static int rk3x_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 			return NOTIFY_STOP;
 
 		/* scale up */
-		if (ndata->new_rate > ndata->old_rate)
+		if (ndata->new_rate > ndata->old_rate) {
+			if (!clk_notifier_prepare(&i2c->clk_guard, ndata))
+				return NOTIFY_STOP;
 			rk3x_i2c_adapt_div(i2c, ndata->new_rate);
+		}
 
 		return NOTIFY_OK;
 	case POST_RATE_CHANGE:
+		clk_notifier_complete(&i2c->clk_guard, ndata);
+		if (clk_notifier_is_prepared(&i2c->clk_guard, ndata))
+			return NOTIFY_OK;
+
 		/* scale down */
 		if (ndata->new_rate < ndata->old_rate)
 			rk3x_i2c_adapt_div(i2c, ndata->new_rate);
 		return NOTIFY_OK;
 	case ABORT_RATE_CHANGE:
-		/* scale up */
-		if (ndata->new_rate > ndata->old_rate)
+		if (clk_notifier_complete(&i2c->clk_guard, ndata))
 			rk3x_i2c_adapt_div(i2c, ndata->old_rate);
 		return NOTIFY_OK;
 	default:

-- 
2.53.0

