Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383572;
	b=dZPgUYp1SW9TSmgCXENGXV+Uz+R5ld/gixrJiWB75o2+fp3d3t22PjjtRs0i2R49vWBe
	 0K3Bka4U0nUuPOSSUTYVWzSjA5HFkVMlus5KCINX5Ox6PGr9aIdsv9QT1laALpSjzInjQ
	 nE0D3HZEB+SWDD0mUpXcRlpEa/N2zZG7RdidKWmIc2axg/5HaGbCjYE5f4JrCcamnPBP2
	 cChig6IX0hHr6IEFoqzIjtycvnvs6bg++4IXXOtmVAOxlT7bXDmysTBKkF/MFARK2HlNf
	 18GSczgNqH5AFYXuipJ9SAXVjSfs2MYmblwZpOS9E8bIYO3aVmfKMFDArPXI06PBYXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7wh1O87Q53nPXjgubz1lPAZOoqRS+nUPBxgZ3ioOR5Y=;
	b=VBIR0zESaWpXR+qoMzUtnMOrvKNK47rStaLg5A6WTFj/vAOzKc/uO+DZAU+SlrxhOkMd
	 TNKJVCvJbsWItrJvgRYwYpTjZeeR2z+hq83U3qJsbAX7gGBEkZ8vyAOTaRIRDeJz4Rte8
	 p8/IFdOspFtUh1do2ALOiz7t8qUPtqVYNoW8/k1ShOJ1SH0Sa3beIsAFtBdCjBiS9spJN
	 Te7wKUgO7xTPMM9CJScrg4pSmMjwr5O9fONIiOUmDxiQLboCnGtZIcGHpOkDEEXjIzlav
	 ldBbY28UZ0SPT2gMgpdc6WJidw2XzEHS7ftRZ0l1p18EzB8zuiN4k+395Zn82MMr/xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AF0wgXEt;
	arc=none smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B73606A68F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:12:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8B73606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AF0wgXEt
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-4b28d7c729fso905324b6e.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:12:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383571; x=1797988371; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7wh1O87Q53nPXjgubz1lPAZOoqRS+nUPBxgZ3ioOR5Y=;
        b=AF0wgXEtqpjLeRwkij31g9zuODHFzyYXmgDspxQXq1xpOsm6Fn67Pw/NnMx1VrRSmH
         QaFxzK8LEVpiR7arRS/QqyzJAyOiZsbibMyyop7xYr0DqiAhHHlHVpy7qGbxqKbgBUZs
         80drp+f5oQtF6F5FHwlo2UuJLoqTSeb8xip0sjAYumcqu9aMARd0gT6oQ2zb91df3oN6
         BeWvP4adfFcGAgP7BAOYz9l2C28P3MJfudhM/Gkmy3UXO9L0g50sbHPo+Mctv6NPFjeI
         ScB8Hr+19jy+b5WnWy2qqMk/51yfiV5/dTXRSWreSp+8YD9ubaPiuexqnTo16Jd2ociK
         IcEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383571; x=1797988371;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7wh1O87Q53nPXjgubz1lPAZOoqRS+nUPBxgZ3ioOR5Y=;
        b=0xRV51/mMqHhdw0kisahmtUtoQSbDwYPFXayL30jGe4r2/oES+S75OG0YxHrdWU3v3
         72sf0OQ8F4Hn7OVoFmjz8dcqwu9VZ3MJEjJVnIfgyAb23xUih9ek/j4SKDt59tM/ejpE
         /KAOoWIcNkDZu9PBoxuFE+uePNFQvVqpFff//jI8AZYdTTFAo2t+kGCAsyq+a9Tdvbv/
         osXJMN8L3xtuPNuPK+5Kty9C18Wi/s033gI+w+pu1Z0cEqip4c3ToBsnyhr3QHkyPcHK
         cVZ7NDJhj9WmfF54qxa7givuV8DqXypWg4gMKQntVQI2hfm5G9yQZpcxFXkRVUn8pvIp
         BiiQ==
X-Forwarded-Encrypted: i=1; AL+hErFzO+tliuiDC4wnTLXyDAe6KnATPt60fiPBzWdY//iBP2/ND+KGIwIwMCZi6Ib+/gmw4KEeUMO7DbPEVa0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3cTCA5GCV2w7mQu+e0N71gOKb7gQo+z6rRSuHfk2jP0boau2J
	ERqF6p/3lhmPlRJszmy2JIzhZcgqrwnfKJloCUgyIXVjRFL0wTmKcBdE
X-Gm-Gg: AZFdTZeRGDalwP+IYLABlobtJoGd0CXaBKmf26oTyWc01HDMB9ajpv8NWfvnUvZG/Z1
	7++qnMnGoh61tfWu8eViWIO1did16g7MeFguk9JJAEwD1ckSQlovUsFeIRCj6MhgcaqWUh3wxJo
	lCIH4Qs4AOA5vGCE7augv3i/OcvizMLjf1bO+Ojs9MphGENa+iS6pCQBISt1MLgmDoLqZ6NNpkp
	2+rg0wacwjQxs1IyS+y0zEUs7u54IX557Vj96DuXDcFoK1Bowu/wNcRLJw/tH4XgFYWIavZlZCe
	wTD1QOXmK2jp7pGDBtCZIgGtjZ6sv5DaM+AnglFAkTQesVxfqPl5DWJn5IvJg+43WUc1PhDKmio
	37PAl3Tdm3lEpBjNDqNWpiwCrYTMgjuKSDoYyyNdUUJ0ecou4HufQsyUkX78lKYA5E1DUEuZVOl
	QKJN0wTZBjmpel0V3OLR5HvKuM9f38iHfuOfEYm955TvdOe0dux8Xjhi1DjawRHrD9b2cF3Sj6U
	Dj9Ybo0d/LN7t7WfnBSgUPB8kYr6bK4bW2xrOPi/gWixBersEZENRZEzxNoyBdeky7hTa9sdkFx
	l5vEiwntVbPDnv105LVeTSKWsJEJDrzSiUKIJOIspCypvVQBA/Xcu6nGGpzKg2pQQACp6C85sxK
	f8Masqedz7HR80hvS742T0ND64ulOewAty1SVOmvXZTelDI/LAIVdAgEy0EKfv0LFcDGGeVuqIx
	7yS6v9aSEcCXakf7dmtlrCfHIjGMCDo6fmzfBfpGcR5quKObPmuxU1n5B6BR9PCikqLdPJyPRfJ
	FAq
X-Received: by 2002:a05:6808:518a:b0:580:5039:81da with SMTP id 5614622812f47-5824260c053mr553249b6e.13.1797383570912;
        Tue, 15 Dec 2026 17:12:50 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:24 -0700
Subject: [PATCH v4 13/20] i2c: rk3x: Restore dividers only for a prepared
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
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-13-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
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

