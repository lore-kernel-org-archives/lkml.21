Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332800;
	b=gjGUdyqYVA8B+kGgTSgX+u1WeN2ShUkP38J+5AxUOwLhhRiOWbPXpiVWxkm9ZWvZ0oc2
	 s18u0GPDv+ACYAa7NOU/RUdcKPuUqNyXEEss6SVN4JfunXmJHKGz7iUW6mIM+OTac/1Xi
	 t3mzdcHzv+DL0lv4DACeZodP1y4tQt0xYdGY3t5xHcScd6e1t8AWYxF8GBkGfpfejLZMO
	 CIqAlGCXbe/T79i1aPpGQF3IPFgdT99xeCfVM6XgtrBSFsGaypXGyw6H48OZsf1weo6GE
	 /Rw9aAWeLNHGnHUNWMDbp4a3WqJSnWiL9nze06USZSj0pEJ7CrvofWzIoeYDfl2Pa/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=dXMLTOlHROhqI5ZwVX7+z4A4Myp2Nlx0wh+PqXcg7OY=;
	b=xTocAB0nG7A7W8TeT+WN0NTBgo73LM+Ko+RBnsMIYYQN9YIi/zyi77kG+HHJKlAy5qT8
	 FZAjfWYKu0OqdvfK3+6xDCDWjcuAU4Ya/7dIM9sMaLoCBk1aaqMX8ejUpiTbXzqG3y8p+
	 E4FAxfwC9OkVhg4MpSZG++U74vzfXhWDv19s2JqQsCsmH7MRAaL01O/mO+okwnhK8NM4w
	 BxAyFve5qpgAAC2bddQukUKduqT/6Ri6PKQj4zl2ItnSjl7t12POAivIEetxBfQ/XjtV8
	 sHXqS2fbSpC1/ru0O57RVniqK4Lhc8xQUO0XcawEkhv52ww95YJxV6zfyg4qGPyaPBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nLnqrJSN;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6436606A33A
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6436606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nLnqrJSN
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so3866865e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:06:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797332798; x=1797937598; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dXMLTOlHROhqI5ZwVX7+z4A4Myp2Nlx0wh+PqXcg7OY=;
        b=nLnqrJSNI63DjXYOrSCgtlo0cf0f5MeZlh6L8ZIRPfsu3fEnWHzKKqki6c4uh4y7SW
         /w3it7TTmQot1KMEuS6cLDzFyYbkFTzmB6E2zRG64Y2lSSX5FzJfTMKrT9bLBAejlFSV
         cXv6Seuv4xfN+hNNYlWkM8Bjtyz2Vad1X47xO1GXR0UCrPBXgpajbbgUXV9zTVlLlWoL
         r4P3LAZsI+kxydB0tH+8zPBBRzXBW4k1p9o9wqeJ/CsKe/37fh8YJQ6/bqOFZCURRXy5
         AyPyN9Y2seyfPX5mbfY+EO66xeh24iyZ2T6E6wWjGlQorMbYEGGij0E43s3guG75zZDT
         LOhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332798; x=1797937598;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dXMLTOlHROhqI5ZwVX7+z4A4Myp2Nlx0wh+PqXcg7OY=;
        b=jreso6HyDc5Q9k1TRHljoQSSrprhfvAi8tDSaZdGFBgLRkGHyPcl96a+yLQ6tRC+nl
         SvRMU6JjH6oZCtVq6QtUHZEGaLL/ASfCwu0Yw6fOPX/hPIHWQ7+L5woyptvXFVgzcbew
         ArTjWO/+IRb+ai2dbO+GBupC0+jA/PIU5wt//1RdyQVM20hOdV/pTkQLvw9YMQKjXmJQ
         +8e/yNYWSRR2YsI2+hkBAQ/I3DM+fcpCGrs1qTXFuyCx/KDTs+8FzX9FoFps+yws//Bf
         z+Im8OrqZzZPXNwz/HhbGaxgF2z8PXrrHodFVkSZQKoDAF/l+YQt5TwzhnoSnWPFeM/t
         InHg==
X-Forwarded-Encrypted: i=1; AL+hErFxXNBhlkAJ0vdSx+BgXOTOcQVShxChHEiH3TDDSojWVowfT9okXLtbUF0AtyAB/FaUmGQhsF1hZ5cFM+4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZOzcs5RvTyaLQzwOWHh7kXgRKHN7/b8k4zSWehC9ewvCBa81B
	hP5r4UWhTyu9EwKQtKGmyZqTi/wbZKrX4RtcLb5/lADXRAcu2Ar3kizVY/67phiSPg4=
X-Gm-Gg: AZFdTZcbzOgKgImQSlLD/Nv58kkWoWVkGvSDT2e+63/wehNNFD9ITc5XPNXq8evHRDh
	UC6u3olz9sKb7LD+FOcue+q5WCsErhFRiDwUOxZmgaXB2SB26CEr7DQvPktrexwMPeiYlGylJue
	mUxdoLIcPcA4jWt8ckuPsxUSBj/0lQ0XNMAb/ktQ1gBzlUhOZoM1YPeLqgu7CDeVgpK1xOZCCvS
	5sTaSGpXjtJ5unTdjFDoDlGlg0EAWZCTXHfCNdiF4jUCMkdCU+jGVuXAJOtSH7DfWkbqbcrt4S6
	8k4YMf49UQgg8z5XDqTWLTBwxO1bsZD8MykOw+ZHOz6+foepbMpZltndbn4vRzSl1bv5Qt7n/rE
	IrhRInPrCwdJxge3ob9HQYpadbH4A3zajiGrcP9ppah8MQbyNxG8TjnBAv+pGJlIGwcseZrS81F
	PBHqa7KUEDbTYiuHorN2OSGkCUHvqSSKMOrZ8zxzyOGcZsSFh9iEAip8aNotfDRZ52d5dCF/73J
	gGUy7r7dHubJ2dX4kox6tEIf0VPEzKkS4BmZxhsZQsrKxqtxrdZzqIYKaR3U8EyFUbsykAkhPRp
	M6aV7KNzsZwnhrM4+fsSc4fA1Xi5tPd/Jw==
X-Received: by 2002:a05:600c:4686:b0:4bd:8248:bb01 with SMTP id 5b1f17b1804b1-4bd8248bc8fmr99987035e9.20.1797332797790;
        Tue, 15 Dec 2026 03:06:37 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc2144sm40395625e9.8.2026.12.15.03.06.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:06:37 -0800 (PST)
Message-ID: <9b870969-d68f-4be5-8cf0-0e2ca12a5413@linaro.org>
Date: Tue, 15 Dec 2026 11:06:36 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] coresight: tmc: Add support for Embedded Trace
 Streamer (ETS)
To: Eric Chan <ericchancf@google.com>
Cc: Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@arm.com>,
 coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Suzuki K Poulose <suzuki.poulose@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
References: <20261211191316.1122535-1-ericchancf@google.com>
 <20261211191316.1122535-3-ericchancf@google.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261211191316.1122535-3-ericchancf@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 11/12/2026 19:13, Eric Chan wrote:
> Add support for the Embedded Trace Streamer (ETS) configuration of the
> CoreSight Trace Memory Controller (TMC), identified by DEVID[7:6] = 0b11.
> 
> Unlike ETB, ETF, and ETR, ETS has no internal SRAM or system memory
> buffer; it formats incoming ATB trace data and streams it directly to an
> external output port (for example, a USB trace bridge). Currently
> __tmc_probe() rejects ETS devices with -EINVAL.
> 
> Register ETS as a CORESIGHT_DEV_SUBTYPE_SINK_PORT sink supporting sysfs
> mode:
> - Expose trigger_cntr and stop_on_flush via coresight_ets_groups,
>    omitting buffer_size.
> - Skip misc character device registration and RSZ reads because ETS has
>    no readable memory buffer.
> - Remove the stale ret = -ENOMEM initialization in __tmc_probe() so the
>    no-miscdev path returns 0 on success.
> - Add ETS enable/disable hardware operations in coresight-tmc-ets.c and
>    stop active ETS streams in tmc_shutdown().
> 
> Signed-off-by: Eric Chan <ericchancf@google.com>
> ---
>   .../testing/sysfs-bus-coresight-devices-tmc   |   3 +-
>   drivers/hwtracing/coresight/Makefile          |   2 +-
>   .../hwtracing/coresight/coresight-tmc-core.c  |  41 ++++-
>   .../hwtracing/coresight/coresight-tmc-ets.c   | 157 ++++++++++++++++++
>   drivers/hwtracing/coresight/coresight-tmc.h   |   4 +
>   5 files changed, 199 insertions(+), 8 deletions(-)
>   create mode 100644 drivers/hwtracing/coresight/coresight-tmc-ets.c
> 
> diff --git a/Documentation/ABI/testing/sysfs-bus-coresight-devices-tmc b/Documentation/ABI/testing/sysfs-bus-coresight-devices-tmc
> index 55e298b9c4a4..9b836877ebf6 100644
> --- a/Documentation/ABI/testing/sysfs-bus-coresight-devices-tmc
> +++ b/Documentation/ABI/testing/sysfs-bus-coresight-devices-tmc
> @@ -90,7 +90,8 @@ KernelVersion:	4.19
>   Contact:	Mathieu Poirier <mathieu.poirier@linaro.org>
>   Description:	(RW) Size of the trace buffer for TMC-ETR when used in SYSFS
>   		mode. Writable only for TMC-ETR configurations. The value
> -		should be aligned to the kernel pagesize.
> +		should be aligned to the kernel pagesize. Not available
> +		for TMC-ETS configurations.
>   
>   What:		/sys/bus/coresight/devices/<memory_map>.tmc/buf_modes_available
>   Date:		August 2023
> diff --git a/drivers/hwtracing/coresight/Makefile b/drivers/hwtracing/coresight/Makefile
> index ab16d06783a5..753f55e0bfc2 100644
> --- a/drivers/hwtracing/coresight/Makefile
> +++ b/drivers/hwtracing/coresight/Makefile
> @@ -31,7 +31,7 @@ coresight-y := coresight-core.o  coresight-etm-perf.o coresight-platform.o \
>   		coresight-syscfg-configfs.o coresight-trace-id.o
>   obj-$(CONFIG_CORESIGHT_LINK_AND_SINK_TMC) += coresight-tmc.o
>   coresight-tmc-y := coresight-tmc-core.o coresight-tmc-etf.o \
> -		      coresight-tmc-etr.o
> +		      coresight-tmc-etr.o coresight-tmc-ets.o
>   obj-$(CONFIG_CORESIGHT_SINK_TPIU) += coresight-tpiu.o
>   obj-$(CONFIG_CORESIGHT_SINK_ETBV10) += coresight-etb10.o
>   obj-$(CONFIG_CORESIGHT_LINKS_AND_SINKS) += coresight-funnel.o \
> diff --git a/drivers/hwtracing/coresight/coresight-tmc-core.c b/drivers/hwtracing/coresight/coresight-tmc-core.c
> index 2e67e4a6d963..f46705c07f9c 100644
> --- a/drivers/hwtracing/coresight/coresight-tmc-core.c
> +++ b/drivers/hwtracing/coresight/coresight-tmc-core.c
> @@ -293,9 +293,9 @@ static ssize_t tmc_get_sysfs_trace(struct tmc_drvdata *drvdata, loff_t pos, size
>   		return tmc_etb_get_sysfs_trace(drvdata, pos, len, bufpp);
>   	case TMC_CONFIG_TYPE_ETR:
>   		return tmc_etr_get_sysfs_trace(drvdata, pos, len, bufpp);
> +	default:
> +		return -EINVAL;
>   	}
> -
> -	return -EINVAL;
>   }
>   
>   static ssize_t tmc_read(struct file *file, char __user *data, size_t len,
> @@ -565,10 +565,20 @@ static struct attribute *coresight_tmc_attrs[] = {
>   	NULL,
>   };
>   
> +static struct attribute *coresight_tmc_ets_attrs[] = {
> +	&dev_attr_trigger_cntr.attr,
> +	&dev_attr_stop_on_flush.attr,
> +	NULL,
> +};
> +
>   static const struct attribute_group coresight_tmc_group = {
>   	.attrs = coresight_tmc_attrs,
>   };
>   
> +static const struct attribute_group coresight_tmc_ets_group = {
> +	.attrs = coresight_tmc_ets_attrs,
> +};
> +
>   static const struct attribute_group coresight_tmc_mgmt_group = {
>   	.attrs = coresight_tmc_mgmt_attrs,
>   	.name = "mgmt",
> @@ -587,6 +597,12 @@ static const struct attribute_group *coresight_etr_groups[] = {
>   	NULL,
>   };
>   
> +static const struct attribute_group *coresight_ets_groups[] = {
> +	&coresight_tmc_ets_group,
> +	&coresight_tmc_mgmt_group,
> +	NULL,
> +};
> +
>   static bool tmc_etr_can_use_sg(struct device *dev)
>   {
>   	int ret;
> @@ -784,8 +800,6 @@ static int __tmc_probe(struct device *dev, struct resource *res)
>   	if (ret)
>   		return ret;
>   
> -	ret = -ENOMEM;
> -
>   	/* Validity for the resource is already checked by the AMBA core */
>   	base = devm_ioremap_resource(dev, res);
>   	if (IS_ERR(base)) {
> @@ -808,7 +822,8 @@ static int __tmc_probe(struct device *dev, struct resource *res)
>   	if (drvdata->config_type == TMC_CONFIG_TYPE_ETR) {
>   		drvdata->size = tmc_etr_get_default_buffer_size(dev);
>   		drvdata->max_burst_size = tmc_etr_get_max_burst_size(dev);
> -	} else {
> +	} else if (drvdata->config_type == TMC_CONFIG_TYPE_ETB ||
> +		   drvdata->config_type == TMC_CONFIG_TYPE_ETF) {
>   		drvdata->size = readl_relaxed(drvdata->base + TMC_RSZ) * 4;
>   	}
>   
> @@ -844,6 +859,13 @@ static int __tmc_probe(struct device *dev, struct resource *res)
>   		desc.ops = &tmc_etf_cs_ops;
>   		dev_list = "tmc_etf";
>   		break;
> +	case TMC_CONFIG_TYPE_ETS:
> +		desc.groups = coresight_ets_groups;
> +		desc.type = CORESIGHT_DEV_TYPE_SINK;
> +		desc.subtype.sink_subtype = CORESIGHT_DEV_SUBTYPE_SINK_PORT;
> +		desc.ops = &tmc_ets_cs_ops;
> +		dev_list = "tmc_ets";
> +		break;
>   	default:
>   		pr_err("%s: Unsupported TMC config\n", desc.name);
>   		ret = -EINVAL;
> @@ -871,6 +893,10 @@ static int __tmc_probe(struct device *dev, struct resource *res)
>   		goto out;
>   	}
>   
> +	/* ETS has no readable memory buffer, so skip miscdev registration */
> +	if (drvdata->config_type == TMC_CONFIG_TYPE_ETS)
> +		goto out;
> +
>   	drvdata->miscdev.name = desc.name;
>   	drvdata->miscdev.minor = MISC_DYNAMIC_MINOR;
>   	drvdata->miscdev.fops = &tmc_fops;
> @@ -910,6 +936,8 @@ static void tmc_shutdown(struct amba_device *adev)
>   
>   	if (drvdata->config_type == TMC_CONFIG_TYPE_ETR)
>   		tmc_etr_disable_hw(drvdata);
> +	else if (drvdata->config_type == TMC_CONFIG_TYPE_ETS)
> +		tmc_ets_disable_hw(drvdata);
>   
>   	/*
>   	 * We do not care about coresight unregister here unlike remove
> @@ -929,7 +957,8 @@ static void __tmc_remove(struct device *dev)
>   	 * etb fops in this case, device is there until last file
>   	 * handler to this device is closed.
>   	 */
> -	misc_deregister(&drvdata->miscdev);
> +	if (drvdata->miscdev.fops)
> +		misc_deregister(&drvdata->miscdev);
>   	if (drvdata->crashdev.fops)
>   		misc_deregister(&drvdata->crashdev);
>   	coresight_unregister(drvdata->csdev);
> diff --git a/drivers/hwtracing/coresight/coresight-tmc-ets.c b/drivers/hwtracing/coresight/coresight-tmc-ets.c
> new file mode 100644
> index 000000000000..8467fdb8f8cb
> --- /dev/null
> +++ b/drivers/hwtracing/coresight/coresight-tmc-ets.c
> @@ -0,0 +1,157 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Copyright (C) 2026 Google LLC
> + * Author: Eric Chan <ericchancf@google.com>
> + */
> +
> +#include <linux/coresight.h>
> +#include <linux/device.h>
> +#include <linux/io.h>
> +#include <linux/spinlock.h>
> +#include <linux/types.h>
> +
> +#include "coresight-priv.h"
> +#include "coresight-tmc.h"
> +
> +static int __tmc_ets_enable_hw(struct tmc_drvdata *drvdata)
> +{
> +	int rc = 0;
> +	u32 ffcr;
> +
> +	CS_UNLOCK(drvdata->base);
> +
> +	/* Wait for TMCSReady bit to be set */
> +	rc = tmc_wait_for_tmcready(drvdata);
> +	if (rc) {
> +		dev_err(&drvdata->csdev->dev,
> +			"Failed to enable: TMC not ready\n");
> +		CS_LOCK(drvdata->base);
> +		return rc;
> +	}
> +
> +	ffcr = TMC_FFCR_EN_FMT | TMC_FFCR_EN_TI | TMC_FFCR_FON_FLIN |
> +		TMC_FFCR_FON_TRIG_EVT | TMC_FFCR_TRIGON_TRIGIN;
> +	if (drvdata->stop_on_flush)
> +		ffcr |= TMC_FFCR_STOP_ON_FLUSH;
> +	writel_relaxed(ffcr, drvdata->base + TMC_FFCR);
> +
> +	writel_relaxed(drvdata->trigger_cntr, drvdata->base + TMC_TRG);
> +	tmc_enable_hw(drvdata);
> +
> +	CS_LOCK(drvdata->base);
> +	return rc;

Can we extract out a function for this into tmc-core? There are 3 copies 
now of the same thing at the end of every device's enable function.

> +}
> +
> +static int tmc_ets_enable_hw(struct tmc_drvdata *drvdata)
> +{
> +	int rc = coresight_claim_device(drvdata->csdev);
> +
> +	if (rc)
> +		return rc;
> +
> +	rc = __tmc_ets_enable_hw(drvdata);
> +	if (rc)
> +		coresight_disclaim_device(drvdata->csdev);
> +
> +	return rc;
> +}
> +
> +static void __tmc_ets_disable_hw(struct tmc_drvdata *drvdata)
> +{
> +	CS_UNLOCK(drvdata->base);
> +
> +	tmc_flush_and_stop(drvdata);
> +
> +	tmc_disable_hw(drvdata);
> +
> +	CS_LOCK(drvdata->base);
> +}
> +
> +void tmc_ets_disable_hw(struct tmc_drvdata *drvdata)
> +{
> +	__tmc_ets_disable_hw(drvdata);
> +	coresight_disclaim_device(drvdata->csdev);
> +}


> +
> +static int tmc_enable_ets_sink_sysfs(struct coresight_device *csdev)
> +{
> +	int ret = 0;
> +	unsigned long flags;
> +	struct tmc_drvdata *drvdata = dev_get_drvdata(csdev->dev.parent);
> +
> +	raw_spin_lock_irqsave(&drvdata->spinlock, flags);
> +
> +	/*
> +	 * In sysFS mode we can have multiple writers per sink. Since this
> +	 * sink is already enabled, the HW need not be touched.
> +	 */
> +	if (coresight_get_mode(csdev) == CS_MODE_SYSFS) {
> +		csdev->refcnt++;
> +		goto out;
> +	}
> +
> +	ret = tmc_ets_enable_hw(drvdata);
> +	if (!ret) {
> +		coresight_set_mode(csdev, CS_MODE_SYSFS);
> +		csdev->refcnt++;
> +	}
> +out:
> +	raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);

Minor nit, but you can use the new guard() thing and avoid the goto and 
unlock.

> +
> +	return ret;
> +}
> +
> +static int tmc_enable_ets_sink(struct coresight_device *csdev,
> +			       enum cs_mode mode,
> +			       struct coresight_path *path)
> +{
> +	int ret;
> +
> +	switch (mode) {
> +	case CS_MODE_SYSFS:
> +		ret = tmc_enable_ets_sink_sysfs(csdev);
> +		break;
> +	default:
> +		ret = -EINVAL;
> +		break;
> +	}
> +
> +	if (ret)
> +		return ret;
> +
> +	dev_dbg(&csdev->dev, "TMC-ETS enabled\n");
> +	return 0;
> +}
> +
> +static int tmc_disable_ets_sink(struct coresight_device *csdev)
> +{
> +	unsigned long flags;
> +	struct tmc_drvdata *drvdata = dev_get_drvdata(csdev->dev.parent);
> +
> +	raw_spin_lock_irqsave(&drvdata->spinlock, flags);
> +
> +	csdev->refcnt--;
> +	if (csdev->refcnt) {
> +		raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);

Ditto. The rest LGTM though.

> +		return -EBUSY;
> +	}
> +
> +	/* Complain if we (somehow) got out of sync */
> +	WARN_ON_ONCE(coresight_get_mode(csdev) == CS_MODE_DISABLED);
> +	tmc_ets_disable_hw(drvdata);
> +	coresight_set_mode(csdev, CS_MODE_DISABLED);
> +
> +	raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);
> +
> +	dev_dbg(&csdev->dev, "TMC-ETS disabled\n");
> +	return 0;
> +}
> +
> +static const struct coresight_ops_sink tmc_ets_sink_ops = {
> +	.enable		= tmc_enable_ets_sink,
> +	.disable	= tmc_disable_ets_sink,
> +};
> +
> +const struct coresight_ops tmc_ets_cs_ops = {
> +	.sink_ops	= &tmc_ets_sink_ops,
> +};
> diff --git a/drivers/hwtracing/coresight/coresight-tmc.h b/drivers/hwtracing/coresight/coresight-tmc.h
> index 319a354ede9f..795efaff5251 100644
> --- a/drivers/hwtracing/coresight/coresight-tmc.h
> +++ b/drivers/hwtracing/coresight/coresight-tmc.h
> @@ -105,6 +105,7 @@ enum tmc_config_type {
>   	TMC_CONFIG_TYPE_ETB,
>   	TMC_CONFIG_TYPE_ETR,
>   	TMC_CONFIG_TYPE_ETF,
> +	TMC_CONFIG_TYPE_ETS,
>   };
>   
>   enum tmc_mode {
> @@ -342,6 +343,9 @@ extern const struct coresight_ops tmc_etr_cs_ops;
>   ssize_t tmc_etr_get_sysfs_trace(struct tmc_drvdata *drvdata,
>   				loff_t pos, size_t len, char **bufpp);
>   
> +/* ETS functions */
> +void tmc_ets_disable_hw(struct tmc_drvdata *drvdata);
> +extern const struct coresight_ops tmc_ets_cs_ops;
>   
>   #define TMC_REG_PAIR(name, lo_off, hi_off)				\
>   static inline u64							\

