Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829506;
	b=0oW/TLwXZVHiir59NeFLUOcC2M0VLtb7BLFX5/7ydVb1FV7KtWq388ZC79EWBeJnuUDo
	 Y5Mqp+S2+VePGaQUJZhjKzScXhXx2a1RLg4EzlgZJvX47JN0fZ0Pv+xXxY1oDgzMKYXtt
	 AGKtc97q56g/0afTwqRfBLc9rt8/bOr1kIDR/dn7REgi2gdJVgf6UgQqBxHIgZX8JFZRr
	 bk3s9cR0RlfmjTLqgWD9kWHoeKtL0v/PGoymtpeuF6r6alTeudoSFfnoAZgtTUgbLdJn9
	 7KGyRxAa1FnDbdsIGT7q/Ru92l1ZsE/2HsveinRpK8b4b+iqyzjoxUPedigBPTONcRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=0xaNXw1d65h6HWoOU1XKm1zs5qu90TlCi++iVIaizLM=;
	b=rBXBPLstCKd1ef0CEjVavnvrRtMW/ayXNlxHVbnoCxsgJ73PrV0DYFbGMDv/PsBDOq5L
	 z16qeUNEMPEYrO1v9el7H7GR3/P71FRtg+FjnMRgfamHSEpvP40XD8UOlndRVRYhTDePU
	 Op9ZgbVsltxVH9K74gvjbhxXCx0GTkoHqqv3qmkdsPuf/xl0p6ZY7d4s+mHdErwqqXFM8
	 4XQhBodfIZFOR9bLUyJ+N/EU5UhznM54UW3MrsZLkKwvdDyvRnyNOLATRL2h1K+0Ko6C5
	 h8DvZ1wN5g4aWOX1ButvjENWmbxL9aIl+WXWKvu6mrDzpUC9o7Msyb9Rg5rwmU/bEfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZjTslGlL;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0296606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0296606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZjTslGlL
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38aa699ce1cso2301501eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 21:05:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797829505; x=1798434305; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0xaNXw1d65h6HWoOU1XKm1zs5qu90TlCi++iVIaizLM=;
        b=ZjTslGlL87pUrjMmRC32ww54kMqZSv1O6BwoTax542ZPtoI/JhsnTuZth/hkhgER2n
         Y99jPESdPecKv7cJdjbrBU7UWOC7hYRiHw3HVu4i8ZlNRR7Zo0aMNYLTrYhalJSDhlHy
         cEn1M2wFCtDfidia1vjsJUmwt3J3BzGD3IgudkM0DGsywKL+19z7AB7izyLMUD5StQYG
         PgK8/7LkV3j4lGpzjQdiGiTPBFnRFrivhUZUV7hEk7dtnLqOBdt3C/rs542f/f3LgBHh
         5+hQi6BPfxrEWQzdcQDpluYtCFN2CjcaErOHu6lrFoNJ/xKbdgB41P0WaoVhtjrv4P3k
         rJgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797829505; x=1798434305;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0xaNXw1d65h6HWoOU1XKm1zs5qu90TlCi++iVIaizLM=;
        b=e7ujzKM4crLSxwPdP5hqZVO7z90lslTS8EQ+AoIhZO1FwmE4oAxsKW7OZ9G9nCH4y6
         vc6g/GhCiCIPGs/wCXlubCK+bTSEm7blizr6nxWe5TnbSmzlhFXWx/bBKimDrddNIMqC
         K8LHJdAYGN3pI2zyb33BBJhIp5Al12lpfQVvgCkIV1t6f4YldH0mD030yq46k+kPPnnu
         AvEgL90SP1btoiuAToj/mcP5OI8NXK43FPsErTIPjf09AzbOczqk2zIkHyo1wxnnLvp/
         T2fA70G/kKHirFKQwNFLYA7I4D1kTjb4+X7MV0/2TUwRrBN/2Df1r0hNGQe4ftRG+qgf
         0J3A==
X-Forwarded-Encrypted: i=1; AL+hErHEaln+FljqdQP8PWkuIDOMVqUTOx/ZvkkyzR6wL2OiQjdX8y2OpodSUw778I4+rGLXnXGsFhWm9GegEXM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgUndnROmsPYeV4flhGqBo+gwYLcD8xUp1xMEPKr/ULe4USFFk
	8zp9WRFeOEMnzklmlpgPO8uIZZSH3F4ByOrWFnGvJv7al2I4vW7QZnvDkcezvLYejgo=
X-Gm-Gg: AZFdTZd7G8FBiyNDzuGWX+iznmGWweViPMhj1/FCTIXCBl66A2ExxiuvTEpL5yAj6hX
	PyChLqRwRqYxEMIBbH+0YOXsVV5e5z7vmQ1Nn9LHSCexztXFH31nwxNS3oUl65re10cYkJlW/zd
	yuew76si8tQoVQeuDXK1JIjQGz5kpcYlQU7MH4DH+shO2vTjPK/vy3a8swy/eAFvLhNBdyxIqM4
	FDf5eI/BI+nR6ScN9y/NWcDyGwo4NxSIW6rgyfYY/PO2TvtZaB7Ixy6zAytyA77MIooBhL51JS9
	qsFreUZ/0uwEFbzUH9GxBVrILXFJWRRc6qa1Ax1lYt3ACcC8vo9VkdXl4Ti6fA3prclToBC1mDK
	JMSvXyf2FjA5JABwphqk2oEhwiwBf4I94s3J+Y/gRT/8rfDdkFTkLoC5OkKL2YJGGmlVYaO57f0
	HmPAy25BG6XDpsQZ0MZzK0JE+36MVU/0aYO/+DjtOJ9YEQiTQKA6/3bafag+lpSbTCMBbVh4lYj
	hXfoe37ZtInbpziLZ7pfa1KDraKwOKnu6SJGDei2TyWRMRnqpEBvjhaC9HrubBuZIpT8m5YoNHx
	Fkz943u6EBottm7G54oj+QQLiGCnnn04ewTg2yFEBO7QZSJ20rfZ
X-Received: by 2002:a05:7300:6146:b0:389:9662:df38 with SMTP id 5a478bee46e88-38a9a0d3c49mr9173202eec.5.1797829504805;
        Sun, 20 Dec 2026 21:05:04 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm20903801eec.17.2026.12.20.21.05.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 21:05:04 -0800 (PST)
Date: Mon, 21 Dec 2026 10:35:01 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: chuan.liu@amlogic.com
Cc: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>,
	Stephen Boyd <sboyd@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Subject: Re: [PATCH v3 2/4] cpufreq: dt: Support multi-clock OPP tables
Message-ID: <ayizfY-Mv3vCUgQg@vireshk-B250M-D3H>
References: <20261218-opp_core-v3-0-5ec89ca51b4a@amlogic.com>
 <20261218-opp_core-v3-2-5ec89ca51b4a@amlogic.com>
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
In-Reply-To: <20261218-opp_core-v3-2-5ec89ca51b4a@amlogic.com>

On 18-12-26, 17:12, Chuan Liu via B4 Relay wrote:
> From: Chuan Liu <chuan.liu@amlogic.com>
> 
> The cpufreq-dt driver currently changes frequency through
> dev_pm_opp_set_rate(), which is intended for single-clock OPP tables.
> 
> For multi-clock OPP tables, use the first clock as the primary
> frequency key to find the target OPP, and pass the complete OPP to
> dev_pm_opp_set_opp(). This lets the OPP core configure all clocks
> through the OPP table's config_clks callback.
> 
> Keep the existing dev_pm_opp_set_rate() path for single-clock OPP
> tables. Use dev_pm_opp_get_clk_count() to select between the two
> paths.
> 
> Signed-off-by: Chuan Liu <chuan.liu@amlogic.com>
> ---
>  drivers/cpufreq/cpufreq-dt.c | 27 +++++++++++++++++++++++++--
>  1 file changed, 25 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/cpufreq/cpufreq-dt.c b/drivers/cpufreq/cpufreq-dt.c
> index 7d5079fd1688..10189b66c310 100644
> --- a/drivers/cpufreq/cpufreq-dt.c
> +++ b/drivers/cpufreq/cpufreq-dt.c
> @@ -31,6 +31,7 @@ struct private_data {
>  	struct device *cpu_dev;
>  	struct cpufreq_frequency_table *freq_table;
>  	bool have_static_opps;
> +	bool have_multi_clks;
>  	int opp_token;
>  };
>  
> @@ -51,9 +52,23 @@ static struct private_data *cpufreq_dt_find_data(int cpu)
>  static int set_target(struct cpufreq_policy *policy, unsigned int index)
>  {
>  	struct private_data *priv = policy->driver_data;
> -	unsigned long freq = policy->freq_table[index].frequency;
> +	struct dev_pm_opp *opp __free(put_opp) = NULL;
> +	unsigned long freq = policy->freq_table[index].frequency * 1000UL;
>  
> -	return dev_pm_opp_set_rate(priv->cpu_dev, freq * 1000);
> +	if (!priv->have_multi_clks)
> +		return dev_pm_opp_set_rate(priv->cpu_dev, freq);
> +
> +	/*
> +	 * The cpufreq freq table is built from the OPP key, which is the
> +	 * rate of the first clock. Look up the target OPP using the first
> +	 * clock's rate, then let dev_pm_opp_set_opp() program all clocks
> +	 * of the OPP via the OPP table's config_clks callback.
> +	 */
> +	opp = dev_pm_opp_find_freq_ceil_indexed(priv->cpu_dev, &freq, 0);
> +	if (IS_ERR(opp))
> +		return PTR_ERR(opp);
> +
> +	return dev_pm_opp_set_opp(priv->cpu_dev, opp);

Why can't we have the same path for both single/multi clk case here ?
What about using find_freq_ceil followed by set opp for all cases ?

-- 
viresh
