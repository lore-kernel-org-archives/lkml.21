Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262146;
	b=0NB/ucBWqYx2YfsnLBoLlveIgz9xf5mM3NVMwAqg9LTSCM+Os1/VZ960SJphO6SasCc2
	 U6tRByFKHIUUxGfrtOHUemMgNFNt7T5aSO8gTtK9lTBFpA0H5IbmxKEGpiMxoD0liyw3K
	 hd/FwRaDERRiWpDnYfCPDW8fmG7yNWcGRpq1E134GA0IV9LS6UD/0aQQjVJrk6qy7nmTE
	 nBmmq44nyLBqIRAILYQFy+nE6aKzBiYEYTigP7iwKZB2SUKFN3Z/huRGw1geU/7IiXb9t
	 u+RjRIH7SXu1MdLRJ/T6o+J3LkCH6mPi/6SaLJ8ehiUauBs0zma5d5W2ihCrTiwN8KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=G16HYiXiy13xRhEsLkxNl3cZyAxDm4VoDJBoRNbBl6Y=;
	b=HWUynZD9CDZUshUOt3SV12du9aIQFm5HH0G/X4O8YzKy2c3sr38QOWSi/9quW98CrOVL
	 wXq8w78A2ja5Q//RbjliJrKDbJXf6t9LGiKLeAERu2133Pme2SPIFp+xEikSf0bjgxu4U
	 fI85QD6p9sr2GkNPiA87jLUsW2YQ6gwhNLchpX4sHUQ1nRsqrT+4QoVCbomYRTghb72gG
	 H2lzI8N+AP4fED8u0WhqbnxHD7x1hf7+yYqAKqRsmoAqdJjSNe2yD4U/FW/3+7rCyu+al
	 pmFDVX0oBucU194kcz+DobZq90XvbDcKfoPOETLU8hnwEUlVhaRpLrkoYtPjKPp+yaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sxQcnuFE;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 794B9606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 794B9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sxQcnuFE
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48e09aa5264so1954401f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:29:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797262145; x=1797866945; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G16HYiXiy13xRhEsLkxNl3cZyAxDm4VoDJBoRNbBl6Y=;
        b=sxQcnuFE2KNWU6sfQ7o5VCUNZwEwn3Mf4g7Vgm/yVmrErSzoLk2qNuj0f6EvXSxJSY
         DX5l3tnpY25dfPfmRdYnr3Kz+fwemS/gGeRiG6Wg3w8jyaWw504RoVsbEt0sfDiBJjQi
         0opcL/3pCVR10Jl0D23UhnjjRHCnWWH7S91FztXdLqHPqcO++x6Ym8PbxcIxEHQ9aNz9
         WAyh5vIKlntl1j8XrYiiG80h071dMsw5TXMfartgS4KGT3p//Td0Ssj3iDJ1PpmPejig
         3MdUWhcyzLM7f983SxDh088YcShDqXc8yCFoJb6fkmquHyk02M9f21LOD1O8URdx7jWc
         G7mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262145; x=1797866945;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G16HYiXiy13xRhEsLkxNl3cZyAxDm4VoDJBoRNbBl6Y=;
        b=DEbSnYN9zrlrKxJIBSK6/NsMshwkgZLAhtBIzoBoaUWXXsIEbgSNLc/xBT4uZlPzW0
         t1CQUR85oS7Io9Bsd4Bf8krIRQd2eQi/RUJovshFQv7hx0GHuVG6XZd1oFtPnNVuR5kw
         ZNcwmbfsSVvQRG3Qex1HbBGXeg0B/87mJa2EVuUnFUdu85rAgur3FNjsmcaj0ZzWt5AV
         TSVg2whxYN94Q7Mpc7dV6c1Uc/kwW1PVHfAiaJfiI6D5qa5fo4Q/JwibofbIgrQs8ItE
         no3PcigvCK80EtOG/PsIMCcQvAKA1Lhhf1aXmmGKYyc6qC7DPbjTELR+eS0Wpq/EMonr
         0xsA==
X-Forwarded-Encrypted: i=1; AL+hErEevKvMXsOSpJERnGq4YLfCwLa0E8cRc5VqQmiQdYNfDE1x7aGPwoP66E5KJiTuV57ps2IFB6E9HeSeINo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7IsNOYrcoxzb06KBdQKuFVb2H1MtQK44NuMoZMvXZL74frB48
	K8ImfiMENezWrUVLIDMnRzsPI1MbY3FdOPtt3CemS6vG5LtvT3mJH4B1
X-Gm-Gg: AZFdTZcGBuJTOHc5mdDlzBWhHBiJSDUIqj8IhPk3xL+CXReyLneUnYDb6aoCc24D6lB
	WOZz6SFahSDhBHHsBbKYeud2xNuAlh4AzyyB9tSPKFfcsmopsq1v+QgKNdp9ehO5Ce5MQfT1WGF
	CAcpZNpFOaC9lgOrKYdZi/G7a8dv11Lqv6ppyAsiqRjp6ZhIfs3KrxK5+9CYvrgacqEIys3pjEH
	tvB8Eoshf58iO19d1/Tqu0WECTp/6anQvdwVDLKFzpZlidI5uhxyL043I63in6P6DHD1EudJc/F
	O7I/nPTuO0Jqgc1AjkaqADN2KIl8WMrUhJjh5FycLeDK1SkEa92t04Jj5ztpDraPxMB3q8cR/48
	NA+ybiKfZ4tNQhqcZaRCcgGmf+6ltWgaJmvZUUGpqFCr8mWtbr23Q1Nu9feko9A2PCW/qjDC176
	teh85ArgylYkOS/xciayom0k/F57fRkxtNPKW2NxLbA71jfKHCy8gzbfuhDPxvDWTtxpHRpSrJ9
	nT2xlsPrXUgdCdNrEVr/8qJ1P4/+xMVufs2yBAlR7wAHDJykONg5wTzwOI8ZITbtKgzBNgYOoB1
	jM9KW4hFC4I64A7m2vF2/lo1V+n6OpZ1nvFoZXLYaG0gRaUHOMwgvKS2e6NB
X-Received: by 2002:a05:6000:288a:b0:498:bc2a:8f31 with SMTP id ffacd0b85a97d-4e557c7fbd5mr11186944f8f.19.1797262144772;
        Mon, 14 Dec 2026 07:29:04 -0800 (PST)
Received: from [10.25.77.218] ([74.221.138.96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a152790sm11085183f8f.5.2026.12.14.07.29.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:29:04 -0800 (PST)
Message-ID: <b0a0bb16-e6d7-4916-a958-757ca2bc7d52@gmail.com>
Date: Mon, 14 Dec 2026 17:29:02 +0200
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] ASoC: wm8962: add GPIO interrupt controller
 support
To: Mark Brown <broonie@kernel.org>,
 Charles Keepax <ckeepax@opensource.cirrus.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Linus Walleij <linusw@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>,
 Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>, elena.popa@nxp.com,
 cosmin.stoica@nxp.com, patches@opensource.cirrus.com,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-gpio@vger.kernel.org
References: <20261210135627.1031-1-laurentiumihalcea111@gmail.com>
 <20261210135627.1031-3-laurentiumihalcea111@gmail.com>
 <ayAB3ZP2qu7jsiwW@opensource.cirrus.com>
 <1fe88db1-d9ec-4806-91d9-ddd9ef3b5419@sirena.org.uk>
Content-Language: en-US
From: Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
In-Reply-To: <1fe88db1-d9ec-4806-91d9-ddd9ef3b5419@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/14/2026 5:10 PM, Mark Brown wrote:
> On Mon, Dec 14, 2026 at 02:49:01PM +0000, Charles Keepax wrote:
>> On Thu, Dec 10, 2026 at 03:56:27PM +0200, Laurentiu Mihalcea wrote:
>>> From: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>
> 
>>> +config SND_SOC_WM8962_IRQ
>>> +	bool "GPIO interrupt support for WM8962"
>>> +	depends on SND_SOC_WM8962 && GPIOLIB
>>> +	select GPIOLIB_IRQCHIP
>>> +	help
>>> +	  Say yes to enable GPIO interrupt support for the WM8962 codec.
> 
>> Apologies appreciate this is probably mostly my fault but I think
>> it's probably ok to not have an extra Kconfig here. I think the
>> other changes mean this is now basically a no-op if no one
>> requests an IRQ. And probably better to build a couple extra bits
>> in than have to worry about maintaining the driver with and
>> without the IRQ support.
> 
> Yes, that's probably sensible - I've already applied this based on your
> previous review, if someone could send a change to drop this that'd be
> good.  Not the end of the world if it stays.

I think we need the Kconfig though

the reason why I added it was because we need to guard the GPIO IRQ code
for the scenario in which GPIOLIB_IRQCHIP is disabled. If we don't then the
driver won't compile (because struct gpio_chip doesn't define the "irq" field).

What I've done initially was use GPIOLIB_IRQCHIP for the guard but then I realized
GPIOLIB_IRQCHIP is not user selectable so the WM8962 IRQ feature would never be
enabled unless some other driver would select GPIOLIB_IRQCHIP for us.

Another option was to make SND_SOC_WM8962 select it and drop the guard idea but
since we didn't do this for the GPIO support I wasn't sure we'd want to go down
that road
