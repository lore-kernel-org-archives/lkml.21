Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497097;
	b=SS6ClH5ONdiZtpUlIzfwrnqZuFl2fquXewxkCn8eG1YdBtELbSkxL+Ozz7xdLiYDoTCm
	 ECnXJSMPYXcT0h2gI+VcwOU1oOrO8SpFi2Ii+3lLcVA5gckiaU/hja7Ql8kr9dXc8xc65
	 iJ/WNtmrz2/ryP6q6/duw4N77tKZLHTF/cazniM6eXDCDSvrwla2+zQPKOcWLq01LCTyC
	 7x0tTM/znAnrTG3N4qiDKgSJesq3IRqIrNjshA+YAIrtv0/goKPH+PwImpOM5ORWMc2TG
	 7REZ9e1ymgO2uQt8B4SHtfG513N1VEGzhVPyV5ETNr9Y89aew/2kM2qJ+tI3ntZ3cEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=2Urb+1/SIlQu7MKIUPcvAVFw3XiaYSob5Vq6ABUEo2k=;
	b=dZnTFZgsqEd9HoNbVZAbR1JKIsn1UQuc82I2aIDl3daLjLrzIeGp91cHSiPqyH/EdInY
	 aBEcC8G/8H7IKmdp3s90OhH10O9bKCrXg/oJl4ATKURH5yzuSFHseEK5S+V+7Ja5TQ/kI
	 dbjPr4QCUhoOpDXfpZMDYkJRO5slGa/WLljpeJVijeZSbsa1Cbgafxo9fZJaYMN3/xgB5
	 jjP9vxAW62VI/jsiqGDsIzmTI54NwtNDDpFL8f32dLkEWuHBOfq5FLPzyWocmlXeCaUw4
	 HbFHmZlbmZFI5oVsY1KtanixNUDFkohuvQz9UZk8bm7G534YBzof0qjc0IgdXGceEww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=r5snZ8sb;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F898606A338
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:44:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F898606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=r5snZ8sb
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so3285635e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:44:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797497094; x=1798101894; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Urb+1/SIlQu7MKIUPcvAVFw3XiaYSob5Vq6ABUEo2k=;
        b=r5snZ8sbJM/Ix0QPUUqAe1HDti+9u8Dg4BZjbVpNHYp/ah4j9/t/gIVxwr/HaqRL/V
         QklqZz/VoyLaZcNgu9wjPI5jZloxenfiltrR9iGN85a6PhC4ITtxJROwQlB/lnxbO+2K
         NGnA35N3YwrvpIAXctGFtEv2xDkVzGy1YFzfsxwKK5JYiBDFqITnbsTxiwMI1NJB3/fS
         7AHbewCfRuzbxtDEFXodwS5s2MamIAhJsUtHXUNQGHI+PDqnolz9UtvNaLyTKGN2cyq1
         fr2Q02BeE6tOSRU2e8xv0wq/9aenVLlfNFrffky0wNwauZduHHOxcATJaptgRCLSfeBc
         5cag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497094; x=1798101894;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2Urb+1/SIlQu7MKIUPcvAVFw3XiaYSob5Vq6ABUEo2k=;
        b=z2PfKU/2u7rD0yv8hUkyd7w6n/6BnjTkOudhAOjs+6Dlt92/Jjb7Z+nSIYhv0Gkgki
         2ILW+g+N/tq22PSK2Tml1QpEYS6upxWcQ+NBuwmAIt5JHSyhQPR9Tw8pFcCvYAx2RHOJ
         49h62jIHr5LOE/W9jhRdPLqFQeRua43uRRiXdkOXf/qJh2vuv0721BiOKzaneWYduKeq
         KqEZYOmQDfkR9x/P0SSxCmt55g66Qxb9KHwvJZYO5fsZh60A9SMTlRMNQbCmTsFy8CNH
         d4oq4xBGRRJ10fSckyhpdQWVjuJJO583GDf2S/cH4Eg5jXJfcuBCYFF/01pIRxODpuW9
         dmWw==
X-Forwarded-Encrypted: i=1; AL+hErGyXgi48f+9u56Irz2eqxYK6JwYycMc0LunvEd34vZofWNR9kloBHPnegMpnm+QlnNYbcasfy4Qc1YlrKY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwi2PJVqTLeiF5WVRMG9KKhuqsJs47Jz3mO9NDhpOxMVCR+GKq
	h1WPORhL7IWoPj0hzXoKnywwp2hYE/KrsP4QCPtqt5jaityO/xtXVa7vwI9Y1c1uyxo=
X-Gm-Gg: AZFdTZdSlxp2KtHVP7CCCRwizF48gPw/6UGABNeYG2rIQZmXS90PPd2cYdRALuYoxqv
	ksB4DFV0v/rZOs9CYTOIXTmsCAq7Cpwd+yF9xIyL2AXVLt4esCLcVeHAOLgee85G2QOq8p/4Fde
	SqclKV4ZR4+COtEohyCvEloc8WBJOcsMoCWWWbxjvHWIE33nuTB2MO0RBm9A5n9rHnV23hTpHFG
	YKlLIKJx9lDJBkUS40zEijQpukU8KSgw4bHW8rCHjTrKnfrtpHyMeJq5lNX1QuFm5wU319suR3q
	vXpGq2aOoWd0pR25k3hjIXDNQxbWQKl1un7QfwO3R7LpGu7dMfIyA94VhrS54duNnq70dT/gCnR
	gSX+IkQComr9PY3MQsVKKvTegiuMqNvyuhmsrEvmFJXUXv5GDhurSmea0ZSir2lNq/wt2AU+zIe
	3ZMzTSnpdMJbISLpHSB9FmrDTqyo6B+GgVS/mjHhXiZd2xnfemH0zumqug2ILtbBmuNzNy+KS3c
	OcVOAiZXt9tLsb+UjASPrXps8CxKmw7EWto3rUqFJgo+ga5MoeMZQ0lhFRE9njCkr23iDJU2SKi
	tkVhdtQWqGtKgRavc/cB1/6nxs7/EhtUqxjDDNWBtkG34tx3P3j2fikWXM6USSOpjT3f3p8LL5c
	novYkW+nJ0uSUY4YnXzsnLMDFcH75x4bDnH6L2x5fiM+P1aRBXwk=
X-Received: by 2002:a05:600c:1d07:b0:4bb:6c71:b269 with SMTP id 5b1f17b1804b1-4bd9e0dc30emr18955255e9.28.1797497094436;
        Thu, 17 Dec 2026 00:44:54 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:67fa:886d:f506:99b3? ([2a01:e0a:106d:1080:67fa:886d:f506:99b3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm285333405e9.15.2026.12.17.00.44.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:44:54 -0800 (PST)
Message-ID: <3eead2a3-eeb3-4667-9acf-7bba42683fa1@linaro.org>
Date: Thu, 17 Dec 2026 09:44:53 +0100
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
Subject: Re: [PATCH v9 3/4] arm64: dts: amlogic: t7: add the ethernet
 controller
To: Lucas Tanure <tanure@linux.com>, xianwei.zhao@amlogic.com,
 Andrew Lunn <andrew+netdev@lunn.ch>, davem@davemloft.net,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: Igor Velkov <iav@iav.lv>, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261128071610.27855-1-tanure@linux.com>
 <20261128071610.27855-4-tanure@linux.com>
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
In-Reply-To: <20261128071610.27855-4-tanure@linux.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/28/26 08:16, Lucas Tanure wrote:
> The SoC has a Synopsys gigabit MAC, glue registers for the interface
> type and clock timing, and a multiplexer that points the management bus
> at the on-chip 100M PHY or the external pins. None of it was described.
> 
> The controller reaches memory through a pipeline stage with a gate
> nothing else claims, so it is switched off as unused. The
> glue registers share a clock with the multiplexer, which probes after
> the controller has programmed them: unless the controller holds that
> clock, the writes are lost and the port keeps the
> bootloader's delays.
> 
> The multiplexer and the on-chip PHY bus start disabled: a board enables
> the multiplexer with the controller, and the on-chip bus only when it
> uses that PHY.
> 
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>   arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 58 +++++++++++++++++++++
>   1 file changed, 58 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> index 7bd53ec16607..eb7f46c98b0b 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> @@ -250,6 +250,31 @@
>   			interrupts = <GIC_PPI 9 (GIC_CPU_MASK_SIMPLE(8) | IRQ_TYPE_LEVEL_HIGH)>;
>   		};
>   
> +		ethmac: ethernet@fdc00000 {
> +			compatible = "amlogic,t7-dwmac", "snps,dwmac-5.10a";
> +			reg = <0x0 0xfdc00000 0x0 0x10000>,
> +			      <0x0 0xfe024000 0x0 0x8>;
> +			interrupts = <GIC_SPI 74 IRQ_TYPE_LEVEL_HIGH>;
> +			interrupt-names = "macirq";
> +			clocks = <&clkc_periphs CLKID_SYS_ETH>,
> +				 <&scmi_clk CLKID_FCLK_DIV2>,
> +				 <&mpll CLKID_MPLL2>,
> +				 <&clkc_periphs CLKID_SYS_AMPIPE_ETH>,
> +				 <&clkc_periphs CLKID_SYS_ETHPHY>;
> +			clock-names = "stmmaceth", "clkin0", "clkin1", "pipeline",
> +				      "pclk";
> +			power-domains = <&pwrc PWRC_T7_ETH_ID>;
> +			rx-fifo-depth = <4096>;
> +			tx-fifo-depth = <2048>;
> +			status = "disabled";
> +
> +			mdio0: mdio {
> +				compatible = "snps,dwmac-mdio";
> +				#address-cells = <1>;
> +				#size-cells = <0>;
> +			};
> +		};
> +
>   		apb4: bus@fe000000 {
>   			compatible = "simple-bus";
>   			reg = <0x0 0xfe000000 0x0 0x480000>;
> @@ -645,6 +670,39 @@
>   					<10 11 12 13 14 15 16 17 18 19 20 21>;
>   			};
>   
> +			eth_phy: mdio-multiplexer@28000 {
> +				compatible = "amlogic,t7-mdio-mux", "amlogic,g12a-mdio-mux";
> +				reg = <0x0 0x28000 0x0 0xa4>;
> +				clocks = <&clkc_periphs CLKID_SYS_ETHPHY>,
> +					 <&xtal>,
> +					 <&scmi_clk CLKID_FCLK_50M>;
> +				clock-names = "pclk", "clkin0", "clkin1";
> +				mdio-parent-bus = <&mdio0>;
> +				#address-cells = <1>;
> +				#size-cells = <0>;
> +				status = "disabled";
> +
> +				ext_mdio: mdio@0 {
> +					reg = <0>;
> +					#address-cells = <1>;
> +					#size-cells = <0>;
> +				};
> +
> +				int_mdio: mdio@1 {
> +					reg = <1>;
> +					#address-cells = <1>;
> +					#size-cells = <0>;
> +					status = "disabled";
> +
> +					internal_ephy: ethernet-phy@8 {
> +						compatible = "ethernet-phy-id0180.3301",
> +							     "ethernet-phy-ieee802.3-c22";
> +						interrupts = <GIC_SPI 340 IRQ_TYPE_LEVEL_HIGH>;
> +						reg = <8>;
> +					};
> +				};
> +			};
> +
>   			uart_a: serial@78000 {
>   				compatible = "amlogic,t7-uart", "amlogic,meson-s4-uart";
>   				reg = <0x0 0x78000 0x0 0x18>;

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
