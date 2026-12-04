Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796364122;
	b=3SUES7yFr92+lSHfstF0bpT9x/mj+C4IiuAyZ6QYUiWp+HPeb6gvSCjOm5YYz0n6R4Hj
	 jVIgcxlpZnXUh1VWYloAbIoJJj9KCGNI5b61na5CuCMwec9fOITDWWqrY8eKQnRoFKFVX
	 x5mikBmhzuHUOwbCnI/G/oJqwvBwvgG8ibKMJn6kQG0p8wuLSzdWm5nnBBd57WCtXrmeZ
	 dzYxFJIhmFw8CgvEzvJzgkqU4c+lXicJlK489zC8Utf4y2YM8Wna4OpUTxMNHgzrs/Hkf
	 RVxo0m+4p5nph/PPnu9Bz0ZtIfKbT9J3qwuyc1L1cPfuHLI36z4c2VlY+uuBD1fTqxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=V+kJuTVMBcuB8okqNCz7c/43kVDcpJog12bPkbUfTJM=;
	b=ZuDUPIdXxbi3+RakB0Ra036a6lVigq3DG9z2TOk9tgmar9fh5Q6h9dCl+r4yJOI8uiv2
	 jzK8Xycw4Dl2lCPyJiQn/qixtBeKiB7QFowQF+b7H0WPLIyUzibyaVi+bRNOo1uccpBLt
	 zIobDwjBPHhQkC7ZEw+S/JiZ5kNxttEFn0nqLn8nU1JxeSxdE7KXs/5tk3NePyzr3xi7N
	 WhJ2sngIr0rhXrQ+8QMlEDWdInDTLCMEDsvXtOL64h7wEKsIlO7u85DOAYjW4m5x6lPoe
	 jqc25nuw4t/abiCDOQgf4PpxCASQXzFJdOm4yM++HAyP0bejmY/PRy3wVEn6V54VxjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jjlmrlW7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDBEF606A332
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 06:02:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDBEF606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jjlmrlW7
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33fb4680717so1169625eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 22:02:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796364121; cv=none;
        d=google.com; s=arc-20260327;
        b=NKC8zV2UoUbo79NYa4L0b43NzYHZBCuUQgLash6jgb0t8LzoFTF7LViUgAUXylYs76
         FNLG042aOqZhuzRWg3LGl2j7XGjwyQ7Tl9QTGjxahqCHe8hYfo6EBX+CjAjFgy5EFVX4
         V37S6kYi5WDDF0N9kx85h4EBp3C+rQz7DAnI9QOmOsWz+GUEvHadPljCR5vX+uFYvlbD
         pz2LKvJCCVnIK4T1yPaCxelGQ5OQauEv9HcUYATxPiPOQaC+Lu2uRVEEmgN31sLDnWdW
         2oS45SOISugJIb7zEMUGq/jqDUqH+lmy+cxASuFgBoBt2wOCRcmAaphyf4df9ohdmGMh
         RtWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=V+kJuTVMBcuB8okqNCz7c/43kVDcpJog12bPkbUfTJM=;
        fh=tYkyj+jgxJEjsIsYl5HoQ0tO9LkJC65uE5yEntkFEho=;
        b=IHHl+LSiMc8s46bWYzrAWzG4nyjsOJfYDKC4Xb916fl/0SrrE5ChrieYHR3Cfkt54K
         +LPv98z7ZJYyOXpeFI1sa4o33hw6hLa87scXjjv7d6A3kuU8hbeyixzdMIWRlpHk4/Zf
         1GLUHeH4wAdj2I00otrlPCG0dc+dpsZi3rDo0iViM3pGAekeZ+jgOznK5mu4EQIkvSxm
         rTWCsDLTdifR/rPBQ8PNOcc9tKv4+Z0itvCdZBrmgJij+31JTqKdCHgKS9rJaZHkbclc
         BKQ1fTy5KtxoQLtOA2cKEJCXZpMc/iUVhVxn6POS1GEtPOfxUwtzUH0zguvfnm9ORO/U
         vsuA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796364121; x=1796968921; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V+kJuTVMBcuB8okqNCz7c/43kVDcpJog12bPkbUfTJM=;
        b=jjlmrlW7PLuysq71GBRjCJobU/4hG/djJZhCBLqagiD5m04NVuXAr1WzkKgt7h3oDo
         kIcvnEPgFX6HLIG3bEp1oVn9gR+EUio8chM1tCs28d4g9oO9ZtQ2R3tUUlvHf06A/MP7
         xS8fhBdwmT99vzBNKs580F4sEwmI3kHyC/0+RJa8t3S7jXbGK+9YXhvOa3V2eckTKdcN
         6+/eCr4zfuvOUtPJiDoVzOHv7dw6AzEkdHlfdTxx75wbp6XK1LsHQ2l2xhB69zQtRdgC
         pHkPrRq2PkH/JBAT2kQGMKrAtc5I5nBPcFFbliBh8YLgrhLS+ycZZHkvGkeBBL1PZ3Wc
         8u7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364121; x=1796968921;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V+kJuTVMBcuB8okqNCz7c/43kVDcpJog12bPkbUfTJM=;
        b=lRWcS+KxIOU+QR5q/+mUtW6BW7bAkJWS57YYrY+I4QA94gm/lAN2TuroWJgdw4mMHm
         upzIcPZCxH4JD6WIbUvl8W3QGYcixkvEqJmfvQU98QlzKRNVBY1J3TJlfylcI9ABILK5
         RP4lzsrQnHXFChFtn7aNp0b/5cTN9+xsLQC+xnKRqrMCeQhTEo62V+duzYYK12gfmtbS
         gi9nWGs5pq6aj1HdNWRcxluNd0o5UNRZpdIdF5r+8qoVAU1GicGXmsVnj9lmde/Z8d7A
         dGTK/D7PE7fbffEuiwQY+SGv1PrwXP81Lo3E0mKoIIWrisVs0DArTfV91xCg0GfpVuuD
         2eww==
X-Forwarded-Encrypted: i=1; AL+hErFE57f0KM5osj6edP/LYTJryZuP1N//ba2+MC5pYqh4spkHjzOiP1TpfI8ZnkeF/dUyMjPlJoqBU8PRyA8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8cBeeA8UZtivArCwL2TEZkmFefatknxJ3Xw0/k55s3YZOyHylE
	xP02h/vmbaaY4Cghq2NFMO5jwZwi+3QLmQDM6ZEvSKGqXEY+FCt8uzvnF7G0ylNOSLW3lMA4tqx
	WmatY/rQIo4AQDuOq6/ejLc1+73yf42NqUkV+
X-Gm-Gg: AZFdTZeMK6pxM57BemWhzTnzS2FRwg3dsZZFpVI6fIpHUHSC8e5UXjU8/KjTs232zdK
	PoqPRAuSKXs0LnZPeSprKlOh74tOdecxkca1kGrDdXu1CdjwzEQx3Vr1oXBHduCQYx5eeuBiHtP
	wkvmdtg+DuulViHMs0k+OMvAxNLbHb4l9Q43zs6Vc5WnRVKzF4sO3/fHN7k3QvejypaWCT+C5wh
	BSimGWMw2bLEM3MA2emSe3Zg2tUAUhkIfB/1JCbQN+XMFaipUarxErR2wZ90W4DaYB5MhZF7Zk0
	UygIaslz5u5LfKEf+bWSK/51v5iasZAsY++qTEwfKqi2tFNAqNQOOftt7EUZJVVHcqOzvaG1fua
	GpewQJwKFaQ/ftQqIciw7Uz/opTlX4BuJy5sNnbPwRKRGOHpd5OiZd6PlnjvMBMq+3Nbvv7ySQ/
	/80822z2gD2gDlt8Q3zv327a0bbRB7Yg==
X-Received: by 2002:a05:7300:188b:b0:387:2030:3894 with SMTP id
 5a478bee46e88-38752198ff5mr1594591eec.35.1796364120907; Thu, 03 Dec 2026
 22:02:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203161316.319090-1-lee@kernel.org> <20261203161316.319090-9-lee@kernel.org>
In-Reply-To: <20261203161316.319090-9-lee@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Fri, 4 Dec 2026 08:01:49 +0200
X-Gm-Features: Aa3M54obKY3rb5UOgMydiUTRltTeyp04fHQwZk0pDlX1CreMm6wR7tSoBy8_a64
Message-ID: <CAPVz0n3X-X1GE6g0kUCtQVupQus5xuJjtGhbCWPL-JCz11aPcw@mail.gmail.com>
Subject: Re: [PATCH 08/10] power: supply: cpcap-battery: Release battery info
 in cpcap_battery_update_battery_data()
To: Lee Jones <lee@kernel.org>
Cc: Sebastian Reichel <sre@kernel.org>, Tony Lindgren <tony@atomide.com>, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=87=D1=82, 3 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 18:14=
 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> cpcap_battery_update_battery_data() allocates battery info via
> power_supply_get_battery_info(), copies five integer fields, and
> returns without calling power_supply_put_battery_info().  When the
> nvmem device is absent, repeated sysfs reads invoke this helper and
> continuously leak devres allocations.
>
> Release the temporary battery info via power_supply_put_battery_info()
> before returning.
>
> Fixes: f0c8407c83a5 ("power: supply: cpcap-battery: pass static battery c=
ell data from device tree")
> Closes: https://sashiko.dev/#/bug/linux-02b35419-d9a3-425a-9d0f-1b01b1ec2=
adc
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/power/supply/cpcap-battery.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/drivers/power/supply/cpcap-battery.c b/drivers/power/supply/=
cpcap-battery.c
> index 808714c6ce95..1981d52a3ed8 100644
> --- a/drivers/power/supply/cpcap-battery.c
> +++ b/drivers/power/supply/cpcap-battery.c
> @@ -426,6 +426,8 @@ static void cpcap_battery_update_battery_data(struct =
cpcap_battery_ddata *ddata)
>         if (info->constant_charge_voltage_max_uv > 0)
>                 ddata->config.bat.constant_charge_voltage_max_uv =3D
>                         info->constant_charge_voltage_max_uv;
> +
> +       power_supply_put_battery_info(ddata->psy, info);
>  }
>
>  static void cpcap_battery_detect_battery_type(struct cpcap_battery_ddata=
 *ddata)
> --
> 2.56.1.911.g883d8bcb20-goog
>

Thank you!

Acked-by: Svyatoslav Ryhel <clamor95@gmail.com>
