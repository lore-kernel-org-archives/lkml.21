Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401449;
	b=mGqBhTT6ubfSIUm2LguwgAD5QHoZynwTvZ7GQe+K9bjPZRVF71VsVgGyVyuD+wiqBDwu
	 jKgWaGtrl0EyfkYKGSqlrVyZ4ZQ0sK5soKgMYhaOzoQgK+bd/vy4zoAvjpm/mvTtaqWr9
	 2ugG7pSUIKS0XgATof7AgsIOQyXbq9aMnODbRS8jkHwBNxlY0DPakzErsmS2D+unimibc
	 pM77m73XnnqyC+ZXNSGfR2+zNGGBJMByq5dprNbcMD/4dj29g+wd4AvSR7ai3JVMqD+kJ
	 HbTyZP54wEqOU3imcyNBiHBmRignwhvVevlW65ACR2dOhKQtF8vTKfpEvF7s8iIYtyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401449;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=x4TiX2A+i9Zwg3a7x0fnYiIf4B+ReM6CUlDjmVmxe0Q=;
	b=ODRf/16xNv3SdsETu4mQgEUfZN5l6Y0hy2udSq9GiwFHrggT9P0Jc7W7ePp+e22ALB1L
	 74GDyZC6y0Zb48IcjNWHO2VRGA57uGloKXHyeRxPavVU3GC2fkGZbk2mTHug2TvKiJPZR
	 quNOGiWKxn8Hw6UxYJKYP90Dygf+Ke/llDhqddaK1YFAg1pr93OCWvkOQkYcO6Dh/0/SO
	 4JmJUV5lEHwDkZviFbkMjI5noPid+agoZa9wceN0VdpE8+EB7FlaUVEhnqAQa5h7HFYmc
	 o6lT2IGbXDkgOW76k30oDqqC8ec7GubbrviIZhOGmCo+w2qAFKmglzqjFTlLeuKWzjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h8yrl6DV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7266A606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:10:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h8yrl6DV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D33981F00936;
	Wed, 16 Dec 2026 06:10:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797401449;
	bh=x4TiX2A+i9Zwg3a7x0fnYiIf4B+ReM6CUlDjmVmxe0Q=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=h8yrl6DV9tecBfg45L5apJyTiix59v6dKQ92OkVTixcfUJSnp7I99H6UhJaul2sD1
	 vWuymrLujZIOeYdXTf9918vq3jiPO4LwqQ/yi2InsENY3TFZS3el0AulgqOV6zVi7J
	 q77ZuPa+6m/TKSf1l+Hya6dV3i6gxXagi2XC/4rHpvjDt2VqU8vAvIBHqd30jqx+76
	 0G4dEQAA+GK5xrvOY4LLMEmxOPtHmT5o6GLqppSd4VDYN7KfeH3B72f6M8sT2pp3EY
	 lOBM8frvNnLXHwOYMoy0YfZHsNPYzzbi9eTjguRdTEjC1x6Qyt8etlQuGBhu2Hoy7N
	 N2qLZ6lJDyDOQ==
Message-ID: <85f27dc6-1c4d-4182-b8a9-f832e6024024@kernel.org>
Date: Wed, 16 Dec 2026 07:10:42 +0100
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
Subject: Re: [PATCH] powerpc/85xx: Add fsl,ifc to CoreNet device ids
To: Pawel Dembicki <paweldembicki@gmail.com>, linuxppc-dev@lists.ozlabs.org
Cc: rosenp@gmail.com, Scott Wood <oss@buserror.net>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, Frank Li <Frank.Li@nxp.com>,
 Li Yang <leoyang.li@nxp.com>, linux-kernel@vger.kernel.org
References: <20260922210531.1103068-2-paweldembicki@gmail.com>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <20260922210531.1103068-2-paweldembicki@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



Le 22/09/2026 à 23:05, Pawel Dembicki a écrit :
> [Vous ne recevez pas souvent de courriers de paweldembicki@gmail.com. Découvrez pourquoi ceci est important à https://aka.ms/LearnAboutSenderIdentification ]
> 
> Commit 0bf51cc9e9e5 ("powerpc: dts: mpc85xx: remove "simple-bus"
> compatible from ifc node") removed the incorrect compatible string from
> IFC nodes. Commit 25957f7c3dac ("powerpc/85xx: Add fsl,ifc to common
> device ids") subsequently added an explicit match to mpc85xx_common_ids,
> allowing of_platform_bus_probe() to create the IFC platform device.
> 
> CoreNet platforms use a separate of_device_ids table, which still lacks
> the corresponding match. As IFC is a direct child of the root node on
> these platforms, its platform device is not created and the controller
> and its flash children are never probed.
> 
> Add the missing match to the CoreNet device table.
> 
> Fixes: 0bf51cc9e9e5 ("powerpc: dts: mpc85xx: remove "simple-bus" compatible from ifc node")
> Signed-off-by: Pawel Dembicki <paweldembicki@gmail.com>

Reviewed-by: Christophe Leroy (CS GROUP) <chleroy@kernel.org>

> ---
>   arch/powerpc/platforms/85xx/corenet_generic.c | 3 +++
>   1 file changed, 3 insertions(+)
> 
> diff --git a/arch/powerpc/platforms/85xx/corenet_generic.c b/arch/powerpc/platforms/85xx/corenet_generic.c
> index c44400e95f55..fe9e7ba5b77e 100644
> --- a/arch/powerpc/platforms/85xx/corenet_generic.c
> +++ b/arch/powerpc/platforms/85xx/corenet_generic.c
> @@ -70,6 +70,9 @@ static const struct of_device_id of_device_ids[] = {
>          {
>                  .compatible     = "fsl,fpga-qixis"
>          },
> +       {
> +               .compatible     = "fsl,ifc",
> +       },
>          {
>                  .compatible     = "fsl,srio",
>          },
> --
> 2.43.0
> 

