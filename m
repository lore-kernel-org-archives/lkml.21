Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797519556;
	b=3g0AsnyBYsWKPkZjPyTrQ6FfG2qu3IysvqGrujN9/PlU3lsbwOIzJFU25oMEFdmDQ0rQ
	 Yo/JScOZRgRDZ0+xi5jDWYJ5ybdEg0MwVsBEko3UrjQ52mQWDtLAOR6jPr6M3qK+rFMUi
	 uJK7M6zYKk1BCk+rXgsfpFEa2KAj4k5LlK3XwhethexpuhWNWLZIfbmh3vdgeLTHwLpPK
	 Lo2yl0f/356pAOnNjanOaydrCgscU27Gbs95Gv8/qfHzWc4EYijQRzOm8xFcrUozlDOJL
	 iLdoZ8jCSRYcF+Zb251+geeWsuc3ulmxIG64M1UiI9G7VCGK1Y2MmKvFtxS6NDgBntw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/Kk2mZ1dWHaTcigv4CZEZJa0wjXb3rTsmFZMDb34z54=;
	b=fqpJXu/sWaIapOgyW52GNyq4HmV1PbZ5kaEk5pOziJZYkf4IZIcsCCyFPDLCKKH0co1i
	 l2yrPnbpXgyK6M2DxrV45CUEP8XAzb8OG+rGW6ts6X9CDAzpgS6S+78y7nH1pZpwCLMFu
	 ncAljZhCG8TZy3FThKRlSJarzWriW9hY6W4qJqqn7ICxhKnn58GmVGB9vqm+XfY5TrCbM
	 51HAwM8RWfiK4wSTGfckLWteS/nCF47ruCUqHkNkJozjYmb7cUNLDja13dElUPzYcFo8M
	 rwclqHjBhee7/cfkpeVoYJaXpRfUA9gGD/YE9QFN+PSIVq0I2H8tI7WLVoA02QrGTcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bMdXAXm4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65870606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:59:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65870606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bMdXAXm4
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c3a381c84eso490856e87.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:59:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797519555; cv=none;
        d=google.com; s=arc-20260327;
        b=TC1I2H3VE2hIQEYu0+2CHrUaoyeeTwHDoHmTuS4hrp76mm0TVEyTvClWi0Y0yHrxSS
         IjI1Q91eA5sE9wTvSgZYxOcZa2NmcbmDAOG0Bk5fKTKxhrDrNuvig1qaESstgAHx1C+r
         idxt8xDEPRrmxG1V7dA/dD0T3Z9kiw4Nj51KNzIfLBIacixCIgLn410bSW6l3eu4p4+K
         h13pyJehAT4NQUcPVwj9oInTH8AZvnEekSO+aydjH/0Y6kgDYplbq+Wa7D2MrG+Lm6m+
         kmQL+c4HbzA2a9I8V1uNl+eI63GbZozMKVCrLAOnw5b0cUBJj7bho7lzPgluC5DyTiW1
         uO6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/Kk2mZ1dWHaTcigv4CZEZJa0wjXb3rTsmFZMDb34z54=;
        fh=wYl5oklVyrgYGlMGpbpbfMg+1jIzf7gwuO9kmUfuhQo=;
        b=hyvCwFTvQs8yeV8BKlR3hqpkhxX5qHowQd3FCiGPqnXqKs35XLdk4fs7eU9bpVY+zs
         pgTRREwbYP/5Vwda4m2P+1CdDgaaEUcBFq6AB8AnVkGn9fB00U9IecbOs7rJQ0P4iwQP
         aq/1TclItk6ynYJIHoh1MTdF4NcsXAdwtZOD4wg0v4KhYSuD4g2t0iMwx8b3miHKy9vY
         84nsV21sR7X5qVpFaI8xm7/yye6queSdSLITIptcMyzewfJvxK+eTz/9Td6I+8Wn/ygg
         o5AAWD1GXYOgfkVAatfZeyi941UEjELuWOQgXuyz6L96U4qHJENuWhI8VCoHujgXQtDR
         Rk4w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797519555; x=1798124355; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Kk2mZ1dWHaTcigv4CZEZJa0wjXb3rTsmFZMDb34z54=;
        b=bMdXAXm4VvrhLxI1NuX37t08/M4rVc7u2MPCIHkzt0pg/tkiVzHjAb64fpYpk+geAF
         FKkf9/enzbcSet9ZC/IjM63CQD0Mg+OvKJI+CX7CchvMUOfOYJkuce9lVqjwOhP0NA+L
         GLzYL/Jn1E75Iinoth7IjppjMzxUIU6d7rIoZ+c2fqFaVOtwLVoCwv8Y4t2vS2H9kP9T
         rTxszLSElFk5f67OWxrDVr0YdQ1RvVZ27VPcR2al0a7WNz/jXTm72pHxB3Xjg8aIH2MM
         uu2qCRwwZySdsv/nHfcptkyiI+rNIKOWFRYWl6QUiM0w34scY8upIKdNWjOTdUFNMt+/
         0Ddw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519555; x=1798124355;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/Kk2mZ1dWHaTcigv4CZEZJa0wjXb3rTsmFZMDb34z54=;
        b=WWLHDxnMjIoCYultK2dNKX97FSwqsRVMFy1YIC4YVRq1KJd21oArnpJ36cKc+bXMOb
         DsuWQkcj6npmjTm6VZZ1GOV/Er1Hf8z8WQEEvVDIQaPViOzeN7Ypk/c2THfYJeKNvWlJ
         vJ+94jr2hvMvwTDYPK0+pyOUCKb2U5zHLFW8E8ulrr4FmWRDsBABwVhGrfsOleFkNiIr
         gyDscJzwhC+ZrpsDISPit8OgkEGfhfhRYajrDV8OFBat1zDcKWY1iYYIH2u5IV+tsOI7
         gMusn2O2hmKpXADLeCcxKmxtXTHt8xTriQmTpyKA/qfsTTy8xKglAAtL/y6vJJXEtASA
         vvUw==
X-Forwarded-Encrypted: i=1; AL+hErGMIiWKuFcYBCwD1NOhP35rbmdQsaKeMy30ZoNTZuf+4nA/wkkcL2jOHVZZQ/1brY30BbkiWhMEdfDKZpg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRCJTmTmzFl6V7WSxfjcE9r65cKozsnz1gduOiaC0rCL7uUEUy
	Lnlci1x2GHmnxcXQ0+y3eSG0i+SIWMR0QscE5WmvL6vi279dEJuid73onw15+MOLK8/wBk/h6d0
	bUEubP/t8gRAj/llKJmh7xZDyhk3+cls=
X-Gm-Gg: AZFdTZf44cP8FVxHHP5D47qMf7gH/346P5OertEQXkzL+ndz7CPqn4JBrWlYtw9mxFQ
	4dE7HMYd0a6KE4legqvoQ0kCv6APgJnITPnC9VC3sp7AuBb6KIG/PhGL8N8lNaBjBRl9WoGJ8gE
	M+wi6SN0ldjuxN5YlrvUR2dFUIuTZmwbqItQzsUlyEzyl8wE4/EVsIzUEuPGzzK8GdIlFpKgL8T
	SON9NPkClUZx71v9cnZT+zep3y1cyXvUKPKiu/YXrvVhepq7B9vqzu9mLw1ncFTNnel6atxGJe8
	V5cPMAV7SgD+HD2A7ST/KyeavAQtoZRf4k5f5JAmOU+xjmoVU2b/IxmzscUQe6Rkhg/t84N74Qa
	tA141BTFtY7Npv+VhI4k4/Y9OMBs8OGx9c/+BuYdNPZ2Fs9W+4zge3zvAlwqpFUloepc/AezDJP
	tY583lG3NcvB1iMUi2zyQ=
X-Received: by 2002:a05:6512:3b8c:b0:5c5:5c16:db81 with SMTP id
 2adb3069b0e04-5c55c16dce2mr642343e87.25.1797519553359; Thu, 17 Dec 2026
 06:59:13 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215141210.617139-1-jerrysteve1101@gmail.com>
 <20261215141210.617139-6-jerrysteve1101@gmail.com> <20261215161023.2055073-3-weihong.guan@gmail.com>
 <4ee1cd44-2ecf-4ebf-ba65-61ecfc3f5d0c@sirena.org.uk> <20261215170405.2073856-1-weihong.guan@gmail.com>
 <CADOC9A-rHXKKRtWV+it_4CRqdZRXH2eEPypOo6B439EmGZDzgg@mail.gmail.com>
In-Reply-To: <CADOC9A-rHXKKRtWV+it_4CRqdZRXH2eEPypOo6B439EmGZDzgg@mail.gmail.com>
From: Jun Yan <jerrysteve1101@gmail.com>
Date: Thu, 17 Dec 2026 22:59:01 +0800
X-Gm-Features: Aa3M54r5B1TC0va30cW_I7RajS-m0biTiST_q-TAYQD8XnnguKXQ-MlHS1PpCwI
Message-ID: <CADOC9A9F=Z51BAxYj3PqHV_6X=O_nN8xj_xKFqpww3dz-h1v1Q@mail.gmail.com>
Subject: Re: [PATCH v3 5/8] regulator: bq257xx: Add SC8886/SC8886S OTG voltage
 range support
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, Lee Jones <lee@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, mfd@lists.linux.dev, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Weihong,

> > On Tue, Dec 15, 2026 at 10:12:06PM +0800, Jun Yan wrote:
> > > +     if (option3 & SC8886_OTG_RANGE_LOW)
> > > +             return field * SC8886_OTG_VOLT_STEP_UV;
> > > +
> > > +     return SC8886_OTG_VOLT_OFFSET_UV +
> > > +            field * SC8886_OTG_VOLT_STEP_UV;
> >
> > Hi Jun,
> >
> > On the SC8886 here (RK3588 laptop, 7.4-rc6, no regulators node, OTG
> > never used), with nothing in Linux writing the OTG registers, OTG_VOLT
> > (0x06) is 0x0000 and ChargeOption3 (0x34) is 0x0030. The range bit is
> > clear, so this returns SC8886_OTG_VOLT_OFFSET_UV + 0 steps, and
> > microvolts reads 1.28 V (1280000).
> >
> > That is below both SC8886 ranges (minimums 3.00 V low, 4.28 V high).
> > With "ti,bq25703a" the same register reads as 4.48 V, the bq25703a
> > minimum. What does the datasheet say the output is for OTG_VOLT values
> > below the selected range's minimum? If it clamps, the getter could
> > report that; if not, probe may want to program a valid value. I haven't
> > enabled OTG to measure it. Here it only shows in sysfs: no consumer, no
> > constraints.
> >
>
> You're correct. The SC8886 datasheet states:
>
>     OTG voltage ranges from 3000mV to 20800mV, with 8mV resolution.
>     Any OTG voltage command which is not among 3000mV to 20800mV
>     is ignored.
>
> When the range bit is clear and OTG_VOLT (0x06) is 0x0000,
> we should return 0V in this case.
>

Sorry, my previous reply was wrong.

The register holds an out-of-range DAC command that the hardware ignores,
so the voltage has not been set yet.
include/linux/regulator/driver.h documents .get_voltage as:
    return -ENOTRECOVERABLE if regulator can't be read at bootup and
    hasn't been set yet.

That matches this case, so returning -ENOTRECOVERABLE is more appropriate.
Regulator core then programs a valid voltage from the DT constraints
during probe.

Thanks for testing and catching this.

Regards,
Jun
