Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455714;
	b=uJUQfHztnwK9LUHKGsSXi/UfKxynE6usC7cqp6zjj1NM/O+FVL02zRGpuancLxXch/Ai
	 wytHxPrFFh/TmgKpG/mB/VcRCQvkwriXNRZ1VcTe/4jNXwYvUchlaLQDVemhqbEBiTw4p
	 SQ/EejLo2+JcfTiSxRIyxcHoZczarHIVT6v3Pgj4LZCvb3DD4ZlsaJ5QsZBXej1+l8dEu
	 TanLwrB/EmfKIHeU4KFTtE4ctS+BSVTyMnCKCAHE8rGYCRkL7u+MsZXmXUKeLPgFuiRsK
	 cAZzr3OdWGZ8q2Tg5pvaH8dZG6wvHBlcKn3XAs3nTyaHMGb5/gK37CESc8ZEDqO4stQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455714;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=pyEoV16Jjzxvfmb4ckOQSH4h86Z2HZ56DBwLFHAjsHY=;
	b=SLjr4WMW94MNBLD3BJZs3r3JGRT28I7EcBvZEKLnahAEVUbHSxEcuXbZrqQoCpgaV9jY
	 ysFbTKn/+w7IFkvvKzLFEb9SDmnKbu4w6ktMIA2iLMzmNZv7uN9cY/YfvyBwcSAGiVlnP
	 vgQWqb9p2RMm+rSKL3lM51V7HjVOtZ10IfUUaG/KZCpiOHK8f7KMsVd+HueDlxr9OCTOR
	 u0jLMi19rowjEWMs09ODD0CuBZLW6ToxdjxxN6TmNMs1/JHQ1fyMhNCgzeoiXMxRNtC02
	 eX0u6n9lytZPDDXRimiBrlhWm9HnsbF8mxkTGO3jp2WrVewwm8NAR0cCjnQ4Uz6mmOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rbBCEWVs;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 98F7B606A685
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:15:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98F7B606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rbBCEWVs
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 41BD5176C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:15:08 -0800 (PST)
Received: from [10.2.11.19] (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id B742D3F632
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:15:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797455710; bh=/Xana0WRe5uUFagIYHqi0g4XXiByjCvTim3p2qGJiCk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=rbBCEWVsw+KTgbpzLhutddmdRGpcMxgfikYnULsSuzWEwoxGcy/G8qUOS8axb2aAw
	 sfy8AEnkKb1Gakq3UGY3JrMrdK/8rmjRMPgOcUxggc5T5DpOvweWh+WTLhP/WDvDcD
	 qnMlAmxBP5L1jeegzvjsnNO+7KBF3HdV6Tb1s0Zg=
Date: Wed, 16 Dec 2026 21:14:50 +0000
From: Liviu Dudau <liviu.dudau@arm.com>
To: Cunyuan Liu <cunyuan.liu@cixtech.com>
Cc: boris.brezillon@collabora.com, steven.price@arm.com, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, gary.yang@cixtech.com,
	fugang.duan@cixtech.com, daniel.almeida@collabora.com,
	aliceryhl@google.com, p.zabel@pengutronix.de, daniel@fooishbar.org,
	akash.goel@arm.com, karunika.choo@arm.com, lukas.zapolskas@arm.com,
	chris.diamand@arm.com, dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
	cix-kernel-upstream@cixtech.com, robin.wang@cixtech.com
Subject: Re: [PATCH v5 4/5] drm/panthor: Add CIX Sky1 compatible
Message-ID: <ayL_Snv46D5WCqrz@e142607>
References: <20261216123226.1848422-1-cunyuan.liu@cixtech.com>
 <20261216123226.1848422-5-cunyuan.liu@cixtech.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261216123226.1848422-5-cunyuan.liu@cixtech.com>

On Wed, Dec 16, 2026 at 08:32:25PM +0800, Cunyuan Liu wrote:
> Add a match entry and SoC data for the Mali GPU on CIX Sky1 using the
> cix,sky1-mali compatible string.
> 
> Set devfreq_disabled because Sky1 SCMI firmware performance levels also
> encode shader-core counts and are not mapped to Panthor OPPs yet.
> 
> Set sysc_alloc_disabled because devices on the Sky1 MMHUB bus cannot
> access the system-level cache, so GPU accesses must not allocate into
> the system-level cache while keeping GPU L2 caching.
> 
> Signed-off-by: Cunyuan Liu <cunyuan.liu@cixtech.com>

Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>

Best regards,
Liviu

> ---
>  drivers/gpu/drm/panthor/panthor_drv.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/drivers/gpu/drm/panthor/panthor_drv.c b/drivers/gpu/drm/panthor/panthor_drv.c
> index 94320799d5d7..882a7ec51d94 100644
> --- a/drivers/gpu/drm/panthor/panthor_drv.c
> +++ b/drivers/gpu/drm/panthor/panthor_drv.c
> @@ -1877,6 +1877,11 @@ static struct attribute *panthor_attrs[] = {
>  
>  ATTRIBUTE_GROUPS(panthor);
>  
> +static const struct panthor_soc_data soc_data_cix_sky1 = {
> +	.devfreq_disabled = true,
> +	.sysc_alloc_disabled = true,
> +};
> +
>  static const struct panthor_soc_data soc_data_mediatek_mt8196 = {
>  	.asn_hash_enable = true,
>  	.asn_hash = { 0xb, 0xe, 0x0, },
> @@ -1887,6 +1892,7 @@ static const struct panthor_soc_data soc_data_gen5_am = {
>  };
>  
>  static const struct of_device_id dt_match[] = {
> +	{ .compatible = "cix,sky1-mali", .data = &soc_data_cix_sky1, },
>  	{ .compatible = "mediatek,mt8196-mali", .data = &soc_data_mediatek_mt8196, },
>  	{ .compatible = "rockchip,rk3588-mali" },
>  	{ .compatible = "arm,mali-valhall-csf" },
> -- 
> 2.53.0
> 

-- 
====================
| I would like to |
| fix the world,  |
| but they're not |
| giving me the   |
 \ source code!  /
  ---------------
    ¯\_(ツ)_/¯
