Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519209;
	b=nMhTr1fw/+JJSCdHhJYSRI35XCuTWZgxEOWhdwIWOXOq4BrM6FlPDv8bqZqSl2qNkMbj
	 mx59wURxW/laaw9CfpDGUuJEh5dYfWDLSeyBJ0uwgT1DCniLp+xlAEkN+Gw2HCtnAlb9A
	 4O6+SQSnhu072dAR8sGEVH4/ZhBHW1PuAh97neJLKCChXtLX5tXqU/pCloiDK8suHlir7
	 GCTBrJxAzQlH8/fCndlIfq6XRIAQcNuIe+s1P4qR7S8oOn+oS+xvgtoEVTbQJJogdiRli
	 tvAVhvYOf7QAaggStu02IhdDrf1pqajkntdD7wXKMybyg+i0nPNCSrQOzDZF6LJiXeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=WCVyx5ybitc3H9P/9Er13xHzV3I0H8m5np+26VBfwHQ=;
	b=LHIBNQ9mMccFLLBDEyt/r5875H9Cp/TEZPNZqpcAoLKmJoWGeEWP/eVRwmvmQ3TEOICi
	 5qKENaBpHomMbabWn2tDFPFJHBraotSiv6txMLoKqo1ZEwGmzk8JDdEAHJYJ2YRoFWR55
	 l9SBLyI1WJWQ7cRFUz/9X58t8pQ4SzQrWT6lmlMaHewtADGwDuMtffHwh2PAiZkqSvcxq
	 u0KFfOpS6iHDLQBLtvWGRY7lHkrOMY/58daWovJEFsZ1VFksqnoeZs74gzTU/vq6ubBgr
	 tFTwJR8e1iBWehA906X2bvaYZCKA89VTemDNizGlsPPBsLcIFy+yPoWqVwqA1I47maw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=O30+3Xww;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A17C606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A17C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=O30+3Xww
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso703282f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:53:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797519207; x=1798124007; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WCVyx5ybitc3H9P/9Er13xHzV3I0H8m5np+26VBfwHQ=;
        b=O30+3XwwuXtD5sITZwhHI0IO57NFBJsWI6AY1RwK6h//UNI8c9NwIq3/T2NPBiMqfH
         G0tLgIineCUp1/+sYkC0E7Xb5dzE5Sc5jpVK03Hmq+gA8K8TvCHexbMbk25aSioqwkxW
         Q1wP1hDqgOD+97dsihRajMNQTCooSUHLIz9yta1mXXjOpsfCANUSs93nG4rjCoOoR6gT
         HUOwwzU5I+nTBFbxbRR3Xm47lqjNHMOVWO0JLFaQKQQko9r7pV7ECRIhtbykcfED0aVA
         sl/6vxgRAADUT8gSU80iANPZ3kpkvQ+MaLHXcT8PPTQD30xJ3l7QwcFFeoz4MGVkxOOS
         3ylA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519207; x=1798124007;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WCVyx5ybitc3H9P/9Er13xHzV3I0H8m5np+26VBfwHQ=;
        b=Wr1A572TeAX3m6+qNrPGp7Hnx67bkJ37yeZ1kRjv/tIcdkF+I4O//H07odQg+wPgaY
         0CcY66CU6+ekYHCl+qAF5vWmdqzwvhGftnbzDrGyOjFYjeq9te69SnAfbTHQMJMscaDm
         Gv529Dk1px7mYTyfxP9RN2v5XtLhGcOqjbYFL1q7sTRG7omLo8PeSKv8IC7zuAXs73oU
         Wk/Gu5BGi524sm+lGwaAU3qEj5YoPMDjWgjG9+UH+r9yBvZJWIyZDAYVwl8TlYRPhSG4
         Aiwaz1cbGSE84DXhCOIMVYVfg2sxxcLJlPsOfqhok5WcyJw4gRlK8MiCJ3KvyPCE+CcU
         H4qw==
X-Forwarded-Encrypted: i=1; AL+hErEUwvQxfBGcJLSBDzx3T94DK+phNYSiCmn6efWI7K8rCl9GaHkWIq9CUzyeu4aGB/iZqiQuhVg9ho+NwQo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1yVAuMBQh7+3Mjwo4PTfjUQeR6ToWkzA0UPU2LY6X4LKCOYDk
	dX3RY+1nFnpsZqmp5aKtELQBr/tvR+oWZG7eaUvGao4zDojT0v5M1EHBTeKHENsKkOs=
X-Gm-Gg: AZFdTZeUQzeBLp+E7vAXyi89W5dmKdIKbPd09jxxXBd9IsKRrAr0TXc6dD9FVWHpj+D
	05YYFaFli4x34LmLqP6HJGfXty0jDvGzCkBrvzJyE+mHjQ+hV8QaLPJNhpHrfhybue0dsgIoK+N
	3bMheObhb6LDvCTc9LJ66ULi0QlylimaCZlwFchbGzW42tcCu0huREdVXNYav5Z3sTTsiVqJ2z/
	jRG9n2/oXETjHyqfhTcr5ZS3e7KofnyIS4C3/baszfUcYIJi6oy0JBCFRsQz+FdJCXlQ82Zr7vj
	qsLim/i7iDwU3IIAGRJgecjpPxoWQwXvtyueKJ592BNttrShW9QDfqICFDqITRZsASaNAUGAZ42
	BMEhhv/2WTfvl7sMG2PSy43wKSEpF3CG2KbLxXTCF3FkBDD/Ztkkyn9UOTn92ut8YapU5lvzpyB
	WOIVZcTQCNeNapMJdy0OtAUW9CvMytC94nni9+AiqatLEdk/ydiPzu5gtWt5Gl2PiaRjlA+u5YZ
	MAYesVuI0XrDVFmcBakWtyGfQQCFBcf2hguBgLbSlvQQ4Svwatuwqfxr2saV9utMeu+9BK+Ns+g
	lImQaCMIvey50Bd/ka/brx7IY11x/oWn8P+VACGZjiBVH97N5LKFjAA=
X-Received: by 2002:a05:6000:2509:b0:4e9:94b2:7bf2 with SMTP id ffacd0b85a97d-4ec1eae792cmr3807668f8f.35.1797519207683;
        Thu, 17 Dec 2026 06:53:27 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89efe9sm12605645f8f.20.2026.12.17.06.53.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 06:53:27 -0800 (PST)
Message-ID: <907bae9f-51b8-4148-a932-39c862f6ed39@linaro.org>
Date: Thu, 17 Dec 2026 14:53:26 +0000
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
Subject: Re: [PATCH] coresight: trbe: Enable runtime PM before registering
 sinks
To: Leo Yan <leo.yan@arm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, Mike Leach <mike.leach@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Ulf Hansson <ulfh@kernel.org>,
 Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>
References: <20261217-coresight_fix_pm_runtime_regression-v1-1-f5a6347b5bf6@arm.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261217-coresight_fix_pm_runtime_regression-v1-1-f5a6347b5bf6@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 17/12/2026 14:28, Leo Yan wrote:
> The TRBE driver registers with runtime PM disabled. When builds a trace
> path, coresight_get_ref() calls pm_runtime_resume_and_get() on that
> device. The call can return error, causing path setup to fail.
> 
> Mark the TRBE platform device active and enable runtime PM before
> registering the sinks so acquire its runtime PM reference.

"to acquire"?

Other than that:

Reviewed-by: James Clark <james.clark@linaro.org>

> 
> The devm helper automatically disables runtime PM and marks the device
> suspended on probe failure or driver removal.
> 
> Fixes: 8e3ac058be1b ("coresight: handle runtime PM resume failures")
> Signed-off-by: Leo Yan <leo.yan@arm.com>
> ---
>   drivers/hwtracing/coresight/coresight-trbe.c | 7 +++++++
>   1 file changed, 7 insertions(+)
> 
> diff --git a/drivers/hwtracing/coresight/coresight-trbe.c b/drivers/hwtracing/coresight/coresight-trbe.c
> index eca8e13a97447b46a4b383049aacb3fa7ad3c329..46ff526181c9f96e02c73b6771988029aaa9f9e1 100644
> --- a/drivers/hwtracing/coresight/coresight-trbe.c
> +++ b/drivers/hwtracing/coresight/coresight-trbe.c
> @@ -18,6 +18,7 @@
>   #include <asm/barrier.h>
>   #include <asm/cpufeature.h>
>   #include <linux/kvm_host.h>
> +#include <linux/pm_runtime.h>
>   #include <linux/vmalloc.h>
>   
>   #include "coresight-self-hosted-trace.h"
> @@ -1593,6 +1594,12 @@ static int arm_trbe_device_probe(struct platform_device *pdev)
>   
>   	dev_set_drvdata(dev, drvdata);
>   	drvdata->pdev = pdev;
> +
> +	/* Enable runtime PM as required by coresight_get_ref() */
> +	ret = devm_pm_runtime_set_active_enabled(dev);
> +	if (ret)
> +		return ret;
> +
>   	ret = arm_trbe_probe_irq(pdev, drvdata);
>   	if (ret)
>   		return ret;
> 
> ---
> base-commit: c6ce787f576b493595a65dfd80e74955fbb0d118
> change-id: 20261217-coresight_fix_pm_runtime_regression-5361a3a900f8
> 
> Best regards,

