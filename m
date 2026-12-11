Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976455;
	b=4W94plPwELAP3qLM6rbqPusCYTI5WT4SDUZlhbhTcfVS1G0FMR+fnKMmfZQ7e2wGKRxb
	 /OeFA69KebCoc+k2kLcCrT7RopxtSSuQUrpol9RrjdA7l0RbXXKaFyKPlNel7ZxLr1BjU
	 rEsSoGBlaJZe4d/THkJZP4tuSO6K8975hYSXFPNOGYw1ATNylowrYDpYEOLpZ3axvdpYm
	 6bgqgZAC7bEF0/pQDuSBFfGc/KJ/ycYKi9kzJz7FTYiZaxqXa/QBGOlIwsKvlZG0iDdQT
	 WXVUyOdy6A3jpTbA0VkCImXyX3Fy5WNFWq7uMbxQFdQ77qLrqw1FX+S0eAxNoP5ihmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=UUO0KdmOXAwQoJEeMKT+VQTpVJ6hhF1SfB5kasVzsFw=;
	b=oWl6NTm5z8IJMey3cuHHRqU1pfumuIfeoDS4juoflwCvdGjEyOWkS0oZS1nfeANSJr86
	 T1EAqb7an+j7Jcon8CPHj0KmH3HDImK5SWQZ/B+MiCtHWi54mBfuklOqLy4U3pbiZjXBi
	 8G0E7WytwCYuu/tAD53pzFZRFKHAutASraTRlxoMvUHrz749KDj1dAx6SevrwgAY9Ozua
	 uZHre7/A7du+/SCBLmVnXqxQHQeVkGjkft7yin1PVapiK2KXMmCg10mEvveaOVHvBq48h
	 /yf+U2byiFr5AMR0AXZIn6ZlxyiE9jXg3p0uCPFEke1v7mCjfM/XHx+uT7BrSwH/04A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SHYYTjEQ;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2572606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:07:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2572606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SHYYTjEQ
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-492690dd5daso407270f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796976453; x=1797581253; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UUO0KdmOXAwQoJEeMKT+VQTpVJ6hhF1SfB5kasVzsFw=;
        b=SHYYTjEQgpgLRXfVBkx2ivktw3cGCFDFB58cSUy+cmKTU6Y4J2VxHdtlDh8Tztt+2R
         Qi2UbhMwrZYkKO7wspWLltnwxsRG4qGgR1bAI3KUL51Z46n4owrDzBMCdIEi2VLn5e/+
         DsWsLUkG38h0FaSCsaFHpVuHf1xVQ7jRpujO4mtBpN07f7Dr7mDZtDDfpJmyMDzYO43B
         5p23J0J9R7L/bMu2bHtoNQnT8Yyal4cQNHr8VVwJzzeLR1R/FjHC6yknm8Eef9MU20DX
         O7hHuwQ6wZmpc5Ejj2e7EQYlKg8+M/iVx0fbEUIJvM4pSvDWFAnA63DvDfR4EPi8JBgY
         HITA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796976453; x=1797581253;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UUO0KdmOXAwQoJEeMKT+VQTpVJ6hhF1SfB5kasVzsFw=;
        b=qopKKxucHIbVyN8F2w1slzn90QCrd894h+y4CVXKy1NESKEEFKrIbVAfCgK2Am/oBw
         BLgrq3hFFOhL7MzeRZvx1vmFJC97Y6RIcCMOYtC9/VhdPpsFCoNRvSe/aZCvx2Whw93Z
         14JQ5VkWCDWr9tKhaeXGS3H6pKaiXnUrF3qi8x8NpMYLdcC+KehqPAghQJs2F2+/uZvX
         I1biR/zGFce2GaQ0D9SkSa2FqpMC/oKnBl4n7//XdkvrF8BxE0ADfme/O+gj7Tc3Sjtn
         QOhxMEWOBkjA6OuhtpCohqKN7z8iO9Jvpik+XQXwhEN76bVAjiHpBD2nKhbK7H857/O6
         BhCw==
X-Forwarded-Encrypted: i=1; AL+hErGdbcYocsgmMz7Kdv58I5s2MRE+A07GZv8Bh8XbLI0TvLYRaY6Exd7W/WzVEHQ8YaLF95gCw1yk9TNKcHo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfDCc5EfF1RnkutrlcfBV31RXZU+GCgGN3JbYk3CgoY13Se63e
	DQboQpUfuIAwV2Sft3yPPbR+bjmf1BzxTcJFNejpMvjduYDiQgv9lGEOxEySr7fTY/Q=
X-Gm-Gg: AZFdTZf5UFQmj1cBVD8UZmlE47Zi61wpuFtLKSfJqpKUBSL6f22afjwuoJeD2wzeI4f
	AN17T9rDjR4T84Ly03SbNAaC8hHMPudISnZ7FrIXxmn9TeoTqrYx6O0zSE+pyhQAjvnA7AnQIo3
	4K+N7Sr4TO7PlAUSrvUoWYOzERwFsCs9WqTHsr+46HqV2Cc4JFJFHXIaaM2oQQhCuarRyJS6Ry5
	bL2YRmbzMdetWYJLCbXmpKv0eIfwcKVKwbqGycewctzDDWbK1QN/bGyXLLq5YzG7xpZmeGuT1Vn
	GQwvSTrTFcYBNyq611r/m1yTIE9Oy8+yovnVF2+pkUMazP3rHi8TWhhSWhEcBno+nr9kTsKzYB1
	R9+ElmmL2oegUbE0Ayox/QaGO5sw4COqX9BJ3x/dq30n//zi3+5QK5+EAzh6Jl6oyaxdBv0tZ1+
	DBC3FitxKeBdBeWLWFUuR9Db9EVQzemqO/fjrkK2auGmASJ626WUUVb1GBfIjpGhPNeiItOnwRJ
	5fYiIV4S2oNdssWkbemqzF/OmYOKNEY6CNBlVkv9W/Ib7GxZpuoegKQzXJ5V3MMElPbcM+aZLKY
	2ZFMPPWu9T+V0NMUt3ipXZ/Bb6NphnUJpYIhGVdc6TzrVeNfHQYgnmHjAsojohv8QZ2i+Xw352x
	cFfqSYoWX68340C0607oJ72BdXAubbA==
X-Received: by 2002:a05:6000:2992:20b0:48e:b62:d133 with SMTP id ffacd0b85a97d-4e339d66508mr1927450f8f.5.1796976452688;
        Fri, 11 Dec 2026 00:07:32 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:4f13:b985:acb:4d4c? ([2a01:e0a:106d:1080:4f13:b985:acb:4d4c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f6ee118sm3253081f8f.8.2026.12.11.00.07.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:07:32 -0800 (PST)
Message-ID: <a6c1ac3f-dd4c-45e7-aa33-c0863e185dea@linaro.org>
Date: Fri, 11 Dec 2026 09:07:30 +0100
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
Subject: Re: [PATCH v3 0/4] Describe the Amlogic S7 clock controllers
To: Carlo Caione <ccaione@baylibre.com>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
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
In-Reply-To: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 08:54, Carlo Caione wrote:
> The S7 clocks come from the firmware, over SCMI, and from the PLL and
> peripherals clock controllers. Add the SCMI node and the two clock
> controllers to the S7 device tree.
> 
> This series depends on the S7 clock controllers series [1], which adds
> the bindings and clock IDs used here. Jerome applied it to clk-amlogic.
> 
> [1] https://lore.kernel.org/all/20261120-upstream-s7-clk-v2-0-856cece3b9f2@baylibre.com/
> 
> ---
> Changes in v3:
> - Add a patch pointing the UART B pclk to CLKID_SYS_UART_B, its bus
>    clock gate, instead of the crystal, so that the gate has a user once
>    the peripherals clock controller is described.
> - Link to v2: https://patch.msgid.link/20261210-upstream-s7-clk-dt-v2-0-1b6840d5905d@baylibre.com
> 
> Changes in v2:
> - Prefix all the SCMI clock IDs with CLKID_SCMI_, so that they can't
>    clash with the clock controller IDs of the same name (e.g. PWM_G to
>    PWM_J are peripherals clock IDs on other Amlogic SoCs). The values
>    don't change, and neither does the DTB.
> - Link to v1: https://patch.msgid.link/20261123-upstream-s7-clk-dt-v1-0-95f46d67d8b4@baylibre.com
> 
> ---
> Carlo Caione (4):
>        arm64: dts: amlogic: s7: add the SCMI firmware node
>        arm64: dts: amlogic: s7: add the PLL clock controller
>        arm64: dts: amlogic: s7: add the peripherals clock controller
>        arm64: dts: amlogic: s7: use the real UART B pclk
> 
>   arch/arm64/boot/dts/amlogic/amlogic-s7-scmi-clk.h | 27 ++++++++
>   arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi       | 83 ++++++++++++++++++++++-
>   2 files changed, 109 insertions(+), 1 deletion(-)
> ---
> base-commit: 49db8ad2807a09ca535c26eaac1b4dfe13b8db9f
> change-id: 20261028-upstream-s7-clk-dt-f5b25465e9ec
> prerequisite-change-id: 20261026-upstream-s7-clk-3fbe6f33652d:v2
> prerequisite-patch-id: 9ce04eba818962dbb245b10f1709937eb8054600
> prerequisite-patch-id: a02fe1ec065748194293c458aae0bd6f6e7f152d
> prerequisite-patch-id: c04475f82637c268ace81e969b67c159a1b0ff4a
> prerequisite-patch-id: 8b60ed5e40d0bda09cc368292cdd7cffc621fd8d
> prerequisite-patch-id: 7e4acbe8258ab4bf7b5bfcaa0c7b764b011d8105
> prerequisite-patch-id: b9efe5d77d21ce83acca108e1050c5ae1dfe9701
> 
> Best regards,
> --
> Carlo Caione <ccaione@baylibre.com>

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
