Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797777219;
	b=HS5bH3tF/dbstb0Osac9kKefDHdRdpBKkXaYcTfTe6hooY+gAdeYxEOg1Dn9TRF/C88O
	 BcXWCz7Im7qwoknkrD1VHX9Po9JeAGl3tgDY/APjc/Ojmc3Jd3PLjfzeQfp5BrXPcrdaX
	 YLPbri5bXHh8Yqe5e4S4SIUbPzA8luqXbyuRVAsSHC1rEqeQ5z/akSnldyTErI+itb9So
	 M7cTRLJushVLmnrO+1IqZTJwnG1tGccC/EYEgr9pkAkSxIyA2i70iXlpd128CcsFaAE4Q
	 mdaLYnYXb0FBbQSkmAqW/DhzQt4oOgqtW40LWjUfQcKias1NyiMJysSpg1dJp4X2iWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797777219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=0/jMFkQZ0Q7scGzoB+0VyvsvFV0bx3/XdodJl8B0b3U=;
	b=BxICd125LtI/r9yUtow8yJctXpzy1hNYmGFDWQgW/SeAPUqgzwKheuLZc9gix/fpaI0X
	 dnh4y5rlBCYhRUWTHM3QPnUEE0EBB66PQjhnHJ4OYD1+AvljsJTbepaRw/MDRWU2Lqoar
	 /t7BaigU6ZS2XZZKUpFowXE4znczxwkd4HZiGLJPDesI4nyKxPb09zQveY1nxpXLGIPL0
	 QUN3fmeeyUa52JyyGBpTcp8CNa+j8hnAHLR41lUainhUU8HBf0Az7r/bflNu2ZoD9/YJv
	 yg1+D8gA1m0OueW5xSdhhGe/u8eAWWwqzxLOVkBeWzktTrAynF/Whr4UiS+6QkDWpoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jR8vjMG0;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFBA4606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 14:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFBA4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jR8vjMG0
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso184311f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 06:33:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797777217; x=1798382017; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0/jMFkQZ0Q7scGzoB+0VyvsvFV0bx3/XdodJl8B0b3U=;
        b=jR8vjMG0+F6p2tKnox6H4SrnK+PPenyr/TKqAagnjFYe8UOmhqkBUG/HjMXsWfy/NQ
         FlWp0FZHr7URQVz0EjTyBtQY/RANQwLpycQVuVfDbFDUmlUJqLhYnyBv3stB1+N3srIe
         xw3ahnfAIRaT75iV1/LM13rnCf4ewJDI3JowJWBBSC04ndT0L4qa6QCqxax08UF/aMQ+
         y2PTx/G64MBMp1s0+AwrEbf+J+r7zCtwl0IDZaoUymR2iD9jMepw77hgj9QkU0igCwme
         jypBDkyQYU9D6/M+CwIHqRParuB5haDpzJXiMyQZrQe9BfDqgxG4L1buZivDyIYaeWJ7
         BtSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797777217; x=1798382017;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0/jMFkQZ0Q7scGzoB+0VyvsvFV0bx3/XdodJl8B0b3U=;
        b=xaZpro8GD1JydTXA70OE6xDlCvOqHs5M0i0n4k/WLQb6R523c7zf6yWk0/EB4lFUa7
         sGeZQK2xthOYVQns8UDMLIl5k6J4LACQKoJBvi1GkoNWf2id21q0LKYyjOqqetYIoDFL
         G+WjHhNky3vjzX/+kB6wzUt+1DSuCe5C6cfcgG0/tWyh6PJxi4X7aCNquogoPQHoNPQt
         y+O/I8sh6z/IMWcdRDFYeE8W4iJmpByeOME2wPhmy2lVOPVktQPCwo6l5SrA927E0sc/
         i2kpMzzBaUZfjdTgZ3nLu31Jwu161g+Lm1gAKxYyXeQEGpqYljxkjK+l31o8Lm/hkMOb
         +JdQ==
X-Forwarded-Encrypted: i=1; AL+hErG//DgB1NnmXZ0a85gDfJrFV5vIOrWvhmLeB/syyh0INVoasXEWg1kKJ1pmkGPWAgkzBHweeXM2EPmp34s=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9vXZTq/HhqN52wdxAuv3l/6//o5atUqNg9nrtMRi7rPLn/Mn9
	CqaFu2Z7QucmojJca11klqHQQ9dDQobEUZrp/x2mjntInw5nqXOA0YLalb4jJk6VQiI=
X-Gm-Gg: AZFdTZcoW+N7DWoRDwwQx5bc/0CsCEFpegm6UnchkEcUjSN3VMIJR8XznNtUdOFQp4N
	ydkuDsQ7MR/Y7QvMm7W29ZZuSg/Rq7Jr+zuAPMPs+vpYnQfmSwRuIU5Kfa+fKdfuE2MveUe1ujd
	Hvl1QOYP7tGHLeLiuQBTRb8kT6TTSXH/sU60MO1zmSbrRlG13xteFOIwWtv+Jl/3pWin7axWY9H
	j+8UzTcI54+0fsU2Z1AnvGtfy9CnTiT/pQ1N+vqm1Nh4p1bIJgdkdXXVCgjPZTYigSLvGDUW47d
	T0VW/hAMVm1f5/azNdXU0qmrC+iuJFyj9WhA6Z2ybH+RDwQ5y8haPO5oNeRycsVLlX7tJoH1t5P
	SNgg7txEExxPOpQeQWgECqJkoACrEgWZVxFVBvdJAtAI9UmOueUhCctnDgn2cEMZ23704zNIdSv
	sf+4AG8TNSKHmRC9TFxELOR3hABVA/syLjXQLaMjvUeMxT4Im0yfNhPBqxTSjMe/e8Yx+3O0sO7
	9tLi9XOMTvHHm6b+6FsZvm7fOiotCPHE974rXZukyJk7trMerPVyHFyA93wc4By74oTqRNsE5GC
	vB6ubIfXTLO5ISzT+eyq1+Qgc9+j1a6YMwJVB9nDp0h/+evTtg3k5ihSxhIGzcBwKpA0rw==
X-Received: by 2002:a05:6000:4a0a:b0:4b5:7aed:6812 with SMTP id ffacd0b85a97d-4eee122b3c0mr7793628f8f.4.1797777217034;
        Sun, 20 Dec 2026 06:33:37 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef405b942dsm9683023f8f.20.2026.12.20.06.33.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:33:36 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: wens@kernel.org
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jernej Skrabec
 <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] arm64: dts: allwinner: sun60i-a733: add spi support
In-Reply-To: <CAGb2v65p8kr5J9cR5chfedtdgxDJ_yOc9oymJsgWmBt3DQCYOA@mail.gmail.com>
References: <20261217-a733-dma-spi-v1-0-6c4db198b44e@baylibre.com>
 <20261217-a733-dma-spi-v1-2-6c4db198b44e@baylibre.com>
 <CAGb2v65p8kr5J9cR5chfedtdgxDJ_yOc9oymJsgWmBt3DQCYOA@mail.gmail.com>
Date: Sun, 20 Dec 2026 15:33:35 +0100
Message-ID: <1jtsk82f9c.fsf@starbuckisacylon.baylibre.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Sun 20 Dec 2026 at 18:15, Chen-Yu Tsai <wens@kernel.org> wrote:

>
> This property comes after the common ones, so after drive-strength.
>
>> +                               drive-strength = <20>;
>
> Maybe the drive strength should be left to the board to set? Let me know
> what you think.

I'm not sure either. The drive strengh (and tolerable overshoot that
goes with it) depend on the function and the actual HW. I think it
makes sense to have a sane default. If another board needs somthing
different, it can be overriden.

I admit I've just picked the vendor value and checked that it worked.

>
>> +                       };
>> +
>> +                       /omit-if-no-ref/
>> +                       spi0_cs0_pins: spi0-cs0-pins {
>> +                               pins = "PC3";
>> +                               function = "spi0";
>> +                               allwinner,pinmux = <5>;
>> +                               drive-strength = <20>;
>> +                       };
>> +
>>                         uart0_pb_pins: uart0-pb-pins {
>>                                 pins = "PB9", "PB10";
>>                                 function = "uart0";
>> @@ -507,6 +523,67 @@ i2c12: i2c@251c000 {
>>                         status = "disabled";
>>                 };
>>
>> +               spi0: spi@2540000 {
>> +                       compatible = "allwinner,sun60i-a733-spi",
>> +                                    "allwinner,sun55i-a523-spi";
>> +                       reg = <0x02540000 0x1000>;
>> +                       interrupts = <GIC_SPI 24 IRQ_TYPE_LEVEL_HIGH 0>;
>> +                       clocks = <&ccu CLK_BUS_SPI0>, <&ccu CLK_SPI0>;
>> +                       clock-names = "ahb", "mod";
>> +                       dmas = <&dma 23>, <&dma 23>;
>> +                       dma-names = "rx", "tx";
>> +                       resets = <&ccu RST_BUS_SPI0>;
>> +                       status = "disabled";
>
> "status" is always the last property within the same node. (I know it's a
> bit weird since technically the two *-cells properties apply to child nodes.)
>
>
> The ordering issues are fixed when applying.
>

Thanks a lot for this. I'll pay attention to this next time.

>
>> +                       #address-cells = <1>;
>> +                       #size-cells = <0>;
>> +               };
>> +
>> +               spi1: spi@2541000 {
>> +                       compatible = "allwinner,sun60i-a733-spi-dbi",
>> +                                    "allwinner,sun55i-a523-spi-dbi",
>> +                                    "allwinner,sun55i-a523-spi";
>> +                       reg = <0x02541000 0x1000>;
>> +                       interrupts = <GIC_SPI 25 IRQ_TYPE_LEVEL_HIGH 0>;
>> +                       clocks = <&ccu CLK_BUS_SPI1>, <&ccu CLK_SPI1>;
>> +                       clock-names = "ahb", "mod";
>> +                       dmas = <&dma 24>, <&dma 24>;
>> +                       dma-names = "rx", "tx";
>> +                       resets = <&ccu RST_BUS_SPI1>;
>> +                       status = "disabled";
>> +                       #address-cells = <1>;
>> +                       #size-cells = <0>;
>> +               };
>> +
>> +               spi2: spi@2542000 {
>> +                       compatible = "allwinner,sun60i-a733-spi",
>> +                                    "allwinner,sun55i-a523-spi";
>> +                       reg = <0x02542000 0x1000>;
>> +                       interrupts = <GIC_SPI 26 IRQ_TYPE_LEVEL_HIGH 0>;
>> +                       clocks = <&ccu CLK_BUS_SPI2>, <&ccu CLK_SPI2>;
>> +                       clock-names = "ahb", "mod";
>> +                       dmas = <&dma 25>, <&dma 25>;
>> +                       dma-names = "rx", "tx";
>> +                       resets = <&ccu RST_BUS_SPI2>;
>> +                       status = "disabled";
>> +                       #address-cells = <1>;
>> +                       #size-cells = <0>;
>> +               };
>> +
>> +               spi3: spi@2543000 {
>> +                       compatible = "allwinner,sun60i-a733-spi",
>> +                                    "allwinner,sun55i-a523-spi";
>> +                       reg = <0x02543000 0x1000>;
>> +                       interrupts = <GIC_SPI 27 IRQ_TYPE_LEVEL_HIGH 0>;
>> +                       clocks = <&ccu CLK_BUS_SPI3>, <&ccu CLK_SPI3>;
>> +                       clock-names = "ahb", "mod";
>> +                       dmas = <&dma 26>, <&dma 26>;
>> +                       dma-names = "rx", "tx";
>> +                       resets = <&ccu RST_BUS_SPI3>;
>> +                       status = "disabled";
>> +                       #address-cells = <1>;
>> +                       #size-cells = <0>;
>> +               };
>> +
>>                 gic: interrupt-controller@3400000 {
>>                         compatible = "arm,gic-v3";
>>                         reg = <0x03400000 0x10000>, <0x03460000 0x100000>;
>> @@ -736,5 +813,20 @@ rtc: rtc@7090000 {
>>                         clock-names = "bus", "hosc", "ahb";
>>                         #clock-cells = <1>;
>>                 };
>> +
>> +               r_spi: spi@7092000 {
>> +                       compatible = "allwinner,sun60i-a733-spi",
>> +                                    "allwinner,sun55i-a523-spi";
>> +                       reg = <0x07092000 0x1000>;
>> +                       interrupts = <GIC_SPI 210 IRQ_TYPE_LEVEL_HIGH 0>;
>> +                       clocks = <&r_ccu CLK_BUS_R_SPI>, <&r_ccu CLK_R_SPI>;
>> +                       clock-names = "ahb", "mod";
>> +                       dmas = <&dma 53>, <&dma 53>;
>> +                       dma-names = "rx", "tx";
>> +                       resets = <&r_ccu RST_BUS_R_SPI>;
>> +                       status = "disabled";
>> +                       #address-cells = <1>;
>> +                       #size-cells = <0>;
>> +               };
>>         };
>>  };
>>
>> --
>> 2.53.0
>>

-- 
Jerome
