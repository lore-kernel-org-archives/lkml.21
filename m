Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658142;
	b=tUTbd23KIPqHmyArmgv9UGB6Wb9RSsngk8zZxewusAjjxMJlTNYizco3F+srJmgglHP8
	 j11mOloGRUltmLuR1c2NEaS+Vi12qT0LhnlMaobl1nqFqpNfHFAAMJmcDm0x7iGsEIEAw
	 Z1UXDc8uifaaIUp8/T3YJkp9yXJjUsf+oJj8ck7J7QO+EejEr9zVtgEaUBR1SIDtulVJj
	 KIToWe0PwTxET2Mng30GMMDu3aSMKl2EUBPLKJ054zclPUBHsLbf44oSv0vK3Cch4bMe/
	 fO55FYKrvPc2o0kyRUQxJzFsE9+gVejtuPnh7bI3F62khT8u6HUagzRwkkaPDFgQPnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vVut2unLgAx07kgKHS85raczb7qEREdo2/z+BNJ4gK0=;
	b=BrX/Cfcuy89MhEDWNHCpnmk1JHz7upn/nJpXD5XXhjt4GAiKgcuZzIaFE9ObQWRru+9r
	 U6kRKVUCgV97n3VH0Qgw7z40eL30tu1ghqzvicymzJNz2Ukam8Fmy57FZwrlaBKiJP65e
	 Bjo6+DnrauMgNH2Vk+6IxcTpqzwnAt425juifG+puZetgpaDVxY86mSzTSc5AEXhJiAp1
	 FKF8Qx2b4q3VtS+YDaTwey194KsBqxwpzGPGQf8uuB4pKLLkec7eXPcVQ5nRb8VaeopPt
	 c+ThkTVwz0JoPiJzJevwfqGZb5TQ6XrcdmLsBHPT8jPqV0sm/M7JkRLoW5wJrHCFTOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=pardini.net;
	spf=pass smtp.mailfrom=pardini.net;
	dkim=pass header.d=pardini.net header.i=@pardini.net header.a=rsa-sha256 header.s=google header.b=dlnZv6vw;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B79E606A337
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:42:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B79E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pardini.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pardini.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pardini.net header.i=@pardini.net header.a=rsa-sha256 header.s=google header.b=dlnZv6vw
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5552e47aaaso168036266b.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:42:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pardini.net; s=google; t=1796658140; x=1797262940; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vVut2unLgAx07kgKHS85raczb7qEREdo2/z+BNJ4gK0=;
        b=dlnZv6vw1P62WO4x9kZoVqbYzMbRxvcmLXjtlIF+uO/hzKxUvAMz89JGO9FUYi1M3J
         7y15d1RV+tXijGexvXUD6BmR2PiqjgJ9+AT+aT6Ba42RSoGkLunAopI5PYRDirGpoYY8
         3ByR7xOfept9dwHMEtyVrd27/JhGobC5mVHp1DFZR7XPt6HUuh6wQwzPpyKYyWFisED2
         9ouaJnI11yIhH07ggHgfHAYw8hNwgFhFBk+O9vd/gSHIqoVoECoPZ3sRnJucIPNLXxJq
         jVZ3HDqwI7eKFPZbqmN50t3FnlGlfOQgs6U+K4ZnIeg6GE/bEK63zxlTfF9j2p/GFP63
         jznw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658140; x=1797262940;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vVut2unLgAx07kgKHS85raczb7qEREdo2/z+BNJ4gK0=;
        b=Ed7cDVBy/J1skrHgtALhovdb6Tdars6bNeRoF0gGkgWqd2RWRJMZR/v/C0tp9TfqIO
         7ZGbLO2mxdTDov/MbCiz1kGOveINbbtA0L82DJYUcnhApeEaLA8RW7htcfNZbeMAbYCT
         txOcvZo+0AOhvV8g7/B/qii8CGuDFVInZCTqTadZ+eZEGp+e1JvRKIke7uu7KklMnnOW
         0A4aBTlHRRfFUdEC750AXHrHVS2kTnpW440Qk+yFQeh5SutDzEO3hA8iTt62dOieHD2a
         m223qPoeM9ZLklbWTj/sx5PyQbhd6ncwktDMmhhYmXpZhJ8esOLWYw4s5aSpM9witWEn
         QsRQ==
X-Forwarded-Encrypted: i=1; AL+hErGAolAV+vdvlmcaoj7581vw0RhQNn2MCl+TEa895N2Z9th3ygtFB9x6ssF9Z8UYe4NAcxCcKGbk+bqybIs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/JfA8f6TZeb39bGNE/gr9IFjXjChUTMB6xUlbrE9881Gd+aG3E
	QamLi8HPn2UFT3aNVcNFjZCdyxu90teGCGCK+L6ASXqzocAvtXPDHpK2WBFlK3rJYA==
X-Gm-Gg: AZFdTZeM9HedKUkQrJY86uUT+l88kMRCUgv/Hw66ZocvbwGPK3lnMug+ZWuNSwe7KAK
	P8YCHvAS0jHdsxgu2nWcHalTvuG6Opqh+S9HAdYqol0NcjNl1R7p0y67WWzvibm4bM3GfrvcPO9
	TEQsANknIGb9pFTXB+ZiNi+/hISG78WU2tUch9gk+BH8cf4Pgw5fItUyRHM/zBk7pyHjUHIW/dc
	+qeifLGH7Du6e1DXhcIVyKC2Tyd3z+7wLQrX+wtqpQZ21uLITAx4t/jqJAzUKGX3vSNyLMgcTtF
	l7/RX7Z+Qd5STe/lLl/nx1lG5BMPEEUxsOem4lYl2HVQKNa70Li+gpH3JsT2PZ598MoTc0UKN7V
	HpJZJ7F6Qo6XzM2ICajM1LgdmM9mw98/HIjo/ArEMM9r93TxIzwQgdDXeMbragkdxfnENzPh/ws
	bXhXEEnRdpIeXLtBQCTafx3Lcl7Lpbj9uqEn4F/Pt85ZIHdGHK4XqbgVF3eWFDl1aepYe4BCs+F
	InBDPG2jaHTHtUu9bzAOCaXpQdrucFoA+OEOUesn3VMcOwgssajTAUw0/+4gTcLaKOVypcBKyL/
	ch0fiqJya7MdhtEoFJGh/Z6vcdTkR7mBO4SI6pyg4z8S4XZSCACsMkPPP13NvkGXHGN7q+R7z3N
	X3pVaRJGrcecpZtFUGNyy7a7SM/8dimLSXrBq+BNcopKVvstElgfEQ0PKvZzVBK4wShzYt6BOFj
	oW
X-Received: by 2002:a17:907:3ea1:b0:c41:21ef:26ef with SMTP id a640c23a62f3a-c5262204ddemr647915166b.20.1796658140552;
        Mon, 07 Dec 2026 07:42:20 -0800 (PST)
Received: from ?IPV6:2a02:a466:4d7a:0:414c:d22b:ed46:6cc1? (2a02-a466-4d7a-0-414c-d22b-ed46-6cc1.fixed6.kpn.net. [2a02:a466:4d7a:0:414c:d22b:ed46:6cc1])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b64e0fcsm428765566b.82.2026.12.07.07.42.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 07:42:20 -0800 (PST)
Message-ID: <0543a8a1-b303-4268-8545-5fb0494b7f12@pardini.net>
Date: Mon, 7 Dec 2026 16:42:19 +0100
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
Subject: Re: [PATCH 3/4] arm64: dts: rockchip: Add Mixtile Blade 3
To: Shawn Lin <shawn.lin@rock-chips.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 Kevin Zhuang <kevin.zhuang@focalcrest.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>
References: <20261206-rk3588-mixtile-blade3-v1-0-49e5e73f3968@pardini.net>
 <20261206-rk3588-mixtile-blade3-v1-3-49e5e73f3968@pardini.net>
 <90471fd0-37eb-4d5f-ae81-297077ef5db5@rock-chips.com>
Content-Language: en-US
From: Ricardo Pardini <ricardo@pardini.net>
In-Reply-To: <90471fd0-37eb-4d5f-ae81-297077ef5db5@rock-chips.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Shawn, thanks for the review.

On 07/12/2026 10:41, Shawn Lin wrote:
> 在 2026/12/07 星期一 1:38, Ricardo Pardini via B4 Relay 写道:
>> From: Ricardo Pardini <ricardo@pardini.net>
> ...
>> +
>> +&sdhci {
>> +    bus-width = <8>;
>> +    no-sd;
>> +    no-sdio;
>> +    non-removable;
>> +    mmc-hs200-1_8v;
> 
> This is redundant, as the sdhci driver already reads the supported bus
> speeds from the capability register, except for HS400.

Indeed; this was meant as a "HS400 doesn't work" marker from a while ago. 
I forgot about it until your review.
The vendor kernel (6.1-rkr7.2) works with HS400.

So I investigated a bit; in the vendor kernel, Yifeng Zhao (in ed08d01ec6a94) 
changed the RK3588 HS400 TX DLL tap from 0xA to 0x9. 
That was only a few months before the mainline port, which has 0xA to this day.

I've just tested, and on Blade 3, HS400 works fine with 0x9 in mainline.
Unfortunately, the driver ignores rockchip,txclk-tapnum DT property for HS400.

Do you think I should submit a separate mmc series for those (0x9 by default,
allow for DT override)? I suspect it might help with other boards too, eg,
Armbian has downgrade-to-HS200 patches for Rock 5B and ITX, and I think
Sebastian/Collabora has the same (added him to Cc: here).

Either way, I'll drop the mmc-hs200-1_8v from v2.

> 
>> +    status = "okay";
>> +};
>> +
>> +&sdmmc {
>> +    broken-cd;
> 
> no detect pin?
> 
Me and Kevin Zhuang spent some time on it, as I knew you'd ask. 
I tried to explain it on the cover page:

  The microSD slot uses broken-cd (polling) and no cd-gpios. The
  socket's card detect is a separate mechanical spring contact, and it's
  unreliable. The SDMMC_DET_L wiring itself is fine (GPIO0_A4, external
  100K pull-up, [1] page 24).

Would you rather I added a comment to the DT, or to the DT commit message? 

We've also considered including the cd-gpios + pinctrl _together_ with
broken-cd, but that seemed strange (and the driver would ignore cd-gpios
if broken-cd is set).

Thanks again for the review,
Ricardo

