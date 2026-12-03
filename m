Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309249;
	b=hng2Moi3/s1rO3LT2Tk8YGxAw56QhnrgoyrDwSrNjf6WIvcZQQl1skH/LFwKPy/nkSGI
	 +POOgq0OBI32ewF0z7z+m+K8QeaOCd7YBmSh3AoDqC1GNu9IvEC9+WwLOsbMBlEOJSNyM
	 n1ua6p3w47wgLk0MgQam8w6PJUJ4Chy8iqueA9T+QHYF7srdM6FJe0RZFpZPz+YaPhVVK
	 ngMRtJpfXcVWw+6LUlrJAjohYLBxU4vFx6tXoNuqBFbhAA5Ek9MX0gPygiA8/SwZINTXv
	 Rqrq158uT2WMNp/dXbykoverYu8IUGPMghkPC8tr+CgN90UHxHc/Qjt9XCXXS0zg3wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=nERZNyOtd4TAgwOjupDuBPmOEVt7HHn4Y/rplsbC8/w=;
	b=yPwO52wL0XynefWzsPCsIjjhfSEC8cUikY58ZP8bDY8gMUzmMR/IHzC9LqxW6RB3i/Fr
	 mobuFe+KVt42eLyGJ/SmtaeHq7WCHumnIAcJYIK4llZAmarJDxqUKjmBnRKOVspNe/vwY
	 RoLPUJYxYov10yi9t84w7cwb1qOBmVaAkwkL5oH1nWUdmgX4zfZFbqyGr5wNIdt2OvMgm
	 +GnLjnq8TuFZGz2IzfYsd8aD5k58bqRyOoetDzu5+q6IQpdJn/yVzypGw7VzSGiAD/fIV
	 dtnN54E18/u4dPv8aBS+lPISOu+qipIwc52dfULjBmuXCiI6p5yBDfRT/S2CAlfcW7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rtjJinOV;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01C1B606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:47:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01C1B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rtjJinOV
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so10983417f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:47:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796309247; x=1796914047; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nERZNyOtd4TAgwOjupDuBPmOEVt7HHn4Y/rplsbC8/w=;
        b=rtjJinOVUm2M7PnH2pcSP67lXjDuDnMx03Hsp5g6I3nWek/2oz0VZzzeozGcKMOsBn
         vHJ3qnuvFCmKMdAeJG83VGoQVquzLkykMPqArnGCmClV6frUxcwWIImuSAQkUMUZeJvJ
         HB+mJ1B4pHZEnU0ZMMbSh7fKlQNEaMcVPaNa3BY0YzKBV3LSLdswNj00xTmRfuWkx2Vk
         AluE7NIs0Q0eiYE7wDQi1Xp+rdHWW0l55M6jq0l87oaQFyEIKrayNqDx8kW7xPqxHwdz
         GER4ugB51lGd68lFe3qwWBLJr4Nf0BOmJJqjfWbSh6T+oluyMkPXJku8ELCe0AnXthuv
         Dl2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309247; x=1796914047;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nERZNyOtd4TAgwOjupDuBPmOEVt7HHn4Y/rplsbC8/w=;
        b=OAzdjhwesawdRUezclMmDJTwNlF+NJYR4PG+p9GUGQuXcvSXPNk71fzYvJfv6zAVUo
         I3N1q+6zO9Dre7XApBc/skrPVl1kHiJzNNSdXLl5X4c6TF96/lSYDxFqmjxSyhfgbH5M
         7jslTJgjhnqjhVdfTXD1qGdV5mzaPb1ofJAKEhmXail5jiAZ1bmff9Ub4eMMiDZu1PUv
         o2A/ki6vsVpVLhTdvQaksuAkOhuBQuvm9UbTPhz64Nz1I5ZailHl5ZgiyQXyTh3/LkhM
         zfGvnXLe2WwZlpFw2ELkkba4Jr5wiU2i8LHyKPLde7d5Yc3I6bPWURtdifwbwoZ5gaDK
         0DjA==
X-Forwarded-Encrypted: i=1; AL+hErHR1+rJ8WCdwdI0LebhAqUsBNlej43ne6Wqc106IsKRX9EW9AJk2MlTqZ+/UrdxqTuWTIJsj0ShuHBf0wI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/4t92PqNE439vJgSpUoYbBaA0me5RRafM3pkucW5wNaNfC4qqG
	bVwu8gQOZhAYyDXV8cX685k7iJFaf3bfRZZQ8GyURAreHC+56gAFb+Y=
X-Gm-Gg: AZFdTZe4fnP/e/l3h5S5xGmN7USSTat3u8zMLY3Ywzp/qUcGTZF9tLfxlOHKDP76mnt
	Uoz7eU+utG4+JByeWsOAR/poHPBWCslUbcHCSuZAMkF+gorscYy1k/MBZHYZH56LxB0iBX26VMT
	LQOvtfP/+jQxAWKkyuDCZYXQdWpi0fbgJhIEavpqatBzDCnCEXbE4os5I/ITHbq8Os9rdx3v35U
	N3/2MI64P6zGNxf/lq/zWjR4uKKGXx2FtwcQbvRg+FWl9fHaawuCCNjzGMHmWUTm0BL2pSzE/4M
	blWrCIyLuw6AL1bybAwpPnu4eCzRA+szYyL+z2iSI9QnPZLwzgarqe3JHFh+dXWBhusFLtSaKZC
	1lJ2OsmUfTacapRxUl3944MjGfMCGHij0RQ2t6zlnMIRGl/L8+ro35Bw7oEeGWje3lcJ0qeKOkT
	Tix/Ig+6PJS07G4T/p6pwFGJMU4wA/CTBVsrijHt7hndE8z270ybZnEKahtgCBlNQ9zQxlzXiP+
	qOu8HsN2h/+Z8mw0pjpeU/tcFKoRq/o6SawzXm0uJatl5v/tuMLyiSUpaFrSV0mZm4IbGyHZYl5
	TQlaWfVeyOGrTRK/qwjx2ZZKvEQ0HPjqu2wmRoAG2RzUCxW3jIXfQSD8aRtjmzU3l/fiXT+3LNQ
	04i3MRA==
X-Received: by 2002:a05:600c:46cb:b0:4bb:e7b4:31e5 with SMTP id 5b1f17b1804b1-4bbe7b432cfmr5832695e9.9.1796309247173;
        Thu, 03 Dec 2026 06:47:27 -0800 (PST)
Received: from gm-5411.seco.it ([94.32.53.128])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe06edeb7sm122984675e9.11.2026.12.03.06.47.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:47:25 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: chaoyi.chen@rock-chips.com
Cc: Laurent.pinchart@ideasonboard.com,
	airlied@gmail.com,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	gianfranco.mariotti94@gmail.com,
	heiko@sntech.de,
	hero.huang@rock-chips.com,
	jernej.skrabec@gmail.com,
	krzk+dt@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	luca.ceresoli@bootlin.com,
	lumag@kernel.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	neil.armstrong@linaro.org,
	rfoss@kernel.org,
	robh@kernel.org,
	simona@ffwll.ch,
	tzimmermann@suse.de,
	zhibin.huang@rock-chips.com
Subject: Re: [PATCH 2/2] drm/bridge: Add Rockchip RK628 HDMI to LVDS bridge driver
Date: Thu,  3 Dec 2026 15:46:40 +0100
Message-Id: <20261203144640.22758-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <438f9a5e-b962-44d4-9618-349c5933bc49@rock-chips.com>
References: <20261203013324.30650-1-gianfranco.mariotti94@gmail.com> <20261203013324.30650-3-gianfranco.mariotti94@gmail.com> <438f9a5e-b962-44d4-9618-349c5933bc49@rock-chips.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Chaoyi,

Thanks for the review.

On Thu, Dec 03, 2026 at 04:17:52PM +0800, Chaoyi Chen wrote:
> > +	regmap_write(rk628->regmap, CRU_GPLL_CON0, 0xffff701d);
> > +	usleep_range(1000, 1500);
> > +	regmap_write(rk628->regmap, CRU_MODE_CON00, 0xffff0004);
> > +	usleep_range(1000, 1500);
> > +	regmap_write(rk628->regmap, CRU_CLKSEL_CON00, 0x00ff0080);
> > +	regmap_write(rk628->regmap, CRU_CLKSEL_CON00, 0x00ff0083);
> > +	regmap_write(rk628->regmap, CRU_CPLL_CON0, 0xffff3063);
> > +	usleep_range(1000, 1500);
> > +	regmap_write(rk628->regmap, CRU_MODE_CON00, 0xffff0005);
> > +	regmap_write(rk628->regmap, CRU_CLKSEL_CON00, 0x00ff0003);
> > +	regmap_write(rk628->regmap, CRU_CLKSEL_CON00, 0x00ff000b);
> > +	regmap_write(rk628->regmap, CRU_GPLL_CON0, 0xffff1028);
> > +	usleep_range(1000, 1500);
> > +	regmap_write(rk628->regmap, CRU_CLKSEL_CON00, 0x00ff008b);
> > +	regmap_write(rk628->regmap, CRU_CPLL_CON0, 0xffff1063);
> > +	usleep_range(1000, 1500);
> > +	regmap_write(rk628->regmap, CRU_CLKSEL_CON00, 0x00ff000b);
> > +}
>
> Add some comment for these config?
>
> https://github.com/rockchip-linux/kernel/blob/develop-6.12/drivers/misc/rk628/rk628_cru.c

Will do in v2, thank you for the develop-6.12 pointer, I will document
the glitch-free GPLL/CPLL/pclk_logic ramp sequence (and add the 1 ms
settle delay after switching CPLL to normal mode).

> > +	regmap_read_poll_timeout(rk628->regmap, CRU_CPLL_CON1, val,
> > +				 val & PLL_LOCK, 200, 10000);
> > +}
>
> It would be better to check this return value and print a message if
> it fails.

Agreed, I will check the return value and log an error via dev_err() on
timeout in v2.

> > +static void rk628_post_process_csc(struct rk628 *rk628)
> > +{
> > +	/* BT.709 limited-range YCbCr -> full-range RGB (10-bit fixed point) */
> > +	static const s16 y2r_bt709[3][3] = {
> > +		{ 1196,    0, 1841 },
> > +		{ 1196, -219, -547 },
> > +		{ 1196, 2169,    0 },
> > +	};
>
> Isn't 13-bit used here?
>
> https://github.com/rockchip-linux/kernel/blob/develop-6.12/drivers/misc/rk628/rk628_post_process.c#L1556

Fair point, the comment was referring to the 10 fractional bits (1.0 =
1024), whereas the RK628F CSC coefficients themselves are 13-bit signed
Q3.10 (CSC_13BIT_DEPTH / CSC_BT709L_13BIT). Re-checking
rockchip_calc_post_csc() also caught a small rounding difference in the
DC offset vector ({ -995, 308, -1159 }); I will update both the comment
and y2r_bt709_dc[] in v2.

> > +	ep = of_graph_get_endpoint_by_regs(dev->of_node, 3, -1);
> > +	if (ep) {
> > +		of_node_put(ep);
> > +		return dev_err_probe(dev, -EOPNOTSUPP,
> > +				     "HDMI TX output on port@3 is not supported\n");
> > +	}
>
> Missing of_node_put(ep) here.
>
> > +
> > +	ep = of_graph_get_endpoint_by_regs(dev->of_node, 4, -1);
> > +	if (ep) {
> > +		of_node_put(ep);
> > +		return dev_err_probe(dev, -EOPNOTSUPP,
> > +				     "parallel RGB/BT.1120 on port@4 is not supported\n");
> > +	}
> > +
>
> Ditto.
>
> > +	ep = of_graph_get_endpoint_by_regs(dev->of_node, 1, -1);
> > +	if (ep) {
> > +		bool has_data_lanes = of_property_present(ep, "data-lanes");
> > +
> > +		of_node_put(ep);
> > +		if (has_data_lanes)
> > +			return dev_err_probe(dev, -EOPNOTSUPP,
> > +					     "only LVDS output is supported on port@1\n");
> > +	}
>
> Ditto.
>
> > +
> > +	ep = of_graph_get_endpoint_by_regs(dev->of_node, 2, -1);
> > +	if (ep) {
> > +		bool has_data_lanes = of_property_present(ep, "data-lanes");
> > +
> > +		of_node_put(ep);
> > +		if (has_data_lanes)
> > +			return dev_err_probe(dev, -EOPNOTSUPP,
> > +					     "only LVDS output is supported on port@2\n");
> > +	}
> > +
>
> Ditto.

In those four blocks of_node_put(ep) was already called inside the
if (ep) branch (so when execution continues past the brace, ep is either
NULL or already released), unlike port@0 above which used if (!ep). To
make this much cleaner and less error-prone to read, I will switch
rk628_parse_dt() to scoped __free(device_node) cleanup in v2.

Best regards,
Gianfranco
