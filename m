Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796134937;
	b=RWaSiaZK/OWBP8wE3uOyaEjHOxO4GlENARNrrhSw6CpUtJjsDPSCkqc9pTl+FnJk/hkA
	 /VP0Z/v/u/je40rJcV6P450eFGYH5Swh3hPT1mftalbL+XQsRtX90dI2abMOn4y/E41WF
	 cqkd4k8Gj4C9l4Ep2FYcjiECqimmYcz5fD7k1AidSeo2vAFRXhms9TJKoCAd/2R9ni7J8
	 o9VnFQaCgjj8xYvbpmT+La7klK31KbR9HRbXcUYFHrFhMqogQQRK2lXebI7Hq938y9e4V
	 KSsMRj7YNOxuCYglfcqBWpjNpcwSlwcz9+LEA390Mz1mTnDWpNVa+N3Jee7IPVnNi9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134937;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ZohoMailClient;
	bh=fJ6jGHftAgA9xNmRAzy5I3UZR4C4uNKwuDyMU2Mmld8=;
	b=QdTk4Rz8qdhjTKQZg6Q1TImWg12eJYKQOUvqcXH0Kb3A3o+Lc2D+3s7BP5MYomefTnWj
	 qrTMbgHCkju98vR9DuVYG8qMdaVVArowQt9yPq8Vq6KoBhy9EW8WZCnpsHwGBNo02Klji
	 FwyPF075hSY/PNMng6D52YNWirAvfNcrTu4//8abYHJ7fut7ZcCzTJUitMUHDc6wKHIWW
	 uB0DMwrLuNmAsZjCFvm+D9ESY4M2IQ4Pvz3DQ5heKpMwck8HdqsMioTfh5vMqWYjBKFKf
	 Rj5m24uJIrCFCDjZx0bPNC+cVtIIMPzQWif0vrboe0Ykp0y/ZmilQ6UIhCZv1Z3317g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=aiXaryYX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
Received: from sender6-pp-f112.zoho.com (sender6-pp-f112.zoho.com [165.173.180.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A68606A322
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:22:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56A68606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=aiXaryYX
ARC-Seal: i=1; a=rsa-sha256; t=1796134906; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=eULF8TfWCcwAAY00EZwyhDZnUOqb33kUpbZH9iiseylJb7KuXzF/SXwf9c7pblyW+AhEuAkmc8GX4MDVn3/XC2KXGMGYNG/r2wvORbJWoeIOAoT8lXlDa1twFl9fjua0UWGMMLVK/vkm9yjnlWhUEAz4l1gJT7PIoWbEw70vk5U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796134906; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=fJ6jGHftAgA9xNmRAzy5I3UZR4C4uNKwuDyMU2Mmld8=; 
	b=hTwznx5jrmmk31xlegS0JISX8sjVBMtibjfPzInu3spGB8Wl0NGOubkFPgirtNKVC1cKO/enVtBOYIidNwqFF51bnNlvWcvLadxFNI5q3er13+tR6rRjvuR1Q2hjHpAn1ZAlW8a5fGDCm48G9fCoiGnT2zjnVwVal6Rs9mFuP6I=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=michael.riesch@collabora.com;
	dmarc=pass header.from=<michael.riesch@collabora.com>
DKIM-Signature: a=rsa-sha256; b=aiXaryYXedDgwexJneUayA/EqjVFdFgpMw3UR8vNtxJNONJSwTY+h8ogz2ew///FUXkguMlIYNtm1XurZDX2YmyyPIP2pbZ0ejmOlKUSMO8ih5T9YkMCobvXJC9Vr6HEcIH4Sajad/FPesKiTwynRhDvaQqBoDeH+tE4Z4RHEGk=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=fJ6jGHftAgA9xNmRAzy5I3UZR4C4uNKwuDyMU2Mmld8=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796134903460646.647221506776;
	Tue, 1 Dec 2026 06:21:43 -0800 (PST)
Message-ID: <11bf1e03-1856-4fd6-8378-4423d2ad4337@collabora.com>
Date: Tue, 1 Dec 2026 15:21:39 +0100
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
Subject: Re: [PATCH] phy: rockchip: samsung-dcphy: select REGMAP_MMIO
To: Pengpeng Hou <hppiscas@163.com>, vkoul@kernel.org
Cc: neil.armstrong@linaro.org, mani@kernel.org, heiko@sntech.de,
 linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261130131402.81012-1-hppiscas@163.com>
Content-Language: en-US
From: Michael Riesch <michael.riesch@collabora.com>
In-Reply-To: <20261130131402.81012-1-hppiscas@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ZohoMailClient: External

Hi Pengpeng,

Thanks for your patch.

On 11/30/26 14:14, Pengpeng Hou wrote:
> phy-rockchip-samsung-dcphy.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but PHY_ROCKCHIP_SAMSUNG_DCPHY does not
> select REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
> 
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: b2a1a2ae7818 ("phy: rockchip: Add Samsung MIPI D-/C-PHY driver")

Please add
Cc: stable@vger.kernel.org
here and make sure that you send the patch to the stable address :-)

> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Reviewed-by: Michael Riesch <michael.riesch@collabora.com>

Best regards,
Michael

> ---
> AI assistance: gpt 5 (patch preparation and review).
> 
>  drivers/phy/rockchip/Kconfig | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/phy/rockchip/Kconfig b/drivers/phy/rockchip/Kconfig
> index 39759bb..0b9be5a 100644
> --- a/drivers/phy/rockchip/Kconfig
> +++ b/drivers/phy/rockchip/Kconfig
> @@ -88,6 +88,7 @@ config PHY_ROCKCHIP_SAMSUNG_DCPHY
>  	depends on (ARCH_ROCKCHIP || COMPILE_TEST)
>  	select GENERIC_PHY
>  	select GENERIC_PHY_MIPI_DPHY
> +	select REGMAP_MMIO
>  	help
>  	  Enable this to support the Rockchip MIPI DCPHY with
>  	  Samsung IP block.
> 
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> 
> 
> _______________________________________________
> Linux-rockchip mailing list
> Linux-rockchip@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-rockchip

