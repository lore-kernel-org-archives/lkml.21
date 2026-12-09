Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820963;
	b=tP93v86ELZSsQNMmPY4mViGzWA/bw6T4Jdxo0QVjWP7mjVf58X9Nl6sldVQinq8mvY+G
	 LlLyJGFkoCispWD7M18BbYx8lcvaQ6NyHsBJKQQnYl43PPl0QwL04FWObd5d4c/yLa+C8
	 Tu+GTx8DMYUg7/wWM3P/xuJsEs16FD18N+MRtMXviPqTWprp8JsbY3OoEY89d7nJHwKIC
	 VaFQ/DDY6qknR88N5rpu/je2Lwh3qaYBx3YTCjk+Rr5/PES4i/gdx56pF48rsqxi3XhKh
	 IKlgMl4T6nyFLbxzdtTOPrBThBH9EjjcvqTJqrt6I1OPe7eghqmCF9Ag3CkoXIiy2VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Reply-To:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+jaU65r1GqCUded19RwbUjhlJEoceJP8ozSjrGnZZ9M=;
	b=JIw3bT99xSyu2FCtsF1iAOrNRAW7YoxxKGXmbqNPV0qjHmRX/HgGYd1Igc9eIne+NUFb
	 5Or8DsEk4veVdGLlNcQ1JADeEpUtH0JEz8ODJgFdDaXiseL7gymq36mhGxRvWagoByith
	 PdIDixmsUe20w9aq0XKiF6lGsQIH/X5GDM+vCGhzkIWPY+xy579q/P2hEnhFXUiOuc85x
	 maW4c066Aw/PjW3GQsFsIFAivBZ1XOU+AqMXfm6cUrecMarlMpG5+nCcFkjcKkTBptAga
	 5xWBXsAqgOMo26loor2xnqSBGECdEnfT3zZ9VEwfIus0Yk5Xc6JTVnt8s9Kquzu1nXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=minyard.net;
	spf=pass smtp.mailfrom=minyard.net;
	dkim=pass header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=LuNTQyrv;
	arc=none smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9738606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9738606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=minyard.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=minyard.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=LuNTQyrv
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-4d37b7b345cso587223fac.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:56:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=minyard.net; s=google; t=1796820962; x=1797425762; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+jaU65r1GqCUded19RwbUjhlJEoceJP8ozSjrGnZZ9M=;
        b=LuNTQyrvZd6f1OYharVJnTu6vnZoVW8hUzwMKIxFqEDsqfPvHzFcRqQnd3kd6wL1Mx
         TUSN7oQ826i4o7YX+yBAX3dDwuI1NFK1du05PClevpbVuaT6lwv+c8wx+FfW6JCsVCX8
         gYHP8uWba1Mci2iJSd20qZHzd+y8rOY6/EPghmmamCT2oS1uk94KPUWZPFMrQM/npl0E
         iilG8istehuFm7jj3MBKscyRYwWbXMTPsJE9UByUR9HYdS2YqwGRs0priESC6P2HprdC
         7clWS0OyCfl6nQFj1B8RscnHCaDkXPqsX78K8SzcoexA78CIyWSZGjT65X8qtDONM35l
         nHUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820962; x=1797425762;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+jaU65r1GqCUded19RwbUjhlJEoceJP8ozSjrGnZZ9M=;
        b=Qti1r//GdNqh4lRTtxHYfJRp/o5uJ2sFgwJEshQREN1Wl7OX5/2sSzHOedhg2YzI/J
         H0qCY46hYdVSe93eJg9qN7KLV3eMeKKYsQpETBDyh7w6/g/sHr6lQJwS1r5Obj/ZI2yo
         w2KDxpCqC2kbsIGKobulwN54e7hwtqqErtgms7obP915gh7J10QmdPVZweIe01/3r6QL
         P4stUB9LJFpDhPNKYjhAYaUi9eyDVtBT3i8edPQRtWIJ/NPLsD3z/CSsffhSuK0kt0Am
         Z+yrAaH+1crEVHYmQDGNJbXXX49JobQPCD6txJ7kRF1/bNwXF32Y4+uXRLC9QiWw/erK
         Bpxg==
X-Forwarded-Encrypted: i=1; AL+hErE0XwlXEev3NASp3rTrO0kVk7RWQSwSFgZRiEtUeqNJ3zH9B5GzPT4sr06QWYTFkyDoyem0dLxjLeRTa6U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPIW1M0EXEerEdr0UZtS4TwEtahH+N0Ww0WWTBef57Vnyx96Qv
	BpQSq3t/KMq+KtbRcarmaLjdgGglW6QtjqKTBU0xlsciP3wiPoEw+hHKfbUbnlFNTQA=
X-Gm-Gg: AZFdTZcHv5cotSsZa31nEjKfurmnfKTlny4xYh71RGzGPlqgHyXTFHnM5PDc9WzG/lm
	vO/lovQNwQLPcVEV+XWFSuix89/RNMwYvnQwVPv+zIef/XUFzf7DI/TLtMjLfWUwI4DRIbWJIXz
	nXxi+CiIlKOEj5BZVrt6042F8TDKJe3eZFcVPvXpMxcytODucwkEW1zusZRuPQWO5F8Yeg/efNX
	JviDvCHJqlhntsWiIERoU+OMzQ6XlRiWO8m/b7sx8KiBBGYoCYjHdI4LYRWi8P2a/LxA9KiuOBl
	uT81Kw0Gr7W1V8FIBJrGITNRE4ag6YGP27EJAooWB+iIf1vPAJJ4W4261wtu41bXkTKQZOHR0/1
	DXzFdqgV6sEK7IW1XY19z66AzTDKmLoaKrr1Ffysvxq22GGccCCS4T87zLFUPz2VrAEwZJaysoE
	V47Oxl4virMV0PRpGhbTPH8Fkmc7pOlrOU83TsfgypaAV9IiRZTvTa5KmTGIRb9K+itYvKGiUnS
	U5nHGozVU8jiQj5vRDZx5tTKy6TGJlLxCSuu7eN6L0ij7aAD00kZzzd8JhTgcTO984z0myOubWc
	dEFzXVws+XivFAWZ1e2+3puM0EOs7AEZtaX7FnBghnpxtBfZtPTBWfqtadD4OXEL3G87WJR5xSl
	bKD9uyD+lEPkYMZKrVkU0V6jSJdAUb9dwKuCXkezBnaUrplbs
X-Received: by 2002:a05:6870:e85:b0:4e3:a4e9:be85 with SMTP id 586e51a60fabf-4f514197ab7mr1596054fac.38.1796820961782;
        Wed, 09 Dec 2026 04:56:01 -0800 (PST)
Received: from mail.minyard.net ([2001:470:b8f6:1b:57d3:3838:9e09:fdde])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c1e1214esm1892040fac.15.2026.12.09.04.55.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:56:00 -0800 (PST)
Date: Wed, 9 Dec 2026 06:55:55 -0600
From: Corey Minyard <corey@minyard.net>
To: "William A. Kennington III" <william@wkennington.com>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>, Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openipmi-developer@lists.sourceforge.net,
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org,
	openbmc@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 4/5] ipmi: kcs_bmc_npcm7xx: Quiesce hardware fully on
 probe and remove
Message-ID: <axlP2-sQbThun6WQ@mail.minyard.net>
Reply-To: corey@minyard.net
References: <cover.1796754196.git.william@wkennington.com>
 <211cdf480838c074d8a885d14988e6e3e5523a8a.1796754196.git.william@wkennington.com>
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
In-Reply-To: <211cdf480838c074d8a885d14988e6e3e5523a8a.1796754196.git.william@wkennington.com>

On Tue, Dec 08, 2026 at 06:24:03PM +0000, William A. Kennington III wrote:
> npcm7xx_kcs_probe() currently requests the shared IRQ before masking
> core IBF/OBE interrupts, leaves the channel enabled if
> kcs_bmc_add_device() fails, and defers shared IRQ release to devres
> after npcm7xx_kcs_remove() returns. In addition, both probe and remove
> only clear IBFIE/OBEIE in KCSnCTL and IRQE/HIRQE in KCSnIE, leaving host
> SMI/SCI enables, HSTA, direct interrupt control latches in KCSnIC,
> KCSnST state flags, and any buffered byte in KCSnDI behind from the
> bootloader or prior binding.
> 
> Add npcm7xx_kcs_hw_quiesce() to mask IBFIE/OBEIE while preserving
> SCIPOL, clear SMIE/SCIE/IRQE before zeroing KCSnIE (per the NPCM
> programming notes for HSMIE/HSCIE), write KCS_IC_SMIPOL directly to
> KCSnIC without RMW because reading SCIB/SMIB/IRQB returns live signal
> levels, place KCSnST into ERROR_STATE with SMS_ATN cleared, and drain a
> pending input byte from KCSnDI when IBF is set. Call it before
> requesting the shared IRQ on probe, and after kcs_bmc_add_device()
> failure or kcs_bmc_remove_device() (before devm_free_irq()) on teardown.
> 
> Fixes: 28651e6c4237 ("ipmi: kcs_bmc: Allow clients to control KCS IRQ state")
> Signed-off-by: William A. Kennington III <william@wkennington.com>
> ---
>  drivers/char/ipmi/kcs_bmc_npcm7xx.c | 72 +++++++++++++++++++++++++----
>  1 file changed, 62 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/char/ipmi/kcs_bmc_npcm7xx.c b/drivers/char/ipmi/kcs_bmc_npcm7xx.c
> index 7f8c8b09f..23f83832e 100644
> --- a/drivers/char/ipmi/kcs_bmc_npcm7xx.c
> +++ b/drivers/char/ipmi/kcs_bmc_npcm7xx.c
> @@ -199,16 +249,19 @@ static int npcm7xx_kcs_probe(struct platform_device *pdev)
>  
>  	platform_set_drvdata(pdev, priv);
>  
> +	npcm7xx_kcs_hw_quiesce(priv);
> +
>  	rc = npcm7xx_kcs_config_irq(kcs_bmc, pdev);
>  	if (rc)
>  		return rc;
>  
> -	npcm7xx_kcs_irq_mask_update(kcs_bmc, (KCS_BMC_EVENT_TYPE_IBF | KCS_BMC_EVENT_TYPE_OBE), 0);
> -	npcm7xx_kcs_enable_channel(kcs_bmc, true);
> +	npcm7xx_kcs_enable_channel(kcs_bmc);
>  
>  	rc = kcs_bmc_add_device(kcs_bmc);
>  	if (rc) {
>  		dev_warn(&pdev->dev, "Failed to register channel %d: %d\n", kcs_bmc->channel, rc);
> +		npcm7xx_kcs_hw_quiesce(priv);
> +		devm_free_irq(&pdev->dev, priv->irq, kcs_bmc);

devm allocated resources are automatically freed if probe fails or on
remove.  So this isn't strictly necessary.

-corey

>  		return rc;
>  	}
>  
> @@ -225,9 +278,8 @@ static void npcm7xx_kcs_remove(struct platform_device *pdev)
>  	struct kcs_bmc_device *kcs_bmc = &priv->kcs_bmc;
>  
>  	kcs_bmc_remove_device(kcs_bmc);
> -
> -	npcm7xx_kcs_enable_channel(kcs_bmc, false);
> -	npcm7xx_kcs_irq_mask_update(kcs_bmc, (KCS_BMC_EVENT_TYPE_IBF | KCS_BMC_EVENT_TYPE_OBE), 0);
> +	npcm7xx_kcs_hw_quiesce(priv);
> +	devm_free_irq(&pdev->dev, priv->irq, kcs_bmc);
>  }
>  
>  static const struct of_device_id npcm_kcs_bmc_match[] = {
> -- 
> 2.56.1.987.g2ec0ab4260-goog
> 
