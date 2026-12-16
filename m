Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427201;
	b=FJNuFXFyp6FJNP8+TsIwhpbgzXaxXWR2gv4zZpmZMyikq1LKPF6REKQ86LX0nT+p5NSO
	 rEt6JhBk7TuuyMJFRLrje9uJpa6cYMf0qzVgm9RhCy8kbnU3OnaOnMNXMBjZdam2Vgif8
	 Jdi/gb6+8RVfaA0o6HIcdzwiaG8nbLCsVtDh8SB/fQ96HoMsyJyt8pMTHOUWyAsn1PoF7
	 E2tWL5o0dI5Jh+h77F0OVVPRuuMYa0kl7NQadFLNpUMWtxvA/xMZ4wBsZ9HYyzRev6cbT
	 XG567MOOkQE2aWcgQGfaQ154H0xZYDk8N107uYQcbhVHR3/M0+3jwMQUbZZ9c+PD62Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:X-Google-Original-Message-ID:Date:From:To:Cc:Subject:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EDcL2XZ2gPLBmcbg2KpfRpcQCoKt7ydchSTdiGkolkI=;
	b=bW3HcI9qj9N0/ku9AlynB1P4zj+xwg1LI8RGw78wqju7CKAopn7YbB1dNoJradEUpS5x
	 uMaQ3TFXpxkutrYJGAxcjLgBqN3axxUM83RjdrK1Cc8wKADVPOY4hoANnYNUsSa3UcrWT
	 HQOVOIy1blLHt9y8aO+/lO9S9MfaRMDl6jzfSFK/SRGDA5KOJzlO+eWbkJAMNj80HUAZq
	 HmPKWgXLIk/kdkOEOF5Z94+gsUgksI4p6zZ4/ZIyeH0hMm7MGMlYDUe7xGZaJjRD2YlNF
	 yGQ86t2wyCzkSM+q529Qzlaw+rvRremYp1RjxjUnmoyO95SmsGiydMjsNrpO1k6Mycw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=00Cp0Yw8;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF59D606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:20:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF59D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=00Cp0Yw8
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so19474255e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:20:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797427199; x=1798031999; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EDcL2XZ2gPLBmcbg2KpfRpcQCoKt7ydchSTdiGkolkI=;
        b=00Cp0Yw8j/jRKm4kJJePz2rKn99gFaTs3rNWVmJsAAKOqJwOBWBWaQobWcQJ/yBTr2
         0jF1mV2TuS9TXzkZzWrdJKKiKeW6zKlm2qLTDUqcQjjrIIes5HpnXK3UQ6WIQOG3kqWi
         IkjMa67ikd5Xr92WTsyE1sdqiFMoKRq33PGda5UQ2cdqxvm32u5stgqcI7iKEZhfvjfx
         cxkTaEVrWrsEj3MMmcjQbGi3NCsJUAbnICLO+RBJYFwrZYA5Ynsdt6H4TKwOrQ22R8Pt
         KrNijTY0Q2plalqv5jpqfx5Rpv0B+chrKxYKdymmxwM8UKldX4yPqiFSUaFlNz7u1Vuc
         VtsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427199; x=1798031999;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EDcL2XZ2gPLBmcbg2KpfRpcQCoKt7ydchSTdiGkolkI=;
        b=rAY9LnnJvgX6E0uNEI/Y9RsRWHkVOYj1NCckRoIv0OEhqoNvAk/PVlTm1cwwG/OKup
         ndI8Cy3Nh8Yz2vOu4DEEKZOiwgLP7zAuazEQYIv3xby8hgSEsMqy1YrDsxmzrXYi1V4z
         4AkuR9uPAL+KlFcecSmMHrphMJiYiKechRUMjLbzXkvrDIpkf7p7LT6cPjyBAYPWqOZg
         WNNkAwW9tJGKplmn7xusTdls6mTQ0XlQleiYbHXcxpyZbD7lBAyRV0UpfjdgIsvv1iFg
         VHakMwaeLcAx3zyUvYtV182+q1Y+QiBmCgM+meX7PV/o46pYktxz/6W1dT1WGsRB7onR
         l/aA==
X-Forwarded-Encrypted: i=1; AL+hErGkgAndIRsSVdEZwCZnuxALV/yIQg3XZv2NTadunY2J81krUqRX7eMNFLD/MWHJoo/xQ2IyJR6Jhm5oDJE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFIgHB38sO2OTfUqXmmRZD4onEIfxzicChRpuNzr9FXzzKow/L
	rBIxw2hTTXLKhrtLtUUG5+Osvvmtb0fKqpmE+r4Md3mxAHS3DWURSV9Y
X-Gm-Gg: AZFdTZdJW9Kt9midB8z8Pw5hRh4V6yl1qN7KaMCcmVS0i2WKEyOKtzKk5u+sgjM2MCy
	wRfj5iUFFbTB8rYERYBDLFIOe4KuhfgAeTUmOsrsNGyJb9nab9XNTj66ZLrIjvVAkraMqdRj6pj
	3qMqWEY70Bpt+DFewFyFL4xls2zNWm6VYKBXkR+TKPeCvY1LM1m3N7LGZ76HY1H6x1ISaOnPwfW
	EhFp1InT8T25xXeZdrluiB2H3k4WzDfcqV2gebbuXKLmBYXUA97QkvdPPSE1fUW0C/j4IFJVyS5
	VVB8fovnDNgfd4eDkQ09GiRbYJyDP8P/yO5q21jj4WP8hZ3/2MBghDKo4Bz2rOZIcQAs3qzaLE/
	jRqQqsrfdFOZuSIDlEIW70hIWTcdx3IgT5ZvosteE8VCG/58AmWn3vqGPhzGNKlMfLxLYnTx3Il
	P9BsMFdFMzWyURKqPfQILeQyKv5W48LDbxTsvTohlp+wbnKhVs3uS1iArxej5xhokOp9D+0nSkl
	jO/gB9++/H5L8oxzRiO/vuq3bYlHR1K5dB35bqBrLNHgbiL24h+QU53U+6Tk9pSvI1AkhMiQ+gH
	iUNVMkbpGMDyp4OQWiNofCo4gVUbKj19WbV6w6c4UDbvhOBfKiUkAgffnaA+K4VHb20r7xY1oqq
	FjjqRc1reQNWOdqmognlTRB0N234rnDcTf2f0+w==
X-Received: by 2002:a05:600c:4ed3:b0:4bd:9136:4190 with SMTP id 5b1f17b1804b1-4bd93a181b0mr41499835e9.11.1797427199062;
        Wed, 16 Dec 2026 05:19:59 -0800 (PST)
Received: from Ansuel-XPS. (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92876c72sm56363635e9.2.2026.12.16.05.19.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:19:58 -0800 (PST)
Message-ID: <6b228ffe.8311a98b.14f5e6.9dff@mx.google.com>
X-Google-Original-Message-ID: <ayKP-pgG6rbisa6n@Ansuel-XPS.>
Date: Wed, 16 Dec 2026 14:19:54 +0100
From: Christian Marangi <ansuelsmth@gmail.com>
To: Lorenzo Bianconi <lorenzo@kernel.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, netdev@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net-next v2 2/2] net: airoha: npu: attach passive devfreq
 scaling
References: <20261216063717.1771359-1-ansuelsmth@gmail.com>
 <20261216063717.1771359-3-ansuelsmth@gmail.com>
 <ayKO32b5kfNxaWAM@lore-desk>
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
In-Reply-To: <ayKO32b5kfNxaWAM@lore-desk>

On Wed, Dec 16, 2026 at 02:15:11PM +0100, Lorenzo Bianconi wrote:
> > The NPU can scale to different operating state from idle to normal to
> > turbo. Attach a passive devfreq that will scale the NPU frequency with the
> > CPU with the use of OPP table and opp-required properties.
> > 
> > Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
> > ---
> >  drivers/net/ethernet/airoha/airoha_npu.c  | 60 ++++++++++++++++++++++-
> >  include/linux/soc/airoha/airoha_offload.h |  3 ++
> >  2 files changed, 62 insertions(+), 1 deletion(-)
> > 
> > diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ethernet/airoha/airoha_npu.c
> > index 4d3195eb00f7..107b2ed61273 100644
> > --- a/drivers/net/ethernet/airoha/airoha_npu.c
> > +++ b/drivers/net/ethernet/airoha/airoha_npu.c
> > @@ -12,6 +12,8 @@
> >  #include <linux/of_platform.h>
> >  #include <linux/of_reserved_mem.h>
> >  #include <linux/regmap.h>
> > +#include <linux/pm_opp.h>
> > +#include <linux/clk.h>
> >  
> >  #include "airoha_eth.h"
> >  
> > @@ -656,6 +658,62 @@ void airoha_npu_put(struct airoha_npu *npu)
> >  }
> >  EXPORT_SYMBOL_GPL(airoha_npu_put);
> >  
> > +static int airoha_npu_devfreq_get_cur_freq(struct device *dev, unsigned long *freq)
> > +{
> > +	struct airoha_npu *npu = dev_get_drvdata(dev);
> > +
> > +	*freq = clk_get_rate(npu->clk);
> > +
> > +	return 0;
> > +}
> > +
> > +static int airoha_npu_devfreq_target(struct device *dev, unsigned long *freq,
> > +				     u32 flags)
> > +{
> > +	struct airoha_npu *npu = dev_get_drvdata(dev);
> > +
> > +	return clk_set_rate(npu->clk, *freq);
> > +}
> > +
> > +static int airoha_npu_devfreq_get_dev_status(struct device *dev,
> > +					     struct devfreq_dev_status *stat)
> > +{
> > +	struct airoha_npu *npu = dev_get_drvdata(dev);
> > +
> > +	stat->busy_time = 0;
> > +	stat->total_time = 0;
> > +	stat->current_frequency = clk_get_rate(npu->clk);
> > +
> > +	return 0;
> > +}
> > +
> > +static struct devfreq_dev_profile airoha_npu_devfreq_profile = {
> > +	.target = airoha_npu_devfreq_target,
> > +	.get_dev_status = airoha_npu_devfreq_get_dev_status,
> > +	.get_cur_freq = airoha_npu_devfreq_get_cur_freq
> > +};
> > +
> > +static int airoha_npu_devfreq_probe(struct device *dev)
> > +{
> > +	struct airoha_npu *npu = dev_get_drvdata(dev);
> > +	struct devfreq *devfreq;
> > +	int ret;
> > +
> > +	npu->clk = devm_clk_get_optional_enabled(dev, NULL);
> > +	if (IS_ERR(npu->clk))
> > +		return dev_err_probe(dev, PTR_ERR(npu->clk), "failed to get clk\n");
> > +
> > +	ret = devm_pm_opp_of_add_table(dev);
> 
> I guess this change is not backward compatible since the device probe will fail
> if the OPP table is not defined, right?
>

Yes you are right... The idea is that if clock is there then OPP should be
also there. Maybe I can update the DT patch and make it a required
property?

But still I think code should account this right? So -ENODEV should be
ignored and return early... 
 
> 
> > +	if (ret)
> > +		return dev_err_probe(dev, ret, "failed to parse NPU freq thresholds\n");
> > +
> > +	npu->gov_data.parent_type = CPUFREQ_PARENT_DEV;
> > +	devfreq = devm_devfreq_add_device(dev, &airoha_npu_devfreq_profile,
> > +					  DEVFREQ_GOV_PASSIVE, &npu->gov_data);
> > +
> > +	return PTR_ERR_OR_ZERO(devfreq);
> > +}
> > +
> >  static const struct airoha_npu_soc_data en7581_npu_soc_data = {
> >  	.fw_rv32 = {
> >  		.name = NPU_EN7581_FIRMWARE_RV32,
> > @@ -804,7 +862,7 @@ static int airoha_npu_probe(struct platform_device *pdev)
> >  
> >  	platform_set_drvdata(pdev, npu);
> >  
> > -	return 0;
> > +	return airoha_npu_devfreq_probe(dev);
> >  }
> >  
> >  static struct platform_driver airoha_npu_driver = {
> > diff --git a/include/linux/soc/airoha/airoha_offload.h b/include/linux/soc/airoha/airoha_offload.h
> > index 7589fccfeef6..ac776dc31487 100644
> > --- a/include/linux/soc/airoha/airoha_offload.h
> > +++ b/include/linux/soc/airoha/airoha_offload.h
> > @@ -6,6 +6,7 @@
> >  #ifndef AIROHA_OFFLOAD_H
> >  #define AIROHA_OFFLOAD_H
> >  
> > +#include <linux/devfreq.h>
> >  #include <linux/skbuff.h>
> >  #include <linux/spinlock.h>
> >  #include <linux/workqueue.h>
> > @@ -167,6 +168,8 @@ struct airoha_npu {
> >  #if (IS_BUILTIN(CONFIG_NET_AIROHA_NPU) || IS_MODULE(CONFIG_NET_AIROHA_NPU))
> >  	struct device *dev;
> >  	struct regmap *regmap;
> > +	struct clk *clk;
> > +	struct devfreq_passive_data gov_data;
> >  
> >  	struct airoha_npu_core {
> >  		struct airoha_npu *npu;
> > -- 
> > 2.55.0
> > 



-- 
	Ansuel
