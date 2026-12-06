Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796591246;
	b=Np2HipYWH+RiaBk7uXahPHqMQz/jY6hy700ybuJzUzGa+9ZXjusC0SQxp+ARrFkMGosr
	 D5kv1NKveBOKQ/4NfqXLYgUSVkSXhb24HtQ3utvvCCWjqx3ffXlh07uEvsuQkDx/pkX5N
	 W3+TQ6pTA/b8JGQr2Hjgq9o4xb8qRH2M48CTq+e0MhdvjaCikQd2aNrTGjIAkz6X/ERTB
	 LnVG2YGF6LOWxnfKrgNri6W3aGHQ6IEm6o7eUzLJChwDe9Ez6PhSEYtdGSm9k7XEDO89N
	 bZlZfKPS/y9sCFfoGTCbUggn8e6Vg13FMFpaFlKGhLBAB7r4dlIOTvfss27IJarYReQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796591246;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8sV39vqHW4ACk9PpiNtp1qz0ya60ZYRXhSDlIfWz1Vg=;
	b=rHaOwlzqodkegeaEl59KDlmchej1TVQ8ts38IrGxVPG/96WU6x5TKalsPLkfSC2fQXC2
	 PIi6ZPDrw54fUDGu4ExncrtWhFMjAJGvfCkaZ9ENF21Rdww0GRwdTXGtxT8oJXg01mEy/
	 pAIT6Egrx7b0S8EVWoWC0l8WJxrosGX53DMEgn6lY1Ah4xNs7h3zF8M7B37t7aS+FEcDe
	 kfjSGak/KqonDxc58l3JywT4WUEsnTbfKa9PMqwtqheOdWPtQxsT32YHhmf1/7JFPU2yo
	 zxLg1AcPPH8HZxSeLvxABu0qT2POf+J7H9pTc4H7qmAdhsdztg2GWuW/6WDDvEBUSng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZzkyPkRT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D5A606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 21:07:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZzkyPkRT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82C7D1F00A20
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 21:07:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796591246;
	bh=8sV39vqHW4ACk9PpiNtp1qz0ya60ZYRXhSDlIfWz1Vg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ZzkyPkRTA3ifA6hZsL79yULTGEY8Zwz3hxYbAJHhqB7LDCdDre7RlXQ5UQx6cxALc
	 0Q9EpK7AgS3X28Ui/cJ9GvFGdNkCRH/yXjjNJvhwR9WOzBmvILr37ABOE1pKMPUGXu
	 fVNe9if+YE5aBdVdJ/rh7Wj1X8SP0Ai4A0zIEIvOQRvRLFxmD2mfSeSskPkThIPesh
	 jtXBQ1P6qqC4eO7Jrnh7EdJMgd1A4oXORWS+iVvLz4Zpg4fhxOQbAD7+VQRbSWAClX
	 2VEJV7emh5H5MW91UdECwMyx9P5GDgpL7Y8MiMEhh/Q3QC7Ca8S2fGYEmHEyswawJS
	 f17MQ4TgJev3Q==
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b00804c30aso19109581fa.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 13:07:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHlaBPU9oupzP9RHzk+izJRDG60ysinyeP27KfoK1wVWIO4CU17CrDIS4TISsuuEDJ+V152P4fw6ems5ww=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8kwNmuKApWG2UNvf41mzHR7Z4iKxWnkfYu4btZEprtpCXRo9u
	nG+pWcpP7kCVfI/XCsYFzAsutgy3UvOA8/yK8f/RKY7bB7M+LiiPAbipY5309ogFHJ+SEUH6Fvd
	NjvXXUzZTGiRAErcWtXB+zmmlXtxqoug=
X-Received: by 2002:a05:6512:124e:b0:5c1:ac33:5a45 with SMTP id
 2adb3069b0e04-5c37988e483mr2637090e87.4.1796591245272; Sun, 06 Dec 2026
 13:07:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206193528.136838-1-wafgo01@gmail.com> <20261206193528.136838-2-wafgo01@gmail.com>
In-Reply-To: <20261206193528.136838-2-wafgo01@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sun, 6 Dec 2026 22:07:11 +0100
X-Gmail-Original-Message-ID: <CAD++jLnaF7uAppoachDVd4Zzy8xm0Q0bHAz6fDLG7Fn3ADLLLg@mail.gmail.com>
X-Gm-Features: Aa3M54pAy9RLjVZzMg_7leC9Rbn28d7kRB2qX4pmEgp3mmjbEcCbHZ23xpAuf6A
Message-ID: <CAD++jLnaF7uAppoachDVd4Zzy8xm0Q0bHAz6fDLG7Fn3ADLLLg@mail.gmail.com>
Subject: Re: [PATCH v2 1/4] dt-bindings: mfd: brcm,twd: Add BCM47622
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, 
	Florian Fainelli <florian.fainelli@broadcom.com>, William Zhang <william.zhang@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Jie Feng <hjf3108@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
	Ray Jui <ray.jui@broadcom.com>, Scott Branden <scott.branden@broadcom.com>, 
	Russell King <linux@armlinux.org.uk>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org, 
	mfd@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Sorry, I missed this:

On Sun, Dec 6, 2026 at 8:35=E2=80=AFPM Wadim Mueller <wafgo01@gmail.com> wr=
ote:

> BCM47622 has the same timer/watchdog block as BCM4908 but a larger
> register window (0x100 instead of 0x4c), so it cannot fall back to
> brcm,bcm4908-twd.
>
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
(...)

> +  reboot:
> +    $ref: /schemas/power/reset/syscon-reboot.yaml

Don't do this, let the watchdog handle the reboot.

The following patch is already applied:
https://lore.kernel.org/linux-watchdog/20261015-genexis-xg6846-watchdog-res=
et-v1-1-9577d65223d5@kernel.org/

I don't think you need any other patch so drop this.

Yours,
Linus Walleij
