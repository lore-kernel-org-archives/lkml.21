Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747424;
	b=LdpcX6TOdj33km1yUtEppPzD907DVb4VtRDsPX2kOe6G+nk+YwPWAOw7cfnIs+Zi2Sv2
	 YlKNonVcq6mGeeEOG9JswKfIUljpyMc7wy9+Snzkxf1MztkQigN7/hbdeUEwt6NY7gzAv
	 zoCeySgDtWPnmCdFCydaKA6RV0ai1+SHn7ni7dCVoO5cP2Lz6gewNfksDoBbqPN8OgdAJ
	 IS/WZsAPlMaSrGIzFgXr/fXdjcyecCosABi62IW7iXkotKUg+hYF6+DYXUPgXBndWQqj7
	 sYoaNVXaxUz+YfwU8QvrsBGAV8ZE2BW6TmgkHntV2lx6TvrF9MWCd4EKlLLbhQ07ncA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=SYUzFSQski828FNustkrDB6qGfqwB792NERMtLs/0nc=;
	b=YdlT/eFeVRfeBsk1hhtgGa40MrqCxShOd3LO+Bs5KdFn80INbWZUtLb/2zMOOT+6CwPU
	 FRR/w08LTeKCyTgjKUOXh4sdsNF/OGgsqyvJNbYNwAvZx5Wn4/MaKJPHKx1h+4330C7Jo
	 fiYrn6LJ5YCQONM5pj+aTgFmzZm21mQvworNy4KvbtKGmU1qY25ALbC14DLMaRV7tQ1Ui
	 Z+klQfNgxUHBndag7ykD1xsRRJTktW1nnrSuFlFxhjDocMqekmtGxfYl8HKq/+DRTp5G6
	 6SJSQX7u7gl+pwztzwEDig38c0WXgAedFY0vylW42MhqM7QJLAXWBLMYqQjiy5di8aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RzrBuiCy;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6C4D606A334
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:30:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6C4D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RzrBuiCy
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc0b0c5eefso5701085e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:30:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796747422; x=1797352222; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SYUzFSQski828FNustkrDB6qGfqwB792NERMtLs/0nc=;
        b=RzrBuiCyY7HNa1U8HxluER4wekH5R9j97YNX40a4LX97xFBQmFeCzS6vmas2h+8+6T
         13ouFRiolPBpMg9sH9eo6wflRzPflX/m0AVQLD0ARTxPhiZ0FSvMNVV/hPLfMwYczoix
         XA2W8Gu7R9BElCj3j6RzE5+m+yXMt/udf4VEhIIQJLHOHRj4ypIqfJNE9KfXz8PPu6R1
         +WOrn0o5wAc4/aefpKzeDAQCKBPEqkDEQBCaGuvHIOWUvfPSRRAo71gw01ZnwtLeV70j
         eH8oLKxTiLgPVocrFUYu1/EZdetc8XHuB8KyeDiEOH/tFf3ENaV+7y6s0pw8Shc5rbh8
         Hjkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747422; x=1797352222;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SYUzFSQski828FNustkrDB6qGfqwB792NERMtLs/0nc=;
        b=0IGRZbvQevXoxO7fsRlDRrrwPj51LPzYYFvrfpfCW/DSonYQCw1h0SoH2MgccYSqHZ
         eSutz4WUIb0TmYHZjb75doWD70hPd0p7SDy4RaG32EboVZoi9jt7tV9YuQmlW3KkSRhi
         xdHToaq+pzrdZ6sZkbXfZIfeI2dsn94CG/97bevGxawhWi6AL7T8JeOJaTkxQTkDVj7c
         YbY9Le47n7HkDtNtuW8pmh4FDt4wzxpEz2EOdkIHoU0lEgF4gHTFCWwXzDFQFpEvwEoz
         0KvRQEPMc6JwkyVX/krYM64vBQj1/wE2PBpFl51eBz2rFQXx9/adKEikQxqMbXtitoN0
         +QMg==
X-Forwarded-Encrypted: i=1; AL+hErFgmanhiUPGO0V1aNsOjce+7apbf+nznHhiDNVlN+z8IK1mznKzFhGWh+gA5OsAb34z5H/8V012WejRUXo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+6B6ZnVa0O56Kg0B+ZdAIprmKQZtfcJRub5gZB99lXtqgfAu6S
	2uQP64wF4tmgNMp/thDY8gXkErzUomaroG8IQNee8FXZBC6mUQuPVz5+26OdqX0foUU=
X-Gm-Gg: AZFdTZcZ/xIRRYAPcE7OsqamXVZ1SVLNWhpz0lPXjPotpOEs69nxAgZlzEnqhrRw5bj
	CHGTsE4dHS1FoHrELQtPBneTUww7kSPwM9Uzpx2k6tYDVQEGHtZHpeGXt1FCLw10JAZGxjjfvtp
	Ey8eZbSRmtnSFH703J2EpRgdQLNbbr+kAGRCbtFcrvUXTnd8jVt1x8grSPcBwHcnjmEwgcTsn8w
	INxkeLPDDEKyBlnLyvTZBREibnpq2ZKWIShr3RUPVUWvykvD5WWZ9JO8qPQ/1KgHgNjvA4FbsrE
	xSPw9KdtgIa4qt0cxWzCU66fEtsT8PnIRkgk8ZKGa62qw+8FYuXeqMgXVlT3uL2eoQ10ACfqrbB
	qjqUIYT6HX+Qt4otJVsll9Le/1YK5GcHOi1k9ZNGqlINZEX/DIBXA+YYaDIMqjj+/lYUqaqbbTl
	Rv1VApVV+11CjjsjSzvUevuVcKxnJmGwBngLhj5gVykxXoH8lOrSEJw3gef0RpeC0o/g+0bu6+2
	OgRHPXC7Bok3ShLGzPNppczMFN5uhu8vTzNhm6746LUMmB47eU2o0V6+ldNYJqdxxChxRG4i679
	Ky+153v+IdYLxT7m+3hzyj6ZBmEBoYMrXF56R2lowyBWu2c/ye/UT1NpVKFwnRWSwZiKiFVip0e
	IswAca19T
X-Received: by 2002:a05:600d:82e1:b0:4bb:6a5a:7824 with SMTP id 5b1f17b1804b1-4bbeb8eece0mr307303495e9.30.1796747408638;
        Tue, 08 Dec 2026 08:30:08 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:9658:bcbe:d2cc:2ab5? ([2a01:e0a:106d:1080:9658:bcbe:d2cc:2ab5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bd2e70sm82405665e9.8.2026.12.08.08.30.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 08:30:08 -0800 (PST)
Message-ID: <5cdd814f-27d9-4429-8b7e-f022d232a199@linaro.org>
Date: Tue, 8 Dec 2026 17:30:07 +0100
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
Subject: Re: [PATCH] arm64: dts: amlogic: meson-g12b-odroid-n2: use FAST_READ
 for the SPI NOR
To: iav@iav.lv, Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261207-b4-n2-spi-nor-fast-read-v1-1-43ca235e658c@iav.lv>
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
In-Reply-To: <20261207-b4-n2-spi-nor-fast-read-v1-1-43ca235e658c@iav.lv>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 19:04, Igor Velkov via B4 Relay wrote:
> From: Igor Velkov <iav@iav.lv>
> 
> The MX25U6435F is rated for 104 MHz with FAST_READ (0Bh) but 50 MHz
> with READ (03h). The node asks for 104 MHz without m25p,fast-read, so
> the SPI NOR core reads with 03h above its rating: on ODROID-N2+ at
> 111 MHz, 36 of 50 4 KiB blocks read back wrong.
> 
> Set m25p,fast-read. 0Bh read 200 of 200 blocks correctly at both
> 111 MHz and 74 MHz, the rate spifc picks once its divider rounds up.
> 
> Fixes: a084eaf3096c ("arm64: dts: meson-g12b-odroid-n2: add SPIFC controller node")
> Signed-off-by: Igor Velkov <iav@iav.lv>
> ---
> Tested with an overlay enabling spifc (eMMC at 4 bits, SW1 at SPI).
> Divider fix: e547ac8cabe6, spi for-7.5. 03h at 74 MHz also passed but
> exceeds its 50 MHz rating.
> ---
>   arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2.dtsi | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2.dtsi b/arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2.dtsi
> index edb7ed6b0ec0..ada12e5ae0c3 100644
> --- a/arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2.dtsi
> @@ -300,6 +300,7 @@ mx25u64: flash@0 {
>   		compatible = "mxicy,mx25u6435f", "jedec,spi-nor";
>   		reg = <0>;
>   		spi-max-frequency = <104000000>;
> +		m25p,fast-read;
>   	};
>   };
>   
> 
> ---
> base-commit: 49db8ad2807a09ca535c26eaac1b4dfe13b8db9f
> change-id: 20261207-b4-n2-spi-nor-fast-read-946abf21a9c3
> 
> Best regards,

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
