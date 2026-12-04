Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346795;
	b=hv4JwRa7NPFFIQh8mHTZjAWVeHhd2pVO56Yuk1HgH7YKGQs3yB7FFJLRIwd3fdMEvW5Z
	 zLHHW0AKddbVEzrAad7E8rzyM/LsVZYsFV221GA5cupXsBY6/kPyRIMB7irjC/rYzto6s
	 pz/faCzvrwg8dH7F9Um8cutTegUpeYGBdDb9kTbtJlCYSpo3jkqbFnjslOnvrz9fz9WRP
	 quDwvd9LJOlnmmdDS6yZRUQ/8Y0hDFlYNzn8zQqqqQROxfG8vxeFPx/u608aYhKwWjKsj
	 H+l1fV3ZVkLKGDBhusbfLWva8DFuOIh/b+7xSrIGDaBUqNJc/TZDRJV1C4v3R1b3lpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=3lu5aYbIQXbNeXFycwk61BPcBFcjIBJdP6ndDUIkgjA=;
	b=dsB1TnUdckBvCTrm92grS/wHAqau1a+MDGwL3uXH1BW/URaqCsFh6N+FGY1wYAwgB5cl
	 Cjv2RAa1bJAqN7B1/yTDbti5Sx+PeKfzma7s7u5bEp4grumT5LGhTcNGs2C/O480Ipqr0
	 FAKJA9P+Qfk5iKrmNE9ZffI2rx9dq32imaqZaSy40WXIo1rhgmf2WjsZUqW275v4JDLCC
	 PVEjsG9ReutRovAG1zYwWMq/kqva7RT2C4SLhk1Cin5lF6mENCrJ0VwGEdDfx8a7txdbp
	 IUZ4jkwhNu2H0i8AcMbVc5h9rvfMYJ7BWlhdeHueS9dyooQqMDp7RlReE27C52zyk+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=pardini.net;
	spf=pass smtp.mailfrom=pardini.net;
	dkim=pass header.d=pardini.net header.i=@pardini.net header.a=rsa-sha256 header.s=google header.b=KSLCHZEu;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BC5A606A32F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 01:13:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BC5A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pardini.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pardini.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pardini.net header.i=@pardini.net header.a=rsa-sha256 header.s=google header.b=KSLCHZEu
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c511c0e2826so58036066b.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 17:13:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pardini.net; s=google; t=1796346794; x=1796951594; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3lu5aYbIQXbNeXFycwk61BPcBFcjIBJdP6ndDUIkgjA=;
        b=KSLCHZEuCBynq8oU+oAKoAViNjoWc8lp8w2voB00YnbKp3UcmOd6oRvQWNSGkfiXec
         QsYPfWSuL455MNdv0f1hq6tmWHZthnKS5ZyTuvxxp+AT/3cdQiqfJTVZ8tuK6XNLRE7U
         Kv4SjXlh12+LNuk4ZnPMsjLRRSRZfvdf/G8JZL2VOfGXG2lMDwaWsO/uUH5UyJyCAUsK
         NmzrnIYuslbaS+7y/o76fTLg6esAmBf7W/BKzfuFIhbIMLsU0GJiB6gHF08SEXxfMYo7
         /d6B1YHxRgSBFDp1uLtpdkT6rfKDUEgL/0voxymIrE4moF5xmmSRzgKaAkn0G4rQMRV2
         tfjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796346794; x=1796951594;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3lu5aYbIQXbNeXFycwk61BPcBFcjIBJdP6ndDUIkgjA=;
        b=Rm0FSG3uHtOUY0Qj1geM+Fm/pFkPmSoGPsHQgSqF+2b8y9DyyPZDMQpHL1AuKzL1DT
         zqWTJjD+fJ+UiChWH4usqu27fGfZQeI1xiYO/9+noqi3/1lUL/5lyWZOkNBUOOFEvbEW
         /qXZRk7bW9EG3oIbWMnRAdSvIh8ZUpmA4/smvZIP15HFdn47AMhTeMQCe05AGf6ys1Bm
         Q5SdNfOEjNxo5luWwvAE+054PjZvYtKmA0JgvULsI4DyIhrYcrmeKvajCrzJ74mingwm
         TOyhu3TeMGDuDD34pi8XJuuqBKyumvGq+aq4TQzbvDIe37ULbGEOPNQUgkuLNQwBcSBp
         ptmQ==
X-Forwarded-Encrypted: i=1; AL+hErEtq/5yXIW8Z5qvmWTle7I+DBZQCqlf+RZrF630H24bQqILnjqv1X+YFa3fpeqNg2SYjjdeIoq8YyCY3vA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9gvSOJwAAik0fGf9EDag6uekumBaL+8RJ38yrEFbOh2jmrIriU
	yBK23iJ9YLn/0VYvH+oLqZlE7qMH9QWP5v7sjPT7uNTB4ERH3W5cpyO+8pNVzRnOig==
X-Gm-Gg: AZFdTZdjxAAmBqYjgZ8BjdMrO28dWH8hd9AmJmTVU27S3pQaM4DTFQVNoKxlPhKcdGu
	iUpXmSLb74Hi6XptbXg78j3wh3HNpGBiSPUktlbIAdlazKy6K15y0MT3+ng9orryX1lFWJek622
	VSIaD5dxmC9N6EZSu90pP0lorF6ckyFnFyVBqHihJb24gPqRCFEyw//wGTmXFhaEGeYDjX7cd8m
	SnM4MWNVKWs9rcUAKLvrJggFMh0/zNwP/AwADs5hqKR59s8cHJ/spVRJdF1Ye6lpH8OnHSf/VCN
	PY9qXK/m5EWLALb054n2Mm0C7Wcy5BgM5S40WthK/q62Jyg0mt9sHvQ9CcMPQPImti4n1gPHgW6
	69aKgYAXJgJz7MrZ86AuFwTso5UedyYKvYj1Gs54Y3xeFl36MWV2vi1YEt24pNcEcec+KKREi90
	WokPEEkCL9GjOAZjw2yAHuFqox8uGOyHsTEYyNIuqjNxS2oq5MKK4rlfJ9GVnsdwRTbii041Pw4
	uD/XwXGrmvJ1nhi1Qybp+HSqZCRjl13/WBGOfM3XBzQgB+dMb1VEXBY6YjDKVvlNfK0mCDfbrzg
	zlfVQnoiVNGhJaskoopCChky/3K+paQArJZHOzsP4N+fxGJyUj4jP2VyV44T6Pv1O/hqb5RE4jP
	+Ifh8OdRor9OFL1n0RKrrvHjYP/AoRD+l1X9I4rJlShJ41iDdDhiLTA6fUGr1TU7JJt+i5coIN2
	A=
X-Received: by 2002:a17:906:794f:b0:c42:e6c8:e494 with SMTP id a640c23a62f3a-c52624ab0d6mr19624766b.37.1796346793637;
        Thu, 03 Dec 2026 17:13:13 -0800 (PST)
Received: from ?IPV6:2a02:a466:4d7a:0:e97d:7def:c516:347a? (2a02-a466-4d7a-0-e97d-7def-c516-347a.fixed6.kpn.net. [2a02:a466:4d7a:0:e97d:7def:c516:347a])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b37fd01sm45000066b.16.2026.12.03.17.13.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 17:13:12 -0800 (PST)
Message-ID: <fc865afc-8813-4127-a512-7f20d1b7ca23@pardini.net>
Date: Fri, 4 Dec 2026 02:13:10 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: rockchip: Add Seeed Studio reComputer
 RK3576 Dev Kit
To: Shawn Lin <shawn.lin@rock-chips.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
 Zhangqun Ming <north_sea@qq.com>
References: <20261201-rk3576-recomputer-devkit-v1-0-afd8fb9d7d4d@pardini.net>
 <20261201-rk3576-recomputer-devkit-v1-2-afd8fb9d7d4d@pardini.net>
 <8e4cd322-a3f3-40ac-8c4e-3531f0851251@rock-chips.com>
Content-Language: en-US
From: Ricardo Pardini <ricardo@pardini.net>
In-Reply-To: <8e4cd322-a3f3-40ac-8c4e-3531f0851251@rock-chips.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 01/12/2026 15:11, Shawn Lin wrote:
>> +
>> +&sdmmc {
>> +    bus-width = <4>;
>> +    cap-sd-highspeed;
>> +    disable-wp;
>> +    max-frequency = <200000000>;
>> +    no-mmc;
>> +    no-sdio;
>> +    pinctrl-names = "default";
>> +    pinctrl-0 = <&sdmmc0_clk &sdmmc0_cmd &sdmmc0_det &sdmmc0_bus4>;
>> +    sd-uhs-sdr104;
>> +    vmmc-supply = <&vcc3v3_sd_s0>;
>> +    vqmmc-supply = <&vccio_sd_s0>;
>> +    status = "okay";
>> +};
> 
> Please change to use cd-gpios method for hot-plug support.

Hi Shawn,

Thanks for the review. I'll add

	cd-gpios = <&gpio0 RK_PA7 GPIO_ACTIVE_LOW>;

the same way as on the RK3576 EVB1 and the NanoPi R76S: sdmmc0_det
stays in pinctrl-0.

With this I've tested with the controller runtime-suspended (idle for
several minutes), card removal and insertion are both detected through
the GPIO interrupt, and the card comes up at UHS-I SDR104 (198 MHz)
with clean reads, also when reinserted after another idle period.

I'll send v2 with this change shortly.

Thanks,
Ricardo
