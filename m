Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071940;
	b=WRwXkEIl5lKApNoD7yv71yiPkjuhs5gkZBOA+N5OTvZ5wyirgx5GhDGuTFODlP+EoP6R
	 6IqwRDc56iz1m+u/lvO6uTA7XCjPv27FRSqhFSVfhdDAIEUg8aaaXCs8quku3/ShvGpGR
	 XUb5F4tOV44Nhge5Y0m0PHL99519ySFMsARHENy6V5Bww4UQufFEzo/YmhmSHfRM7/KLK
	 fLkMg+mmAJ3ouxPpjjthqFwKdXtHG/fMcTvEu750L07WpPYubQX8i/Wu6r5wSzQte6zwd
	 R8/BJTmR4/uCPb5pQnrGLQLvd2u0lRt1ZmAeBj82eUrWpfT3f22F1TDAUlc3rkhoILg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=iiXvLmrEJ2K3NmBBbOdi50GupAuLlsSDgbcuc1mn8ls=;
	b=BiK7x2rf4JB/fNB0y5XRtKp+yUPhjRmqqvoC6BY0U9RAba19QDnixnglcTDPKbP9W7X5
	 rUqJqxCgcEMVXhy9BK/HuT05ZnecPAQ3MF2QZwbDpIk1do4Ruoiu2FAhafzCCvlZS6Afy
	 ksAH0oKCM8zVjKlbW7qc5bExxgHsXZwYi7gOUgEnTSnOSCKkO2nQiXxyl/b1UNgpdrmx7
	 XluY138SmzPt5iHwOaAgQbLvXJYToY8XaHuRC5SRQ68nvoQXWpWBJpawt5CQt83NLwrX8
	 TWZ6zyo7gFRUWn9OFrfqPtbvELkcVSRBFyin1Z0KpgRao0xMqO+WwiC73sYK/JjMTxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uLOqffdL;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F109606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F109606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uLOqffdL
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1073378f8f.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:39:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797071939; x=1797676739; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iiXvLmrEJ2K3NmBBbOdi50GupAuLlsSDgbcuc1mn8ls=;
        b=uLOqffdLohCbxtsazfavCkUiO0z4+9SZ3BzhhWqOLAKBS/udGGucowQC6aQQZhiWsg
         U5OjhjGFkqKP2lhM0Sc4innFqDFnwlhl2F2oQ0opMptasYyFLKBDPmzpICOMSLeqjwKN
         AwFLeBn8PbuzC8zf4Q185cwGwoD6xboqZV/2kmnYoeXjyv+hJ2bSt7Gp7sjL+MohhGxg
         KK8kfIfQuyh1P7lFyzLqFBbIPJs3o4SSJDlEilXe+wXFMaQ6NffWV0dqigZohwaeIHhc
         NZRYhG0bvbgCjb3cI9NmpdBLcvYk9Rj9KfUiryOAk+DszXJJSoB59ce+oZxTw5NVsGqS
         L1OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071939; x=1797676739;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iiXvLmrEJ2K3NmBBbOdi50GupAuLlsSDgbcuc1mn8ls=;
        b=udhvuNiZTiVrMJskBD0Lve3jrNsSjZifzr2lxfs0yrQw9+9nscW3Chwqo3LpBAHMSh
         AtpyJBJEyqDteHps2Hd3Wb/tCY6gMieZpcsV3xhsQ4e+YSkuEl1kCDEUyrAsitvw/TFF
         SOCpChgczrPPP4CJtJLyzGu/2cgx8JVvWPeI6cTTPxgJWImuZDMfKMo6Jj4HaZO0aLqw
         4ePBG8yunTSUAjwGlawCF+FWKQg9XwKiqKEhjMYNC6Jerg9RRESXShdtHMMCW4VHz/t3
         c8rFOlsv6Q+tTkvi0V0FmVj1kUl1z7bmzC0uVNGkHtWXuv03xUkrh+Qb+qyrttccie6s
         C+jQ==
X-Forwarded-Encrypted: i=1; AL+hErF9GEpoBLIqGw1Jbs/KMVlrtkZNG1r8DAJq4h9jYKcoA39MhsxI/1EQUHBqPgBA/dgIh4BgejslbfwYstw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKiRwn4P8vp/UasYJGSQcgzTd7UXkgb+/wfS1sbPEgXzgpGMu9
	W42MCDZkvmJ/XJHWqpwsjP9XsO+H3VhCsPC4/K/j+xh7H2EXtKOmHw86O9hW0fa69Cg=
X-Gm-Gg: AZFdTZfCRM8daMmYhIodoH0hfTFJIYpet6RYtOVnA9qCU6f+pu/6/2p6jNNumNHI92X
	mBPoRz7lDJU75L+dKUylKNAPlubNfOvDCeoUcQBP3K0ICcHBPw2+yzhp+jOh40NTkFAnubWZ5xC
	MdIJx6xfOhUm+CVQQo61OPLDoYjFOu2yKXS7BdQtU+eyhrdCZ8vbWbuPiRThYPAQSuNbVN4ptMn
	WElx037Kp/jjIn9x6m2AanotkZ5ph/nHIjdQV7EotUkzozWkEhZWayhPyolZcvon4N7f+dfdeUv
	OfU0SWgh3aszfepaUJMqBFfcIwJ2gjQkGm3ECK+D0WEushg8cXSqWIzkd6qfTwPGQNLfnKRV3wL
	8kn4WULho2SVVpHunrQCcL298YMI8gcbh1b61klhK7sVSwluqQ8SNSLPir1Ut7NprPzbJW1JGOA
	ylzT5o1WBTYBPG1gnXWqOWw2t307mG9yPvMgdgVHBDTrlGzw2NQ/EuRFE8jm0LiWaaVXOHG2x+Z
	nuZUahXKgEcjwxFGvvzX0+9l1d0pVnXur13uJY4dBIlZIBER7QlXThi0vcgoCOKNJzNDZycSaBN
	LD7xA6lloMZh0qRxFGzYcjUhGDbtPVeRRXbmuf+QvqKmaz9czstKBpE9Ioi4in1vYDMxrZTdWTJ
	BUh8VRGNJFfh/h+xTnmvH211k8fJX4SoeWDl01rxbMP+PSq1N7uI=
X-Received: by 2002:a05:6000:4b04:b0:4ab:97ca:c110 with SMTP id ffacd0b85a97d-4e4e5b4776amr2240738f8f.27.1797071937946;
        Sat, 12 Dec 2026 02:38:57 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:8882:314d:f46e:10bb? ([2a01:e0a:106d:1080:8882:314d:f46e:10bb])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f6ee118sm10228914f8f.8.2026.12.12.02.38.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 02:38:57 -0800 (PST)
Message-ID: <6f43baa0-4399-4662-a7a6-31ddf9441be4@linaro.org>
Date: Sat, 12 Dec 2026 11:38:56 +0100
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
Subject: Re: [PATCH v2 8/9] phy: amlogic: phy-meson-g12a-usb3-pcie: add T7
 support
To: Lucas Tanure <tanure@linux.com>, Kevin Hilman <khilman@baylibre.com>,
 Vinod Koul <vkoul@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Mathias Nyman <mathias.nyman@intel.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Manivannan Sadhasivam <mani@kernel.org>,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261212103055.170862-1-tanure@linux.com>
 <20261212103055.170862-9-tanure@linux.com>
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
In-Reply-To: <20261212103055.170862-9-tanure@linux.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/12/26 11:30, Lucas Tanure wrote:
> USB 3 devices on the Amlogic T7 only connect at high speed. The chip
> has the G12A USB3 + PCIe combo PHY, but nothing sets it up.
> 
> The G12A sequence alone is not enough on the T7. The PHY must be held
> in reset and released, the way the vendor driver does. The USB 3 lane
> also needs its reference clock, spread spectrum and transmit levels set
> in the USB control registers, and two analog settings differ from the
> G12A.
> 
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>   .../phy/amlogic/phy-meson-g12a-usb3-pcie.c    | 108 +++++++++++++++++-
>   1 file changed, 103 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/phy/amlogic/phy-meson-g12a-usb3-pcie.c b/drivers/phy/amlogic/phy-meson-g12a-usb3-pcie.c
> index f94c08b17267..de65c9b2d2b6 100644
> --- a/drivers/phy/amlogic/phy-meson-g12a-usb3-pcie.c
> +++ b/drivers/phy/amlogic/phy-meson-g12a-usb3-pcie.c
> @@ -10,6 +10,7 @@
>   #include <linux/bitfield.h>
>   #include <linux/bitops.h>
>   #include <linux/clk.h>
> +#include <linux/delay.h>
>   #include <linux/module.h>
>   #include <linux/of.h>
>   #include <linux/phy/phy.h>
> @@ -50,22 +51,50 @@
>   	#define PHY_R5_PHY_CR_ACK				BIT(16)
>   	#define PHY_R5_PHY_BS_OUT				BIT(17)
>   
> +#define PHY_R6							0x18
> +	#define PHY_R6_SEL					GENMASK(18, 17)
> +
> +#define USB_R3							0x0c
> +	#define USB_R3_P30_REF_SSP_EN				BIT(13)
> +	#define USB_R3_P31_PCS_TX_DEEMPH_3P5DB			GENMASK(25, 20)
> +
> +#define USB_R7							0x1c
> +	#define USB_R7_P31_SSC_EN				BIT(0)
> +	#define USB_R7_P31_SSC_RANGE				GENMASK(3, 1)
> +	#define USB_R7_P31_PCS_TX_DEEMPH_6DB			GENMASK(21, 16)
> +	#define USB_R7_P31_PCS_TX_SWING_FULL			GENMASK(31, 25)
> +
>   #define PCIE_RESET_DELAY					500
>   
> +enum phy_g12a_usb3_pcie_soc {
> +	PHY_G12A_USB3_PCIE_G12A,
> +	PHY_G12A_USB3_PCIE_T7,
> +};
> +
>   struct phy_g12a_usb3_pcie_priv {
>   	struct regmap		*regmap;
>   	struct regmap		*regmap_cr;
> +	struct regmap		*regmap_usb;
>   	struct clk		*clk_ref;
>   	struct reset_control	*reset;
>   	struct phy		*phy;
>   	unsigned int		mode;
> +	enum phy_g12a_usb3_pcie_soc soc;
>   };
>   
>   static const struct regmap_config phy_g12a_usb3_pcie_regmap_conf = {
>   	.reg_bits = 8,
>   	.val_bits = 32,
>   	.reg_stride = 4,
> -	.max_register = PHY_R5,
> +	.max_register = PHY_R6,
> +};
> +
> +static const struct regmap_config phy_t7_usb3_regmap_conf = {
> +	.name = "usb",
> +	.reg_bits = 8,
> +	.val_bits = 32,
> +	.reg_stride = 4,
> +	.max_register = USB_R7,
>   };
>   
>   static int phy_g12a_usb3_pcie_cr_bus_addr(struct phy_g12a_usb3_pcie_priv *priv,
> @@ -193,12 +222,57 @@ static const struct regmap_config phy_g12a_usb3_pcie_cr_regmap_conf = {
>   	.disable_locking = true,
>   };
>   
> +static int phy_t7_usb3_reset(struct phy_g12a_usb3_pcie_priv *priv)
> +{
> +	int ret;
> +
> +	ret = reset_control_assert(priv->reset);
> +	if (ret)
> +		return ret;
> +
> +	usleep_range(100, 200);
> +
> +	ret = reset_control_deassert(priv->reset);
> +	if (ret)
> +		return ret;
> +
> +	usleep_range(100, 200);
> +
> +	return 0;
> +}
> +
> +static void phy_t7_usb3_setup(struct phy_g12a_usb3_pcie_priv *priv)
> +{
> +	regmap_update_bits(priv->regmap, PHY_R6, PHY_R6_SEL,
> +			   FIELD_PREP(PHY_R6_SEL, 2));
> +
> +	regmap_update_bits(priv->regmap_usb, USB_R3, USB_R3_P30_REF_SSP_EN,
> +			   USB_R3_P30_REF_SSP_EN);
> +
> +	regmap_update_bits(priv->regmap_usb, USB_R7,
> +			   USB_R7_P31_SSC_EN | USB_R7_P31_SSC_RANGE |
> +			   USB_R7_P31_PCS_TX_DEEMPH_6DB |
> +			   USB_R7_P31_PCS_TX_SWING_FULL,
> +			   USB_R7_P31_SSC_EN |
> +			   FIELD_PREP(USB_R7_P31_SSC_RANGE, 2) |
> +			   FIELD_PREP(USB_R7_P31_PCS_TX_DEEMPH_6DB, 0x20) |
> +			   FIELD_PREP(USB_R7_P31_PCS_TX_SWING_FULL, 127));
> +
> +	regmap_update_bits(priv->regmap_usb, USB_R3,
> +			   USB_R3_P31_PCS_TX_DEEMPH_3P5DB,
> +			   FIELD_PREP(USB_R3_P31_PCS_TX_DEEMPH_3P5DB, 0x15));
> +}
> +
>   static int phy_g12a_usb3_init(struct phy *phy)
>   {
>   	struct phy_g12a_usb3_pcie_priv *priv = phy_get_drvdata(phy);
> +	bool t7 = priv->soc == PHY_G12A_USB3_PCIE_T7;
>   	int data, ret;
>   
> -	ret = reset_control_reset(priv->reset);
> +	if (t7)
> +		ret = phy_t7_usb3_reset(priv);
> +	else
> +		ret = reset_control_reset(priv->reset);
>   	if (ret)
>   		return ret;
>   
> @@ -208,6 +282,9 @@ static int phy_g12a_usb3_init(struct phy *phy)
>   			   PHY_R0_PCIE_USB3_SWITCH,
>   			   PHY_R0_PCIE_USB3_SWITCH);
>   
> +	if (t7)
> +		phy_t7_usb3_setup(priv);
> +
>   	/*
>   	 * WORKAROUND: There is SSPHY suspend bug due to
>   	 * which USB enumerates
> @@ -219,7 +296,8 @@ static int phy_g12a_usb3_init(struct phy *phy)
>   	if (ret)
>   		return ret;
>   
> -	ret = regmap_update_bits(priv->regmap_cr, 0x1010, 0xff0, 20);
> +	ret = regmap_update_bits(priv->regmap_cr, 0x1010, 0xff0,
> +				 t7 ? 0x20 : 20);
>   	if (ret)
>   		return ret;
>   
> @@ -272,7 +350,7 @@ static int phy_g12a_usb3_init(struct phy *phy)
>   
>   	regmap_update_bits(priv->regmap, PHY_R1,
>   			PHY_R1_PHY_LOS_BIAS | PHY_R1_PHY_LOS_LEVEL,
> -			FIELD_PREP(PHY_R1_PHY_LOS_BIAS, 4) |
> +			FIELD_PREP(PHY_R1_PHY_LOS_BIAS, t7 ? 5 : 4) |
>   			FIELD_PREP(PHY_R1_PHY_LOS_LEVEL, 9));
>   
>   	return 0;
> @@ -402,6 +480,19 @@ static int phy_g12a_usb3_pcie_probe(struct platform_device *pdev)
>   	if (IS_ERR(priv->regmap))
>   		return PTR_ERR(priv->regmap);
>   
> +	priv->soc = (uintptr_t)of_device_get_match_data(dev);
> +
> +	if (priv->soc == PHY_G12A_USB3_PCIE_T7) {
> +		base = devm_platform_ioremap_resource(pdev, 1);
> +		if (IS_ERR(base))
> +			return PTR_ERR(base);
> +
> +		priv->regmap_usb = devm_regmap_init_mmio(dev, base,
> +							 &phy_t7_usb3_regmap_conf);
> +		if (IS_ERR(priv->regmap_usb))
> +			return PTR_ERR(priv->regmap_usb);
> +	}
> +
>   	priv->regmap_cr = devm_regmap_init(dev, NULL, priv,
>   					   &phy_g12a_usb3_pcie_cr_regmap_conf);
>   	if (IS_ERR(priv->regmap_cr))
> @@ -428,7 +519,14 @@ static int phy_g12a_usb3_pcie_probe(struct platform_device *pdev)
>   }
>   
>   static const struct of_device_id phy_g12a_usb3_pcie_of_match[] = {
> -	{ .compatible = "amlogic,g12a-usb3-pcie-phy", },
> +	{
> +		.compatible = "amlogic,g12a-usb3-pcie-phy",
> +		.data = (void *)PHY_G12A_USB3_PCIE_G12A,
> +	},
> +	{
> +		.compatible = "amlogic,t7-usb3-pcie-phy",
> +		.data = (void *)PHY_G12A_USB3_PCIE_T7,
> +	},
>   	{ },
>   };
>   MODULE_DEVICE_TABLE(of, phy_g12a_usb3_pcie_of_match);

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
