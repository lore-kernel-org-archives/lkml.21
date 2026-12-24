Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109333;
	b=zOiqgll/qiKtiI0LlXgLO+WOdKj/OcB8wgSk67x9PoVW+aCtpZ0KfGlMm9Vhk2vBP1lc
	 RhB0Fiv1mADi3NFU2cyM3tHtAo8QQajr13l+LMGa4PItXjf1JVhche7LNKJL99d3AsqFr
	 HVIUB3owycPInaHZb1r6x6FqBjfYSaLa/wHKP/t/Kju29d61FsK/FHGfl1Rt+FTyKlHoZ
	 K99cAO0imfsd7By9kwMFHzkBuDIBYg7CXQHW/OOgYlG7Sb+C41+KpMNE2xA206miElIzZ
	 dAiFK4umcUWzab9NeNzGW/mJGlIz8TT1Rs6NrAsNerr32Z1cjO4W0odcmJD8w+1ITOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109333;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0fDzG9V3qiKJy9VK3iutKGh08ABg8cIk+8xcb5PCTAs=;
	b=yY/evZKgD8K3zgU9qVEDQJSVj/x5gVwj155QxCQsb4KkMFDfCv+YY+6UUbJJudOGczP0
	 hR6wwFnLCtKVjPEvj91hWmGpAVV5cGnMEZL/Lbu7yqTmPBga24fIN0Jn1G9bH+k12zPhF
	 cz+dzNlaF8WZlHZKr7zIlLS8qjkwMCLBx1YGyXOg7GLvaUpxCZudTOEGftMwyw1LOWMlT
	 iDZs93gNXimU3EeJbRcNU9p68E23nr8gF0sr0+nUkfzXareOjDp5nKAK53ivfxe3IgRDs
	 Q1YhAV+O5FUO8csW4np9bkEGlP7va43QvHKpzhgL1jESF4q0+Ya+XTdB8vJ4/cr4KRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OG4oQhhP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5477606A31F;
	Thu, 24 Dec 2026 10:48:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OG4oQhhP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BACB1F000D9;
	Thu, 24 Dec 2026 10:48:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798109333;
	bh=0fDzG9V3qiKJy9VK3iutKGh08ABg8cIk+8xcb5PCTAs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OG4oQhhP1/4XsfuLw+ObupWfcNpD8xJqT5+8zCfL+MuZqwddYRSmlnJadIp9PcPs4
	 gvx5+a/wqjOE7UYmz3GWYJko8nMI7rz7dZZqaivkCuZZMFpm44Ox6Yaago3mNYfYgW
	 elTLtVP/TPzJLp+S409IP9PE8WFHCVS0e3FWa5o22gCt4p0DrivJw1xr2b854bXX5s
	 3MAFB+9DbuA4ZT39DLRteAsGzUYcEET/JJhH9p47yhAuzyQ9u809diTY8OinZi0qa9
	 1toCQSmeMeryNnPOTBPwDGAsYHGJgMuwtrp+ZC4a+jhQm3EmG+W3NktIVv8AOO+sIq
	 eTt7B2rxgjHiQ==
Date: Thu, 24 Dec 2026 11:48:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yushan Li <yushan.li@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Jie Gan <jie.gan@oss.qualcomm.com>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org
Subject: Re: [PATCH 3/9] firmware: qcom: Add dump table driver
Message-ID: <20261224-sassy-idealistic-unicorn-bebc4c@quoll>
References: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
 <20261223-memory_dump-v1-3-d2c00c463ee4@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261223-memory_dump-v1-3-d2c00c463ee4@oss.qualcomm.com>

On Wed, Dec 23, 2026 at 04:57:04PM +0800, Yushan Li wrote:
> +static struct platform_device *qcom_dump_pdev;
> +
> +static char qcom_dump_regions[QCOM_DUMP_REGIONS_BUF_SIZE];

Do not create singletons.

> +
> +/*
> + * The parameters may be given more than once, which is how bootconfig renders
> + * an array, and each value may itself be a comma-separated list. Collect all
> + * of them in one static buffer: for a built-in driver this runs before the
> + * allocators are up.
> + */
> +static int qcom_dump_regions_set(const char *val, const struct kernel_param *kp)
> +{
> +	size_t len = strlen(qcom_dump_regions);
> +
> +	if (!val || !*val) {
> +		pr_warn("empty regions value ignored\n");
> +		return 0;
> +	}
> +
> +	if (len + strlen(val) + 2 > sizeof(qcom_dump_regions)) {
> +		pr_warn("regions buffer full, ignoring \"%s\"\n", val);
> +		return 0;
> +	}
> +
> +	if (len)
> +		qcom_dump_regions[len++] = ',';
> +	strscpy(qcom_dump_regions + len, val, sizeof(qcom_dump_regions) - len);
> +
> +	return 0;
> +}
> +
> +static const struct kernel_param_ops qcom_dump_regions_ops = {
> +	.set = qcom_dump_regions_set,
> +};
> +module_param_cb(regions, &qcom_dump_regions_ops, NULL, 0);
> +MODULE_PARM_DESC(regions, "Comma-separated dump regions: <name>:<id>:<size>[:<instance>] (instance requires 56-byte entries)");
> +
> +/**
> + * qcom_dump_parse_region() - Parse one region spec.
> + * @spec: Region spec to parse, modified in place.
> + * @has_instance: Whether the entry layout carries an instance id.
> + * @region: Region to fill in.
> + *
> + * Return: 0 on success or a negative error code if the region is invalid.
> + */
> +static int __init qcom_dump_parse_region(char *spec, bool has_instance,
> +					 struct qcom_dump_region *region)
> +{
> +	char *name = strsep(&spec, ":");
> +	char *id = strsep(&spec, ":");
> +	char *size = strsep(&spec, ":");
> +	char *instance = strsep(&spec, ":");
> +
> +	/* A leftover spec means there are more fields than expected */
> +	if (!name || !*name || !id || !size || spec || has_instance != !!instance) {
> +		pr_warn("malformed region, expected %s, skipping\n",
> +			has_instance ? "<name>:<id>:<size>:<instance>" :
> +			"<name>:<id>:<size>");
> +		return -EINVAL;
> +	}
> +
> +	if (strlen(name) >= sizeof(region->name)) {
> +		pr_warn("region name '%s' too long, skipping\n", name);
> +		return -EINVAL;
> +	}
> +
> +	if (kstrtou32(id, 0, &region->id)) {
> +		pr_warn("invalid id for '%s', skipping\n", name);
> +		return -EINVAL;
> +	}
> +
> +	if (kstrtou32(size, 0, &region->size) || !region->size) {
> +		pr_warn("invalid size for '%s', skipping\n", name);
> +		return -EINVAL;
> +	}
> +
> +	region->instance = 0;
> +	if (has_instance && kstrtou64(instance, 0, &region->instance)) {
> +		pr_warn("invalid instance for '%s', skipping\n", name);
> +		return -EINVAL;
> +	}
> +
> +	strscpy(region->name, name, sizeof(region->name));
> +
> +	return 0;
> +}
> +
> +static bool __init qcom_dump_region_is_dup(const struct qcom_dump_pdata *pdata,
> +					   const struct qcom_dump_region *region,
> +					   bool has_instance)
> +{
> +	unsigned int i;
> +
> +	for (i = 0; i < pdata->num_regions; i++) {
> +		if (pdata->regions[i].id != region->id)
> +			continue;
> +
> +		if (has_instance) {
> +			if (pdata->regions[i].instance != region->instance)
> +				continue;
> +			pr_warn("id 0x%x instance %llu of '%s' already used by '%s', skipping\n",
> +				region->id, region->instance, region->name,
> +				pdata->regions[i].name);
> +		} else {
> +			pr_warn("id 0x%x of '%s' already used by '%s', skipping\n",
> +				region->id, region->name, pdata->regions[i].name);
> +		}
> +		return true;
> +	}
> +
> +	return false;
> +}
> +
> +static int __init qcom_dump_init(void)
> +{
> +	const struct of_device_id *match;
> +	const struct qcom_dump_layout *layout;
> +	struct device_node *np;
> +	struct qcom_dump_region region;
> +	struct qcom_dump_pdata *pdata __free(kfree) = NULL;
> +	char *p = qcom_dump_regions;
> +	char *spec;
> +	const char *c;
> +	unsigned int num = 1;
> +	int ret;
> +
> +	if (!*qcom_dump_regions)
> +		return -ENODEV;
> +
> +	np = of_find_matching_node_and_match(NULL, qcom_dump_of_match, &match);
> +	if (!np) {
> +		pr_warn("regions are set but no IMEM dump-table node found\n");
> +		return -ENODEV;
> +	}
> +	layout = match->data;
> +	of_node_put(np);
> +
> +	for (c = qcom_dump_regions; *c; c++)
> +		if (*c == ',')
> +			num++;
> +
> +	pdata = kzalloc(struct_size(pdata, regions,
> +				    min_t(unsigned int, num, QCOM_DUMP_MAX_ENTRIES)),
> +				    GFP_KERNEL);
> +	if (!pdata)
> +		return -ENOMEM;
> +
> +	pdata->has_instance = layout->has_instance;
> +
> +	while ((spec = strsep(&p, ","))) {
> +		if (!*spec)
> +			continue;
> +
> +		if (pdata->num_regions >= QCOM_DUMP_MAX_ENTRIES) {
> +			pr_warn("entries exceed limit %d, ignoring the rest\n",
> +				QCOM_DUMP_MAX_ENTRIES);
> +			break;
> +		}
> +
> +		if (qcom_dump_parse_region(spec, layout->has_instance, &region))
> +			continue;
> +		if (qcom_dump_region_is_dup(pdata, &region, layout->has_instance))
> +			continue;
> +
> +		pdata->regions[pdata->num_regions++] = region;
> +	}
> +
> +	if (!pdata->num_regions)
> +		return -ENODEV;
> +
> +	ret = platform_driver_register(&qcom_dump_driver);
> +	if (ret)
> +		return ret;
> +
> +	qcom_dump_pdev = platform_device_register_data(NULL, "qcom_dump_table",
> +						       PLATFORM_DEVID_NONE, pdata,
> +						       struct_size(pdata, regions,
> +								   pdata->num_regions));
> +	if (IS_ERR(qcom_dump_pdev)) {
> +		platform_driver_unregister(&qcom_dump_driver);
> +		return PTR_ERR(qcom_dump_pdev);
> +	}
> +
> +	return 0;
> +}
> +module_init(qcom_dump_init);

No to another init code doing bunch of stuff in init, instead of using
standard driver infrastructure.

Best regards,
Krzysztof

