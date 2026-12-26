Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798321175;
	b=u2RQszY1B52nlURPnNjI0u73y6XiDOJ1ssCyr1RVbekU8Wc1fTqvqSHaKdwy+d8wgdyr
	 YsN+VRZV2Qfug9XIVUOP0wO5k/N++rWxQGtShlOb8BTHrSs6UUTrmtqfX+Y0CD6vUYzLf
	 65NZbifxz5DR65UD33j8xeP2fgWls9x1ImJjYGEJ5v/V3VoETXU2iOXsO0DPmYNTcAfH5
	 BkksNiL58flr9t2L42tGJ4r88KN1Oon2q5DjpA0kaFS7e1D+mNmQoML5QURfzxq1aTV3q
	 YpjTS3UI47fijKV771IEo3OyDqV/7KBLSJ4fE0CTTFBlctTSSuROcKgxKEARvSdFG8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798321175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=Czi6EwUEDroB+zbuUwdmBX8mLvqRkfehL3XGD4CqsA0=;
	b=yopvchnZoIy0pXUl7OsBaG8ONsNWPBPWAtqIXFGFMiG3ucmxxkKa0srLj7az/79KQzUf
	 EZTz2AMX+MPHA5/ZiIrQXNf9/BBoNcwiI0WxTZswJ0sa/RX4K4gEaD3h3g8CbUwh3cDqP
	 /1xrLC8MFhVIqi503zqvOpIINYcxunoblaxxjG2QRgbw7ECB7qjnYTV5puaVSvfsHzeSR
	 ywF8jMQOjqSAQL+y4BgIigTBoNevFgJSixv8MgZ9nWp+dobwiNbg/FuMmHdwPoKMInIDZ
	 m7mhmnXP9v5rsb2tTBNN+bY6b3p17CI8kUQXTsVWElmBjvXM46mP2UgzQzTcDoqeHig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UTDX/veo";
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39017606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 21:39:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39017606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UTDX/veo
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a3a7cb097so8138332eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 13:39:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798321174; x=1798925974; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Czi6EwUEDroB+zbuUwdmBX8mLvqRkfehL3XGD4CqsA0=;
        b=UTDX/veogiYA6Zg0lT9fHIBxb0C/K9f6vrujJHqhjp4UUgWuEmLgfYeGruHoyVty2N
         GbmnE4AAf5IUsgrJUPZms2TpzoR+Ue7uaQH3xA5IDJnN5phiV+9v/VdkhHI1t7oJfdjN
         GPuF+9Xgu647OvHjoP+y6dEpMaudumRGiW6bbDLXH0PXb5T57+OX4AscO4kSxO0VGVfW
         nCk8kHMaoTqNySDiHAIz0qgfgo2jlKi7x+FzVCiKt96IssUEhjsfR+zYz8Rp4bFDF4fY
         BoVspXnybdUUJLpDYIPe1mcCX7B0sqxgmQCfwggb3DE9FpSDFk/6+u45eHsnRHOQcGDA
         glUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798321174; x=1798925974;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Czi6EwUEDroB+zbuUwdmBX8mLvqRkfehL3XGD4CqsA0=;
        b=THExC8E6Q3x3mWgb6AlVLrmBtXC/17jlgAy7Lltp5FwPb/TpFH1JLeRH9AZ8+4Z8KE
         UkZO563sp14rwr1sOPA99rdNemEo5lo1S/h69JlXkgaTk4SpmXpUDdYtixZCPs1rS2q7
         GQdvPQJHe6wYFzQxOWZh+3zN65o9VfAcre9+QrFQOa5kkjgXqUyEmQziq7wG/uNrH0ay
         N+OF5/dZNltvNRBo1wgXp+2VWemWPlnHEM0rqdxXRGNCubxjlMgskgVmP8nYCspGdVUJ
         wAqOjXY11Q8yC6geleqOwipygXAJeiysBqwNeo0FvAGTIKFzVlYeZ8hFIt44ju4WUMww
         rltw==
X-Forwarded-Encrypted: i=1; AL+hErERS5jglFIEXBWz/Xyupj5e3DziobKjVfhWM5BUYm19X+nN2NxomKAGaiDNFGb5FtdaG0PlrRHRwfrbmLQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEK+CDV+UdPLsnze3jQOAuLbA+wdrA70PC5mU1pZex3viz9W1MY
	V4xqyq1I+qvHcAHiKhwBHcyAs2Lt6/GpuFW+NadI1cbI1thbOUj+6iCs
X-Gm-Gg: AZFdTZfkl/O0tuMaXjnbyfb6kjRqc4O7+MAJ02WLJlJkSitVkYVFKPLvIbK5mfaGK9y
	68H03kyb8fN8f/gh3Ky9tjqvInhuq+lTez4ewrnHnBxPyKJ1IRZ1z+G6bYBBg52TmN4u8QDVbRk
	1qzZRUb0O3Q7aLQ5sQqEkHlc5UT1FvZZNd0Zm+ClBRpEf4LFljzth3bBczxc7g1LPsxq/zbsuqC
	ZLHNqs9F8VZXRLRk694PWzo5ZNGzmPgH80CDfBK/uNcB2LKBhSrhlnuJuAJ/EPcPFYYrSqLF0ob
	fgU9fqLxZH1GLd3PdIB9jzi0C+mXkxjkTCy1IOazIhcffscDmBTm7nmyknlJcXQYlSAkcs41FeS
	C88BYL513GJtBqUZUoO6zsPOdt1KGo3fLiegzCAMcIdzt5sHqqtF8sxZKYbp7C4cTfH2O06HLd2
	mDVSsAq3NQJtORwMduGLhi8RaWd9KHkMqdqAIGIPkVAQDNgOXzvdWNeemVQAaI86BQ2dILs/92r
	3DDuK/SJcVPIgNg0GmtVywyjyRq1g7mB6xFYIAxATg5KA1/hzV/Py+xmWaLFLpodOkentZogYlO
	1PwqRhYfxWQuwaGBJojV9pMrbVUTdykIDrCr41JnEyUsMVuTVTITusiU3g0KfybJ5NU1MyljJun
	+oja+GN3qmJ9UdA==
X-Received: by 2002:a05:7300:d70b:b0:38a:a854:b707 with SMTP id 5a478bee46e88-38b2787b7edmr21401290eec.9.1798321174181;
        Sat, 26 Dec 2026 13:39:34 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm28498601eec.20.2026.12.26.13.39.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:39:33 -0800 (PST)
Date: Sat, 26 Dec 2026 13:39:33 -0800
Message-ID: <405e3f13529784cb852e5a11a01a1e1c@gmail.com>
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
Subject: Re: [PATCH 2/3] Input: mtk-pmic-keys - Tell press from release by the interrupt
In-Reply-To: <20261213-aries-keys-v1-2-1ba26a95e838@yahoo.com>
References: <20261213-aries-keys-v1-0-1ba26a95e838@yahoo.com> <20261213-aries-keys-v1-2-1ba26a95e838@yahoo.com>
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

On Sun, Dec 13, 2026 at 02:04:20PM +0530, Venkat Yadlapati wrote:
> With separate press and release interrupts, the interrupt already says
> what happened. The debounced status read back may have changed again by
> the time the threaded handler runs, which is likely on a slow bus such
> as SPMI, and a quick press is then reported as two releases or two
> presses.
>
> Use the interrupt when there is a release interrupt.
>
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
> diff --git a/drivers/input/keyboard/mtk-pmic-keys.c b/drivers/input/keyboard/mtk-pmic-keys.c
> index 6f14318f3b87..401e7143185e 100644
> --- a/drivers/input/keyboard/mtk-pmic-keys.c
> +++ b/drivers/input/keyboard/mtk-pmic-keys.c
> @@ -207,11 +207,18 @@ static irqreturn_t mtk_pmic_keys_irq_handler_thread(int irq, void *data)
>  	struct mtk_pmic_keys_info *info = data;
>  	u32 key_deb, pressed;
>  
> -	regmap_read(info->keys->regmap, info->regs->deb_reg, &key_deb);
> -
> -	key_deb &= info->regs->deb_mask;
> -
> -	pressed = !key_deb;
> +	/*
> +	 * With separate press and release interrupts the interrupt tells
> +	 * what happened; the debounced status may already have changed again
> +	 * by the time a slow bus (SPMI) gets to read it.
> +	 */
> +	if (info->irq_r > 0) {
> +		pressed = irq == info->irq;
> +	} else {
> +		regmap_read(info->keys->regmap, info->regs->deb_reg, &key_deb);
> +		key_deb &= info->regs->deb_mask;
> +		pressed = !key_deb;
> +	}
>  
>  	input_report_key(info->keys->input_dev, info->keycode, pressed);
>  	input_sync(info->keys->input_dev);

Sashiko's concern about IRQ ordering seems valid. Both
mt6358_irq_sp_handler() and the SPMI PMIC IRQ handler dispatch latched
bits in ascending order, so a quick release and re-press can run press
before release and leave the key stuck released while held.

Did you hit missed presses on regular taps, or mainly on power key
wakeup from s2idle? If MT6363_TOPSTATUS reflects live debounced state,
we could report the edge from the interrupt and then check deb_reg to
reconcile if the key has already moved to the opposite state.

Thanks.

-- 
Dmitry
