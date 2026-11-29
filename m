Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795932923;
	b=iIlAjmusid4KeZDRNTqr0xYr9Iw6OE0hqwEPNoFD80fZurhcWukSAjfDpyh5tedjOpkg
	 4D3WUFpDrt4yuTFiCtcWFyLZ8k3AkJmYwIWO0LifmSjipMxaBSNXOXsj/gfmiJ5gxzgs1
	 OlhoENdIpsZfb1Cnp0ebhhMyxf7cyRbvuHay6yX1uq9Qm3ZCXoXEvfRGc8jfq2vFRYLTh
	 /OLpmkymu6ktF7jJ7FnR4h75sn+hvi7/Bm7gkVQS0w5hivr9BN2LZnyZBjskC0keWrKuo
	 oPn1xuhQH8FcX4EZqB04eu2eknraeYkYthe5A2Yop0aTtiOSYqPXbHRBlLu+KS1EDVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795932923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jpn3f5bbDnAPLTEa+VaxCV2dcEWXJm9UYuR+mngwnRs=;
	b=eEarhM3IUX1jieuBtITjuJuJyZChFogOJm+Ee9gXvQR0gA6uP08poGblix8XEfKi0F56
	 //Q57E07qzMKE9n17RuR0Wgupby1vph2vk818D4/Ix8TCdq98V/0HQkY3lywjfy0znCL8
	 3cBAbRbzjyhi7eL9550TQBP2XFwqKlbFUNN+Z7VSyZKPKoojhi9r1JEo2ahJIeZyUwZjr
	 RB6vHnxlzPmltsh4dwquVSS7ZGgxVmj6gnYGytrx+q4NRMHb+v0leJfhsE0LJlR34aKbF
	 nhrVB/NQamWo2kWWrQrFwSH4MPCYSN4yTrzq2sYAvrhbVQ02IRrnzvjZlcaL4ww30GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Jx/YRcta";
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24459606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 06:15:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24459606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jx/YRcta
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so4129985a12.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 22:15:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795932921; x=1796537721; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jpn3f5bbDnAPLTEa+VaxCV2dcEWXJm9UYuR+mngwnRs=;
        b=Jx/YRctarI3xUvi0Z/epZcw8gshRgGQfCoVeVpf9B0dL8Rj9IybgJDPFvPYi/TyACu
         A0szf9VRKiuT5ywXPF8Izegjw73zlVG1JcMSRCGmvsxGANc37ILrexv/c05sx934Lg3c
         ykHeoWFtSB2+ehlkLRa6PYWyAEsFuT/hMusz/j8ubiFmW15a1GqZBWbRZu1hG8YoPDBQ
         jM8WYrtzWrx99dQYpLg980IPQFGuIKGAWgWizp8VZNDOeKWr+OfnBse5txfl31VZNLYK
         anHmiY61miezswskug93K/D5e5rRmFUc8h9PzHi2pQAu5NuDNY6dFpxbLX4kWvikMVop
         R5lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795932921; x=1796537721;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jpn3f5bbDnAPLTEa+VaxCV2dcEWXJm9UYuR+mngwnRs=;
        b=BJq3s9hAAW8KOxXN1FO4/EnGFlxpo3VVsgd3bvUxyrVei99LJg5tgiX8F1eSN87HMD
         K12/O8UOpEZw/aWS+p74ErwXVfDqbWo/ImeGbvDR66XqRIJpz9ll7C3wJ90M7IqtIc+s
         gxefxKvOhv2UZLFOke6oPibyfP1SSqWZ8kIViux0D31+dve7YOiJ63AR+oofIxewpxcM
         HF9YqrwkA5Lz3OWGaTnhyz0c+ti7ONlDUIJkbBv1GMbQuBpkMAzngS22bHFacLB36FgI
         mPOwJoDrXMBqNAh2dXvjFGeOwACPGR7tuCyDJzQRF5m0Lr3o5oZgDerJ+SINxGiLxnIj
         EjUQ==
X-Forwarded-Encrypted: i=1; AL+hErHq+C41F1WEDrVfUN0uEZIQAONyMFDdYCBA3CqIqrXs/YgXjnh3+cCq8Iz0SwSUMip7JZ85wCg0MIOnQxU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+SUV0bgvJNgSidZBe575YsNpOT1rORHf4QujrXK1Y9yqD501CU
	IfPHEzn6rGCrJfFA3q+Vp8u2opKKzrcnP85lwj7dH3PEBLGKluon3Vzg
X-Gm-Gg: AZFdTZduPihj6LQdvvX+/xM3BklqnMFNdWvc/kjOtUhVI9iBG6Z/ffDUran6ikT8Skk
	6lp901nLvxF+82PmGC5eTyk/pKjEVYlML5RdboBmKozllELqpJ1Y2hvScLal/hAanUsPIkVcWrE
	2iD/HocptHYAiYndSwS06tiRMPc56EQ4/nPVvJKhgEBLj9efwGhHfhLy1tZhKh0lRIRp2Liqy3G
	tlzZJwHy3n6hYAhjV5SQn+F3nMmhkLj6FRmaYPe8/PhF4CsJ9Ksn5dTTLkNprfRHZp0AoCIsFOu
	e3Q2AyX8fi3wsi74tMiwUplP/ZL0PwNNjqekt2n1DwWEWAXhjNatkw41zQzVsbAR+ZDHeBzGvnl
	c5MyZ4VCeCneYCoYqUGICwlBUxQqIkP/No+L7ZwGAVn4ukC+vodl+A1+/ENkZNJYuucU2XryTFZ
	JNNlkc4+7QlRQMQ5YQ1wk2P0UC5bejL+l0HXXGM2UKwx0QDjkvGwOKTrB8wijj+LFvU8tOckon2
	Cnb+ORlsW2MrPxVOnBvUpiqE37Py50ED7Y5ayKIMvg0n2y1pTRjmuKjIYOJdAFCMU3sZeXkMuif
	qCPuKAkC7Tu126kfpt8tAFRLW70zsLaJNwWer+6fg0A6kXFRnSyRybDTQiGn8hltd2/qWJoDmnj
	cioeSDiQA72FtJTg1twv8sQ==
X-Received: by 2002:a05:6402:210d:b0:6ac:c1fc:8a98 with SMTP id 4fb4d7f45d1cf-6ba37ec77e3mr23335254a12.42.1795932921234;
        Sat, 28 Nov 2026 22:15:21 -0800 (PST)
Received: from nixos-macbook (20-144-89-188.ftth.glasoperator.nl. [188.89.144.20])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370fa8basm13323361a12.20.2026.11.28.22.15.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 22:15:20 -0800 (PST)
Date: Sun, 29 Nov 2026 07:15:16 +0100
From: Jacob Procee <sn125164@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Frank Li <Frank.Li@kernel.org>, Sasha Finkelstein <k@chaosmail.tech>,
 Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, Neal Gompa
 <neal@gompa.dev>, Martin =?UTF-8?B?UG92acWhZXI=?= <povik+lin@cutebit.org>,
 asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org, Frank Li
 <Frank.Li@nxp.com>
Subject: Re: [PATCH v2] dmaengine: apple-admac: Fix position one period
 ahead at period boundary
Message-ID: <20261129071516.0a3c7bc2@nixos-macbook>
In-Reply-To: <20261030073909.21966-1-sn125164@gmail.com>
References: <20261030073909.21966-1-sn125164@gmail.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; aarch64-unknown-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

Hi Vinod,

On Fri, 30 Oct 2026 08:39:09 +0100
Jacob Procee <sn125164@gmail.com> wrote:
> Speaker playback on a MacBook Pro 14" (M1 Pro, J314s) underruns at
> irregular intervals, audible as a tick: 8 times in 3.7 hours of
> playback. Where an underrun was caught (4 of 8), the ALSA hw_ptr had
> jumped by one buffer size while about 70 ms of audio was still queued,
> and a kernel trace showed the DMA position stepping back by exactly
> one period at each of the 6 underruns it covered.

v2 carries Frank's Reviewed-by and Martin's Acked-by from v1. Can this
patch go through fixes in 7.4 and is anything else needed from me?

Cheers,
Jacob
