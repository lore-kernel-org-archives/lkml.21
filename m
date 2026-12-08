Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722430;
	b=yfB7vt0fvukp9py6rL6uyNHhch306vUv2oTQWeXHgaBN0fJCQoc/2lP0OG17aWt84ZlF
	 OxHgxKGuyFvSVckQbJKfL2fiyOXZAZJr3kTLzdWteUiLHu3pOKgKH+GmQ9UqvlriSy3NH
	 a9NReZrbznSr8OwoBT/2GO3Z8QX4d93NcFwjhsZKXD5itECNREmucsiK1u2EsbE94pOiP
	 Ta/ZPKrudqL7Q342fJm0pqiPjE7cM2uGg61g7lx4h7d7XVxMr+kPQqlMkEr9l3QknMsXQ
	 H64kHm4NrGCq+aMSBVEA3sb39eH13FIiGT4Lu4tjTfotd+KMEdpLXM0ZFKMMUGa0tAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722430;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=OfQpCrgO6tPqMkIUIfp139fEgY1e32QwCP3871chfw8=;
	b=qXuOe6EgN27WPWS/M2WlmHEpMCuEuqnEwBQQ/hKc5O5JZU2fitys1XCma0r/OnjSld1U
	 G/ablUWCA171MU6nozvIlQQwxeRjC0xuAsmxN+J0nFpX7ismp5xhGx21xPG1kfBU9Ic3S
	 5cQOVYkZGWHwJK4dVeFKVblC5P15gVNxFqW7jH1Hn6grPUgUH6lVhtJ5hKJrA4t9UxDH8
	 Q90OA7LyhL7whugYCSL8LdyxTIY/1IVzzfkFvugTbpDOHLWHejXGqIWrSglXaHcAZKTR8
	 +loVIisVh+l5GqDC/2sNRx1o3Zn7LwQbTuu/AqjQhFUMb6uGXMeV+qMYl6hZTxPMGSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B14qrmIP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69F81606A31D;
	Tue,  8 Dec 2026 09:33:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B14qrmIP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E69681F00936;
	Tue,  8 Dec 2026 09:33:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796722430;
	bh=OfQpCrgO6tPqMkIUIfp139fEgY1e32QwCP3871chfw8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=B14qrmIPGhYg1jxL2FIq+z/sIPb8zvwFdZ+mxGIS4tGjCBshknfdwtU+uSVbMGHII
	 03srFODB1RaT4aifFW6A4q8btPMbA/Nl0EZeDGDHQZpGaS9ON7Vm4HaigcPkoTkb/0
	 cvJ2kT9bivl6VIW+WPDLDi3Mwqmgnchu8YN/duj6CeHPDk8J59ADUWxJFBpncz4wnt
	 +qngkXC7Yk9jQF8cmlIaR7eeU1KKhwOVTU377+GTBUJBZT8puuErXLV9mDmIhVxHkN
	 QNF3b9Q1xH9YdQAi4b6pp0yRTiCMfI1PqGQoJ1niI/VlDgvvfoqu8YvUFcGVVcf9kW
	 qCF4deLfxbVEA==
Message-ID: <0eb20b2d-c0c2-49cb-aa69-999a44a82d4c@kernel.org>
Date: Tue, 8 Dec 2026 10:33:47 +0100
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
Subject: Re: [PATCH] regulator: qcom_spmi: Initialise OCP work before
 requesting its IRQ
To: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>,
 Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261208003712.568282-1-ericyunlinchiang@gmail.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261208003712.568282-1-ericyunlinchiang@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 8-Dec-26 01:37, Eric Yun Lin Chiang wrote:
> The OCP interrupt handler queues ocp_work, but the IRQ is requested
> before the work is initialised. An interrupt in between queues an
> uninitialised work. On detach it is the other way round: devres
> releases in reverse order, so the work is cancelled while the IRQ is
> still live, and a late interrupt can queue the work again to run after
> vreg has been freed.
> 
> Initialise the work before requesting the IRQ.
> 
> Fixes: e92a4047419c ("regulator: Add QCOM SPMI regulator driver")
> Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
> ---
> Found while proposing a devm-helpers change; Hans de Goede pointed out
> that setting up the source before the work is a driver bug and asked
> for the drivers to be fixed [1].

Thanks, patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans



> 
> Tested: built with allmodconfig W=1 for x86_64 and ARM, no new
> warnings. Not tested on hardware; I do not have a board with this PMIC.
> 
> [1] https://lore.kernel.org/r/7c433036-fb74-4428-974d-fe8ae3e7de8e@kernel.org
> 
> This change was prepared with the help of an AI coding assistant
> (Claude); I reviewed it and stand behind it.
> 
>  drivers/regulator/qcom_spmi-regulator.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/regulator/qcom_spmi-regulator.c b/drivers/regulator/qcom_spmi-regulator.c
> index 5624a93f0..1bc40f3f2 100644
> --- a/drivers/regulator/qcom_spmi-regulator.c
> +++ b/drivers/regulator/qcom_spmi-regulator.c
> @@ -2006,6 +2006,11 @@ static int spmi_regulator_of_parse(struct device_node *node,
>  		vreg->ocp_irq = 0;
>  
>  	if (vreg->ocp_irq) {
> +		ret = devm_delayed_work_autocancel(dev, &vreg->ocp_work,
> +						   spmi_regulator_vs_ocp_work);
> +		if (ret)
> +			return ret;
> +
>  		ret = devm_request_irq(dev, vreg->ocp_irq,
>  			spmi_regulator_vs_ocp_isr, IRQF_TRIGGER_RISING, "ocp",
>  			vreg);
> @@ -2014,11 +2019,6 @@ static int spmi_regulator_of_parse(struct device_node *node,
>  				vreg->ocp_irq, ret);
>  			return ret;
>  		}
> -
> -		ret = devm_delayed_work_autocancel(dev, &vreg->ocp_work,
> -						   spmi_regulator_vs_ocp_work);
> -		if (ret)
> -			return ret;
>  	}
>  
>  	return 0;
> 
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364

