Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.21.23.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698053;
	b=Rr3e5GZSndVKx1WpOD9y8kFHqmH+wD5an03lb8WpFid4M2Q/vcZF0EFutzpkzldIh1K0
	 gVV2qbdCwP9tmkbgAjspL4vDsR9jyan8rWiJNbtBLnNaH5/vKQUvr+5sbVQS3YIA9X7hw
	 7sPM0BRqT7tadGaEgfwGI1zO9jvhI6o5oePyFvD8nqHk43Umc3rgrvR59a7s/jq4vSkaC
	 3LjP6U4EhQWYImUYIw767kd5utrxZMrnyk+G1QB2Hf24RY5Kmk/gRjz60IYZRrQewxuWW
	 tYxtzCZdh+Ce+uixH0aD8Qy2wVl+M2aUfe5DgBWGpfgZL/Fsbe61ozPzulxduOmisLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698053;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 MIME-Version:Date:From:To:Cc:Subject:In-Reply-To:References:
	 Message-ID:X-Sender:Content-Type:Content-Transfer-Encoding;
	bh=hnjKekBSg46jBvTAZ133SccW1SlDcx7A/vo4nax2fGc=;
	b=dhgR25Dnqu0qUDq1c8w/Lle4jLGdhYePgHDeFdHeL47sk8rFlnuWx8jxO3ZxBIvY4oT6
	 u6FlXtJWoWuCev0l4hl+ZHXqa2GzhRMzKK8NopkO+JJKBQZdB/2xuw4jKHhQfc2TNfDbI
	 qO9GNdvE3Z5nwlZVL4bR9OsFzPif3o+OOGEfh65yki8qMiRyBm/Juwj5yZLrZZLig5u5M
	 goMBt7E7gA/yk7UHdED/6LbwIpwWqcK6CLaTko69mrTUbH1u5H+rF3r+mZvmlaQRTfi+R
	 prtrrcKyevDlc8VykbK2OgH5whYUXEPZourcM4gXP3JE7RVuuqiPF3I2QdUUvb/kHUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=disroot.org;
	spf=pass smtp.mailfrom=disroot.org;
	dkim=pass header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=hz+AmYSR;
	arc=none smtp.remote-ip=178.21.23.139
Received: from layka.disroot.org (layka.disroot.org [178.21.23.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6267606A32F;
	Sat, 19 Dec 2026 16:34:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6267606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=disroot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=disroot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=hz+AmYSR
Received: from mail01.layka.lan (localhost [127.0.0.1])
	by disroot.org (Postfix) with ESMTP id E8C7282FB9;
	Sat, 19 Dec 2026 17:34:03 +0100 (CET)
X-Virus-Scanned: SPAM Filter at disroot.org
Received: from layka.disroot.org ([127.0.0.1])
 by localhost (disroot.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EIFOuGPep561; Sat, 19 Dec 2026 17:34:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=disroot.org; s=mail;
	t=1797698043; bh=OLpoGsDtpAonz9z6Wt/kAGIEQ3Pvodd533XPKrYjzQ8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=hz+AmYSRYFxR+uNBUW1xNWvDKxZNeF5GOQW25UTQoNo0Ku+aWCd+UdG+RY49svxPc
	 83YUtNMVXCE19ZbzjJlEKJ2VtXk+ro+ejdqVUDPA3JlYvSbhZ1KbRpCLbdfqi+FQZm
	 zczkvoJOkFpLVZpgTB8aeU6g78i/egoO20DppDCM++aatDWqqw26/rFPTXXB0OdvFC
	 ybzS+uEKXdS5izjXniBfj64mw7Syut+3XTydztyV4je7SQ2+xW6tzyPO5IVyhB4foi
	 eHr57cH+9HCcKZtw9AvCMySq6LVaPr9jTdq4wIHXTUCzMq7QMK0/OuKY0WXZbmCEFq
	 XbjI/YuqhqinQ==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 16:34:02 +0000
From: Rustam Adilov <adilov@disroot.org>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Linus Walleij <linusw@kernel.org>, Luiz Angelo Daros de Luca
 <luizluca@gmail.com>, =?UTF-8?Q?Alvin_=C5=A0ipraga?=
 <alvin.sipraga@analog.com>, Vladimir Oltean <olteanv@gmail.com>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Heiner Kallweit <hkallweit1@gmail.com>, Russell King
 <linux@armlinux.org.uk>, Willem de Bruijn <willemb@google.com>, Simon Horman
 <horms@kernel.org>, netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Taiga Ogawa <zectaiga@gmail.com>
Subject: Re: [RFC PATCH v2 net-next 1/6] net: dsa: tag_rtl8_4: add support for
 RTL9607C tag variant
In-Reply-To: <6846f55f-ead8-46e4-99cf-d929558dbcee@lunn.ch>
References: <20261213174812.54542-1-adilov@disroot.org>
 <20261213174812.54542-2-adilov@disroot.org>
 <7482ab00-16ac-4335-990a-812f0c4cedb9@lunn.ch>
 <18f875f55868396d0849392ec30c5b47@disroot.org>
 <775b5c14-f21b-4cd2-ab52-17bad95bb8b7@lunn.ch>
 <b1a1a009f688121ac4580c3a174bf3fd@disroot.org>
 <dda39caf-e26e-429b-b682-95c7c4bb5f5d@lunn.ch>
 <aa325943985e5969fb1654086e7b87e1@disroot.org>
 <6846f55f-ead8-46e4-99cf-d929558dbcee@lunn.ch>
Message-ID: <dcd788cbf24ec11bedb4a6b2791504ab@disroot.org>
X-Sender: adilov@disroot.org
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On 2026-12-18 16:57, Andrew Lunn wrote:
>> I do know the basic gist is that i make a config and then run make to
>> compile it. But obviously the config is a challenging part. I was looking
>> through docs [1] [2] for more in depth but they are for compiling kernel
>> for my host machine... There is make defconfig but not for realtek machine.
>> And i can't seem to enable a specific config option like MACH_REALTEK_RTL
>> because any attempt at make menuconfig overrides with my host's x86_64
>> config file.
> 
> To cross compile the kernel, you need to set two variables. This is a
> MIPS machine?

Yup! The RTL9607C SoC is MIPS InterAptiv to be exact.

> export ARCH=mips
> export CROSS_COMPILE=mips-linux-gnu-
> 
> and you need to install the mips compiler:
> 
> sudo apt install gcc-mips-linux-gnu
> 
> for a Debian system.

I am on the Fedora so the package was actually gcc-mips64-linux-gnu.

I did a test run by compiling kernel for econet using its defconfig
and the fedora's mips compiler works as well. And then i found that
to compile uImage, i had to append uImage.lzma when running make.
And that is what the uboot should run from tftp to boot the kernel
per my understanding.

> If you can find the openwrt configuration file, you can call it
> .config in the kernel sources and them do
>
> make oldconfig
> make -j <CPU cores>
> 
> and it will cross build the kernel using that configuration.

Do you mean the OpenWrt config like [1] or the generated .config
after i run the make menuconfig?

The latter has this top message

# Automatically generated file; DO NOT EDIT.
# OpenWrt Configuration

Nonetheless, the RTL9607C device tree file and some tweaks to config
option MACH_REALTEK_RTL in arch/mips/Kconfig are still needed for me
to even compile kernel for my board. And the board-realtek too in
arch/mips/generic/ as well.

But that shouldn't be a problem compared to a proper config file...

[1] https://github.com/openwrt/openwrt/blob/main/target/linux/realtek/rtl960x/config-6.18

Thanks,
Rustam
