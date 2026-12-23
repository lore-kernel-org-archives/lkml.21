Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798067891;
	b=kmyDDg6vZOpzwNSNbdPJrLMMqyniduoqhWA4XQJLYcvn+CNP9MMHQtaaNJnmV26jSnCZ
	 1NQLjcr6wGXVCPj4yBsi0gVuJe+mpduppfRnGoxwOWq9MqxQXwQir9dtC1tT3o+9Rcl+L
	 Sa4gANdqZJbgzdvl8lyLLdtzUz3VM9c3mvomSWb1b2HPNQUBgAYY5QEcxg73hJV1Izs5c
	 0gtW7OMpwdPvyL59Nkg8mZ5GpyoIV0Kzg5NSfv1l26fzQQcBIFpIayahMv/E3bjaKLmCE
	 0lz0RtZco7omKb5CKgAzWczGDVoTEwn4OUF/axn044BpNLSdsoKJSIhzrkXEeYRNnsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798067891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pb35BvSkDWNpiW2WZyYcx5gmyDsDZZYQ92YdxFggO40=;
	b=MGJWZLPHzU5SCd8jMEyJesQJ6BdISGB6CiwPpBGXzJMgM3odtQ06DEPI1bEVAqkXcVwf
	 iQN83MSCSM7hlc41OeFT8UpqW1KYVQ9qhcM9MQ6+gGmdXDe1ZWDYeVJWXpBh8uC81vs7x
	 ybuukGBxBJu8aKIe54gYfPBV5A/1tEMryJ2vwTMnTi/oRwLaMrXAOoeCWRt2KcZdp5lwm
	 dl/LsoQfYfgRo0xFqYgI/skEn4mF+pkE1RD0yXx7y8ySeOogiJ0MMs8k7cFnXKBFUvSzu
	 gh+e/TadB4brLRyUxn14HaKrahWdXBFC+XpOkCeeXTtNtmT0kitLvhzR+EtFwb/4yEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c6gDXyu9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A55D1606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:18:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A55D1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c6gDXyu9
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-924840cd8acso17954766d6.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 15:18:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798067889; cv=none;
        d=google.com; s=arc-20260327;
        b=phpIr/SRffrAw3FGZ/ZLixPkXBEhE2dHP3YGrHMFYNlEHcj2l568qhkjKe86rM06q4
         tBEh8L8RsDR1EJJTWVGaExf3DMog5wuwlQlKyB7jkcNb+K1st4jgsr9k9BgN1qpyl8M3
         Gte3bPkeLF43JiGbHmyyxWV7MQsp5JM9TkooL7BXKUOKojPxIlCGYRPTnXpAD5pehp9M
         XPENy+24nFKi+NiiyDbcJWq0mskNH1IGJCwceRwqSb0QAAEUsVM/isIavrrBRFgi5tac
         xuIY2OUosNNKy7o3jT4RV8pgQJBaIo3UAH5l0uAeMBXmRJ/QwYoz0OTo2t7NS4sY9H8g
         4VuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pb35BvSkDWNpiW2WZyYcx5gmyDsDZZYQ92YdxFggO40=;
        fh=aKfSYVGbQqRupT2G0F0Hqp8MYkhdtZiWf54q9g8uAhs=;
        b=NTGNsK7W0iWK/mSQWASkm3+9yHRs28haF4MFD4AAnPM33CfEkMXWuYVSv1o9jPcV88
         BjJYfFk5EMebPWVP8XOmLFTJUTPYDgWH4OWBSFUmeXNNfN/InZ3d/eAwb4l1Qtg22Xzj
         Cn7iokiwl5lu8z/Q31+hMDr4xYcBd0ljIoYcb9YWoOw8CrFA/ERC/RAZB1wLy+F1h+fo
         MV0/HYYdhRye15f6cfQgPyyqMfoaKVvkrOXhJ+W7Q27gTfRnSSpvPU5ECBQILd7iGCmT
         Tel7jE5x6PkRmC8/UIg6m1hs/ENXrtmXaFiipgXwpMioXl2eYaPy0kXgNpjY9Z99v6oQ
         HTUA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798067889; x=1798672689; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pb35BvSkDWNpiW2WZyYcx5gmyDsDZZYQ92YdxFggO40=;
        b=c6gDXyu93KThzlGv+ZnPCZkAYhttFxP+4z6lidSlcSOQn3RM5MPWfeEWOvpsDHLkrz
         xH5Rs4jwOVTQgw+/bmot0vnMMksS9ZlXo3YochI1xoUY8lL6mkH5XQsUkPsHftgiKJBD
         rubBX0NlUJGUlYiHrgZOJyPWtSFYwQ/G5ehU61ogHj0FjM5ZSL/R6najFoXOkFKcPwPM
         ktSApadb9R2+OB0FjXnQHS0yzAo1NT9yJ3nertPk4SwNoIww7IL6lbflPnT30OsXMVKj
         4UbFTAxAdtWR4QY++tu1sJyE3d9RcfWiWN4DutucnrFakF4Wgd29nMF9jrryfjUgfLhb
         5dbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798067889; x=1798672689;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pb35BvSkDWNpiW2WZyYcx5gmyDsDZZYQ92YdxFggO40=;
        b=O1QcvtFt0y69ugs/R/z8VFHMT2fOVIuu4ueG1AWS4iOXa5CqQRTR8a7D+tE1038x/k
         1wks5ZIz4skQabDdkWdevAv2yb6+FNkfnSePITlvJTUC4PyFm9UO0KA6PrcZ2XmdZX+9
         AOzk+opOigZw9eJuH3lalitfp51knEpVhDWZxVtcPC+DBjuUcTKXiFWFgzOD3cPTgjr1
         0lFWsfsrpmSMmi6y5wg+ebapgsnw+xF095Y+CfrZ+LoluyT+lrvZ3wItU3JtleDb1Yd1
         HHEvng7jOCCvroAdsStmXpim9VGyd8j31n2MBX2g2IjCivRst9v680m8wHbuR7NdpwBZ
         QCYg==
X-Forwarded-Encrypted: i=1; AL+hErGnXM8VOsWyzZUdS5ulYtlK7bLsGCPAWWTnyoAdGRAnNLwCdZDc5Efhyw/0PlrPerDalO6qsRhOojR+1LE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/hf/lsXJY5V8toqvMvq0uKlsgF0xhpwFCOL64svCCBw0YcWA5
	maNUreoQ3QaZTQssPWk5NeFLmjwV5JzIOmaCYGajIzMMA2s1Ra4wc8xH4TNYiUj+lU1MmqXtmXw
	e35NkZX6/u9cRLlVfrp1K6X+PjmD7hQg=
X-Gm-Gg: AZFdTZceZiu/Zv2x71unbjC9ICaHQmnt8FpEFvzxa/k7hW2zUF4IodT5lu/vcTKPlwz
	T+DD/Se9iDQaa11jLGXkT2iYsi74hV+SNFl1BKubMREx/Hd/YwhpLIAtqOK6qm97nrV6T7uGPfi
	PtzhhvoUZQsxEtl+uqc6tuBHEZA4S/r0HjyEAzacElpWPJxULyTGkyiDShASIpPOlI6NSMZL+Bt
	89ceT092qVVj7XzFPD1TqEe+3TAvR/USZwBmpZvypyCt+n5Yo1SVMhWN4drDMhBwjeCFU8whJfo
	QrRiTJpJvwpg1Jy6iDMzLi6eOaH1Yp11ioXTHlRPfKyb1B6iEjezYB9KJL8iyprWgEEX8KD12R5
	SB8SHT/QpvaZ+F+ZoG+JmDfhYyxkT5d83yL/UKk6ERKRdqm4EgNfeJQFwwkyRdllTaj1Ivv+IEU
	LxOWYJd8RQfXelRtU1EhTJeNgBgiFrFYb33KFUt9Uknc/kiqaNFnxnr9ILiPJrz8DeoDvVabKmK
	J2Bhc99ytcbDS6lL9anglNoBTa+VEr6P6Gr5C5GB6WokeBQhQttcHXLhWQ86lGDkfOonQSZA0h1
	9RVj6rAZHle/KzaOWZjP/fLkQ/hd4c4arSaZC36ismRSHxY40YHypovWjOM7
X-Received: by 2002:a05:6214:19cb:b0:924:99d4:7527 with SMTP id
 6a1803df08f44-9249fc80f5cmr137407846d6.23.1798067889399; Wed, 23 Dec 2026
 15:18:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-rpi5-wifi-bt-address-v1-0-63c92e781bb8@gmail.com> <1a2a50eafa8.125d72c0832434.2963462842972043228@lucianonery.dev>
In-Reply-To: <1a2a50eafa8.125d72c0832434.2963462842972043228@lucianonery.dev>
From: Will Martindale <wmartindale@gmail.com>
Date: Wed, 23 Dec 2026 15:17:58 -0800
X-Gm-Features: Aa3M54okuWiczJzxZXbs-nwDe6HMRgNDTEjnoTfEgJkDN0TV1HgH6pX8j683ock
Message-ID: <CAEgUAZz6pkp6LKkNVZui5guvjCZ7hY_fynVAKhLmRq4EvBkvyw@mail.gmail.com>
Subject: Re: [PATCH 0/2] arm64: dts: broadcom: bcm2712: rpi-5: Pass the Wi-Fi
 and Bluetooth addresses
To: Luciano Nery <luciano@lucianonery.dev>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>, Stefan Wahren <wahrenst@gmx.net>, 
	bcm-kernel-feedback-list@broadcom.com, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
	linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Luciano,

Thank you for testing this, and for the exact board and kernel details.
I had no D0 board to boot and had not booted linux-next, so your test
covers both gaps.

Your unpatched boot also shows what I could only guess from the code in
the cover letter: with e0658261d1d2 ("Bluetooth: btbcm: Add default
address for BCM4345C0") and no local-bd-address, BlueZ lists no
controller on the Raspberry Pi 5. That commit is now in mainline, after
v7.4, so patch 2 would be good to have in v7.5 as well.

I will send a v2 with the changes Stefan asked for and add your
Tested-by to both patches.

Thanks,


On Wed, Dec 23, 2026 at 2:39=E2=80=AFPM Luciano Nery <luciano@lucianonery.d=
ev> wrote:
>
> Hi Will,
>
> I tested both patches together on a D0 board, which your cover letter
> says you could not boot.
>
> Board:  Raspberry Pi 5 Model B Rev 1.1 (2 GB, BCM2712 D0),
>         bootloader 2026-01-21
> Kernel: linux-next next-20261221, bcm2712-d-rpi-5-b.dtb, loaded by the
>         Raspberry Pi bootloader without EDK2
>
> Same kernel image for both boots:
>
>   unpatched: Wi-Fi is b8:27:eb:74:f2:6c. The Bluetooth driver reports
>              the default address 43:45:c0:00:1f:ac and BlueZ lists no
>              controller.
>
>   patched:   the bootloader fills in both properties. Wi-Fi has the
>              board's own address (Ethernet + 1). Bluetooth powers on
>              with the board's own address (Ethernet + 2).
>
> I checked the addresses and that the Bluetooth controller powers on. I
> did not connect to a Wi-Fi network or pair a device.
>
> Tested-by: Luciano Nery <luciano@lucianonery.dev>
>
> Thanks,
> Luciano
>
>


--=20
-Will
