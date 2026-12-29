Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798574775;
	b=WUpyFewCsi5ff3KYSpag/Gq7XuX/t3fkGCln72OGE/LS4Ee5m3LNUOMa98rspBcRkUXy
	 mId1CuVG542Q+zgENFdCuCfUZ4SY0tyOnonfErcomomap3UpMkjOK83gTEkrHv00iy+ZC
	 Vuc2lyhXWhSAHljIjcjNnplmx8xNBF2+k3opvcIP29vOnTkgK4wVOGpw7KOBQORudcj4s
	 LIrA8Dng7mEYw7aDId7g1QS1pPtOs34wycddWH7QhMmbauRKkxna8BeC7t6w7wx2VStxl
	 pVXoHmMcppBpyi5/a9t3KfD/Um3a7NulnznLXH3n7rDCoZcVDyHqg8GojFGKTI9GTfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798574775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=PZQtA2I0GVtpK0gjxKA0/ZYNhUcOQ1C/SgNQUIuMVQQ=;
	b=yQesuD8sx8/oIxqkkflMdNd2D5lPR+W1WMp+V+FzuFuBeswM4MnTzmm41cAbaO1Cdxan
	 8DGJzelwUubZqVF8T2dme+rRSLW11NzYXQchBzx9idiaa7GaCif8rV7RaxkxywxNRTlA8
	 iVri43ejpCsEmhTiFKEJ7VqiIvBj2Wm0bxYClxTxnB01WIFfwR6rHeLf5evgmH0a031kY
	 5JuYP77CG/uCydb7B2JuG4A+iYBg6AmjFNBCehf/9bbRs1bdTQQ//ggGqFKp1cnozUhUY
	 L3+7lYrnO5PAwFCcs3nAZ7P/jlw2slwy6rw+nAeQF6c44S7D2cTirtw6GvpVyjpunBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JG3tS4Zf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F63B606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 20:06:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F63B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JG3tS4Zf
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5a89895a31so23862666b.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:06:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798574773; cv=none;
        d=google.com; s=arc-20260327;
        b=Zyjrik6agA0784MN1PQD/+ySK6Vb57cPQc/lvzAWo1Z3eRdn1H7xGMIpPbsSkMktl/
         5BNgKlMeHanlVhq48KmGizHt0go9KTndRQhHs37ZVJIg8iR702ETFm2ewsjjF/8Q06rU
         scmZacASvzX1OTbL20VMPD8hK8ub7PVw0jRq649goW6ApXa9uiilfXszVf8O6Q/SjGBE
         HZeN+dvsecgj1kDAv3sbNLS72jnzh7/icn7OvHNk11ENzrXXVpCdO6dJqB5A5AUAC8Y6
         mE7YQMQ7WfZ3VpAOlrKNdYtJKQ3a0zkN/G+0oS3iEXvtQeaqZlrebx0iPdC3f0RgiD4h
         yQgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=PZQtA2I0GVtpK0gjxKA0/ZYNhUcOQ1C/SgNQUIuMVQQ=;
        fh=igDSNvbPIc1o1ZVLmiEbYpWiLMOpAcYh8tkJBaPRPSU=;
        b=hAHa8I2GGHk44Syw4MqU6dgkAGFt05IsMqYiNrnbuUXdWyziFeh0vJg8PEbyUrilXl
         WcO7ry3odlvbzUxbBbsKcu7meDnlCmhDDHw8uQCIwOsBcP6zHYievMSyxM7BZAyyrkK/
         0VPefer5XUJlcyEpsr+ipqf1zW6Ol2AGqstPP+NOF2hKuUs8JGPYOsJP2t2HWjVAZjne
         /qSnEFI946Onmj3mxfh5glKIiJGzLv9t6w4H4XKZQ/bgy/oXsqTdsDLvlScXJH6Kbp3a
         Izg/C/GYKZFNpM+XRclnbOeXYaK617lQkvyTZz1VK9zsbulUC3vY7+Fc3YMAR05wu+8j
         NWNw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798574773; x=1799179573; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PZQtA2I0GVtpK0gjxKA0/ZYNhUcOQ1C/SgNQUIuMVQQ=;
        b=JG3tS4ZfrIzjlEv2eGyiZwLdTxZfssW4oWYaOgCEdh+3m3880Qg9Iw6OmvgaCV9znL
         rB3tMltgaB8Xkf14OOg3dG7ZGpLRn0nsi6g/XyvfLDj8vHwOqjAPJc7WtkoFl8HcPbn7
         xRX1QECJub63hNOmk2vvyKTTqg65hd3qzLgQhlca3kcVV8nK1DAwRaI1dnk7mS47cA6f
         ehYFpkFb8P6S9YqzEP6G+wr+ujP+TbLC5e/3aDjYa/ItC8ZqZ37uXI3e7+wFgb5IwQzC
         CaZMA4VuyEGQ35EZN6eQwFFQIgLspCdv3JliNZtOe8dUbc7iD78dryZSwgXYCC/a+n3m
         c5+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798574773; x=1799179573;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PZQtA2I0GVtpK0gjxKA0/ZYNhUcOQ1C/SgNQUIuMVQQ=;
        b=azRQYogOqNk1WRQvp6ftNjgvP4zYDEE8qax7El2t/P/L6lOunvocfZZh3hda6yAB3P
         nMHICDKODMiFKfU0CQZtki7GsLBTb3x6eIS3l7BF9agKxdGcJs5fLubHBrVbJhVbDA5s
         HKwbAzIRUPTDxJvaRi2Nysf2u+lpJQFq5pb4Av/8PEMC6wNc6Q7lDztNLqeBbZl3Zi6R
         0/vQOtkpM/0DltBBA6ByNTI9GoFJET75hkmz7aZF8OrryDaYE/wtfkT4VywUd3VQ9F6N
         JOdrOC/dN4Z9cCxenfh/Qpa1vZsfK2qhs3LheloM6Me4pSKadsVKR6wDMKml/8pHIJDM
         3AHg==
X-Forwarded-Encrypted: i=1; AL+hErHJLgCWtpoP+XiLoOfK+QCabn5lprRMMr5ea6Z1D/jTcx17rPN+ZIZk34PmaU/yMV3crFf485zIMBc9ivw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYRnBpF5sJhDo7DsHxLQMGwLnePXVwofP+i8GWwSQZwbJg1jtd
	b4B7dDttskfR4vZxzT099tP4/4DjZChhLjd5BmZdDFn67u/OOrrcEV3TIYLP7BhowTZb4XOB2e4
	beDKRcYBf+e//ecSCNSvhlifCZ2CI4bk=
X-Gm-Gg: AZFdTZeES6ZlQ9/grRcom/hIAt4PpTAQwlawNwc8cDq2n37mjRBjVdIstYaTtW7HV3P
	QVlGboaldrhEXw37fFLhrMJaZFWXW2s874WPdIAfHQdK5rYwGLC8UIbaXU1qQzITMS6LaZL5UT9
	X5t9xGL1OsJHF+ZfArPeI6fx2d7jDd+0ABZvRDHmB/bl3Fy5A1z9g1yJnDAW8YuH1wmYJDb/KrP
	mPV9eToeYMuuRopCNV/GOKAL+Iu9aIEPFT8H3dkirP8xhdbUVqy1Gb+AQkmd3ZZm2hnLX6nnLQS
	uQcQZHNnj43Nbh3ABKAXJo5BjBX1OJl8AXSG4XFAtR+r6UqM2/9b4pLCDaBq2njBypMaaaGaZOr
	j+u/w0/VFFJybIBgxttMHUUa0Qa34rFT30DcJGYVy0WgF9PQ8Y2Y3zDo4DuIXOPuTDlf9B38dl9
	jUbNqc+d6xaWyWZ/k=
X-Received: by 2002:a17:906:c10d:b0:c50:475d:980e with SMTP id
 a640c23a62f3a-c59ea82e680mr1369311066b.38.1798574773185; Tue, 29 Dec 2026
 12:06:13 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <9d1c4cee-d768-44a5-8a5e-bdd666391f53@yahoo.com> <e84831c7-96a4-4410-956b-27012342bd7f@yahoo.com>
In-Reply-To: <e84831c7-96a4-4410-956b-27012342bd7f@yahoo.com>
From: Luiz Angelo Daros de Luca <luizluca@gmail.com>
Date: Tue, 29 Dec 2026 17:06:01 -0300
X-Gm-Features: Aa3M54pGnck1A8KE9RTvApKPCcd1NzGJwrLJjgWQAxb7dezoSMOa18Jw6kPu4yw
Message-ID: <CAJq09z6Bw23C7TckoUTo6LJ8BYzEu6Rr9YHMLnL=HPHY+MSr3Q@mail.gmail.com>
Subject: Re: [PATCH net-next v25 02/15] net: dsa: realtek: rtl8365mb: add chip
 family infrastructure
To: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Cc: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org, 
	davem@davemloft.net, edumazet@google.com, pabeni@redhat.com, 
	linux@armlinux.org.uk, maxime.chevallier@bootlin.com, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, alvin.sipraga@analog.com, gusfmora@gmail.com, 
	kuncy7@gmail.com, fabianotassotti@gmail.com, gabonpivovich@gmail.com, 
	contact@c127.dev, o.rempel@pengutronix.de
Content-Type: text/plain; charset="UTF-8"

> Add enum rtl8365mb_family and struct rtl8365mb_family_info, which holds
> the data shared by all chips of one family: the family id and the init
> jam table. Fold rtl8365mb_init_jam_common into the family C init jam
> table (renamed to rtl8365mb_c_init_jam) and drop the separate common
> jam loop from rtl8365mb_switch_init(), as family D does not use these
> writes. struct rtl8365mb_chip_info now points to the family info through
> a family_info member, and all existing chips use the RTL8365MB_FAMILY_C
> instance. rtl8365mb_get_family_info() and rtl8365mb_is_d() are declared
> in a new rtl8365mb.h so that the VLAN code can use them too.

Merging both jam tables makes sense, as we've never had chips in the same
family needing different device jam tables (and I also never understood why
the device-specific table came before the common one). Please just keep a
comment at the boundary indicating where the old device-specific values
start.

I still don't think rtl8365mb_is_d() is the right abstraction.
rtl8365mb_get_family_info() and rtl8365mb_get_family() are fine,
whereas every rtl8365mb_is_d() call risks becoming churn/deprecation bait
as soon as a family E device shows up.

I'd also double-check every family conditional to make sure we aren't
forcing a shared helper where a per-family function (or op) would be
cleaner. Some of the places mentioned in the commit message changelog
already point
in that direction.

Where a small per-family difference is needed, I prefer switch over
boolean helpers so grouping families stays obvious:

switch (rtl8365mb_get_family(priv)) {
case RTL8365MB_FAMILY_A:
case RTL8365MB_FAMILY_B:
  /* A/B handling */
  break;
case RTL8365MB_FAMILY_C:
  /* C handling */
  break;
case RTL8365MB_FAMILY_D:
case RTL8365MB_FAMILY_E:
  /* D/E/F handling */
  break;
}

In practice, once a quirk is introduced for family D, family E often
either shares it or needs its own variant. Even though we only have two
families in play right now, this driver is a good fit for RTL8367R and
RTL8367B-family parts as well.

Also, I've lost count of how many times I started reviewing this series and
had to stop because a new version arrived. Large, fast-moving revisions
make it hard to keep track of open feedback and force restarting from
scratch. Splitting this into smaller series (or standalone patches where
possible) would go a long way toward landing things with less churn.

Best regards,

Luiz
