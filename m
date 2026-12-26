Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798321289;
	b=YloPmQuoy+tCap2N/0qyioZ1vpc+Ecx+SxCQryQ2OL9N3dGFGQZGCsm67GA98uHm3jrp
	 w36gWJrg44FdX+4iP+XiMJqN0JvBO8OPFbQ08hzNLJ2p/kRc4R4bq5G0JsMAnfjWaJDXl
	 xi0CwT403mLFX6jnI2lsfgMmhzEn4abg0mPQbP2GlhFq5r82aHGXGGzsNeqL1UbTOUIZ6
	 tLV9Mr4sVhbdOdBi1A/TzOtmttsW8nrMgha1Mji+wQtaM3KbwVesTYQKlcZxBZQJ4SMve
	 +4PYFd8lqJc73TjUiCQ7aKxVekCREnVINL6HaAiEM5n8qo9B+09RjKvymr/TNS5fTeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798321289;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=6RGJXeuBTy34FbY/4es4GLetQLzSOWRUFYDPJ15LY58=;
	b=Q2O57cYK95YSPwBt7M1Ve6QzIvmrspJaCgMLHsLeMfYHMDKAXXyPS9MKWLr3vPNQqdt2
	 4vtiunQP9FFYfr2dXyYo+Fn3HfRKTUwBKCeR6oRIcMhW9yMrzZvsn4yzyfYxx6gNYiXhe
	 ilA3c3oJMjPLuEnu5owW9EpN3KjUxeRc/FydRzLeCyu77UJQcZTJf3vl/3rMJwqKHKqX8
	 k5VjesPHl29Rqo37+K230Pc2idTo6BD0AoOK7wxUstTfAm/Jf7BP12etIfgNdId1gXJiY
	 XwsXxq4usgztyl7yBWUyb1jlutM8kVaErBCqxkKFvsk8VnIiaxQar+UWPd5u6gwuEjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bsiPdcQg;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D5E8606A334
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 21:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D5E8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bsiPdcQg
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1d46385cc95so1053358c88.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 13:41:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798321288; x=1798926088; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6RGJXeuBTy34FbY/4es4GLetQLzSOWRUFYDPJ15LY58=;
        b=bsiPdcQgrUO2cx30wZSWT1ZkDiHArV0gnAFBmxpby2PQBlpAvJwj+6gIe6bwz+t2D/
         kJBay0O3mQ81CWg9X80XsyEl31ocnaCGTlc/zhxdyrKUhC1VtY/QHjzjJEOYudosK/L6
         c2ZYAqL1c9ASrk9c5roKGK3sECGnUPftQWVAmVjdo7tZXsIZndaB7gUFLc+o1ukEsDXi
         zRnOOJGBU6w+xpIJp3P3aFdfgyuHIz8SSfoGVYc4zsP70qt+MKFi4g4Qmo2aFNZ2jvm0
         cW4DJkvTXVYTmvSegUd868DR/i9kO2KVMG4U16px1GeFLYYXaUkO3YnX6vSYzX94lmzR
         rA2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798321288; x=1798926088;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6RGJXeuBTy34FbY/4es4GLetQLzSOWRUFYDPJ15LY58=;
        b=jpGm8p51ac39MnndnfNKuVOr/YfaLLCq/XsgcLIE9M8Ot6hWuAI/+wl/4qDQmew+p/
         qk8OcgdCCaIc74beYOEUqOl0BCPhp3aNWCBnfesq4BiN0bDfE9yt6XRnyiCHSMuBX1ZS
         kX83HHecTXuEAPeS6wvzECvy6PnShCYV9Wfj+hkwvwvvGb6eF2VHLLdMBkRRzsnB1u/X
         vBz+KrKZ/ftUGsvXVHGru+mRstmh+VxJxeCAtIW4RxvjyuSnRaVkdBdfqiO/pWAO2bIb
         9xptT3nHQVK/Uenjb3CFPsbPfKdQFfD7XJ/hRgbr+H8cwexeOgEmeAYQ2Gm+KIkLb8pV
         Tl8w==
X-Forwarded-Encrypted: i=1; AL+hErHctvYBRdaQvbQK1ktTm05nPNvSEdmyAeEu4Z2u9/ZLDOrIS7kRfM2w/OtgNZ1aALamCl1yxVkgLtcK+V0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpBJr9fRj7fPYWpqwWePwgOuiCydc0ImjGJd/l/rWRoKqsfixc
	6EAG535GoueJfPXo23RfOQtHjHBZ1lQWhO0+eOEfihL4srDU7SFVbAR9
X-Gm-Gg: AZFdTZdZgUinu4Q9QfHDa78UvpVQTkk4v71kdYeisQelY5Hjc37sGpY5FWNyf+fPhx3
	qVuzD8yIayzy5oXOhvsVQ9OIafvDNd32qu63YVP4cYTvY9zwhlPCgI2t9avQ8uhhGBFlhs17mh0
	OaSJLgmzoGh2X1ixjVbB+QO2o54IW7JOCs0c7cFxuvVcyA1krwYEEu2OsMKqUTZJJ3vNwvuoukw
	SwfePxSyac+V1sv6hvToR4oIzy71uthkwEeW+uMUU5g5h4fat91H0pUZ2ebGY0JiJOrdWg9rFb4
	YMFcyzrTafV94Zub7foRIbUKXQbxmF9QhPRuftGG2dPhZfxM4zWMwWJ9Bl7xe51rOBluw3t/PbZ
	Edmpp709FtnXZLcxjqGs0ahXn67Rh6W/UmyO5zHnY7QeUUXXttrl9B38zwwW73T2f5fSsGM/MwH
	JxXwiwrhGnvUwy1/z0YBENBf7ptfCnCPuN/Efu76p+836jYBR2TYDYvSs7PHQBkyn87OI7VhHRz
	KFlbek6g54ZRBasmVFjkYYuBOKBOd1qL1IZYi9u9Ry5GOX7vH0DVmU7UfBcr/zEK2xgNMTCFxze
	WgGsLTAUbmauB8o5ScUi/GZ0ezfbQbAK6KzHnl5M1GunUF0BM5tC5o8uXNq0unj7Fm0H15U5Rkx
	PlimDqBL0v2yvRQPbe3PeVBQ4psFwA6YmcI4=
X-Received: by 2002:a05:701a:6954:20b0:1c4:eeca:e052 with SMTP id a92af1059eb24-1c9b76f9530mr14898589c88.8.1798321287875;
        Sat, 26 Dec 2026 13:41:27 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm72724891c88.0.2026.12.26.13.41.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:41:27 -0800 (PST)
Date: Sat, 26 Dec 2026 13:41:27 -0800
Message-ID: <4751d3bfda711bf1ec2727368e5469f3@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Chen Zhong <chen.zhong@mediatek.com>,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 3/3] Input: mtk-pmic-keys - Add MT6363
In-Reply-To: <20261213-aries-keys-v1-3-1ba26a95e838@yahoo.com>
References: <20261213-aries-keys-v1-0-1ba26a95e838@yahoo.com> <20261213-aries-keys-v1-3-1ba26a95e838@yahoo.com>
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
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Sun, Dec 13, 2026 at 02:04:21PM +0530, Venkat Yadlapati wrote:
> Add the keys of the MT6363 SPMI PMIC. Its parent is a plain regmap
> device rather than an MT6397 MFD. The long press reset is configured by
> the bootloader and left alone.
>
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
> diff --git a/drivers/input/keyboard/mtk-pmic-keys.c b/drivers/input/keyboard/mtk-pmic-keys.c
> index 401e7143185e..a2541851cb19 100644
> --- a/drivers/input/keyboard/mtk-pmic-keys.c
> +++ b/drivers/input/keyboard/mtk-pmic-keys.c
> @@ -56,6 +56,7 @@ struct mtk_pmic_regs {
>  	u32 pmic_rst_reg;
>  	u32 rst_lprst_mask; /* Long-press reset timeout bitmask */
>  	bool key_release_irq;
> +	bool parent_regmap; /* the parent is a plain regmap device, not an MT6397 MFD */
>  };
...
> @@ -134,6 +135,23 @@ static const struct mtk_pmic_regs mt6359_regs = {
>  	.key_release_irq = true,
>  };
>  
> +/*
> + * MT6363 (SPMI): long-press reset is configured by the bootloader in
> + * STRUP_CON11/12 and left alone (pmic_rst_reg = 0).
> + */
> +#define MT6363_TOPSTATUS		0x1e
> +
> +static const struct mtk_pmic_regs mt6363_regs = {
> +	.keys_regs[MTK_PMIC_PWRKEY_INDEX] =
> +		MTK_PMIC_KEYS_REGS(MT6363_TOPSTATUS,
> +				   0x2, 0, 0, 0),
> +	.keys_regs[MTK_PMIC_HOMEKEY_INDEX] =
> +		MTK_PMIC_KEYS_REGS(MT6363_TOPSTATUS,
> +				   0x8, 0, 0, 0),
> +	.key_release_irq = true,
> +	.parent_regmap = true,
> +};

Leaving intsel_reg and intsel_mask as 0 still causes
mtk_pmic_key_setup() to call regmap_update_bits() on register 0x0, and
_regmap_update_bits() reads the register even when mask is 0. Guard that
call with "if (info->regs->intsel_mask)".

Move MT6363_TOPSTATUS to the top of the file, or pull it from the
MT6363 registers header once the MFD series lands.

...
> @@ -348,8 +372,13 @@ static int mtk_pmic_keys_probe(struct platform_device *pdev)
>  		return -ENOMEM;
>  
>  	keys->dev = &pdev->dev;
> -	keys->regmap = pmic_chip->regmap;
>  	mtk_pmic_regs = of_id->data;
> +	if (mtk_pmic_regs->parent_regmap)
> +		keys->regmap = dev_get_regmap(pdev->dev.parent, NULL);
> +	else
> +		keys->regmap = pmic_chip->regmap;
> +	if (!keys->regmap)
> +		return -ENODEV;

We do not need parent_regmap or struct mt6397_chip at all here.
mt6397_probe() gets its regmap from its own parent, so trying
dev_get_regmap() on pdev->dev.parent and falling back to
pdev->dev.parent->parent works for both SPMI and PMIC wrapper devices
and lets us drop linux/mfd/mt6397/core.h too.

Kconfig dependencies need to be updated to allow selecting this driver
on SPMI-only systems.

mtk_pmic_key_setup() hardcodes IRQF_ONESHOT | IRQF_TRIGGER_HIGH,
overriding DT trigger flags on MT6363. Existing irqchips do not
implement irq_set_type(), so pass just IRQF_ONESHOT.

Please respin once Angelo's SPMI MFD v13 lands or settles on the IRQ
handling.

Thanks.

-- 
Dmitry
