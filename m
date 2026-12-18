Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.21.23.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610769;
	b=0lP0EhJKaGbpNzzl+BHkj8chRY15y7+NnVHwC5T/2Y1gVNmT7NWDQPZKZ3CnJXW7HBwX
	 tw4QHAnpFW4ZDB3RpAIzEiwBddkxaO9NlvAN7hT49dTr7sVabkWjGmW6AOnO6LIgJb7fJ
	 8zQMjYXy4ocLcUSXmbBEtJ+XkA0FONbROcVEzZqGk/oofbSUvLcvvgfnhNurx2PQeP9y4
	 RVQPJzcJRaEiEpH/3h/CcowS7P5gOjypC20jhoU1q6+NF+Tyw40qJFhhYTdJF2/64+unN
	 S5blIiLqpjJKlb1lvUMRRCbXoHIGhFOzllsVEgJW6WMZVKoiafvenbuRX8R2s+QQMmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610769;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 MIME-Version:Date:From:To:Cc:Subject:In-Reply-To:References:
	 Message-ID:X-Sender:Content-Type:Content-Transfer-Encoding;
	bh=j6Lu90xgpNkRNzbYuNcXcEaHl0r7pXvQ/pMfzu3+dvs=;
	b=YjN9LVolQ/G2wA4ZBPDUo/mUXre8OLI6SX8XvHUELflE4TuEslHKiAbwiLkVZf5QU2ak
	 fCxCCAw0xIvyGiRIRQ5jKv/lfQ18GZAbKBk6Qn8CjrlucytW7++dJXAdYVWK6jgYHfOqb
	 PnzYBmar1pP6Qdxwa7AFtlboYgjWZ49rnfKlW3bHuKQbEABv+eJbxYyTAE7idWenSNIA7
	 DmaE18cYbWsh6priYHH5MO+cyzrsimqm+fvmGHr242pSkes6oj8zHYxnYCWTF589rLDtR
	 61UH7ciiVY6e+E+LeAjlLthvkwMszOmpD9YEOTWbgbbRcZhGfrbOm2mTrzM1TwlNJAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=disroot.org;
	spf=pass smtp.mailfrom=disroot.org;
	dkim=pass header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b="R/lqlMBK";
	arc=none smtp.remote-ip=178.21.23.139
Received: from layka.disroot.org (layka.disroot.org [178.21.23.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D77BC606A331;
	Fri, 18 Dec 2026 16:19:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D77BC606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=disroot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=disroot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=R/lqlMBK
Received: from mail01.layka.lan (localhost [127.0.0.1])
	by disroot.org (Postfix) with ESMTP id B8821805D7;
	Fri, 18 Dec 2026 17:19:26 +0100 (CET)
X-Virus-Scanned: SPAM Filter at disroot.org
Received: from layka.disroot.org ([127.0.0.1])
 by localhost (disroot.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GJXy5_Il0mWj; Fri, 18 Dec 2026 17:19:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=disroot.org; s=mail;
	t=1797610765; bh=xuTuZngEoaBSMUYg8iTOm1ogxuQ/EtKUPRAfdFJGvVE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=R/lqlMBKnwlighCwH1UPUg97IQyv+rB0jPqHlx3dc57Rga75XoiLytxCtIgBEnYgT
	 0xBY1BoF1xFOBIDUa4b0yhMGr9FhI9HncfzOL9LUcrtyPB4a9wgF0mji4q4AXbBqo2
	 Kfnj/xlQ4CV/MeU6WYEbwiYt1kh2fsbw3bPQCOVkGRzDK3Sswt5EgN1BTlUdgwptAL
	 pcSA0uDE6OCC1yfKtE+l22LxD8IO6jaqqGjtF0+CWXKZqFjTey3M4vrr3pu+oeTRHa
	 wvwAGD7LkLCzdz52n7i5m1MjuObbLvNTsEiaLmIKnbL8z9IoucNOKueNstiouksnzo
	 a53Ek8Q5h/JMQ==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 16:19:25 +0000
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
In-Reply-To: <dda39caf-e26e-429b-b682-95c7c4bb5f5d@lunn.ch>
References: <20261213174812.54542-1-adilov@disroot.org>
 <20261213174812.54542-2-adilov@disroot.org>
 <7482ab00-16ac-4335-990a-812f0c4cedb9@lunn.ch>
 <18f875f55868396d0849392ec30c5b47@disroot.org>
 <775b5c14-f21b-4cd2-ab52-17bad95bb8b7@lunn.ch>
 <b1a1a009f688121ac4580c3a174bf3fd@disroot.org>
 <dda39caf-e26e-429b-b682-95c7c4bb5f5d@lunn.ch>
Message-ID: <aa325943985e5969fb1654086e7b87e1@disroot.org>
X-Sender: adilov@disroot.org
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On 2026-12-16 18:51, Andrew Lunn wrote:
> On Wed, Dec 16, 2026 at 06:21:10PM +0000, Rustam Adilov wrote:
>> On 2026-12-15 23:07, Andrew Lunn wrote:
>> >> Oh yes... i found about this soon after from sashiko review. Clearly i
>> >> shouldn't have blindly trusted myself to spot all build issues without
>> >> compile testing it first. I spent some time yesterday trying to make
>> >> backporting this patch series work on OpenWrt so i can actually build
>> >> instead going back and forth with local files like it was originally.
>> > 
>> > Ideally, you should be testing net-next. 
>> 
>> The upstream kernel doesn't support rtl9607c platform (yet) if that is an
>> acceptable answer. And also i have only ever compiled kernel from the OpenWrt
>> environment and no nothing about compiling kernel by itself if that is what
>> you mean.
> 
> Compiling the kernel on its own it not very difficult. It is a skill
> worth learning.

I do know the basic gist is that i make a config and then run make to
compile it. But obviously the config is a challenging part. I was looking
through docs [1] [2] for more in depth but they are for compiling kernel
for my host machine... There is make defconfig but not for realtek machine.
And i can't seem to enable a specific config option like MACH_REALTEK_RTL
because any attempt at make menuconfig overrides with my host's x86_64
config file.

Maybe i am very close to getting it and just missing one small detail.
But maybe it is irrelevant since rtl9607c SoC is not officially supported.

> Newer kernels generally work with older user space. So what i normally
> do is build the net-next kernel, with all the needed modules
> builtin. I use uboot to tftpboot the kernel, and use the existing root
> filesystem in the flash. Maybe not everything will work, but if all
> you are interested in is testing the switch, do you care if the wifi
> does not work?

Well yeah, that is also i test things on my board using the kernel
image generated by make menuconfig & make from OpenWrt source code.

[1] https://kernelnewbies.org/FAQ/KernelCompilation
[2] https://kernel.org/doc/html/latest/admin-guide/quickly-build-trimmed-linux.html

Best,
Rustam
