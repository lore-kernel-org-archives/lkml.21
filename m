Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798270536;
	b=iGSO0RfoNijzJbsCHAAaAAWX0/2TdDWjjivDzDUBOdzeeTK9+OVyzqvFBOKlWATj6D61
	 /OtR9DJkYK6iWwg5H+ZXwq8DkR0tSmNiG/LUUSUhT9o/S03JZcrobopyIe/2uheduiohT
	 kFjTT0R6d1n/LHJWj8gRstgkr+L5pt4q5JXaJOBfoPf/lbZ2D4z6kRGjGzuCVFITGBRqR
	 33WW0OagdYbQvhZ3B0YOB1QQ6G/jZn4Npa3VRaKyrdm2lvU1MHLuDYPbzeqQch9sAdT/l
	 YW2TLVyjCn7J/bVaV4o3KF5v6oW6v40/YFwxGat01wuoqX+lIreiwCUE48LWNpz06Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798270536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=iV70EwhNgmVz+JjtHNEIpabEjapsjGEvCgqCCuH67KI=;
	b=AFnmW6D1Cm+ESV1rAX36uC/bhlRF39tXzzGGOSYk8T3BVfsQhm+mVINTsegEnNO93AuN
	 72idMVi9boTa3DohFVF1yO2gmLvWMaLDYoCoeinBfjmUUKrpr6NGLp/tRAMWmd/kSV0s5
	 b6lA/mXBzSRcEN4ThuBzu2FqNdsggz1GcUKh1Oupunj4Z3Ot2HQrCm7lU/IAVHKWlJwG4
	 oDrFYmskjOt34puyFxNoYgWtEiP9nC5bmqTa3MKxN0iVKLcaniq+bn7R2s240U+rWamJl
	 0gekaZZdzCLm5MX0AnlM1EsqpX6wqfdp2aimCQE9VQ7kar8KN3SxAYfkNrweiALOsbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FUCANMvK;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E16606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 07:35:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15E16606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FUCANMvK
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso24606625e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 23:35:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798270534; x=1798875334; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=iV70EwhNgmVz+JjtHNEIpabEjapsjGEvCgqCCuH67KI=;
        b=FUCANMvKa5gFMCz/OvSFtyYGIjnwU5PKPyF5gwh4PpxYBGcO7oUIPHXvTcbJy9QYzQ
         h0+WxSn4/Kv/jy4JyNzDAkpYbpFm3s1/0dX5u/u1LPjAn0ywdiOiqdqRxP9bF+8QYngQ
         1mNW8BvI2z6+xk6uUz6PJp89CVLgPxvXog2nsiw9MwRgtuiVKSvW3+i2rkCcDlndJyQz
         f17Ssf0AFXrR52lJekdwwt8L3QmPqSxTEgwdry+cQKk02isgKC0FBB9uTHh56w79IQcS
         EIYZFdi/6fbIr780NRX/Qev8bkIwhaa/1NkIpH+/wMoCD3mAG+Ot9ncHeJ87vPUGBodI
         G0wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270534; x=1798875334;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iV70EwhNgmVz+JjtHNEIpabEjapsjGEvCgqCCuH67KI=;
        b=ms8s0lckfKIBVHGLSAxISRwL3lbz1pBy9loyiYp2dYsLgQ2vWyvGIfby+Volmqo/Uz
         ylh9x0yBFuuCjSqGC8/LABPw/Gu/Cp7HGNYNBX+I1TrPVnLXgjcdLegWUi0WfncLjeSR
         MVwL/IgRMKpigu/ZQrbZfa6/0MvBu6wj8Izcc/xENpsu2ExfeY9iNAmfOon/R02wENgu
         Zx8uEuCgtxeC+56kv/NYGB7kHz6bigk32UVjNPYTjsLOKOoEgbaqprUWM+i3UPdNG0F0
         j3AHp7HnSpzllo1OXfwsxMesH+Yggo7ZGbQr3bngcaXXc897ql+q8fclwRis1WWscMNM
         3rBA==
X-Forwarded-Encrypted: i=1; AL+hErEReTW2zbd4vH8Ob3X7kGBoClmF9ADf7wMViPcuihWBxDrLUwMpYj9Tum9uV2v9tpNvXM+oLm92lGrJ4Hs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkBjCaWdBTJDj6glJxjqXyFcaP6SwB4Blq7W6SsCDKenwNTMlG
	QvY0Y1AC+/wvv5zjiD8+oZvk53/VA56agz/33qcu7oWwjXr7WW6g07IKRF67FMla6kc=
X-Gm-Gg: AZFdTZfNR9YKQqjxEjGbhiqJpHEbvK3rQGPLezuJomHckUBBZF5H4fqpGwdtjifb2rV
	/BuiYgUFs68JtnNtFA3N6SzAqs6gjg/1C65F2x3hgxd6nl2fHfXabZ6OkIdkvbtjF0WcYKTiklq
	61VsgNdfxvCzcT0f7QvFDE97zmg2vmnoNUivJyIENaRBQiiu1CV68uIKD4DvXoIGqmobvWKSaRA
	DijwcOPnAs9wIEj8UKFeY1A+yWBoOWw9I/LINOvgKy9IYi8hF5XeSqZllOmEcvdfCdyKwDyZPZL
	yKKb6BYqTdVhCeiER5iPMUp/xkwR6uCodnGvbmIthGj8vgmBEW/D0xSPqR40zlcA1TL5LRDs4Ly
	h+mjrqXKbI4laMXT/TF69LDjuPoCX9BcIw8q6tic2SJvBSZbr8ojhemZwItfwqmxnIERBIAwDRi
	tnUbHZroqFECMW0GRRwaMEYvyIBg0GazCgusqwMBJNoyxbdnskQXd4t6+S1MuLpcjFkeOTbRreD
	hJm4Wb1LDbSi0Nwya+XxXIB7ha8CdoZFsIChh4qHrSDsMv/idNotMsMvzbTX1usFZpSUNHOIYwv
	F+udZKDrM43adv932meXhymmBsswhkxiVyYyCyHiChJc8Mx/C7bD2ddkpLFcFaSsFC4nTk7Vzcz
	c
X-Received: by 2002:a05:600c:c83:b0:4bd:a3fe:3ee with SMTP id 5b1f17b1804b1-4bdcf8ba123mr226606115e9.5.1798270534557;
        Fri, 25 Dec 2026 23:35:34 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm483838025e9.1.2026.12.25.23.35.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:35:34 -0800 (PST)
Message-ID: <e51020888cd229189467ef0e195d6d8e5bd6b4b4.camel@linaro.org>
Subject: Re: [PATCH v2 3/6] power: supply: max17042_battery: Report the Age
 register as state_of_health
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: emcp@enser.io, Sebastian Reichel <sre@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
  Marek Szyprowski <m.szyprowski@samsung.com>, Sebastian Krzyszkowiak
 <sebastian.krzyszkowiak@puri.sm>, Purism Kernel Team <kernel@puri.sm>, Rob
 Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Sat, 26 Dec 2026 07:36:24 +0000
In-Reply-To: <20261224-b4-max17042-v2-3-56e1d576995b@enser.io>
References: <20261224-b4-max17042-v2-0-56e1d576995b@enser.io>
	 <20261224-b4-max17042-v2-3-56e1d576995b@enser.io>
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

On Thu, 2026-12-24 at 03:28 +0000, Erik Peterson via B4 Relay wrote:
> diff --git a/drivers/power/supply/max17042_battery.c b/drivers/power/supp=
ly/max17042_battery.c
> index 9217942eb59d..6c7f53dc31fc 100644
> --- a/drivers/power/supply/max17042_battery.c
> +++ b/drivers/power/supply/max17042_battery.c
> @@ -123,7 +123,8 @@ static enum power_supply_property max17042_battery_pr=
ops[] =3D {
> =C2=A0=09POWER_SUPPLY_PROP_SCOPE,
> =C2=A0=09POWER_SUPPLY_PROP_TIME_TO_EMPTY_NOW,
> =C2=A0=09POWER_SUPPLY_PROP_TIME_TO_FULL_NOW,
> -=09// these two have to be at the end on the list
> +=09// these three need current sensing and have to be at the end on the =
list
> +=09POWER_SUPPLY_PROP_STATE_OF_HEALTH,

The comment in max17042_probe() still only says "CURRENT_NOW and CURRENT_AV=
G
properties should be invisible".

> =C2=A0=09POWER_SUPPLY_PROP_CURRENT_NOW,
> =C2=A0=09POWER_SUPPLY_PROP_CURRENT_AVG,
> =C2=A0};
> @@ -392,6 +393,14 @@ static int max17042_get_property(struct power_supply=
 *psy,
> =C2=A0=09=09do_div(data64, chip->r_sns);
> =C2=A0=09=09val->intval =3D data64;
> =C2=A0=09=09break;
> +=09case POWER_SUPPLY_PROP_STATE_OF_HEALTH:
> +=09=09/* Age is a percentage, 1/256 % per LSB. */
> +=09=09ret =3D regmap_read(map, MAX17042_Age, &data);
> +=09=09if (ret < 0)
> +=09=09=09return ret;
> +
> +=09=09val->intval =3D min(data >> 8, 100U);
> +=09=09break;

Unlike CURRENT_NOW / CURRENT_AVG, this case handler does not check
if (!chip->enable_current_sense) return -EINVAL;, so an in-kernel
power_supply_get_property() caller on a no-current-sense gauge can
still read the static default Age.


Cheers,
A.
