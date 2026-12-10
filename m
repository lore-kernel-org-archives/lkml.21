Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918926;
	b=4/DZ0yJaxfFXE9lCuqy875bnY4+MesEosO6HlKXr1PQaG2hq0E60mMaIQpB+tFarOhTX
	 BvUfg5U546/+uicB6403IsFc5pW8BSbE/MnDIQQteEKimgxkiEwPZPjfaE/uxNslSa1IU
	 FaAum9O01n7jxtv7Gkyv10DeWypGoDeMvKeeZ9+yhf8w8EDBFq8/oxSW99wlX6ldrJWFK
	 AyyUMmWx0NCgf4BY4DJGou3P9Q2KMtVQQzpLUQW/xHH+Tn9+4rKrKHQ65wG2G+knSsHGj
	 UQRnA1iMNwfa8RPfOsBk+F6yHlrOgwvDOgj9wynvfEGZ7ddz6ADoknGvBxWCHgjZ2rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918926;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=IPpEPJDUSOdzh+9agzb3D0/dxzSRMJf7JVx9ti2G1Q0=;
	b=Yg3/w7xwcwN3mTn9OZd7b5VRV2b+qWbrlNM/EsZJD7m9iKDMftNx6UKWX81H+yuSFR+y
	 t1Gq+5BDstrTZRy4YJPwB+zyevhQ4BJk2+EMBdRlXivLbBhevk+ysPqWR25LIyva7Wh+H
	 i7dRz9ivQwCMmY0hhT7jVx9IAyPjbGQAyGEYVsohYqqqx5sN0KmCmlMC0rsb/pF/u/kWl
	 Zl3xN9E5zn/vqmyEQJwOTObspA1mTxrabCSoH34YwyWf9VUhrZnj96VHvCdXZezZCBK2c
	 tmIPf++fG8q2TG71TRlpvnXL95J8G/jUANYvtxmEkFfiQ5nvcT6Z6bCArmIXJp5TWFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=QCTb7pkV;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16F9B606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:08:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16F9B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=QCTb7pkV
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 1357EC026DF;
	Thu, 10 Dec 2026 16:08:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6CE2D60861;
	Thu, 10 Dec 2026 16:08:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 73FBB11ED0F28;
	Thu, 10 Dec 2026 17:08:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796918922; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=IPpEPJDUSOdzh+9agzb3D0/dxzSRMJf7JVx9ti2G1Q0=;
	b=QCTb7pkVoWfz+UhhgF80S9rGWx4eb0WOO3yxOeGxIiq9apSShi5scD0/2ZrbOb5eTre/w7
	RiXNvdoa1EuYU3lbv7tmdBORnZTI1GVbwesR04rcXwCZHantSvS/xQG7H7kgnMGzJSa9LK
	BG1a1kxRY+9fKfcCHioJMlQKzTK69QDQuGFr9SIwVjX76Erc0rcUYwlCp7cQAwjMqCyY3e
	N1aoSrU3XjQAZ8v3zaP2Vk+/EEuByeP/oODE3DtJdKLgm9utYNJ1iPFFoQB/YhooqK8jjt
	dEagPacon34ZBXh0YKF6LQNee7QbgEy/sC343t5iGS1/3haHb0VOs25oADRQCQ==
From: Gregory CLEMENT <gregory.clement@bootlin.com>
To: Thomas Gleixner <tglx@kernel.org>, Vladimir Kondratiev
 <vladimir.kondratiev@mobileye.com>, =?utf-8?Q?Beno=C3=AEt?= Monin
 <benoit.monin@bootlin.com>, =?utf-8?Q?Th=C3=A9o?= Lebrun
 <theo.lebrun@bootlin.com>, Radu
 Rendec <radu@rendec.net>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Thomas
 Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org
Subject: Re: [PATCH v7 2/5] irqchip: irq-eyeq5-msi: add EyeQ5 PCIe MSI
 controller driver
In-Reply-To: <87y09ziv9d.ffs@fw13>
References: <20261207-eyeq5_msi-v7-0-aee08bc49c87@bootlin.com>
 <20261207-eyeq5_msi-v7-2-aee08bc49c87@bootlin.com> <87y09ziv9d.ffs@fw13>
Date: Thu, 10 Dec 2026 17:08:38 +0100
Message-ID: <87ik112k55.fsf@BLaptop.bootlin.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3

Hello Thomas,

> On Mon, Dec 07 2026 at 16:45, Gregory CLEMENT wrote:
>
> Just a few nits. Otherwise this looks great.

Thanks!

I will take care all of them excepting:

[...]

> +
>> +static bool eyeq_msi_init_dev_msi_info(struct device *dev, struct irq_d=
omain *domain,
>> +				       struct irq_domain *real_parent,
>> +				       struct msi_domain_info *info)
>> +{
>> +	if (!msi_lib_init_dev_msi_info(dev, domain, real_parent, info))
>> +		return false;
>> +
>> +#ifdef CONFIG_SMP
>
> This can be
>
>      if (IS_ENABLED(...)) {
>
> No?

No we can't because irq_chip_pre_redirect_parent() is already defined
inside an #ifdef CONFIG_SMP .. #endif block

>
>> +	/*
>> +	 * Ack in the parent irq_data before a redirect, and make the device
>> +	 * chip ack a no-op so it is not acked twice.
>
> That reads odd. How do you ack in the parent irq_data?
>
> Something like this perhaps:
>
>         Let the MSI parent domain chip ack before a redirect and make
>         the device chip ack() a no-op so it is not acked twice.
>
>> +	 */
>> +	info->chip->irq_ack =3D eyeq_msi_ack_irq;
>> +	info->chip->irq_pre_redirect =3D irq_chip_pre_redirect_parent;

Besides your few remarks, I also got a few other ones from Sashiko in
the same time that I will address. Among them one was selecting
CONFIG_HARDIRQS_SW_RESEND as you mentioned before. I will also use
irq_chip_disable_parent to prevent an IRQ storm cause by a a free_irq()
and request_irq() cycle.

I also found a few corner cases that could be improved and I hope the
next version will be the good one.

Gr=C3=A9gory


--=20
Gr=C3=A9gory CLEMENT, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
