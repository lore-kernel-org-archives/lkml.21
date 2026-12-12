Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797081829;
	b=AA4LPuoeAN7d+ecp3YZKt4+zfPp+tUPCYWEPN5S6OzUJKSvIleM6JiutDZsdJZbUfBj2
	 RouAn22LMZURxKF+BBeQEaXSlRs3oaSVjV+U7ivSKKkq/Y3/p2FeIEyqZomDzLlB/vlGH
	 YJoFXbTQ5qDPic6+OzcBYImUl8AJlTau9MAglUzuA29RyyuqSWQYGBXLFnavpAD/5aCg5
	 FAFLRoyLX2pxNjvPafn1T/9Yi2AmXqF9uHb7CF2N5wgQeWEH/Acso01fMd5rJDLsL2xUP
	 /RanLFmdUbgJu2Xms3rBQvMJJgGVRb6HECAlmTRoGi8KNQZ0+LrH4820c/z6gzPcw1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797081829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=cDNxvl0K2GyhM89vjgqAqlx7KurvZGD5iE8MWYsZu2o=;
	b=Rzvyc+rcn/6diJebRnTt5L0K1SBG75G/CFAMaY+EQGZhQsvncXLlAS1NGlLqLABArBuK
	 vciF4jA5Hfetc/ZwzoZ0S2OHC+3V2WITlbVHcRp2IFfIcAP6dwSOG0PQgprLCaodhdd87
	 WMka80Ymay/ZJSHkdwYAh+1sAR0wxxkzw7Ko/JFbfU093w1bd3bIiuvue8uskWQLXduox
	 Rco7JWatrXZoQO/xf4leliPkJHeSMD/Cd9HqVKFNvOhKOEY2Zqn0AB6orsL/CQB88KFuo
	 IY8lgyfL1PbWuxV9hJm6zcuTFjQWas+pvGRs5y3RoKHninFk30TGhZ0bNimmb0MESig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aqp5HTxk;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B329F606A329
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 13:23:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B329F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aqp5HTxk
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so800401a12.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 05:23:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797081828; x=1797686628; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cDNxvl0K2GyhM89vjgqAqlx7KurvZGD5iE8MWYsZu2o=;
        b=Aqp5HTxk8SWacp2GFpbuIq+rz53N+aS9I333Bmp1nQ7SHqxhMhwvjcqrE4LtJV+Da7
         pEt8y9hySv7QcxVYINRYSzCqU3GT6vNg3/h3ODj4p6UcMf76gS4p4tjx7Cng4DOnw/8R
         R1cUxKO61KCjfWtgsSsa8xEdqLhmbAMGdZ+TPV2Pf+UHgMmvFnE6a72Ryn9D0QnyFK0e
         2Ozy9WnZ37GFL6JwPoY1uB8JSBvyS4zbal0/GsKDVr+upNie5iFX7hatlbNZf+wTWUot
         KttdtJ0Bd252aEbR7jngatuKLVK+/kbjTJ0n4fexg6Hz4WfYKXARY06e1MDKzBO4HpXe
         IOiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797081828; x=1797686628;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cDNxvl0K2GyhM89vjgqAqlx7KurvZGD5iE8MWYsZu2o=;
        b=S09kKTxRaiFnIR2wjh0uB2Ig0Tebg6bklbjox/xzUCIsaG8JdrP7ddV8xhqyjrS8h0
         7YoLoCGU3pVEy7H3fjAZ+ypmQhDKn1rIjQvtCAdnsixkfENf0vhLm0T6JuJDsZdh2D3j
         WFl/m153ouDZdSUG3arFoLNz2FW9EjQrPKOd6l4z9koG48bGVeHP6aYixfFUyAICJm0f
         E1bqiJ37xq++R2AIiWqCEf4lOdv9HKuaYhnJUMT6a8YKaRzwdH7G5GGsGNy5mk02Nrpj
         +7zGj+Y47XOZRvzp5oDn7N5R18os0R4JQLtTvEwpwB2RCgStehdxKd4t2a8r6m7qbexL
         nWkw==
X-Forwarded-Encrypted: i=1; AL+hErHITFXPzV6snElz7YS65XZ+sTwy7qT91XPK4L71B0WritjvYAt98dZwrQ9/gYw7mBYJ776M/LXZdKobrVs=@vger.kernel.org
X-Gm-Message-State: AB4q+uG83sl4QdxR2EtyM/uOJTgMWnD+L/ERuC64qwHSiZ6ytEwMhceE
	Rc3H602Ye2iZtAyCpXIvhRgL359Gpd/v4tCIvXpno52rn76j1J/jU/64
X-Gm-Gg: AZFdTZfC6epNj5S+meZDsozmMJVmnYEXY4evFk/VZpKi/BWq1OE7T6epD0WgdX7M7TW
	enIhaIUPAPaEDVPgAGv5j6vp9286dj8hPvBhJCQKPG+ux0MW8o+OzP64uSOiMdcqJNaap83R2A3
	j4XOmX1C/Jla3rzhQym1bm9gvM89z4HDouXQ4Xo7h2U1L2mR4qjOE0REqOhd0tahwYSM8lxwriO
	CFm9CHsRUqYbMq+dtcunXUu9nLTm2/clbklbiZErGOQ8GNKizvLZ6of5ZHzUybmEfTbdr9X9X0f
	hy/Nwk7xoqp7b7jNggEfK79tFWi8We9fvaKamGD9TTKC1PB6bDTb7f329adpeKdiwbp/HlBHDw8
	Uzq4MZxS3EImh4/ESL00o1qTIl4pqx4u8kwruHyrvFuP580MGo/R4XK9Qy1Gm+C4340FILnHvoI
	ix3sO/cqx4Fd8oU2jYUUH7XIBYCi6mWo4IrUzYzuYUP3BH37lsaVG6oLbH3Xj5iPtVZSbQqKw8Y
	f0+padBjNN3iVgx711feVwisvGsJtg//VVXHaZf30ocj6Esq3zsTK5HJ6JAGCeOQvttMC6uS99w
	BrAoDpanItEagPvYAZEFJd6fsiGTvJUhsLGklX7kgtDU6RSNdAmxcl63R916ceAFwYtxFmHNLhG
	s4GJ0IAavzfox6y9e6NJSaqjQxtYtReOwWYw=
X-Received: by 2002:a17:90b:4ecc:b0:3b5:3606:510d with SMTP id 98e67ed59e1d1-3b8e9d2be53mr645260a91.4.1797081828060;
        Sat, 12 Dec 2026 05:23:48 -0800 (PST)
Received: from [192.168.0.102] (128.225.212.35.bc.googleusercontent.com. [35.212.225.128])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea448b2978sm236568b3a.15.2026.12.12.05.23.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 05:23:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 2/3] usb: typec: ucsi: gaokun: Validate port updates
 before acknowledging them
From: Pengyu Luo <mitltlatltl@gmail.com>
To: Lee Youngjoon <getfeus@gmail.com>
Cc: Pengyu Luo <mitltlatltl@gmail.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 platform-driver-x86@vger.kernel.org, linux-usb@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261205002923.1370-3-getfeus@gmail.com>
References: <20261205002923.1370-1-getfeus@gmail.com>
 <20261205002923.1370-3-getfeus@gmail.com>
Date: Sat, 12 Dec 2026 21:22:21 +0800
Message-Id: <179708174100.96393.11764144456235713079.b4-review@b4>
X-Mailer: b4 0.15.2

On Sat, 05 Dec 2026 09:29:22 +0900, Lee Youngjoon <getfeus@gmail.com> wrote:
> diff --git a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> index 8b322ec4a6b4..22ffc13c49df 100644
> --- a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> +++ b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> @@ -274,7 +277,7 @@ static void gaokun_ucsi_port_update(struct gaokun_ucsi_port *port,
>  }
>  
>  /* Return a one-based connector number, zero for an empty mask, or an errno. */
> -static int gaokun_ucsi_refresh(struct gaokun_ucsi *uec)
> +static int gaokun_ucsi_refresh(struct gaokun_ucsi *uec, int expected)
>  {

expected what? If I understand correctly, refresh specific port(idx)
or selected port(idx) makes more sense. We can talk, if I
misunderstood.

BTW, in the past, we used idx as possible, but we mixed num and idx
cross the file now, can we unify it?

> @@ -336,9 +338,9 @@ static void gaokun_ucsi_usb_notify_ind(struct gaokun_ucsi *uec)
>  		return;
>  	}
>  
> -	num = gaokun_ucsi_refresh(uec);
> -	if (!num)
> -		gaokun_ec_ucsi_pan_ack(uec->ec, GAOKUN_UCSI_NO_PORT_UPDATE);
> +	num = gaokun_ucsi_refresh(uec, expected);
> +	if (!num && expected == GAOKUN_UCSI_ANY_PORT)

As I said before, I hardly remember the hardware behavior. Is there
a way we can observe the usb event with null updt bit?

-- 
Best wishes,
Pengyu

