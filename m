Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350034;
	b=x4XJJLlKGezWT6DR2OCRwRRa7cOkSobiDYbCwJQvhNhaX9zMxE+n6CLiTevXhYGoNmkF
	 9EWGHfvfh7ZRo/qciuuDrjQNiS/c06Ug+bInsZwQuhVziI7TfNiDhU+FK73f1K7wH4vdP
	 p8iRiRCHT4Fu5LMrd+DGYdUVlDo6uCt/ScnvjOE0JcOSbxHG2eKqVy3xGPUo0yfzC0D2U
	 jleMPeA0x0u9l2bH5f99f6Y4ET9K6dzhaLXfW1wdOTHEZnx5ncvG2ZSL00fmQroF4cm5m
	 GVG8E5lVczMlbH+LYvf3UUn3l+E2QtL/zIPi1WQfM1ZyOBybDHs5LQf+bsENGgl8unA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Gc/93OghR3hYWj7TU7ySK9VhyAJZHr6xotWki0h56Ic=;
	b=R57Wz7zAuvWccvhCRNvE6fMrvGMeFkaB5g2seQIS/yKHM/TpuHptLlF4LITTGA1LGBDG
	 ZzH/rrEslrFbYS4gBk0WynsgUgrg6eqaJyL+PUQyTmTueJFQ5oYh+1KDwAiQ1MlX6mJp9
	 GeFYENZswiHlRzibWihoqGx3kacq8TPhRtzOi6ikL0Z31DMaLkWTfj1XDxQDm1gtJ+FC7
	 IFu0uxy3w8H7FOq7SV2K9cvaOolx/Rlx/ozs6UQqPeEWGhUzw0r34mNRQ4VMkRMiA9pqK
	 whmYfolz+fyTqvgHc030pKOxEuG0TWdz1+3l9oX0HFDYZT52s6aCkoIbSTgYkR14J8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ft9Uf5+L;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E845D606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E845D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ft9Uf5+L
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso544336a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:53:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797350032; x=1797954832; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gc/93OghR3hYWj7TU7ySK9VhyAJZHr6xotWki0h56Ic=;
        b=ft9Uf5+LmtOLqV0qULHxEKUMqqdrDaczijofDK80xFWDqSLIz1QRmllaQ5FtAZX6pF
         ZhRf5AJO3CXEfw8/8ARc5D/uOyUk6MbpS3RryHtEbRdHo2AGVrV4SBcQYRjrz4IB/0qj
         Y+W7N1/sgeYEKHwGHz7IVeHalB9Yw3dLBXrDigjH0Y0tNfwS9/lFPyUTm6WJwZj/lC9T
         2tpLapdq14INtLy/63Swd9232++LLw3GY6L+kfC91EiQ73/jwMKnWv68FE8YRP5w2NZ+
         GR/mXupFOQjkXusaqzKIKRrT6Ij2uZLJduu1NJMUp7E+C4aMT4ExECvfEaRBW0j3E5w7
         uVuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350032; x=1797954832;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gc/93OghR3hYWj7TU7ySK9VhyAJZHr6xotWki0h56Ic=;
        b=1KURKyCeyrCzMNbHZVy69V5BMwLJ4ZBWPGw/UHFle40Wpj/3F/X9jHVSLWQZp3rht8
         sygHx+PAhKzFCWlD/sGhuCyrEoEBirm0jTnqDoTA1zPporp3zU4OmfuVUDeQjdaJQ/L8
         p75vhMFlJJwsx0er+YIN/mVLedqfuQC2zphaKvr4L9g7AiXe5tsXASI29yQtU5wjKYT2
         7iYr0V9x/WKS465c10DXXbg0tVBTKgrD0oaYWR2rZ9hAzjBl3fNayksjWHdMBpmXTMCn
         LiLhPL7sz66gv27m8dROBmIDQNI6J5UBT/5H1e1R96IhKhPiWz82MwwuS63cPBGOpn4C
         cmTw==
X-Forwarded-Encrypted: i=1; AL+hErE9/VkDuUYjPeFwOjPqsHQVdtjQORXh91HtoLKYJ9QJewc+3uVmRHIhUs/JI88EsuvEdFFN34wrVvwCziE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXrUlM6+d6OxP5lG9FfOqDDU4OSdfUIvoYqMzLVHgLLfmSdBv8
	330MFvhapaggcZWS3YiT8pFxlajFiseQm/MslgYblXsrWZeW6Lg/V3xsOpFz/PjBuLo=
X-Gm-Gg: AZFdTZf/SDWeOtlkyNyGhA3/ab1jcG7ZvtoTdK5V2ckQYbo8632AchCj8nbwJZP5U27
	mbVfAy1PUqngukUZ3iVntFBijX7zHXPJZCkbNwELsNLEd2N009rYvy+gzg8bSxF0gHPOnreKYk4
	Sv+ACKePlGAU90Ogg97sI50PzsfFGPSe5XKRiwOFc9OS4w1Sl2u7r+/XChWDUkuz7IZDVVBetEt
	LfGILuVNEMfgH350xCY9pk+GovW2v/6FL664GEcxtSt7KJk7IRr5oWyzluk0Q5UdrivVhQDuNDe
	bw1EjudX1z4MizWLT1GJla5rWbpaM69PSlsSBADTtOjTPl3g3CjejTPo/1J5LVilhm/g5b8TMyk
	RGQGfzBJKrdZU5pQrO5WGZdfqGXMF0LlWncafMVUZEwGBnkDjcbqqPiSq98dJ46yRpXtNXaA/RU
	6H3gG0z0JT2/q0UxSpO14ck7U2d5uS8p1C4pX6l3cb9ag8A5+nNGDme8q9uenrjH+5CCuIP2+3g
	xu2V6rzHL1b+PIRpzwQNiBkfBy02PP7UiE39LrwXS5XMM0gAj0yEQigExjGs6+Jm4o8253XXy8K
	U9XoO9bhKO5rykZf8Rb3VkZ1TBwx7c9X/ClU/DsQLxpmCPbup2pC3g==
X-Received: by 2002:a17:90a:e70c:b0:3b5:32db:117 with SMTP id 98e67ed59e1d1-3b8ea03471amr8996886a91.53.1797350031965;
        Tue, 15 Dec 2026 07:53:51 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:a847:ecde:8aee:8e8c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9457f8b5esm14620a91.0.2026.12.15.07.53.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:53:51 -0800 (PST)
Date: Tue, 15 Dec 2026 09:53:48 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Fabien Dessenne <fabien.dessenne@foss.st.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v24 6/6] remoteproc: stm32: add OP-TEE backend support
Message-ID: <ayFijOUWBSMRC-rb@p14s>
References: <20261211-rproc_tee_v23-b4-v24-0-d447103b16aa@foss.st.com>
 <20261211-rproc_tee_v23-b4-v24-6-d447103b16aa@foss.st.com>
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
In-Reply-To: <20261211-rproc_tee_v23-b4-v24-6-d447103b16aa@foss.st.com>

On Fri, Dec 11, 2026 at 02:51:56PM +0100, Arnaud Pouliquen wrote:
> Integrate OP-TEE-controlled firmware loading into stm32_rproc, adding
> support for the st,rproc-tee devicetree property.
> 
> When st,rproc-tee is present, the driver:
> - parses the OP-TEE node phandle and the remote processor ID from DT;
>   they are checked when registering with the remoteproc TEE backend
> - uses the remoteproc_tee operation set and registration path
> - keeps reset/holdboot handling only for the non-TEE case
> - uses a TEE-specific stop sequence.
> 
> Notice that the attach/detach is not yet supported and should be part
> of a separate patchset.
> 
> Signed-off-by: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
> ---
> V23 updates:
> - parse st,rproc-tee once in probe, before selecting the rproc ops
> - fail with -ENODEV instead of deferring forever when the st,rproc-tee
>   node is disabled
> - unregister the rproc before freeing the mailboxes and the workqueue,
>   as before this patch
> - v22: https://lore.kernel.org/all/20260414152904.1679724-8-arnaud.pouliquen@foss.st.com/
> 
> V21 updates:
> - reapply the V19 patch as the stm32_rproc-tee driver can no more
>   be used.
> - update v19 patch to support the st,rproc-tee phandle.
> - rework the commit message.
> ---
>  drivers/remoteproc/stm32_rproc.c | 170 ++++++++++++++++++++++++++++-----------
>  1 file changed, 122 insertions(+), 48 deletions(-)
> 
> diff --git a/drivers/remoteproc/stm32_rproc.c b/drivers/remoteproc/stm32_rproc.c
> index 6edf9a99e7d3..b2645baa9d03 100644
> --- a/drivers/remoteproc/stm32_rproc.c
> +++ b/drivers/remoteproc/stm32_rproc.c
> @@ -18,6 +18,7 @@
>  #include <linux/pm_wakeirq.h>
>  #include <linux/regmap.h>
>  #include <linux/remoteproc.h>
> +#include <linux/remoteproc_tee.h>
>  #include <linux/reset.h>
>  #include <linux/slab.h>
>  #include <linux/workqueue.h>
> @@ -89,6 +90,7 @@ struct stm32_rproc {
>  	struct stm32_rproc_mem *rmems;
>  	struct stm32_mbox mb[MBOX_NB_MBX];
>  	struct workqueue_struct *workqueue;
> +	struct of_phandle_args tee_phandle;
>  	bool hold_boot_smc;
>  	void __iomem *rsc_va;
>  };
> @@ -226,6 +228,19 @@ static int stm32_rproc_release(struct rproc *rproc)
>  	return 0;
>  }
>  
> +static int stm32_rproc_tee_stop(struct rproc *rproc)
> +{
> +	int err;
> +
> +	stm32_rproc_request_shutdown(rproc);
> +
> +	err = rproc_tee_stop(rproc);
> +	if (err)
> +		return err;
> +
> +	return stm32_rproc_release(rproc);
> +}
> +
>  static int stm32_rproc_prepare(struct rproc *rproc)
>  {
>  	struct device *dev = rproc->dev.parent;
> @@ -653,6 +668,17 @@ static const struct rproc_ops st_rproc_ops = {
>  	.get_boot_addr	= rproc_elf_get_boot_addr,
>  };
>  
> +static const struct rproc_ops st_rproc_tee_ops = {
> +	.prepare	= stm32_rproc_prepare,
> +	.start		= rproc_tee_start,
> +	.stop		= stm32_rproc_tee_stop,
> +	.kick		= stm32_rproc_kick,
> +	.load		= rproc_tee_load_fw,
> +	.parse_fw	= rproc_tee_parse_fw,
> +	.find_loaded_rsc_table = rproc_tee_find_loaded_rsc_table,
> +	.release_fw	= rproc_tee_release_fw,
> +};
> +
>  static const struct of_device_id stm32_rproc_match[] = {
>  	{ .compatible = "st,stm32mp1-m4" },
>  	{},
> @@ -710,58 +736,59 @@ static int stm32_rproc_parse_dt(struct platform_device *pdev,
>  		dev_info(dev, "wdg irq registered\n");
>  	}
>  
> -	ddata->rst = devm_reset_control_get_optional(dev, "mcu_rst");
> -	if (!ddata->rst) {
> -		/* Try legacy fallback method: get the first reset */
> -		ddata->rst = devm_reset_control_get_exclusive(dev, NULL);
> -	}
> -	if (IS_ERR(ddata->rst))
> -		return dev_err_probe(dev, PTR_ERR(ddata->rst),
> -				     "failed to get mcu_reset\n");
> +	if (!ddata->tee_phandle.np) {
> +		ddata->rst = devm_reset_control_get_optional(dev, "mcu_rst");
> +		if (!ddata->rst) {
> +			/* Try legacy fallback method: get the first reset */
> +			ddata->rst = devm_reset_control_get_exclusive(dev, NULL);
> +		}
> +		if (IS_ERR(ddata->rst))
> +			return dev_err_probe(dev, PTR_ERR(ddata->rst),
> +					"failed to get mcu_reset\n");
>  
> -	/*
> -	 * Three ways to manage the hold boot
> -	 * - using SCMI: the hold boot is managed as a reset
> -	 *    The DT "reset-mames" property should be defined with 2 items:
> -	 *        reset-names = "mcu_rst", "hold_boot";
> -	 * - using SMC call (deprecated): use SMC reset interface
> -	 *    The DT "reset-mames" property is optional, "st,syscfg-tz" is required
> -	 * - default(no SCMI, no SMC): the hold boot is managed as a syscon register
> -	 *    The DT "reset-mames" property is optional, "st,syscfg-holdboot" is required
> -	 */
> +		/*
> +		 * Three ways to manage the hold boot
> +		 * - using SCMI: the hold boot is managed as a reset
> +		 *    The DT "reset-mames" property should be defined with 2 items:
> +		 *        reset-names = "mcu_rst", "hold_boot";
> +		 * - using SMC call (deprecated): use SMC reset interface
> +		 *    The DT "reset-mames" property is optional, "st,syscfg-tz" is required
> +		 * - default(no SCMI, no SMC): the hold boot is managed as a syscon register
> +		 *    The DT "reset-mames" property is optional, "st,syscfg-holdboot" is required
> +		 */
>  
> -	ddata->hold_boot_rst = devm_reset_control_get_optional(dev, "hold_boot");
> -	if (IS_ERR(ddata->hold_boot_rst))
> -		return dev_err_probe(dev, PTR_ERR(ddata->hold_boot_rst),
> -				     "failed to get hold_boot reset\n");
> +		ddata->hold_boot_rst = devm_reset_control_get_optional(dev, "hold_boot");
> +		if (IS_ERR(ddata->hold_boot_rst))
> +			return dev_err_probe(dev, PTR_ERR(ddata->hold_boot_rst),
> +					     "failed to get hold_boot reset\n");
> +
> +		if (!ddata->hold_boot_rst && IS_ENABLED(CONFIG_HAVE_ARM_SMCCC)) {
> +			/* Manage the MCU_BOOT using SMC call */
> +			err = stm32_rproc_get_syscon(np, "st,syscfg-tz", &tz);
> +			if (!err) {
> +				err = regmap_read(tz.map, tz.reg, &tzen);
> +				if (err) {
> +					dev_err(dev, "failed to read tzen\n");
> +					return err;
> +				}
> +				ddata->hold_boot_smc = tzen & tz.mask;
> +			}
> +		}
>  
> -	if (!ddata->hold_boot_rst && IS_ENABLED(CONFIG_HAVE_ARM_SMCCC)) {
> -		/* Manage the MCU_BOOT using SMC call */
> -		err = stm32_rproc_get_syscon(np, "st,syscfg-tz", &tz);
> -		if (!err) {
> -			err = regmap_read(tz.map, tz.reg, &tzen);
> +		if (!ddata->hold_boot_rst && !ddata->hold_boot_smc) {
> +			/* Default: hold boot manage it through the syscon controller */
> +			err = stm32_rproc_get_syscon(np, "st,syscfg-holdboot",
> +						     &ddata->hold_boot);
>  			if (err) {
> -				dev_err(dev, "failed to read tzen\n");
> +				dev_err(dev, "failed to get hold boot\n");
>  				return err;
>  			}
> -			ddata->hold_boot_smc = tzen & tz.mask;
>  		}
> -	}
>  
> -	if (!ddata->hold_boot_rst && !ddata->hold_boot_smc) {
> -		/* Default: hold boot manage it through the syscon controller */
> -		err = stm32_rproc_get_syscon(np, "st,syscfg-holdboot",
> -					     &ddata->hold_boot);
> -		if (err) {
> -			dev_err(dev, "failed to get hold boot\n");
> -			return err;
> -		}
> +		err = stm32_rproc_get_syscon(np, "st,syscfg-pdds", &ddata->pdds);
> +		if (err)
> +			dev_info(dev, "failed to get pdds\n");
>  	}
> -
> -	err = stm32_rproc_get_syscon(np, "st,syscfg-pdds", &ddata->pdds);
> -	if (err)
> -		dev_info(dev, "failed to get pdds\n");
> -
>  	*auto_boot = of_property_read_bool(np, "st,auto-boot");
>  
>  	/*
> @@ -812,6 +839,7 @@ static int stm32_rproc_probe(struct platform_device *pdev)
>  	struct device *dev = &pdev->dev;
>  	struct stm32_rproc *ddata;
>  	struct device_node *np = dev->of_node;
> +	struct of_phandle_args tee_phandle = {};
>  	const char *fw_name;
>  	struct rproc *rproc;
>  	unsigned int state;
> @@ -826,11 +854,29 @@ static int stm32_rproc_probe(struct platform_device *pdev)
>  	if (ret < 0 && ret != -EINVAL)
>  		return ret;
>  
> -	rproc = devm_rproc_alloc(dev, np->name, &st_rproc_ops, fw_name, sizeof(*ddata));
> -	if (!rproc)
> +	if (of_property_present(np, "st,rproc-tee")) {
> +		ret = of_parse_phandle_with_fixed_args(np, "st,rproc-tee", 1, 0,
> +						       &tee_phandle);
> +		if (ret)
> +			return dev_err_probe(dev, ret, "failed to parse st,rproc-tee\n");
> +
> +		if (!IS_ENABLED(CONFIG_REMOTEPROC_TEE)) {
> +			of_node_put(tee_phandle.np);
> +			return dev_err_probe(dev, -ENODEV,
> +					     "st,rproc-tee requires REMOTEPROC_TEE support\n");
> +		}

Please don't add IS_ENABLED() macros throughout the code, it is very difficult
to read and even harder to maintain.  Instead, add functions with different
behaviors enclosed by the macro and call them when needed.

I am done reviewing this set.  

Thanks,
Mathieu

> +	}
> +
> +	rproc = devm_rproc_alloc(dev, np->name,
> +				 tee_phandle.np ? &st_rproc_tee_ops : &st_rproc_ops,
> +				 fw_name, sizeof(*ddata));
> +	if (!rproc) {
> +		of_node_put(tee_phandle.np);
>  		return -ENOMEM;
> +	}
>  
>  	ddata = rproc->priv;
> +	ddata->tee_phandle = tee_phandle;
>  
>  	rproc_coredump_set_elf_info(rproc, ELFCLASS32, EM_NONE);
>  
> @@ -838,6 +884,12 @@ static int stm32_rproc_probe(struct platform_device *pdev)
>  	if (ret)
>  		goto free_rproc;
>  
> +	if (ddata->tee_phandle.np &&
> +	    !of_device_is_available(ddata->tee_phandle.np)) {
> +		ret = dev_err_probe(dev, -ENODEV, "st,rproc-tee node is disabled\n");
> +		goto free_rproc;
> +	}
> +
>  	ret = stm32_rproc_of_memory_translations(pdev, ddata);
>  	if (ret)
>  		goto free_rproc;
> @@ -846,8 +898,14 @@ static int stm32_rproc_probe(struct platform_device *pdev)
>  	if (ret)
>  		goto free_rproc;
>  
> -	if (state == M4_STATE_CRUN)
> +	if (state == M4_STATE_CRUN) {
> +		if (ddata->tee_phandle.np) {
> +			dev_err(dev, "TEE support not yet compatible with attached state\n");
> +			ret = -EINVAL;
> +			goto free_rproc;
> +		}
>  		rproc->state = RPROC_DETACHED;
> +	}
>  
>  	rproc->has_iommu = false;
>  	ddata->workqueue = create_workqueue(dev_name(dev));
> @@ -863,7 +921,10 @@ static int stm32_rproc_probe(struct platform_device *pdev)
>  	if (ret)
>  		goto free_wkq;
>  
> -	ret = rproc_add(rproc);
> +	if (ddata->tee_phandle.np)
> +		ret = rproc_tee_register(dev, rproc, &ddata->tee_phandle);
> +	else
> +		ret = rproc_add(rproc);
>  	if (ret)
>  		goto free_mb;
>  
> @@ -880,6 +941,11 @@ static int stm32_rproc_probe(struct platform_device *pdev)
>  		dev_pm_clear_wake_irq(dev);
>  		device_init_wakeup(dev, false);
>  	}
> +	if (ddata->tee_phandle.np) {
> +		of_node_put(ddata->tee_phandle.np);
> +		ddata->tee_phandle.np = NULL;
> +	}
> +
>  	return ret;
>  }
>  
> @@ -888,11 +954,19 @@ static void stm32_rproc_remove(struct platform_device *pdev)
>  	struct rproc *rproc = platform_get_drvdata(pdev);
>  	struct stm32_rproc *ddata = rproc->priv;
>  	struct device *dev = &pdev->dev;
> +	struct device_node *tee_np = ddata->tee_phandle.np;
>  
>  	if (atomic_read(&rproc->power) > 0)
>  		rproc_shutdown(rproc);
>  
> -	rproc_del(rproc);
> +	if (tee_np) {
> +		ddata->tee_phandle.np = NULL;
> +		rproc_tee_unregister(dev, rproc);
> +		of_node_put(tee_np);
> +	} else {
> +		rproc_del(rproc);
> +	}
> +
>  	stm32_rproc_free_mbox(rproc);
>  	destroy_workqueue(ddata->workqueue);
>  
> 
> -- 
> 2.43.0
> 
