Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797841345;
	b=URGna0YBAqTzC+WBnH/UzJheDAPVScUKw6Q028/LYDbwjHxOGieJ/2xOeHETdLE4q/BK
	 MVk1wHN4N5lD+BLRJl9Y0PZD1jAT7NQALy/K0VEPZ6lo6p32lh1m7uqE/Jpn9E9tSCD+D
	 hQc1A/Ckrvw5ZjD/MrGo3QciCKTf1C4VrR0EQnkSIkICqJspGQmtkGS4gTGP33+gOR+ia
	 BvgiVv9S56mR6+9fXfEIQr2c45YL5n7QEMgZOkOmCkB7pNKAV0wyRbe3ieKAY6N6m7Sle
	 tC+gjkMwL2E+sf/1CMWAzhBIRNZVfFxZhM/tRH3+Yn/4q02Jn7vQF3tg8N2Hi/oAzIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=rJKc6DrIRjOsKqkTYWHJp2oden6LJTdvXEHLCWxqS7g=;
	b=rl9EP0ejdNPHisjg/tmzYG3Q7Ulp8wpXhyeY0Qn16iMri/zMFBA9OMWSrtv9s8zg5D2Q
	 nMtSGIA1JvS4x/gyp4pGA7ZaPyzjli46ekWYR6TzJVF+wW4DQBMNjUDvcEty9Fn+OVHJF
	 EJflaMwmsemKQ3148Q5ZAZvYdDT1qIyHkC4qrdmws6Em7/E0heKnvGSp+gAeaVMubmxIy
	 UtsSabTfBVDvTseKprDumjTG0wgtAXalMrDBxnUk6FGLK3jPzfiBivQyNbYvn1LvjCHDI
	 PY5mTjppeY8Nc501mEwtdUkeL5FUpQq0d/sxC8hGlHowruVOGAYi11AqtRpWHKgEqgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GtGdtx48;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D877606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:22:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D877606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GtGdtx48
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so438167f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 00:22:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797841344; x=1798446144; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rJKc6DrIRjOsKqkTYWHJp2oden6LJTdvXEHLCWxqS7g=;
        b=GtGdtx48HotjseZ5/Jud4cm7HB2RP+yS7HaE5wWN5fw4B1/4uPGQQ1tQc2p8PgHyxF
         gpP7wbtpxrM4fQt6kNhAyYTKZ3VagD1/8Osp9CddW8s+ol+8NUIbJBVXqygEgD99mXpJ
         3BXpTl3W9vsFMJeKGksWE/HeZAQsxm9c9g4AZFzx5TLIhaeg/GrIW1DsP39IrhqSUi8t
         Zai8VayH4rYpx36atL0rhT0jO1O4I4Dxgcsz/Tfv+gXE/KFTDSThw1bQoy6LRFd4Ham3
         UdhzYKKHuDEamxUsHfRPd5nn3E/938pNCuAgoFSXql7/uodY+FIDOmEyggdxhyppqfbI
         L/zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797841344; x=1798446144;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rJKc6DrIRjOsKqkTYWHJp2oden6LJTdvXEHLCWxqS7g=;
        b=eZWGhWkPr4L8ZGuVC6P3x1DIh0WKepRIlA968+/kayASd8/YMjbWxl+ZrOH98TFVqH
         SZFufWe7OSMOQ6rCwIiCv18XHarEMPIfGNJw9E5fr18xXCRStF+SE2T2N1QUy2WP9vXc
         lhIK6GJ7GQVy29Qdw3b4Xqdvjyn52c2U4wk4YvqFK2+pEywKvUGoIaFW6W3nRVK9iuH5
         Hpbj/b0ulkT2Ms+LYEN4aQHrYqG+ep+CqQLRo6cDOzCNhgG0CjUvqu5lUdzhNxO1QzF/
         cMTNaeSzZwHPDBXjw1nqWcEkcMBKqg3OzfYVvEFdd6naZ+pWH3i47G4hym+u2Uyb+5SX
         GUpQ==
X-Forwarded-Encrypted: i=1; AL+hErEmm6/Vi4531bKjFVBmrHQFSS5xJCmFiRYtu4+gPj2tSGKI78ZyrmI2jzoxnQCzfPXNC66aSBK5OIwqi6Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNb2yWvFEuEDPz/FWOlQe2Ca8+FImaavXxlSk+mD6wHCxQ7Wu9
	wIskXQj3ErH/hK/pXDagVrMVqFtYIQ2D1fgADrgdNulydI0j6vhNBjbgnxj9kmUSBcA=
X-Gm-Gg: AZFdTZdnyu9O+uXEPgg/gnElIe7WgeSYhDHE36k61e1Ur/8a55Ln8xsPIP2MPuMNXSa
	UnCExXuKbiNyt4aWcV3QWmODCvEXXho3c2KO7OvWJoL1kyHDzmZiz5vc6UVMEDsyEPrZLWRP/mr
	Mt51GTSzt7d0/rqwR0kKwL0MdCOTUa6DcEW+dILoODYRfIw7S0Wdv6wPzSw4SmaKP8IGkDzfG7b
	oT30EWTPfudpSceEOry6Ax94sO1IXwDQwvCMx6I/HKoHz7BMMH9j5C1m/tmer+qgTepsn7xEqdI
	X4g1oo8RHQvOYnDiPJYblJkXyQmdjC+fUEOfjQcufbliy9b3HRSWgc94oswmcp7kAg82GGmV/Ay
	+5JFj4KDDCiWyWXRvuOK4v3jfq1lqC8TLEDb3QJXLFlPuTuD5Ks5//xKre+hA6ezIMwo21WSGdB
	IYC0bB5ry2ZiZrczY1EMsYzt5cDwhr5ZW43Cfkm1HLwxYUiFFA42UF4cq/cdDIkeTEKBugwwEYg
	iCevA+rJCjI2PE1i3gcU35OKhTxYHFMkoOXVpiKyAZSzI+/D3oc2S86ek/LK63kdPkizOjGT/oC
	i4V5qL6q8mNfXMQpiT+mxGJ5irq4svjrNRtX8xzCvzPerbs27Qo/wxhPWrlGfaYxgpodT67LCRk
	ILR6b7EvZAjiewTfS33yFs5s4j+8=
X-Received: by 2002:a5d:5f50:0:b0:4ec:a50f:faf6 with SMTP id ffacd0b85a97d-4eef4221518mr10337577f8f.6.1797841343469;
        Mon, 21 Dec 2026 00:22:23 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:85d4:5b9c:aaa:9d14? ([2a01:e0a:106d:1080:85d4:5b9c:aaa:9d14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4521088f8f.6.2026.12.21.00.22.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 00:22:23 -0800 (PST)
Message-ID: <2dfa6750-b451-4989-960a-20e7958cc723@linaro.org>
Date: Mon, 21 Dec 2026 09:22:22 +0100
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
Subject: Re: [PATCH 1/2] soc: amlogic: meson-gx-socinfo: Add SC2 and S905X4
To: msingh2127@gmail.com, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Kevin Hilman <khilman@baylibre.com>, Jerome Brunet
 <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261220-sc2-soc-v1-0-0aa7688ec65a@gmail.com>
 <20261220-sc2-soc-v1-1-0aa7688ec65a@gmail.com>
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
In-Reply-To: <20261220-sc2-soc-v1-1-0aa7688ec65a@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/20/26 14:22, Mayank Raut via B4 Relay wrote:
> From: Mayank Raut <msingh2127@gmail.com>
> 
> Add the SC2 SoC family (major id 0x32) and its S905X4 package
> (package id 0x2), as reported by the chip: "Revision 32:d (2:a)".
> 
> Signed-off-by: Mayank Raut <msingh2127@gmail.com>
> ---
>   drivers/soc/amlogic/meson-gx-socinfo.c | 2 ++
>   1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/soc/amlogic/meson-gx-socinfo.c b/drivers/soc/amlogic/meson-gx-socinfo.c
> index c20f685e56f9..5e85690c60a6 100644
> --- a/drivers/soc/amlogic/meson-gx-socinfo.c
> +++ b/drivers/soc/amlogic/meson-gx-socinfo.c
> @@ -41,6 +41,7 @@ static const struct meson_gx_soc_id {
>   	{ "G12B", 0x29 },
>   	{ "SM1", 0x2b },
>   	{ "A1", 0x2c },
> +	{ "SC2", 0x32 },
>   	{ "T7", 0x36 },
>   	{ "S4", 0x37 },
>   	{ "A5", 0x3c },
> @@ -84,6 +85,7 @@ static const struct meson_gx_package_id {
>   	{ "S905X3", 0x2b, 0x10, 0x3f },
>   	{ "S905D3", 0x2b, 0x30, 0x3f },
>   	{ "A113L", 0x2c, 0x0, 0xf8 },
> +	{ "S905X4", 0x32, 0x2, 0xf },
>   	{ "S805X2", 0x37, 0x2, 0xf },
>   	{ "S905Y4", 0x37, 0x3, 0xf },
>   	{ "C308L", 0x3d, 0x1, 0xf },
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
