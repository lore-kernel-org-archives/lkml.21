Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796881686;
	b=FhTmpJpyjRP1IVqF97T7EInSfG4WjeQJl0J/M1vxIZu2r7pjvUXOGLUaYIO7q8GAd75y
	 NnC63pIUxlhn/G2XZHdY9CAnu/0HJfDkJg3ZkQ48u2B5HJLOt8nhwGuJGC4h84zYAuw85
	 4LSiR6OtDOsSTVTNVtWUPLpW9PiqeqI7uPaNlbUC/BPhM2Xnd8oQ9TM5RD7yQRs73KoO4
	 aMHQQhSO9/bfNS948GIwzgSxKMM8UM22U8U2uh+w0GHdzxz4F9QA2j5tiB1xUG2aXeMfE
	 fnBfnxC53P9rmht/4Vayyz+HssNawaSMPOlV1Y8Mr3LBZVEtjLI02D0vpB0Y3HKAo7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=hzZad+YlPeTs59q0+5aRtHF4vRur3R6l1mNv7ulx5Wc=;
	b=5nFMeCKIgtinJMZri7ajYLCUq7inc35pqKN+yswInSWcVwgI1HjZIF7O6GPiXW/rFOi6
	 rmJZWOZASXWdM3jw2/xb1vv16LZbUlGL1/eerNCyfs+DLefgX9SRgx1ESlAmEWHx0Mxlt
	 KYWa75fKLcD6NooAKSvUBYd99ppnXrTtCd6Xn4e87fk3Fj2vvmtbNbE+Mjyox8w3BoIBn
	 GVmt6m9FhLVIEPAYokcTNKSg6dMlYBvQEF5KImWLog0AMNwniaZ5x7a8ANZEANfdJCcfT
	 XDS0Vch1Yil7rysVtw9mK7Hq6IqkEk7kBm4q2VLvuNCPgAtRWni+oVwufV3gK3PvO2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dSB8Z6gY;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63DDE606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63DDE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dSB8Z6gY
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f02ee04378so2259835ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 21:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796881685; x=1797486485; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hzZad+YlPeTs59q0+5aRtHF4vRur3R6l1mNv7ulx5Wc=;
        b=dSB8Z6gYLEfOJvQtuTUDBNvkkQibIrtsjSbuSjfRK8D+1MHQpSdxlCzxcyO2j77KLK
         /NeLVGj//kJgxDV40NRe+YUlHNU7CGdieNVE+ZdzZ0qa/A8IuXuzmalAsO44wKnzd7Xl
         byzEBZTtlhmj6cy1jDQmErJm/UquCdlbb7xXmN2svORgyU+z4Y6TiZLYMyL2u4XnyLcB
         d0bFuIIpEFS5oeEPTtx0vXZ+bQP3v4B8X/+Eb7rJioFcv/LpD5UWqnSkKwV+6tRORAKp
         zAueoC54q/mx6zQm5ZimFVmxhkBPsxs5G+/EUMKp9qlzc+cAwtsUYGoYkjeO0Nu9PMBe
         Bmvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796881685; x=1797486485;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hzZad+YlPeTs59q0+5aRtHF4vRur3R6l1mNv7ulx5Wc=;
        b=tnKu4/6ofv+iQ1S4frL8CwLE4/7Ml5Mw+lSSzeyFkXRVUISCe8pxTuo+uW3Ez+X7ac
         fq8O4Tv08alOVN4SsC5S5wHUYKKOE0qP3usstDP29qjEm8xlLkBKYad7uEVOrea+iCvY
         WdMpR3EPa3B1np7KYO8ZkZIx+XPe7T8qYbm9K4T5laLrtR18Hr2K64hIu5jNW4XEF3Vd
         RzkIpIVt1Zj2j/ZD8+Rb9Ane3sxlXBJmZYhfNRbMlyMYti5Esh4wBk8rZd/KiSwSs4zy
         cO6OReHMospKiDDKPrykEr6LMwC7YzaUpYZ2VsZ4sn3suKq41it/RAbfFWnOdV9nLanB
         9tgA==
X-Forwarded-Encrypted: i=1; AL+hErEkY4RurazvhqSkL+y0S9luiqHDhXhprTgwxF4JivVoL95ksRACxpd1zAD0tOBs9tD1jDu8pouncca8Bk8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuFvDfCZZam/V5pvEnkomuVWSrRIz0M0bei0eGrKNY8cmzkLDw
	LCAZ+yhNUrhT1se0gzjvq9JVS9ApfLLI3rlASSKN8CC8qy1HMLdc1zn5
X-Gm-Gg: AZFdTZd7al+4CaVcKgFpwWZynphtd3EdAdqbdiUKOQzzyt81Z51RnFmJ9As5bJS8y9h
	mFfRIJ5OaXsgE16DHKvMFBTvnYokzgx2zp5xegP27izsQYZJKytNcGZiwjVouMlxE+Et1UFVnEE
	ZY1dMuwlLzO7af8rDBWxkQjpoQCbqL/T1a/5wSzYyQRHP2NuV7VnOPKzzzcjXyo/O+aOJoD8Yk0
	T9qeVHwNYHbRxJICUer2cneXHTjib60w49rmv/85VfSZ3xtckwEv3Xqws2HwdpUds6ycC0ku3CF
	FJuU2zUYq/ZFOlyucaud1WbldlQbJJEB0x3DRSD5EJi1RfVuGnmAkJk14Se7Jq6Mm7SXT4727CG
	4oEjULcoDCW36TeH3fGbT1YPu66Z9BW8eJCBeRfqUT0f1X+RK5dcRGKaCrMllWXEJRUAR5swkwg
	84in1DBvYpIh00d+lI4FR39rfRSqBYM/Do7K+0UWxyKuIz8V9AA2Gsq/wFvfddCUayytjofRwFa
	8cihw/i664+1wt9xLaGpBI3457nILxRccMK0wQ09Sm5dubWS/DGPFwTyE/o+uiSGf1dvnPwlhui
	XXAv6PbuY47GoR5BwoW5PYxeQitnuk4eAtScbp3cBUvkDP5gtPanDP459sl8NRMsuO9fIuCy0g1
	Sx4NYoe5zkhc=
X-Received: by 2002:a17:903:468d:b0:2ed:130f:869d with SMTP id d9443c01a7336-2f42c438bffmr52645095ad.43.1796881684734;
        Wed, 09 Dec 2026 21:48:04 -0800 (PST)
Received: from [172.19.1.47] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c412495sm31014625ad.74.2026.12.09.21.47.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 21:48:03 -0800 (PST)
Message-ID: <ae2ac3ff-d009-4855-bfad-182d279f3cb6@gmail.com>
Date: Thu, 10 Dec 2026 13:47:56 +0800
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
Subject: Re: [PATCH v3 0/5] arm64: dts: nuvoton: Improve MA35D1 support
To: Andrew Jeffery <andrew@codeconstruct.com.au>,
 Miquel Raynal <miquel.raynal@bootlin.com>, Jacky Huang
 <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
 Avi Fishman <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>,
 Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>,
 Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Steam Lin <STLin2@winbond.com>, linux-arm-kernel@lists.infradead.org,
 openbmc@lists.ozlabs.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
 Conor Dooley <conor.dooley@microchip.com>, stable@vger.kernel.org
References: <20261209-perso-ma35d1-upstream-dts-v3-0-ea3af72cf809@bootlin.com>
 <8a7594228415300dae98b6cbedd7f748a5c10d8c.camel@codeconstruct.com.au>
Content-Language: en-US
From: Jacky Huang <ychuang570808@gmail.com>
In-Reply-To: <8a7594228415300dae98b6cbedd7f748a5c10d8c.camel@codeconstruct.com.au>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



Andrew Jeffery 於 2026/12/10 上午 07:02 寫道:
> CAUTION - External Email: Do not click links or open attachments unless you acknowledge the sender and content.
>
>
> On Wed, 2026-12-09 at 14:55 +0100, Miquel Raynal wrote:
>> I am in possession of an MA35D1 NuMaker board. The SPI controller has
>> been contributed, but:
>> 1- it lacks a DT description
>> 2- it does not work with current clock driver
>>     [fixed]
>> 3- it can be improved
>>     [done]
>>
>> This series is addressing #1.
>>
>> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
>> ---
>> Changes in v3:
>> - No change, just resending the DT bits alone since the clock bits have
>>    been applied.
>> - Link to v2: https://apc01.safelinks.protection.outlook.com/?url=https%3A%2F%2Flore.kernel.org%2Fr%2F20260904-perso-ma35d1-upstream-dts-v2-0-30ce255a401f%40bootlin.com&data=05%7C02%7Cychuang3%40nuvoton.com%7Cb2077904b8e24e0efb5c08df564890ef%7Ca3f24931d4034b4a94f17d83ac638e07%7C0%7C0%7C639324541835527288%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=1fGPcjQdIdzUiFA8aY%2BFLuwjAW6MLpyVrw6SQ%2BsS%2B8I%3D&reserved=0
>>
>> Changes in v2:
>> - Edit the binding file to mention the new compatible.
>> - Add a model and a compatible for that board.
>> - Link to v1: https://apc01.safelinks.protection.outlook.com/?url=https%3A%2F%2Flore.kernel.org%2Fr%2F20260813-perso-ma35d1-upstream-dts-v1-0-bb237fd7c3c2%40bootlin.com&data=05%7C02%7Cychuang3%40nuvoton.com%7Cb2077904b8e24e0efb5c08df564890ef%7Ca3f24931d4034b4a94f17d83ac638e07%7C0%7C0%7C639324541835542979%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=%2FIhVZ7TNgfLUueLPN3mBU93g2SC3FyXatmiBLnepG90%3D&reserved=0
>>
>> ---
>> Miquel Raynal (5):
>>        dt-bindings: nuvoton: Add NuMaker compatible
>>        arm64: dts: nuvoton: Add QSPI0 node
>>        arm64: dts: nuvoton: Add NuMaker board
>>        arm64: dts: nuvoton: ma35d1: Drop HXT clock output name
>>        arm64: dts: nuvoton: ma35d1: Add LXT crystal and clock-names
> I've applied patches 1-3 to bmc/linux nuvoton/arm64/dt as Jacky had
> already provided tags for them. I've conservatively not applied 4 and 5
> for the moment, pending Jacky's review, though I have no concern with
> them myself.
>
> Thanks,
>
> Andrew

Hi Andrew and Miquel,

Andrew, thanks for picking up patches 1–3. Miquel, thanks for adding 
NuMaker support
and for working through the MA35D1 clock fixes.I appreciate the work 
you've put into
improving the platform.

I agree there's no need to respin just for the Fixes tag in patch 5.

I noticed one issue with the ordering of patches 4 and 5. With the 
updated clock driver
in clk-nuvoton (4154c8b3d3bc), hxt_gate falls back to the registered 
clock name
"clk_hxt" when the DT has no named "hxt" input. Patch 4 removes that 
output name
before patch 5 adds clock-names, so hxt_gate can be left without a 
parent at the
intermediate commit.

I'd suggest dropping patch 4 and applying patch 5 while keeping 
clock-output-names = "clk_hxt".
The controller can still find the crystal through its named "hxt" input; 
the output name doesn't
need to change.

Miquel, if you're fine with that, and Andrew, if you're happy to make 
the small adjustment
when applying patch 5, I'm happy for it to go in that way without a respin.

Thanks again,

Best regards,
Jacky Huang




