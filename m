Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323623;
	b=e9Wx2L4KPq6ru4hD4o/hihjd+vrHZKo6Z81n1jmUG9KvgLmmlg4z8gpY//89aHU4RzyK
	 OsMse/61+OgKx2Fkf1UDR1y/zcqOLDW+XnGXwGJcizJ8UPGtXkfoOpUhaCzIY4G6dw2lP
	 n7hLpXxa57bsIrBq2jeQWHXH7/tSOxM2Ta/CjOJ0MXlhWxkNcai/n+r4+eZIzOpzEX2KP
	 wUYoOlEzfUAoTkl8Sp/PMMiPjYv9Ib2H6lhlBbk6Hk2n2nePPhO4Z8eTFvO1KqorEwek0
	 4W83+i0yuYaRQAJB+41KZaqyBsIKUqA4ESRUhq2nASq3Okz7Xndcabco3uI8bpqGfwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=5BLXVCYwTd33WJbs/9zqq0gexpMGDviI6X8++Z36bjc=;
	b=45OIc+jhbDHSf8qW/HpmGy9q6+9HW/SvocbP9keqDgodnQMHTN7NDpeLqsaU+KDw+w37
	 EJBtw5GLZ247fQwouGqgfDIsbJbVKw1hlrimlfDQk4VQ3v+Poepf3xdtz9W0fgEaoojs8
	 8Tg+1kA2T0sXwzwy5mI6tr9mBHq+OZFaQUVg12Hx3X0RbDX3e/HX+ksHVnW0UIyXJhegf
	 gU4+jP0aVmDsLAzSxLRBLGDyt9E8ocMVkwBLBsULt+eBJhFWZT9gcDp3hI1G7uzvSrg2L
	 sSQ5gbJSL+RZj17WpN1qBM0q8XWTGGIFpGSji4fJ3D5/5eC9k7ELSwejZa+OpKuLUzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AjkGcvI5;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A131C606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:47:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A131C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AjkGcvI5
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so688335e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:47:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796323621; x=1796928421; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5BLXVCYwTd33WJbs/9zqq0gexpMGDviI6X8++Z36bjc=;
        b=AjkGcvI5NWQUr36SDinQ1RoCL+m6vin5a/qSBqSjFckN68QpzbTM6pvjbB8CdQmpr4
         mbw7FdJKEaADDU+G+v0ZBW1Vh1zbhg5mk6BiGx7jGWEebh8EMlbUSc3z69me7FEHdCiM
         O0xfet4sRdgBUq381mtNe2ih/ZcEQ5Iqs5uPHE70YRtUCs4fGb/rZe22TfmVkX+6vpBm
         LYwyBpyV0IcLQBYMu5lMBHq4pnd0m/MNwfLqihqgb3NsZ0vPbSGoEOUtmq/Yh+IC8tJj
         a4/VQTj4R3vb6S6clq5WT5QyP84Xr1J1/JcnkpB7P8bem0yqgw7dv2Z62jnhIuCPDVD/
         fl+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323621; x=1796928421;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5BLXVCYwTd33WJbs/9zqq0gexpMGDviI6X8++Z36bjc=;
        b=1EnzN+uQEXbgx5URQ49SWQCboLkoTPhrbNQQEfxhV6Dh4IeOb8XR80B8C3FtfG2u0k
         HWwlgH7UJBpLQ708teh6BDfFULIJ2ib9rlANeQa0I8+wS6IiiyYkCZXzPV6y9qapEMwX
         Di7+4QYguT9xjG/Jfk29Dfimi9JQxpiJEeDTphPDarcbj0jIsWJp3ymaQ6O/QY6/vn5q
         pkpv0l9EUL7dsLzEu1A0Yd4RSbnpocfaPO8m1aEM6b9kloKY3UcBczvbFDfI3yWwTer+
         GHoS/gL0+H/YCHXl82sH/HwC7XVlhW+z8Ju96b6BooFTVSd2pqekLOve7lCR1aDyY5MA
         bpnQ==
X-Forwarded-Encrypted: i=1; AL+hErG/q7ro8zhex1L0j0ZlXYjCtncDZ5avApAss1ZRt+PUW0DztyBcIBt6nD83VbvW3aZtklFkEs5NWv4sRMc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+0GUfHdTjHxUnLTmSaPMT08WbpBR3K/+QYMFq41GsK644Ba9nz
	XGAanTiDYto9WxtAHhjtF/Kclz+Fs8BN04g88j3BD9p4xTUfzz3n9f+wEudIrTupAgypYuP7/NG
	FjGmE
X-Gm-Gg: AZFdTZd2UWdReUhSVGF7mTBJzPkW0VsACpEbh54JbWhcZr21GoCjsoe3d6doXTL0ICt
	nrWUf8uEkzo22UjBfqGrR7nehL9GWxmSdhu9pJp4HldEnT9seNzlXYvuOVpcLgarngMuNEbr/lo
	NWomQidBg1b2YlgJxdYY2woNwZHJ6/x/QyZghcdjPqjb9ys+VYgC7ainZW9YeUv7NAJNy4luydR
	IhLVEtofXy5JbB5ItSP0GhgJzwmGQqtpq0cDhBurXeHt/18nURhVNH0c4RjHvpS/IYbV1IBwcbc
	cZCo220RzBrszj4HOTDqC5iSXTBqAp1YVHk0KFnzvzRevivRGrwi03uCsaMR+RrxKZCEpF/rlF7
	R3/wqrzBZd7ReapauzGBbxnicbPraCuDqEg5MrkaJM+JmuobJH8cImp/GY2DPZZBbbGkmsqVa+D
	1Tb+8OO4ZM3Olgiz6CTLmonGBbJ/6ebNhxMmKxsGW3Urrv2lazZxKFLTxhp1qlAbvNJPIC3TN6O
	m8FsvpxEUuXXirfZvKBcv60OQaEdJju8bOSr/AsoQT9dhH6TyABrcZ02nLFD9KI1VDFJHGpQC2t
	G7emKMlg7lHM2XOmhWSQ9AH9Uj+gDVoPojU8LnOM2TIi9kL51ooDrPZNVJLK63a/ejPDmApdNJV
	k+QoOldFh
X-Received: by 2002:a05:600c:8b11:b0:4a1:df52:3e36 with SMTP id 5b1f17b1804b1-4bb8881d194mr915343365e9.27.1796323620697;
        Thu, 03 Dec 2026 10:47:00 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b? ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb90655f5asm870082355e9.1.2026.12.03.10.46.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 10:47:00 -0800 (PST)
Message-ID: <16a5430d-592f-48f7-9625-12ae53d75450@linaro.org>
Date: Thu, 3 Dec 2026 19:46:58 +0100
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
From: Neil Armstrong <neil.armstrong@linaro.org>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v6 02/13] dt-bindings: soc: amlogic: meson-gx-hhi-sysctrl:
 Add #phy-cells
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-kernel-dev@aliel.fr, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org,
 dri-devel@lists.freedesktop.org, linux-pm@vger.kernel.org
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
 <20261201-meson-drm-create-hdmitx-phy-v6-2-5ccdf57a6cf5@aliel.fr>
 <07f3e282-f83b-4c89-9ec0-6887f63c1882@linaro.org>
 <20261202-rough-furry-bird-6bae58@quoll>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <20261202-rough-furry-bird-6bae58@quoll>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 15:30, Krzysztof Kozlowski wrote:
> On Wed, Dec 02, 2026 at 08:57:33AM +0100, Neil Armstrong wrote:
>> Hi,
>>
>> On 12/1/26 21:12, Ronald Claveau via B4 Relay wrote:
>>> From: Ronald Claveau <linux-kernel-dev@aliel.fr>
>>>
>>> The HDMI TX PHY found on GXBB, GXL, GXM and G12A SoCs is controlled
>>> through registers of the HHI system controller and has no resources of
>>> its own. Instead of describing it as a child node, let the HHI system
>>> controller act as the PHY provider, so that the HDMI TX controller can
>>> reference it with "phys = <&sysctrl>". The PHY itself is instantiated
>>> by the meson-gx-hhi-sysctrl driver as an auxiliary device.
>>>
>>> Add the "#phy-cells" property (const 0) and forbid it for the other
>>> system controller variants. Add it to the example.
>>>
>>> The HDMI TX PHY registers differ between SoC families, so the driver
>>> needs to know which family it is running on. Add SoC-specific
>>> compatibles (amlogic,meson-gxbb-hhi-sysctrl, amlogic,meson-gxl-hhi-sysctrl,
>>> amlogic,meson-g12a-hhi-sysctrl) to select the PHY variant.
>>
>> There's multiple PHYs in the HHI register zone, you can't consider the HHI zone
>> exposes an HDMI PHY and keep the dsi phy subnodes.
> 
> Heh, bindings should be rather complete so we see entire picture... but
> there is a phy already, so what is that for? DSI phys you speak of?

HDMI, DSI and CSI phy

> 
> 
>>
>> I disagree with Rob, the HDMI phy subnode is a continuity of the
>> actual bindings design, the current solution is wrong.
> 
> The existing phy subnode is wrong, because it has no resources.

Well, it's here already

> 
>>
>> In subtance, HHI is a "system configuration register zone" which is
>> mix of registers for core system functions like clocks, power domains,
> 
> And mix of registers means it is not a separate, dedicated and re-usable
> device. If it was a device re-usable among different blocks/SoCs, then
> it would have a fixed/constrained reosurces like reg. There is plenty of
> such examples in case of PMICs (which are also modelled as MFD): they
> consist of main regulator function and RTC/32khz clocks often on their
> own I2C address.
> 
> If your addressing is mixed up with parent and you have no single other
> resource, then IT IS the parent device.
> 
> 
>> DSI analog PHY, HDMI phy (and plenty of other core registers).
>>
>> As of today, the bindings is:
>>
>> hhi: system-controller@0 {
>> 	compatible = "amlogic,meson-gx-hhi-sysctrl", "simple-mfd", "syscon";
>> 	reg = <0 0 0 0x400>;
>>
>> 	clkc: clock-controller {
>> 		compatible = "amlogic,g12a-clkc";
>> 		#clock-cells = <1>;
>> 		...
>> 	};
>>
>> 	pwrc: power-controller {
>> 		compatible = "amlogic,meson-g12a-pwrc";
>> 		#power-domain-cells = <1>;
>> 		...
>> 	};
>>
>> 	mipi_analog_dphy: phy {
>> 		compatible = "amlogic,g12a-mipi-dphy-analog";
>> 		#phy-cells = <0>;
>> 		...
> 
> Nothing more for the phy, at least according to DTS example.

Can you elaborate ?

> 
> Best regards,
> Krzysztof

