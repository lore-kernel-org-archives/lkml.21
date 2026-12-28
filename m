Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466057;
	b=IViX2/yphv3n8gYqsed2yh6pBhC9H6PvpR1EGb5c8uupsa6/j8pgHEjFDueJ4loNjJaD
	 tn62oB+++yHbpw+K762lmnqFrTJU2sWQsDy/1xwIdA8e2qyxd+/zd9ROR12hd/oIXAIk7
	 o1nsb+i+69SlXqMCkZWG+jq2fj0qkMBF/AGpdrVLsshSBj9UjOAP3ry/EUNiV+mHR1oeF
	 2I0MTFOprzYGWG8m6dsQ2iqiLTCB8S/beaUOACAgsmeasMe/JPd4nYakAHJxIOSBPg611
	 xyUZlWuTlpk6WbaepMXgZrMGXUaVeIWYcWs70CAnnHDS7dke1sjoKMQKkqJF1gAxfqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=zpHFbDx7jMWuwyfaVRYCAeovAdmDdO5qrU1rjFJCfcQ=;
	b=B2clvYK8nomOwxq7+u7Wr+DRJyQFhcu7g9Xlx6gldyaxmCwfyn0qP68rVzf1n4/zFhUh
	 JnQ1TiarYOjWyy8Hfemv3pO/agbGSupKT4rwmqIdSoP+l/h4n9d5XX3I3QTQswEZQENNG
	 ZJzJcu6aedUUa9UQJpz2dCbLXgfJRwvf3bzaqGkXY3PwFY3P80pEAfZsHD4F7VhNqttdE
	 +PJwh6n/2wSPt+PZ84gNJ7HcSAePetvKlkekoCno6ReD3UMeHVOT3Ue/lf4VuK8jznLUz
	 QeOytW6Fx7+UYCwpgOIJ53IjC1Xkna2W7q48rvLdJIgNyTYH67q83S0c6M8N1MqNqbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=T4qWPf2F;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11A5B606A69A
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:54:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11A5B606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=T4qWPf2F
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f15bc78ad7so1206224f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:54:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798466055; x=1799070855; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zpHFbDx7jMWuwyfaVRYCAeovAdmDdO5qrU1rjFJCfcQ=;
        b=T4qWPf2F7qoJkZnBgtkq8dYQj4izvZT9cYBpOfFNYIRNVq3ERUx/c31uSWRXASYiw9
         6vtT7ZQB93DkMDjj//duHZZg81r2E34PsUjgVfOi0VjuJlkIv4D0xVQhb5ulaeVCeQtC
         T/tYAsP3tsKTdNBlAga0pL9rvFH1m03WX4q+lOLYb6ujMn6lSi0UFVDMxexjGca0G86Q
         F4zVdyyVDD6grp/9/enpcG7wmr4d8eXqcf+pC0/1P7biH8Us7YjoJoO9E1y6nem0BGV2
         T9sd+2/0jIYmNPHqajEVqEuTnky4w5sZ4aEZdjXrYLsfbznVLCbSVBIiWePzwNuGRml5
         Cbbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466055; x=1799070855;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zpHFbDx7jMWuwyfaVRYCAeovAdmDdO5qrU1rjFJCfcQ=;
        b=k/OtlCce5z/7Vj8RkoW77E6+CQwMrqgapU+7jc2olWdS71IWv6piWSgoYHOoDxjzL6
         ye7zSp/t4k0hjvDrY+5cpJRM0hvVo4qZOTcCpX+AYhZ2iCqNAUINhFV9q5Kpxej81I7Q
         hMM7Od4aSYqTj4bN6yCt+9XMF976uPFZInlW3zjTo+9Vnjgwt6jioJTNaC+TEWsBMjP1
         W5YyBNFgR4z1ID9BeIHTDyS7CyzErTSef4DhLyg+/H92oK/2t3BGUKmC+6420Bma2bgX
         NKgtrF2hsbTLzb2ElC6ZFehFICqOmWJXqdUTQR1yFCF2shmECw/O0FVvC5laPQTduRIm
         TOwQ==
X-Forwarded-Encrypted: i=1; AL+hErExDJVqKnqLSdFfB0M9rOk95TbhTTNW1IAKALmZL/zl1GvG4eW9qN7ZMmDgq/pIEVIouYwIBJolGUL/2Bs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtO2FUwPTPBSvHcIGd0wcNpJ1xdIhLc2rc9i3rMSZYw1tHmVh+
	ofH6yeO47ga37EZAQDm8kPnsg32c2X/woEO7Caarh1LUE97NgeZiGKLF+XEu4gZ1a3I=
X-Gm-Gg: AZFdTZdOX5yVoSaolZMPnCFDV7VOy/bk5rTWUFRCzozsDYEjUYRTvbntZ1sy0jq2k4g
	xlrnAAd5gpuezItEdrGp7XlxATIKRp5ib+VeFYiLHBdsohdRQhM2s5tdFXLgIh9sQbRwcp79Ga9
	IwydJH3wjQH52VSY7tOxpZTja/NyfhD31Ly7k58BBc32DaBPYQhAZ6t4sDP+wLN7v5vGI1+acya
	IRQ0mNCydxFYFbNZMKm5g9CQzxpu569RNeM1FBnv02HmCr3oTvdzRdWpvDzN5Ya2X4RvlRWbdPu
	/HmcymQzF4n3iQMWM1ieL5RVzWd2/CWw+24Sfu7KJYceF7K3UepLfLWIRo3Xlo2hCmYwNrZk8bL
	dRibNP4TLMePCSG9v1PaaB/pZgFILuxriK3eLyKicxZn6SGKraj/tN7uqo7VbqgTQg3Vt9ACiM2
	IYkMHQ+P7IZLp89ZIWW/8O1fIZdJvPX1wInkwPgF5eE+GDyZeZhlyGU0owQ3X86S5js+hczTCzR
	1uqEq3lr9vsH2T24pBVe5Q0iv13Y95MBMRCM911TGg4RqXpjg9U+VvlbJ1+TaySZjsG7ryWZRNU
	LYJhWrI9TlGdSfchFMOON5ziyzG8o7vXVua1DpVBuzgr+pMPNq5SqtA=
X-Received: by 2002:a05:6000:2f86:b0:4eb:b9bb:6c48 with SMTP id ffacd0b85a97d-4effe8b8679mr30751330f8f.33.1798466055328;
        Mon, 28 Dec 2026 05:54:15 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f16cdb738dsm5295185f8f.22.2026.12.28.05.54.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:54:14 -0800 (PST)
Message-ID: <c01a73f9d3cc4600983ac14620982d3f0b541b7c.camel@linaro.org>
Subject: Re: [PATCH v9 5/9] pmdomain: samsung: use dev_err() instead of
 pr_err()
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
 Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,  Liam Girdwood
 <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Marek Szyprowski	
 <m.szyprowski@samsung.com>, Peter Griffin <peter.griffin@linaro.org>, Tudor
 Ambarus <tudor.ambarus@linaro.org>, Alexey Klimov
 <alexey.klimov@linaro.org>, 	linux-arm-kernel@lists.infradead.org,
 linux-samsung-soc@vger.kernel.org, 	devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, 	linux-pm@vger.kernel.org
Date: Mon, 28 Dec 2026 13:55:05 +0000
In-Reply-To: <20261228-radical-important-badger-830dc6@quoll>
References: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
	 <20261226-gs101-pd-v9-5-82aed26e3e52@linaro.org>
	 <20261228-radical-important-badger-830dc6@quoll>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Krzysztof,

Thanks for your review!

On Mon, 2026-12-28 at 11:35 +0100, Krzysztof Kozlowski wrote:
> > @@ -50,8 +51,9 @@ static int exynos_pd_power(struct generic_pm_domain *=
domain, bool power_on)
> > =C2=A0=09pwr =3D power_on ? pd->local_pwr_cfg : 0;
> > =C2=A0=09err =3D regmap_write(pd->regmap, pd->configuration_reg, pwr);
> > =C2=A0=09if (err) {
> > -=09=09pr_err("Regmap write for power domain %s %sable failed: %d\n",
> > -=09=09=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 domain->name, power_on ? "e=
n" : "dis", err);
> > +=09=09dev_err(pd->dev,
> > +=09=09=09"Regmap write for power domain %s %sable failed: %d\n",
> > +=09=09=09domain->name, power_on ? "en" : "dis", err);
>=20
> Your patch #2 seems to change it, so that should be squashed there. I
> wonder why I did not suggest it earlier, maybe the patchset had
> different layout?

Patch 2 essentially just moved the existing pr_err message. I'll move
this patch here to earlier to avoid touching this line twice.

Cheers,
A.
