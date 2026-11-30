Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796061932;
	b=AHJfXCWUYVnXibLDod+UTwtrT8gzcx2zRJRZi5WfkwGbEjA+z0KbPA8BevfbsIdEoijI
	 kpDHi3tMDhGm7pzM1G9ih/A+doNqcVJsjDqMpwdgfZoNJ9snEV5cA69HcHK7Apd6xDOEu
	 1plxn6YlBo8bfbGYDwNeIvegDkxortsRHKi4wSoARBZk6nFY0zRO+jlt04o0eQcVtI+k9
	 hnnSK0Hs7i+NFAc2N3UxP1QGAzVcfc8GwYjXG2xMRrABHKn55wvcPZEiSggm3zWHpenwt
	 frDYaxNj5V0gxdArDrsBHVD++6TBXy/76hY3R82I6JKqQGk8zuOg6RL7xKywYfcRtsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:X-Google-Original-Message-ID:Date:From:To:Cc:Subject:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+XbaaJGvsWcj4Zmz2rhDDNRFKDL2Pgu/C1YiixtK8Ws=;
	b=l+ZHjtiHkGdEvXMu8JdGJi4Y6xFrKR2TWEfGmVAXE2soXxAEGai2BsVNmbIWu7zyZHD4
	 by8+bC0XZQLCcwev51B3Oc4IXpt23uiHHDGSMRgLVJYmBA+GkEXF8+0J5yxS0dYEoJmmC
	 N0vQ+uW7OwWNuBQlaQXwKp5V9x97cSGHbVzOdNKaHuH50I5SzbRS8vKNMXwAfYfiNQQsJ
	 ATTPTHSYbwf4UYTzKGmPk1FeacpQv8CTVpqgbJySHLY0RE6wleJAduYgIxUBD6z0USfP5
	 I9g7aOVPDeKju4dHTm7NFLIRqd5Q0BlygBGf8Xg8lBrFH8Uj3JjxOwk0YRftRsgNamw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jUCBjhjC;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78EF8606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78EF8606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jUCBjhjC
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so7358722f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:05:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796061931; x=1796666731; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+XbaaJGvsWcj4Zmz2rhDDNRFKDL2Pgu/C1YiixtK8Ws=;
        b=jUCBjhjCzM+oMfs/Q/zg3eb1kSnOiOttQN0qMvwVZZnHm6LF+H9RVSP2ZKqSo99aiC
         FwM4EHTbxCzOaf0ZGFfgDAfi3RzFv/pVyAnbb8BWFfGXDJcxazoUfrEjUNr91Z/y/9LO
         o1IAKeTZ7avtZFm9F4CyYOiBEOWaLf3Ea5wX8Mp5coF+1cKXzqYFR668pAyXKQJq64Lk
         ghQ3fYVDRs+MoeKIaKPu60NW3TUTuMqG0or1dFbNicuSPJCqxXIUkw6n8heUxazNyTxA
         5koCVM+QVSuD9C3biHso+J1Je8oV2kB7O5+360aIxfViaGTNXURmLRszYK7nx8QdyGJ8
         05dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061931; x=1796666731;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+XbaaJGvsWcj4Zmz2rhDDNRFKDL2Pgu/C1YiixtK8Ws=;
        b=LDpEqbHGXSLB7cbhrCzHjBwUmuvyR0v9Au3AmIidkSfIg7tZ9c6ZUY/6gv9kT3fzv+
         MUZbssICHLtQzFw16b0PRrMqSm7oXi0Z1VcMJKhHkVasCmw1UUOaF+4pT2dGvFUXWbDJ
         fN5cQ7l8iQUew7VCWcIxcCd3lVIfVRQPic4CW5iqj5UkGc+J5fxLIdxBpm69VPQZ5ZKe
         kCAArvLwUAFrhlOtKd3aUNNmax4CL9gfjf263HjpDD+opBy7ZYk+LgcDnmouCca+45AU
         GxvNgGeEEJ+SeJ3RngQoslLVMYiTE2bHgx+eYtiSojJHx20AgHZ4XVW4jYqQK/OYyCKA
         e1ig==
X-Forwarded-Encrypted: i=1; AL+hErFkYuPHc6UzwUpRCuN9oxyf1HHo8+/A6h2BYlbovGHIah5+MRcsLBT/VMWJFVbx7VC08weIzm7ztpNP07o=@vger.kernel.org
X-Gm-Message-State: APuU4Z+8LPElYus3GtVpHXSLJEq0WDU/wAyZT8SM/BpPrfvCRVExX99a
	tAMU/+/DPd3BS0ZRYJgYRdDaBMouduD/ghtdnqwwiqgRcJH8uyeJNp1i
X-Gm-Gg: AZFdTZdzTyBy9KLNjBUxNekJKCb469pWlWB3hBpN9ocCTH9A8Gi58WTD7ICl4g1d6c5
	/NztjpQWO35PbkFKA8f7qr31jUHotccIIn8dfyY/ukSM2cZb+Ekumyayn4tgP6e3MKKJir4QDA4
	Sa8U5gb8aNw9kyZInqXKh6m9/2pbApXvLHgOToL6ylWjh7LB0uq/IrACVsisEHP0Sq0wIleoaAz
	5EB9D5+fhK8XioyOKbQqTQ5/2KIrieESI/de/eShr0KElhndzN9bXn8hmgouAuVnVyruQExly34
	gyKTfhD3SkOK/+QYmaJ7mk2umHfWkEMTXvWq3PAFDFLrAbY0l5a5zmJBKiCCyhePf7TSJmrj0Cj
	EAHqGBXfs3nl7px56AQHjpLBqbuG9gaPdOsYnvPgJMnAkcjJX/wWi4LoN78GjfYcKYV50tM/CcJ
	Svkis/X3j63/ps48tnc8K5GZVnXvUy/F0ewLHtwlOaTfhSfDQI0GxglZQlr2FoSTy3VTj+aujWQ
	hGxAfKCNbRbBbyEmeqN//DCkiel+vFLL65zz861oRhAPXKF52JcR3Ggztc2gEYmvevt3jjreJAf
	FemoFrLS/r3HDbKyJyt8FEhAmM3BCLNVRvus0lPGWTFOpefSpxvd4uNJ7rdnONfMN63NNu1ytak
	s+xsGn3bYUmPmYzHU
X-Received: by 2002:a05:6000:2990:20b0:4aa:2afc:e63b with SMTP id ffacd0b85a97d-4abb400bb25mr51069272f8f.36.1796061930718;
        Mon, 30 Nov 2026 10:05:30 -0800 (PST)
Received: from Ansuel-XPS. (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b8e564e39asm30082997f8f.57.2026.11.30.10.05.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:05:30 -0800 (PST)
Message-ID: <6b0dbaea.5aca4ead.21b531.be65@mx.google.com>
X-Google-Original-Message-ID: <aw265iqLmnig_6Uu@Ansuel-XPS.>
Date: Mon, 30 Nov 2026 19:05:26 +0100
From: Christian Marangi <ansuelsmth@gmail.com>
To: Brian Masney <masneyb@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Felix Fietkau <nbd@nbd.name>, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 8/8] clk: en7523: add support for Airoha AN7583 clock
References: <20261130012507.660547-1-ansuelsmth@gmail.com>
 <20261130012507.660547-9-ansuelsmth@gmail.com>
 <179606185862.326272.7277880566063492121.b4-review@b4>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179606185862.326272.7277880566063492121.b4-review@b4>

On Mon, Nov 30, 2026 at 01:04:18PM -0500, Brian Masney wrote:
> Hi Christian,
> 
> > Add support for Airoha AN7583 clock and reset.
> > 
> > Airoha AN7583 SoC have the same register address of EN7581 but implement
> > different bits and additional base clocks. Also reset are different with
> > the introduction of 2 dedicated MDIO line and drop of some reset lines.
> > 
> > Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
> > ---
> > +static int an7583_clk_hw_init(struct platform_device *pdev,
> > +			      struct clk_hw_onecell_data *clk_data)
> > +{
> > +	struct en_clk_priv *priv = platform_get_drvdata(pdev);
> > +	struct device *dev = &pdev->dev;
> > +	struct regmap *map;
> > +	void __iomem *base;
> > +	u32 val;
> > +	int ret;
> > +
> > +	map = syscon_regmap_lookup_by_phandle(dev->of_node, "airoha,chip-scu");
> > +	if (IS_ERR(map))
> > +		return PTR_ERR(map);
> > +
> > +	base = devm_platform_ioremap_resource(pdev, 0);
> > +	if (IS_ERR(base))
> > +		return PTR_ERR(base);
> > +
> > +	priv->base = base;
> > +
> > +	en7581_register_clocks(dev, clk_data, map, base);
> 
> The feedback from Sashiko is valid about the missing return check here.
> I looked through the other commits and everything else looks good.
> 

Thanks for the quick feedback. I was waiting just that so send the last
revision. I'm already on it and I will push in the next few minutes.

-- 
	Ansuel
