Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517939;
	b=44kH5hHu9Z0bmHQgHohpOIK/De8MzesQTB2CClwRE6dSlHODPTQXVxUDScKEzjLHxe4t
	 S8iS1wFIhUmhIIEckeSFTdTZb7HHEBI5dTsWzKxWZNyZrs1paSohdH3RnbRo2mhECakzy
	 8+qCH2mAI9i6zQIdYUFaQ7rumjTk/xD2BbpQi/M8vu6TF+fONn87zNL+32mXtub+UdtNM
	 x8c1jTUONk76T5p+oUCYAFM8sWzafPs3kJBCtDlPcAHEHirTevle07qEOKAQONCHfqySx
	 JABUJIPNQrKjRvFKlQf9tEGIOBXdtuBXxJQE4mo8uA1+FUbS1H958zBU3wGRbiMSd4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517939;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=zcypmspZOGkQV/G1Bj004fPUTlDFwnQz+xjz2J++tsU=;
	b=bo7PvrZ/R8ZPjNyDMr+zQ5weLZTaNZCKS/aLEt5NcQmmRPSXtYI/3rLVOSPfIuldaWlQ
	 HKbUWv4UPNmc7NbvcNCuaLbpifT3t9ZCAyO9iOsHTQGjzvB5f3SNKqgnOJAanbmysbiCO
	 CN5dKGbbuSkVSqRW2pt5O/klYTHAjG4fksdRGG1KHpz+UZPqo1ujYtzDq1MqYX0YlUlms
	 bAIlS/sCo1w4jFCA2H02l43g/mTKa2qoe4vNUEFVf42VdrQHAMAFCgGSPTbytTHK62IUj
	 Bmxtw/Krlg2NWupq6UC40it2rhjjAKy0FcDLLjyU+/sns8QjfC2xeQGeNHnmjcRgGmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=faJvdKYy;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6754606A336
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:32:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6754606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=faJvdKYy
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso7631455e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:32:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797517937; x=1798122737; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zcypmspZOGkQV/G1Bj004fPUTlDFwnQz+xjz2J++tsU=;
        b=faJvdKYyDJF/mCSyvUoz0t33Mlaun1rBGVKzox0f1m8D5ziU3N/jcLxd73zgI8Ea75
         nViQ4WgW53rYTdz2y0mYyAZwZZW4ckHsGf75OeIikPmxRin5Bh5Seoi+Ul73ruwisrfu
         2c0/RZZ9JBJCzf2JIxJW7oYk6FwVawIKhdB2+FqcYqPp7iC1CYUoUhDHRlk7n7PLVUuN
         ERhgaOcnQCDEK4v+0OnXGFBJt4MXszsoe7U6mRhEmQQBh5Ls/2BrMF6gJqLdRwX2Jlt1
         xsfyfWo4VJSH5BbUkH/WZYr14lOSGh/w0Zl8OZmxX8itscmq2VKMDv+knFMxBz92barm
         yivA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517937; x=1798122737;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zcypmspZOGkQV/G1Bj004fPUTlDFwnQz+xjz2J++tsU=;
        b=LpEPP9/bUuC5A9AQsBC6WVy02ck6VUY4/REHyFMoNEWVzdQol8W2DWLiVCIPXlNbKJ
         RKW+R3vQZ146vDF/JD/ukrbF0P1QyUxTZKLfqLb8+/fo8AiNRS+t550rIBnlHTWSIbDW
         UN+IKjN+9X8nHhgADp5ev5vgy+trDa7eXNP2WA5Q70OabmX1SEvrLGMTnJVhItqeV/B/
         NVPjzt1BYPGs0OcB5Mq9pt/7q9nbBOPL6wB2IhIY2M0gIwZ0M8Yt2UqgVVNr16EOv5h3
         n5sxWNf2lrETBcLDJuEwpPita33TdKguGvw8G4UmzAHt9kr9/SHm04STbb59HBY4S9QQ
         zXzA==
X-Forwarded-Encrypted: i=1; AL+hErGKItXzinsbUkeJVRzaDl5L2DgSDSbH9PGoh06RqcV7ZYggLqxk8FvnJRaxMuLoLC7af3didiRE/7UcPnE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQu8Yu1/8wtAzJdJQMAMhe50rxeMqr7ys87zvXX2Jsf4dYqPuD
	H4EwQ3l0pcDWm6ICSl9UxoLmqL2BFL8K1WLBhz5QcTFfiN+ztguy3PppXN6+NpntQi0=
X-Gm-Gg: AZFdTZeYo3TrHp+xKaphlwjZyX6Rt/AJqlQRyJaNuNXTI56rx4FN8n47y490lC9ggrY
	0rvoYNq3ZFetSNRAFNJTP0aUTkbxNoWicq2Mi1rd5MVptdxWayp159EsIC2DRmRW3jbRNoazOkV
	qVZD1fprYh9yUbbRUKxA8+j9dhOSsdQWeIvU6yBCmeyMhWiwwHqI5fLwdWcisdq+JL7qeMxtOYD
	b6s84R/phDJqn/PEYsn1sI6dcWCuYjq2u/3Re1PTDHu9fhlc0KTZBgt6XydHJyDBDikj4TsJ3hD
	EogyV3Yp7axFlI7BxqBTQ9jvsW8v9rYxY4TvE3KNEvTWHloFZ//wwSl5CTX7MKepQt/iBi2ZLIO
	+ecZafUi/YKTyUR7Gdg+m+FYdNrODl+588JrjJ+CwZHuxxhv04u/SGg6K0WeEo5l/xaNzzaImK2
	eQGgmxWaEM/fHR14fVaV7cUaFlKUg/ekuGX7hUYMe5amKy9JbJP4swbECEyVYOsHmWRn1K0yT8N
	ZPxnUMUggC/wVwtwgwTF7jJqmDrsw+awEB+dPTqipzOKa5ZHY+FCLJUG40r7ICA35QT9IrH0uwj
	3P33OI65olyyugmc5KEs11i1gKzHFJwRHT/xRlPnNyeN6slych9GIRpOaD1cBFxl+HFs0KAc0D0
	mvhTPCL8HdMLV03fecDliV82bPOHiAowEvPtCAXDoy3vhMnEovTs=
X-Received: by 2002:a05:600d:82e7:b0:4bd:8377:c249 with SMTP id 5b1f17b1804b1-4bd9df4bc21mr43465385e9.3.1797517937024;
        Thu, 17 Dec 2026 06:32:17 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:24b4:eeac:3e65:5a63? ([2a01:e0a:106d:1080:24b4:eeac:3e65:5a63])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9281374esm62644445e9.0.2026.12.17.06.32.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 06:32:16 -0800 (PST)
Message-ID: <e7793395-62b0-404e-bb24-a5224eaad735@linaro.org>
Date: Thu, 17 Dec 2026 15:32:14 +0100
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
Subject: Re: [PATCH v6 1/2] dt-bindings: clock: qcom: add SM8650 LPASS core &
 audio clock controllers
To: Rob Herring <robh@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261217-topic-sm8650-el2-clks-v6-0-1007373cf031@linaro.org>
 <20261217-topic-sm8650-el2-clks-v6-1-1007373cf031@linaro.org>
 <20261217143002.GA4152499-robh@kernel.org>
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
In-Reply-To: <20261217143002.GA4152499-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 15:30, Rob Herring wrote:
> On Thu, Dec 17, 2026 at 11:02:36AM +0100, Neil Armstrong wrote:
>> The SM8650 LPASS HM, core, audio and AON clock controllers need to be
>> described to drive audio from Linux without the ADSP firmware.
>>
>> Document these clock controllers and add their clock & power domain ids.
>>
>> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
>> ---
>>   .../bindings/clock/qcom,sm8650-lpasscorecc.yaml    | 174 +++++++++++++++++++++
>>   .../dt-bindings/clock/qcom,lpassaudiocc-sm8650.h   |  47 ++++++
>>   .../dt-bindings/clock/qcom,lpasscorecc-sm8650.h    |  30 ++++
>>   3 files changed, 251 insertions(+)
>>
>> diff --git a/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscorecc.yaml b/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscorecc.yaml
>> new file mode 100644
>> index 000000000000..deb51ba4c7e8
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscorecc.yaml
>> @@ -0,0 +1,174 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/clock/qcom,sm8650-lpasscorecc.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Qualcomm LPASS Core & Audio Clock Controllers on SM8650
>> +
>> +maintainers:
>> +  - Neil Armstrong <neil.armstrong@linaro.org>
>> +
>> +description: |
>> +  Qualcomm LPASS HM, core, audio and AON clock controllers provide the clocks
>> +  and power domains of the Low Power Audio SubSystem (LPASS) on SM8650, used
>> +  when LPASS is driven by Linux instead of the ADSP firmware.
>> +
>> +  See also:
>> +    include/dt-bindings/clock/qcom,lpasscorecc-sm8650.h
>> +    include/dt-bindings/clock/qcom,lpassaudiocc-sm8650.h
>> +
>> +properties:
>> +  compatible:
>> +    enum:
>> +      - qcom,sm8650-lpassaoncc
>> +      - qcom,sm8650-lpassaudiocc
>> +      - qcom,sm8650-lpasscorecc
>> +      - qcom,sm8650-lpasshm
>> +
>> +  reg:
>> +    maxItems: 1
>> +
>> +  clocks:
>> +    minItems: 1
>> +    maxItems: 3
>> +
>> +  clock-names:
>> +    minItems: 1
>> +    items:
>> +      - const: bi_tcxo
>> +      - const: iface
>> +      - const: tx_mclk
>> +
>> +  power-domains:
>> +    maxItems: 1
>> +
>> +  required-opps:
>> +    maxItems: 1
>> +
>> +  '#clock-cells':
>> +    const: 1
>> +
>> +  '#power-domain-cells':
>> +    const: 1
>> +
>> +required:
>> +  - compatible
>> +  - reg
>> +  - clocks
>> +  - clock-names
>> +  - power-domains
>> +
>> +allOf:
>> +  - if:
>> +      properties:
>> +        compatible:
>> +          contains:
>> +            const: qcom,sm8650-lpasshm
>> +    then:
>> +      properties:
>> +        clocks:
>> +          maxItems: 1
>> +        clock-names:
>> +          maxItems: 1
>> +        '#clock-cells': false
>> +      required:
>> +        - '#power-domain-cells'
>> +
>> +  - if:
>> +      properties:
>> +        compatible:
>> +          contains:
>> +            const: qcom,sm8650-lpasscorecc
>> +    then:
>> +      properties:
>> +        clocks:
>> +          maxItems: 1
>> +        clock-names:
>> +          maxItems: 1
>> +        required-opps: false
>> +        '#power-domain-cells': false
>> +      required:
>> +        - '#clock-cells'
>> +
>> +  - if:
>> +      properties:
>> +        compatible:
>> +          contains:
>> +            const: qcom,sm8650-lpassaoncc
>> +    then:
>> +      properties:
>> +        clocks:
>> +          minItems: 2
>> +          maxItems: 2
>> +        clock-names:
>> +          minItems: 2
>> +          maxItems: 2
>> +        required-opps: false
>> +      required:
>> +        - '#clock-cells'
>> +        - '#power-domain-cells'
>> +
>> +  - if:
>> +      properties:
>> +        compatible:
>> +          contains:
>> +            const: qcom,sm8650-lpassaudiocc
>> +    then:
>> +      properties:
>> +        clocks:
>> +          minItems: 3
>> +        clock-names:
>> +          minItems: 3
>> +        required-opps: false
>> +        '#power-domain-cells': false
>> +      required:
>> +        - '#clock-cells'
>> +
>> +additionalProperties: false
>> +
>> +examples:
>> +  - |
>> +    #include <dt-bindings/clock/qcom,lpassaudiocc-sm8650.h>
>> +    #include <dt-bindings/clock/qcom,lpasscorecc-sm8650.h>
>> +    #include <dt-bindings/power/qcom,rpmhpd.h>
>> +
>> +    clock-controller@6bc0000 {
>> +        compatible = "qcom,sm8650-lpassaudiocc";
>> +        reg = <0x06bc0000 0x38000>;
>> +        clocks = <&bi_tcxo_div2>, <&lpass_aon LPASS_AON_CC_MAIN_RCG_CLK_SRC>,
>> +                 <&lpass_aon LPASS_AON_CC_CDIV_TX_MCLK_DIV_CLK_SRC>;
>> +        clock-names = "bi_tcxo", "iface", "tx_mclk";
>> +        power-domains = <&lpass_aon LPASS_AON_CC_LPASS_AUDIO_HM_GDSC>;
>> +        #clock-cells = <1>;
>> +    };
>> +
>> +    lpass_aon: clock-controller@6e00000 {
>> +        compatible = "qcom,sm8650-lpassaoncc";
>> +        reg = <0x06e00000 0x30000>;
>> +        clocks = <&bi_tcxo_div2>, <&lpass_core LPASS_CORE_CC_CORE_CLK>;
>> +        clock-names = "bi_tcxo", "iface";
>> +        power-domains = <&lpass_hm LPASS_CORE_HM_GDSC>;
>> +        #clock-cells = <1>;
>> +        #power-domain-cells = <1>;
>> +    };
>> +
>> +    lpass_core: clock-controller@7b00000 {
>> +        compatible = "qcom,sm8650-lpasscorecc";
>> +        reg = <0x07b00000 0x58000>;
>> +        clocks = <&bi_tcxo_div2>;
>> +        clock-names = "bi_tcxo";
>> +        power-domains = <&lpass_hm LPASS_CORE_HM_GDSC>;
>> +        #clock-cells = <1>;
>> +    };
>> +
>> +    lpass_hm: clock-controller@7e00000 {
>> +        compatible = "qcom,sm8650-lpasshm";
>> +        reg = <0x07e00000 0xc000>;
>> +        clocks = <&bi_tcxo_div2>;
>> +        clock-names = "bi_tcxo";
>> +        power-domains = <&rpmhpd RPMHPD_LCX>;
>> +        required-opps = <&rpmhpd_opp_nom>;
>> +        #power-domain-cells = <1>;
>> +    };
>> +...
>> diff --git a/include/dt-bindings/clock/qcom,lpassaudiocc-sm8650.h b/include/dt-bindings/clock/qcom,lpassaudiocc-sm8650.h
>> new file mode 100644
>> index 000000000000..1e37ea2cbef9
>> --- /dev/null
>> +++ b/include/dt-bindings/clock/qcom,lpassaudiocc-sm8650.h
>> @@ -0,0 +1,47 @@
>> +/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
>> +/*
>> + * Copyright (c) 2021, The Linux Foundation. All rights reserved.
> 
> Is that correct? This chip existed in 2021?

It's the copyright from the file it was based on, I forgot to update it like the driver, it should be:
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * Copyright (c) 2026 Linaro Ltd.


Neil
> 
> Rob

