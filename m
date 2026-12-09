Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835791;
	b=cpoY41Xnfx6Bt8DTC0rLWyW+OkUUtRgqpdPP4cmmLr1nSg8hgH/dCBJGFjh7mvQUtfpW
	 E+MKOhlQGlKwiqQZcnOctz+AdczaHFZRTKJyD8Bvn6OYK8ZsdINknnkACrEkB79AMp/HP
	 ku4Pdf8+lApOg01sCHoW7NQVuIho9QCTS6kv8JRZ1E6gpYPm/HpYv//eQPmi/bluD5fAP
	 udE6ohmPmH9FKAA79IGlgeMoSJ/+n4d5i8bWec+IbnMMSLaZY/H1WMidntftK9InvnMWf
	 CdjyIcPiwP7deb5BMl0ZKZhLddHgV3iuPu8JfcosXoodAzNKIJRB15VXwR2F80aVJyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=wnzYOyyaHx0pTCEUOOu0ca5MAIUlIUPR+Dv5ulx5gjU=;
	b=xR5J+jpQifzivrWId6Mo/+x1nl2UeXPLYT/NrlW2uQxWRlfilJFOdZ6ZZj0RJWAggbDW
	 O0sEcZDf+dxr/mnmzRcUr6ptU1qy5+8un/TTNBw9BTSATc6R7tnpJ/3pZrTPr3oSrZstW
	 MaO+LK4u7sQLatCxolaLIAM2IUp0LTn4V3A2AXHUgtbMF52QFZ8iaG1htITRCeXrYkRRe
	 o0r26f+X/Q8On2g0l4WUTr0s3de2gnQfwrL/bzmcDtLK95Uh2+5pFX5bnKI+5uPG/3lqY
	 hPsH48wxE0S71E6GqUqifoGaq6fKp5dgY6LlI4d6C7TYM+OkNFzj291r0dIaGqKwoag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VTotTu17;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 645A1606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 645A1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VTotTu17
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5adf7eacdso2097624c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:03:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796835790; x=1797440590; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wnzYOyyaHx0pTCEUOOu0ca5MAIUlIUPR+Dv5ulx5gjU=;
        b=VTotTu17GX5opOHf7s7nKuamo+NALoICDzpLA8w+jZh/IdtabTyeZhLScGtH2KmYJ0
         UBV07CsWmBGMjMZxSdm74OlM5movP0eZomaaFSbi7fi36/QLccGXG5RBVIU+d4Shcekf
         +VBM2dF9ylRsDUlzmcDm/D9W4AHNtg3bXDW6smfr1JYKWRZCNvsGKUHGns1yTL9OBGt2
         9f+nMxUFBU4G0VYPFQlmGGZ53UVFFePtiusv75TambCMAa2dWZJtoUmF4NDy4OFFYRz8
         Y9eu9JxfIxsokN8AH13E9nGOk435fNdwbUV3LZUd5pFUVdn0/usoGLbt+FoZM5RUR6fa
         Cxpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835790; x=1797440590;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wnzYOyyaHx0pTCEUOOu0ca5MAIUlIUPR+Dv5ulx5gjU=;
        b=IPv6SZQrYpoTrjhg8MNgzv0gl+p7enp1eEn6JHDSrdKGMuKKS8/pAYvhywSpDlk+kn
         VoDXHXk0OU2D4syVNMnJSPctsLYAJ1MrmHE67EcFvjTItSFv5k5g2bdP1A4gzzMZVMjY
         M0X2nQSGCdb7nMLI46u89XGKuktnb5MAsQqZITFsoEFaPMSI4Ouq5zcYMBgaRBZBJNdw
         Zi5ZQXwmgeP/DEwLLaundaF0Q/vFxXIql1mFQdDDmPK+4v5PtvbYBI/erZqUXGstUVQ4
         ELKBmasO/+s/eZxMfGi8+AZMreqmMaSCB09Zu35xMxpK2jnEDpVHJ7OOBWIvDXTcZzu4
         JfPQ==
X-Forwarded-Encrypted: i=1; AL+hErHZM1pHFoO0BBxz7bEnOuWjXpHkS2VMs/qSAJj2bWVsP3m9cDPGx5MIxovgvq5qFJCx1WI/e7YbprkYL9c=@vger.kernel.org
X-Gm-Message-State: APuU4Z/rIStD1AkXYM4jpRYtcG4K77snnIa6hHPI6moBQKYIhH0OOTDf
	Ejn5X96E6E+IrED3RTNmOnKFvO0KGaC/rgKjBhFuL/LjjHNujJczGCcK
X-Gm-Gg: AZFdTZcqN0STPR3fG6PUKjGhC0zTjADPbvOwu+rY23NSqsfr4gYiCbcnNetyFgR1I/5
	tkgXusYu5eTc7pZS6kaddhzo9FynwonGRVFAQdemtb2sFRN9Y85F9UJyfb7E/J8yEx0QlALEk/Q
	Y5SMRBYafb5QMATw9KYF7Y2fZgZhkNHfpK+MLFRiS8XhS6gsYqOqysB8GuAse2ipFpIOsVtbjne
	wYA9yvlItJ+nBL9R4YYGR0uNknI/+9AYc+UqOhc2gS17+9sLlwMPyytU0zC5PTlwsaiBzapWAsK
	BpQ80LxOmytl3oClHkSiyq3lnTkPXbfkep8zElflxwM639wLUbSCc+lSulposmaZ3AxPzxU8Vfo
	zhNEDYP9CWBByI+ZfCNxwh8I3SICrzcNcgmcdHRFUUtBEQK4YXqeOEFzwO8qCC2RfBKabEy4mpe
	Rw4aJf+/l8NazAwAfwabPHIq3OErtJ/DnzO0Tv/IhM3iVDTkXUQK9/1lyAlEY3ee1gWVjet9WMd
	ugFc4YGXgVWQTkwZGhB9EK+kphwuw4g1q6Vpgx95W+s+NdZWlmoXVnqeVh19+3sCkI061nr8iln
	q2fsb0PltJrJoyJCRaf6gZyhP3taOO4HCzZmbaDgsJ7GCfMrETuztS+GzhIqMJYRCp/Tv1Ey43/
	Mmj6ylcosjGwllzxw8YnvTg==
X-Received: by 2002:a05:7022:b04b:10b0:1b5:dd7e:40b5 with SMTP id a92af1059eb24-1b5fe846258mr2715026c88.27.1796835790267;
        Wed, 09 Dec 2026 09:03:10 -0800 (PST)
Received: from archlinux ([2405:201:1b:2287:ed28:7c0b:d858:e8d3])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe4b3f9csm9844743c88.0.2026.12.09.09.03.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:03:09 -0800 (PST)
Date: Wed, 9 Dec 2026 22:33:04 +0530
From: Krishna Chomal <krishna.chomal108@gmail.com>
To: Yogesh Gaur <yogeshgaur.83@gmail.com>
Cc: hansg@kernel.org, ilpo.jarvinen@linux.intel.com, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] platform/x86: hp-wmi: Add thermal profile support for
 OMEN MAX 16-ah1xxx (8E9A)
Message-ID: <axmIMb4GDtMBYlLx@archlinux>
References: <20261209111747.564-1-yogeshgaur.83@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
In-Reply-To: <20261209111747.564-1-yogeshgaur.83@gmail.com>

On Wed, Dec 09, 2026 at 04:47:46PM +0530, Yogesh Gaur wrote:
> Board 8E9A is missing from hp_wmi_feature_boards, so no platform_profile
> is registered and the GPU stays capped at about 110 W.
>
> Add it with the OMEN v1 no-EC thermal profile, like 8D41 and 8D87. Leave
> the fan profile unset, as this board's fan table layout is not supported.

Hi Yogesh,

Thanks for sending the patch. From what I can find, it looks like fan
control is supported on this board, can you share your acpidump? I am
curious to know why it is blocked.

Thanks

> Closes: https://bugs.launchpad.net/bugs/2190872
> Assisted-by: LLM
> Signed-off-by: Yogesh Gaur <yogeshgaur.83@gmail.com>
> ---
>  drivers/platform/x86/hp/hp-wmi.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
>
> diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
> index 0069af86800e..2a91fff91f1c 100644
> --- a/drivers/platform/x86/hp/hp-wmi.c
> +++ b/drivers/platform/x86/hp/hp-wmi.c
> @@ -183,6 +183,11 @@ static const struct hp_wmi_board_params omen_v1_no_ec_board_params = {
>  	.fan_profile		= &victus_s_fan_profile_params,
>  };
>
> +/* Thermal profile only: the fan table layout is not supported yet */
> +static const struct hp_wmi_board_params omen_v1_no_ec_no_fan_board_params = {
> +	.thermal_profile	= &omen_v1_no_ec_thermal_params,
> +};
> +
>  static const struct hp_wmi_board_params *active_board_params;
>
>  static const struct thermal_profile_params *hp_wmi_thermal_profile(void)
> @@ -373,6 +378,10 @@ static const struct dmi_system_id hp_wmi_feature_boards[] __initconst = {
>  		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8E41") },
>  		.driver_data = (void *)&omen_v1_legacy_board_params,
>  	},
> +	{
> +		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8E9A") },
> +		.driver_data = (void *)&omen_v1_no_ec_no_fan_board_params,
> +	},
>  	{
>  		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8F1C") },
>  		.driver_data = (void *)&omen_v1_legacy_board_params,
> -- 
> 2.53.0
>
