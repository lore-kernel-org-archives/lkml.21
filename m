Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918236;
	b=XRDJH12OadQFLDVmmYvEv4lCZIsb3Zy/ikt36/CQVz49MFc4ywymtgDbwQikdd7M1Tqr
	 HxIR7Tt0ibQG3J6hLYX7VngfTQg7ERbQ/Xf0/H2AsOw/HtNSHacKSKR5kTJOhST9OmA6G
	 84PIA+1qfKSzKYIw2CN1aCeqEcykyswjQHGgp5aT29+QH2YXeXHU6OaAgD9cyeGk0Iyid
	 HXZ3u8T/KSZIpFy5M9ODIBwIjwqDHmAHUCD/NEBKQIctIIxq4iOa/6ogURED1li+FN7Y4
	 BkJbhwyk215p6X9GtNttUWQMJlt5ZF+zY5m6CQfHae0qlY99ay6l/rC/8dbsbqkyidA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=JkPGnkKNbj8lwvTbzFvfCppkeCLTIUu3Jrjz0aX4O+4=;
	b=lltfvKwOaymiJAG8f2aDWFdxZ4jjPB2i7aPOGQ6LzlJzcw+Ty5Ax50yPH1vH2XgNCFzH
	 hA7YwYNN4wYZ7SKifWfmcQiu46fJgkWUeRHYuMvqiPdcM+HmpXF540y5v8acc9511n+n0
	 wKoiUViIMc6w8n9TOCWqQ+rs2rkzdzsum9+UgnOxyDJlZj0GhDcKWRUXm+lw1DMIVwos6
	 HWL+Z9SLQ4Z/FkvK5TWxw7u5kFJBcjtyMmvY4VbcjDzkL7+0Nl2KeGNVSqjJouiHAm/F/
	 OVgrrHngZfBZOZxAeoG77xlrWkdporFDnwOnSZDOuIf7Hv9qm0FY2HDtbEGIYyYp7bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EEXapJDK;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AFDA606A331
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:57:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AFDA606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EEXapJDK
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48e09aa5264so477463f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:57:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796918234; x=1797523034; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JkPGnkKNbj8lwvTbzFvfCppkeCLTIUu3Jrjz0aX4O+4=;
        b=EEXapJDKyUS+zltN1yE1NoCuOt+s+G2iJ8ZGDsxE+R2e0341R5qeSeo0kRGAtfkEtp
         zMHNXghA0hzvuzuqV6aEr9OWRxYKZFWqy0J1HoTRT64LejcMzGb3gLxMp2aMi48TqBW6
         EeBEOkkcpFbZkvJw7wbV+VFewgGnsrPMCKroiZ6oW3k9k2UGdb8Kgu1GpwtazAkdP74O
         UeJB4X+9S2DyQ1culpOesO8wK7ZXmpE5Ye07tzhDHWRL58atodBqG6e8AyUHhOl0Wz9w
         6DMpe71LOeLDBs+7n5CLkMLwPQkIlxKMnH32kov6bvxO8LSnLSP5P/hSMDQUbitDT1+/
         xnXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918234; x=1797523034;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JkPGnkKNbj8lwvTbzFvfCppkeCLTIUu3Jrjz0aX4O+4=;
        b=CDhbTgytHnXqGbLWHLlVxVGENI3YOf0nc924N41fYDweo/eyBWj/97/W5kjBtVZ1NL
         ldFW41+Uzk1W+i/TodTBJkXjcWMSbXMF40ineDKQmyHaMbN5sFDnYmM5FUbaeeshl+YV
         Wg2/HGGpNCT6uLja/cclelHY9zdC18LKVeiap4G1UrqIM4gL1rrPqB0znnUZMjjwNizr
         XTguAPn8PVw118l+XG+7Nwf9MoctvZq9EVB+b7wxL7DAwPP/KNnHWiX9J2RVBD3Vy5lS
         tvmRADD0OcbZdfOtLcQ1IRScKfFr2dUr1XV6/HxBCoG584ivrrWDGAsmhRbacKnWWYdi
         FDOw==
X-Forwarded-Encrypted: i=1; AL+hErE5wZlR78XJAIubNcOAIJdNh0tGnjgnRmj+gtnHw3FmzqQsbJQEHFoJtkp5bHl7xkq9XOHC7qB2AuPXpss=@vger.kernel.org
X-Gm-Message-State: AB4q+uFF0/0JoPzrLm9mUAofVx57Fk0fYrsGJXpoYpFCNMwasyplTux0
	deOpAYzTfZfR1L9EUxzSEn2YuSZC2cnzRa93DDC/aLKg1+qfYXB/168krtMcn4I2hA8=
X-Gm-Gg: AZFdTZeCQDgZsRKLmzyUJrS5YEhc+UP5kLg8B3Pd4rrJR/773wI8cEQaw1M7V7gp3mR
	IUeNQqcnmubtsxREw8KBT0voNtsUhFnoE9lHLk/laTPc2WqRDszzTj2XZwckJU1s9G1vd68PYK+
	gjw6UTukkO3FJAZSJfZzG06Zl8Fhe4FF86PSHiZ1oa/nrfnSts0uiyqgp8q4AJXzTb1WGlZsJyG
	35JSTsQKqrivg6GM09p1sABsEKWHf/Fu1RPnnGoCQ36gWrwUcWuOf1HpTZExXYTxJNFhMN11VEj
	Jcv3veBq6cfAkrhV8qUEDFwpsRBYAFWzkUfz5J4ZQsErrg3gN08oYP7q6OP7sdhqRZ8P+Na5OrA
	l31I+WEisHcjqp8QdySxvAqA7n7aWsNcSRFnPK09iGyg6lVOUFk67FKw2L/dWb4++6Yf/0dVHOJ
	CR9atknPxHtw5XKfvwVZSRQILXkWDUj2gZohApiDlQMU8p+G/vGvH+uXkBLTBOGEq12UwqpvvOL
	P3iWAjP/5wzlIScrVW9Aa1vLvBTBx9XFhD0OVDRAMau2imn4rVK12Fjwdot8D4xQKPNLCi6zdDQ
	nLpgtDmuYwd/E+z0iCPSd5tuYkQF3AKYtt/I62dR0W2Ibnyqr4Y0dB4Xzz1i70i5A/dtBhxQb3X
	L36XjZVQm
X-Received: by 2002:a05:6000:40c8:b0:498:1a65:50ce with SMTP id ffacd0b85a97d-4e0466ffd73mr11896460f8f.22.1796918234342;
        Thu, 10 Dec 2026 07:57:14 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:89c4:c895:3c9d:1268? ([2a01:e0a:106d:1080:89c4:c895:3c9d:1268])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e028671642sm13216490f8f.26.2026.12.10.07.57.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:57:13 -0800 (PST)
Message-ID: <992b2937-3f50-44aa-b2af-0948c0d091e1@linaro.org>
Date: Thu, 10 Dec 2026 16:57:12 +0100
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
Subject: Re: [PATCH 1/2] arm64: dts: qcom: sm8650-valve-deckard: Add the
 MAX34417 nodes
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261210-topic-sm8650-deckard-iio-max34417-v1-0-602e53b62f57@linaro.org>
 <20261210-topic-sm8650-deckard-iio-max34417-v1-1-602e53b62f57@linaro.org>
 <9b172276-d2a6-45a8-b187-95fc7ef2d6f5@oss.qualcomm.com>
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
In-Reply-To: <9b172276-d2a6-45a8-b187-95fc7ef2d6f5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 16:56, Konrad Dybcio wrote:
> On 12/10/26 3:56 PM, Neil Armstrong wrote:
>> Add the 3 MAX34417 Power Accumulator used to monitor the major
>> power lanes of the Deckard headset.
> 
> Are they present on all hw revisions? Usually vendors shed them
> in MP

Yes in all revisions

> 
> [...]
> 
>> +	sensor@10 {
>> +		compatible = "adi,max34417";
>> +		reg = <0x10>;
>> +
>> +		#address-cells = <1>;
>> +		#size-cells = <0>;
>> +
>> +		vdd-supply = <&vreg_l2b_3p0>;
>> +		vio-supply = <&vreg_l15b_1p8>;
> 
> nit: please put the cells propertes after the supplies
> 
> and please order the sensor nodes by i2c address (so above the
> eeprom) lgtm otherwise

Ack

Thanks,
Neil

> 
> Konrad

