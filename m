Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071927;
	b=JPv1d3mEVoAMTbYBDAv4P2aCpvxgmdZ9A4Qe+0idfRLgi8RimGQgLfzwZ2jxstzdngbv
	 XV9S6tbpdmbIryOdjd7L/wVM0VrAyvFMwpGRXSSpAOm0bey8OKz4bgfveZlr+rHPURUaJ
	 dpS3SOXViQQbpItLk8hNPJt0jG+JJopPEa+zWAx0G+4Z53d5ganpdokfiwnPWxi0FFNL+
	 FCBxmFAQ8NU5sHSCovEMmSmDJBOd/5z2O9SvgrE0XGIbPnu8d1SGe/SkfD4yDlSk4tCLN
	 tIXWPInZDgk+uoHmUABrYyanKildlAt6IGtHNi71pccUQUh9iVXGlcTHi580m8B2LPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=PdSxIF/3kps2dtPskb+92mnuRQZYNeGg9lPmBPHytdQ=;
	b=eVKoWAXTQg08oEUR0NxMHLmco8kNo5n0yS/AJnGSQXQvle9CCgcqEWLSkdCdA5fyiiEt
	 CnsfZrHlshuK2FHYuy/UgJPkB3ICNPBZBXNhntWlLJe2ANFb4FZKX5eWP+D9mg9372I4a
	 RIqh2A4c6iDRmOg7cSpOJmdJrRZjTccoBgrt+a5A/Haws8iOmLwrQxqbHDLcH0ingkcnP
	 TwHo09nS5HpbOH4gYr9z9lOKGmT4SBRnT9kiHWWVKm0XqEx4DlYVS5XRKXME5WGPCSGfx
	 ZfbDrGHUv8+HBMKo9C5oyQH2ZEO15PkHM6N9g3KjvI0KbeEeUw2E3Y/unGyiTutS7Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LomOuyJt;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90550606A32C
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:38:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90550606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LomOuyJt
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso13737145e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:38:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797071926; x=1797676726; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PdSxIF/3kps2dtPskb+92mnuRQZYNeGg9lPmBPHytdQ=;
        b=LomOuyJth/Yd+6M65xxc/dEcqqn59g3Bs+EFEWvNVShTDCCt9JFK7IZeRFP0jW34yh
         j5y7ADT8ch1O4LZ2TqqHEs2ysFxXy9Mj3idZN/wVhVBjcjg+rtJ5dhRu4ZHv56QEHmNS
         iWjDQb/xJDYYVOKdprf6qvOlvMEcBAgvrcp5p/8mTojPLTXS1VbBWm7CTIILRMSZLiIQ
         0RMxW4YXkXOQl3aCMXU+FYZY4bdpqBvWQ4imZgbRRgaRmGS/tQ4IK13QAW0GgSSScG1X
         CQdiZaXUn0C/R66HVxF8/Dinh9Q6AlV4mwAHx5cD/BqlryZTbWkoserBwmksCPX4/L7l
         3TEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071926; x=1797676726;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PdSxIF/3kps2dtPskb+92mnuRQZYNeGg9lPmBPHytdQ=;
        b=qxR1w/kcfMKkbZAOpPHM7dGJKpOMKO/DgKqhPjwV5c2nEvIbVXp7YwfyLxnOi98gMx
         B8QCgHMTQof9xQ0ifnSMPKaP3tM5vjVjRpyFs2FMZqSZbQpNZcPO0D098noBzXATtKV0
         KXjsFNtq7i9W7QuczfY/RgmwWKtH1Je8dUNOSyrX9Ejd0nDe4gXwcwy3CgqXZfB9roFy
         aI0XbYhrxOLSlUfdp19R8xrmg98tMlKAgvmBnNjPG+/ksGDsLX2Xzu6QzqgqTAnm1bg9
         NJtQUjb7X4dq9zajXqfXmV2THaN//2vbRLdpu5SGXxHOqT+1ou3jeSZCTULfBRb+SB+8
         cAqw==
X-Forwarded-Encrypted: i=1; AL+hErFVQQ12OOdMjm7dOedIJmVdx6TdGsNLGkIzagnHcruQ66b2LjtWvtjFVtLF/9WXYzkAwf2ZO5Rd2gZWyE4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/4gEMHMPrVJeh6LYbyC4MxMGu6a51Ir66g4mqsaU0U4sI0fq/4
	z2h1RNSxacaPBolZeY/m2k8UImmnHe7puveqjjsl6JnPjdYLp4AmRZ7MV8cinrwqdwo=
X-Gm-Gg: AZFdTZfe1ek9597XtD4tDDGhaQhZWkIU8rOFnUQc+maeaFXrW5MFjVOi1o3KW7WmaiH
	HDsY/1A2n/XjwnmzW+JoqUD91hVWVcUBYXLAp6/XbmFUmDaRSD4fSP2uemdlK/3FoPwE6+e7wYF
	FK74g7QoRGYH4o2ceJc6qLDnRWlK2M8QhyOV1z03ac/iXTeXpQGkFvql0u5oUqEaw4OjM88DbsD
	ut0xOyzD4SzZHLGGat3SG7tZ6JO4TeJxmfnMKyU+fP6wKCVuQDpp5u5SjxE1RkddVJ7ixEVwJQI
	tN1FzDY00QHYcerdfFSEC0/ayp644gsrcrXczrajtY8ntF6bJFoYeXgpT7hrmcwMNplu2yOzsA+
	pMXgS2da5EJmZo9JSuBawyJyKdbdXisbwyXKXUARw8RwbIDfVhfAY6uzkLLMkQdlE+cikKyqRQg
	UBDuzRjJD0Ztpedxcc0mb9SD57tsfkIpDWBeMsPA9BV4Rh3Hx+E8U+kdum37hfMIOY79Kxy/Q5g
	Y/GHYPEvSosbKIFJH6k7EeIHpV00BqUc4d7zVrvTHHrA59IdejAW5wAS3G0x7q1DI5IjtggdKCY
	kNT/ppGzSqI6fJaHz3BZY78sCAFC4PPMvIEL/S59hsFoG79FEEp30S360SlAqDLQZKnTA8bxclL
	dwnkiurr9pc5ErB8ij95T8iCTHr0frA==
X-Received: by 2002:a05:600c:620f:b0:4bc:26be:ea23 with SMTP id 5b1f17b1804b1-4bc368cb117mr13065495e9.24.1797071925808;
        Sat, 12 Dec 2026 02:38:45 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:8882:314d:f46e:10bb? ([2a01:e0a:106d:1080:8882:314d:f46e:10bb])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc33bf8e65sm31973415e9.9.2026.12.12.02.38.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 02:38:45 -0800 (PST)
Message-ID: <a70cbc48-46e5-4211-8e29-c7dfa6724c51@linaro.org>
Date: Sat, 12 Dec 2026 11:38:44 +0100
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
Subject: Re: [PATCH v2 6/9] arm64: dts: amlogic: khadas-vim4: enable the USB
 ports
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
 <20261212103055.170862-7-tanure@linux.com>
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
In-Reply-To: <20261212103055.170862-7-tanure@linux.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/12/26 11:30, Lucas Tanure wrote:
> None of the USB ports of the Khadas VIM4 work. The USB controllers are
> not enabled on this board, and the switch that feeds 5V to the two
> type-A sockets is never turned on, so a plugged device gets no power.
> 
> The type-A sockets are on usb0 (USB 2 PHY 0), behind an on-board hub,
> and can only be host. The USB-C port is usb1 (USB 2 PHY 1). It can also
> be a device, which is not supported yet. The board takes its power from
> that port and does not supply 5V on it, so a device there needs a
> powered hub.
> 
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>   .../dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts  | 14 ++++++++++++++
>   1 file changed, 14 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
> index 91f81f7949bf..31868a1b4d4f 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
> @@ -475,6 +475,20 @@ &uart_a {
>   	clock-names = "xtal", "pclk", "baud";
>   };
>   
> +&usb0 {
> +	dr_mode = "host";
> +	status = "okay";
> +};
> +
> +&usb1 {
> +	dr_mode = "host";
> +	status = "okay";
> +};
> +
> +&usb2_phy0 {
> +	phy-supply = <&vcc5v0_usb>;
> +};
> +
>   &vpu_thermal {
>   	trips {
>   		vpu_active: vpu-active {

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
