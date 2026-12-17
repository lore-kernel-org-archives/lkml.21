Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501623;
	b=E7abTe9f4pzGIg6INOVAR4vN/dsB29Ro/Os69oEoN90xfuvn1hI+lnrK+JV6d8QIm+X/
	 pA6KTE1VZiGBvF8lWuPFdMRX4zvm3BAYfJXqr5dBm3Tm2EOEGL4Fh7MgIR7+SzFwmcI+d
	 rxD0t3um5D/oAIFhfXnfwL15Tw2QD+hoIKRyO5bA0Zon14NX+674IEDnRiKn/qH5xYvcE
	 vqFZyru9/izKewVGUGbFZwsMfFH2aMgGeOMo0ellWR9XY9RbdzMgjn9eE13JfWEVF2R/C
	 VEeYmij2f/hC6kKK68sHvT0VOWJq4YL3ug3O3gwQLytnDXOWuMnRdd8dMIb9OehjzyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Ladl3GmuEXRHlRGWC3zpZrYFaUrHQ9bLO85gCjLECcU=;
	b=pH8qaVvP/LaKER+hkV8+fBiIFtUmqIA6fikeuoQDN2QEEUZrtV8E3sRfxJLgTZQmNtNK
	 LBQKFUdRo3p/gq2LimZKuF877sdyZ31VejCvPsiVOr8BAdbD7h/Edh6x+2/Xzxa2WOITY
	 l/vtDzBlGKy0IKevRmGkBqt6um/mgz3GG6ZjzWrm3GLPX2Xyfemwl0a4zktqYCCDxAhUH
	 +Km6Rgfrc1KZRR4NQhQ6iH6KkgabLtU/sZB/xTm3S9cRRmkubngNoGoPAGcFTa21ydqkB
	 4KvsfoBafyWU8dvbN68LDSbAt9yTciIW/Ge/kdgQgNgpP54FyWGxw555IlR9pWkNEIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GBR3OtNM;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 182F9606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 182F9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GBR3OtNM
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso627885f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:00:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797501621; x=1798106421; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ladl3GmuEXRHlRGWC3zpZrYFaUrHQ9bLO85gCjLECcU=;
        b=GBR3OtNM+ArampAz0e4Y4YAEYqnChZRHZB2G8BEcB3ilDGoHwOH7O1Rt8woab2AwpO
         VCW2wH3vbJOxqvEC7RfQrJ7z1q8B1MVZInjLa+wM/ak1NupnHlKSVaM7Eu/LhB9kgMIF
         0cDa+i9rIDE/dUCdKqKPzTJ29YbqY3asWnamsvBXPu0LDuBfzoNFnz9NyHmJaiMrhthx
         5q12Lih3Ot9WuvJNYgZcb7pBL3qexjXh0Vf9EIbpGABb7NLuLBahMhYgt4rks8dGhqWA
         zBjFOD5KEL4J5IESEqb44ULJYWq+ws0ZuuSCiITE7nOa4mR3CQFdtBO8A11rEGVi1KMd
         A+LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501621; x=1798106421;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ladl3GmuEXRHlRGWC3zpZrYFaUrHQ9bLO85gCjLECcU=;
        b=MoPb8UcPUPJNY/BrL3vH6tjPpFxJSTWBhYI2pQbkEunbws09Ul76rMqBhs22wGimVN
         qX+gwTimGl5ElzB2S25aCzE1jqpiqtF25ogo1x2ISsxuSJaLlqVbT0sgp8hak+reiI87
         WkV+hQVr+1xP+gzbZVD/o9bAY1KUSad0zCkNHXFBMI8p430n+eeB8FWeVjxv3eNWctgl
         vz9AvyXNtkYc1807uSi5yKjPywfgUJpfbdHlcSj33QOydYiblKcFXMkE0/MDutrlqs8D
         HUF4BZHUksRRRMInlE1wM9Yfbk6GXKffSH6YJNgxa9aDYAK55d0uU4pNts1suXebVFXP
         LLfQ==
X-Forwarded-Encrypted: i=1; AL+hErHaz5PdXOSOfHBGj9jiLodAN33NhXW941KWvnkx9Mmi7Q6p/j7ezNnv/Gg7lmPMJ/kXNV9wt7ZRPm9990g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVPKOepFrIgODWKRuMQcX2JAqZt+i8RZPNEUBMM8GSJOL6W03m
	7FE2VwUUynP9pGmUU3ybNl2c1OLF9lumqr5cw5DFow474uN50ui7qrE/1Z4DYdZGRNY=
X-Gm-Gg: AZFdTZe1e/mFYEb/OL0BjnDe0zjFMAOoQTrwkM685k88Me0NYwB1rTlKahD8Hktt3Rk
	Mq7qjt1RcOHnHxIW5ZQGJqQanArpmKUZ714G3yLVKs8Vf9jNQ7Z4qxdr5Hrsnsd/pjCEPmzic8D
	kKbvwejTWlSJ4T5tn+Jb4hmppoiq3L+fhlOdBrEG5h9+zfhTUden8XdrvcNsqpURetPOC4Pmo71
	uuVtYGz6jeiNW94h14HDccSA5G6mJ/VUj0oRhdDLJfmq1g2CQrTkT1YRZal9oaq7XFcw3YTNOau
	aG/nViLs6Tl2MT11f7aZ52QA5jwaFG3HjdXv/Dsj7ursvEyHMUc8ZeUqCOgPuKdf7jUK0yqJUSc
	a1cOpidwSWBYzkkSSnwXqNKCNSOwcz20U94V4vRyYj9Ct5BB23Y/S0wURklDrms5qID+A1bvE20
	/m7qQpX+1eAH/N5lOBdxcIUrRkrRV1S7OlP3mk98X6foRBXrsrzhS7y7/u6FFDgaNAaU/1nrbdB
	w+iqikPcUAw0t0jg2M88AqrgeiqC/Ybp3ngZ8HdtW5fUQJvCR5rlaz1J/3T2o8alJSDwRQiw+oL
	w4TRsb7Tq9MBEem0C6DIhZuennCb/J4nKtnWb2mvaaw3n3Co18lh3jxSa1EA+K0qly4/wZegjTl
	nb8f0QuBG5Q7+eLg=
X-Received: by 2002:a05:6000:29d5:b0:4eb:4194:3f4d with SMTP id ffacd0b85a97d-4ec1dc6d2a3mr1610730f8f.15.1797501620325;
        Thu, 17 Dec 2026 02:00:20 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:67fa:886d:f506:99b3? ([2a01:e0a:106d:1080:67fa:886d:f506:99b3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e6c73sm12214624f8f.53.2026.12.17.02.00.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:00:19 -0800 (PST)
Message-ID: <80b36cd1-3388-47f8-af20-bb7db594b675@linaro.org>
Date: Thu, 17 Dec 2026 11:00:17 +0100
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
Subject: Re: [PATCH v5 2/2] clk: qcom: add SM8650 LPASS core & audio clock
 controllers
To: Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261214-topic-sm8650-el2-clks-v5-0-02f2fde714b7@linaro.org>
 <20261214-topic-sm8650-el2-clks-v5-2-02f2fde714b7@linaro.org>
 <p7uly5cyijuc4qv7hebai2mfkntjzxfpaaexwuf73nv7safpwf@o5d2zuelxetu>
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
In-Reply-To: <p7uly5cyijuc4qv7hebai2mfkntjzxfpaaexwuf73nv7safpwf@o5d2zuelxetu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

On 12/15/26 13:01, Abel Vesa wrote:
> On 26-12-14 18:44:58, Neil Armstrong wrote:
>> Without the ADSP firmware, the LPASS clocks (MI2S bit clocks, codec
>> macro MCLKs, LPM memory clocks...) must be controlled by Linux.
>>
>> Add drivers for the SM8650 LPASS HM, core, audio and AON clock
>> controllers, the HM, audio and AON controllers. With the audio
>> and AON keeping their iface clock enabled while in use.
>>
>> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> 
> I'm a bit worried about what Sashiko is saying about the CCF
> prepare_lock related ABBA deadlock.

Thanks for the review, I've been analyzing this issues which is
not specific to this driver but all driver using the same pm scheme
and it's not an easy one... I'll try to work on a fix.

> 
> The patch itself looks good to me otherwise, so:
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

