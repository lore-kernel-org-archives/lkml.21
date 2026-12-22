Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966122;
	b=jlKE0cfOaYTLme9P+WKtDU+w0nDeJI4T61VYHyyqrSfnLOzbo4puka0bti+0XUV2KBqE
	 oqPvjs6saFisY/HlJ8eJ9dn9ZT9zen3G6VOvFw3M86KFtH6aC/8xfZYyCwcDJg/tR3wTd
	 aXlIjaEC4mcFPL4fm7kBkh7Hk2V9XA8MqlKmGcG+OHLQ0v5mkZ4ACMm/vP3o+7bhrO9E+
	 4cVrXBL3e5dTTKTpcHGrapnkHULrb09/WfuwowtCpdketKqXpdCNX33siJjv2ckPWOvxs
	 1+1FaTBP09JspoYezYtDHvMJyHJ+7VJ65l/9O+huL2MUx6AaPkTug2OMfp2+9KECRxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=taNOoqX/RWr3vlAYFJVisdMlGrfx8R6gVbzR6ksALmg=;
	b=LkKNBESo1j8fhTcAIOzpLSbXfdaHOlEPpYqOUS0r3fO4IsiYmRFg59RbpFiPca+y1qV7
	 MIe91iQmtETXQqw4zmEAJZv1wRfir9EGe6FbQVaEqT/rdahRRwhcN2SlwU4S2mcrz3oQ2
	 lFwe9VwO7cYCHjE+2v3xLfs+5Mh1pj9Mr8tqXl3Xdl13zhP2LYWOM7YPD7uBI+5yar7rN
	 X2Q9//J2Z4GZg7CGTKW3wPagR9EERFLKIDH2aCBE7k2SUw3PFQVhYCgR0UmipvEGxw3fN
	 LgVl7924YkFd6F9/Jpb3zpVb0M80AbYVaZ31ZrlcUXdGCyBXZq9R++/OQiKa9RNIP9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b="wtJKjv/N";
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2927E606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:02:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2927E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=wtJKjv/N
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-8661bde0190so730555a34.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:02:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797966120; x=1798570920; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=taNOoqX/RWr3vlAYFJVisdMlGrfx8R6gVbzR6ksALmg=;
        b=wtJKjv/NlRghtughaEIwc25dJsSe95o3UhlFQ3g8xpQoM828XHXuStBP3yreM5oTKH
         MC+DOpOG+0Az5Z0tC5qBhKi7sG1s2rKV92DjwHa4kQsHe3Z1mCZiUKV97D9INd22JaSf
         dEUqHv0+uGXD/ZhrJ19DA2SEimW3ZYUjIQpxbOi4kCtGXtq6ZjZVnsjIGZaldordHkJM
         vkMD7oomxBSDM6eaT6RZHXadoPHoiSbK4BIgQtd0A0SNNRemRVP1xMD18Lv6+jXs6/0a
         AFPntVE22CpfqJh/aUUL6QkZDnKkl9E+Vdx3AS3G5YkkKOWNabVl9b+k6FOSBWMMyRnU
         Dubw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966120; x=1798570920;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=taNOoqX/RWr3vlAYFJVisdMlGrfx8R6gVbzR6ksALmg=;
        b=mOxg4aRgRdJl7K1T+Hei13vfrC0Fozd3XiIEaOnJPV87O29lzesCtYwF+UtvNXTziK
         XS4o74eerCQWT0quOj1xQO6Qtv8Ub1wJfv32FAPBLYTuHqXhJ0ooJrvhTXN+zn4y4xc3
         9apJN5vEg4hSwX8I4DOyog3qMxTS9Uk1/v3u4NzLs1U2ku0P2MhxYPCNJx11wgmhMHo8
         cfQzP6DZqIQQK2+IPmzsr2ePiXJXXGY+pylg0Jvs8Hapjw9mNuINJ0SdgzzMSS+vscf5
         12As0wVzo8jmySZwAEZbVwkpVlNNmZgn/gYWLOooYK7iYb/M0Pkc9SJsDVA9b1kYpJlw
         9j8w==
X-Forwarded-Encrypted: i=1; AL+hErEm5RqdOD1I2J6xQzgeN1jCtLQBCZSqm7wbplTiw1eGZCnzux3g2bwZFGsvTc20qAJCVkdvbXvXG5HKKO0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxhlR/7eD/hhzo4noGupZUjGc2J/mFDjgmtmitEX3BWBPYIMKI
	rbOPfHdWxXdZnm69urDVLV1cWQpZuKBcuvc2QsgkenQvYtBefCKqv55PO0+hlLMMR1I=
X-Gm-Gg: AZFdTZdOjGXBBOO3fTDtoSyBbEKKiy7BFDVVb78lP66bcBVdRbraGFDbPuD+1seWV1h
	BfMjzml9Kek2kPxUqsUSH2FqhPnnFPXZhgrXoMrlaq2Cja4alydBIJvCKVEUMmFehgGcUULMYcl
	i6nsQmGnodmcrCDPGO9WHLLSjBYSx1hqM0NBNMyuHZMX+W2EsMBZkdYYhOT4c2qkodUZdIQiI61
	hZ27sybmU0Q8KgGBitebGe0GnjFXK4GnaLT12c6Il0H6CzMx3abFMFcWfUemyZCgvihl6ICDDJY
	qI1ZHfWI51mh3ozME/bDaOH4f+6vuyXbMBssITa/T0La2rubooIRhxOzc3wILyR/y1at+OKiKDJ
	KkBJzmKAnxewCLiotMcjs5DCzSZJ1QGEG5JrpLppnOMbpIC1mrWiuzUtA0QJceyWA5lyT7Sl/dt
	VMdV/Zpig2CuUgEbr60Z99KEFavZsEtJ3SNEPNin8FVxOgpSqr3P2QKtZRgMwduCFaug6fQ9Ycr
	AuvrtjsOnPNU1qV4/hZnZ9ukbOzavcN+7h6CKBZyvfEtha0yDOoKa02QiynlspK7YI2ZzNNAzOa
	+AdzVysxrLTr4TRLnBJftiLh76QLzqPVGbPtEeBSYcNoQsPDx4V5Og==
X-Received: by 2002:a05:6830:44a6:b0:866:592c:7a3a with SMTP id 46e09a7af769-8668406f906mr2482535a34.30.1797966119884;
        Tue, 22 Dec 2026 11:01:59 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866540e8e91sm10921420a34.23.2026.12.22.11.01.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 11:01:59 -0800 (PST)
Message-ID: <67dc7ec5-971d-4903-96ac-069a0b9e2afa@riscstar.com>
Date: Tue, 22 Dec 2026 13:01:57 -0600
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
Subject: Re: [PATCH v7 3/4] clk: toshiba: introduce a TC9564 clock driver
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 p.zabel@pengutronix.de, andersson@kernel.org, konradybcio@kernel.org,
 abelvesa@kernel.org, arnd@arndb.de, gregkh@linuxfoundation.org,
 daniel@riscstar.com, mohd.anwar@oss.qualcomm.com,
 lorenzo.bianconi@oss.qualcomm.com, fabrice.gasnier@foss.st.com,
 alexandre.torgue@foss.st.com, marex@nabladev.com,
 changhuang.liang@starfivetech.com, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261209141839.1235590-1-elder@riscstar.com>
 <20261209141839.1235590-4-elder@riscstar.com>
 <CAMuHMdX0DyAONBXUL1id6cLa59k7=hNi-eWZTAAPtjzsKq9KZg@mail.gmail.com>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <CAMuHMdX0DyAONBXUL1id6cLa59k7=hNi-eWZTAAPtjzsKq9KZg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/15/26 11:53 AM, Geert Uytterhoeven wrote:
> Hi Alex,
> 
> On Wed, 9 Dec 2026 at 15:18, Alex Elder <elder@riscstar.com> wrote:
>> Define a new platform driver that manages clocks implemented by the
>> Toshiba TC9564 SoC.  There are 21 gate clocks that can be enabled
>> and disabled, but currently only the clocks that are (or will soon be)
>> used are defined to be controllable.  The I2C and PCIE clocks marked
>> as CRITICAL to prevent their state from ever changing.
>>
>> Two registers in an MMIO region manage the state of the clocks.  The
>> region is provided via a BAR on one of the PCI functions embedded in
>> the TC9564 SoC.
>>
>> This driver creates an auxiliary device responsible for managing the
>> reset controller implemented within the SoC.  Definitions found in
>> <linux/soc/qcom/tc9563.h> specify the interface between this driver
>> and the reset auxiliary driver.
>>
>> Co-developed-by: Daniel Thompson <daniel@riscstar.com>
>> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
>> Signed-off-by: Alex Elder <elder@riscstar.com>
> 
> Thanks for your patch!
> 
>> --- a/drivers/clk/Kconfig
>> +++ b/drivers/clk/Kconfig
>> @@ -186,6 +186,16 @@ config COMMON_CLK_CDCE706
>>          help
>>            This driver supports TI CDCE706 programmable 3-PLL clock synthesizer.
>>
>> +config COMMON_CLK_TC9564
>> +       tristate "Toshiba TC9564 clock support"
>> +       select AUXILIARY_BUS
>> +       imply RESET_TC9564
>> +       help
>> +         This enables support for the clock controller embedded in the
>> +         Toshiba TC9564 SoC.  It is also required to support the embedded
>> +         reset device, which is represented as an auxiliary device created
>> +         by the clock controller driver.
>> +
>>   config COMMON_CLK_TPS68470
>>          tristate "Clock Driver for TI TPS68470 PMIC"
>>          depends on I2C
> 
>> --- a/drivers/misc/Kconfig
>> +++ b/drivers/misc/Kconfig
>> @@ -574,6 +574,7 @@ config TC9564_PCI
>>          tristate "Toshiba TC9564 PCI function support"
>>          depends on PCI_DYNAMIC_OF_NODES
>>          depends on PCI_QUIRKS
>> +       imply COMMON_CLK_TC9564
> 
> This conflicts with commit 50116671ec4397e3 ("irqchip: Introduce
> TC9564 SoC MSIGEN support") in irqchip/irq/drivers, which already added
> "imply TC9564_MSIGEN".

Yes, that's bound to be a problem because several drivers
are going to use "imply" in this way.

> 
>>          default m
>>          help
>>            This enables support for two PCI functions implemented by the
> 
> Surely all these TC9564 Kconfig symbols (TC9564_MSIGEN, TC9564_PCI,
> COMMON_CLK_TC9564, RESET_TC9564, ...) should depend on some common
> gatekeeper symbol, so people who configure a kernel without TC9564
> support aren't faced with a bunch of question about it?

Yes, that's really the intention, and TC9564_PCI is meant to
be that gatekeeper symbol.  Others are meant to be buildable
separately, but they're only supposed to be enabled normally
when TC9564_PCI is enabled (via imply).

> Perhaps TC9564_PCI can be that gatekeeper?
> As that symbol already implies the other symbols, perhaps the other
> symbols can just be made visible depending on COMPILE_TEST?

Yes, that's exactly what we were aiming for.

What I can do is just *not* update drivers/misc/Kconfig in
these series, and after everything is accepted, send a
patch to add all the "imply" lines to TC9564_PCI at once.
Sort of like devicetree changes.

Is there a better way to handle this that I'm just not
thinking of?  If not I'll just do what I describe in the
previous paragraph.

Thanks a lot.

					-Alex

> 
> Thanks!
> 
> Gr{oetje,eeting}s,
> 
>                          Geert
> 

