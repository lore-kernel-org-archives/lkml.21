Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747455;
	b=CfjVKO3PoJW7r0HqeN6fczBYKfaSysUzpgvZL954lXEI52cHQ/Lrgtw0h33tFDqDJtQU
	 8c3oKOptHF8S6d9IPLIvunU9XsZe7pQVb08yIhugMZTnykNO2my7lYHquvjmSGQniE8sk
	 76BbM8em8PzHIYge5WmLn/So60N6SMszsyk27G/YxK0oTJTBbGp78sYjNF8eii2q0e5sR
	 suVjOwdjECXOwLA9UJveZPqgccAVSCwXxnUpxV9gGM5RNZzkx2iI85YziVlSwiYsk5k89
	 mlchaHD1X9vtLI2tsFM9oVKwGtCp4U6Pr5E+FBGs7exsaauMRQNI4umEVj1NdH2iKwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=fT47az1QJD2yzg2HVZ5JWjZHRjY90ccwJcpIWPy2ZYY=;
	b=ro91teSV3oKV0kWUquRNxwbQcPitOzxKcEkQtdZ6nF3CRRDCKcewsowR6gorBj1A5T4W
	 4cZvB3PTcueUi2P2Ov46PcTYKUumUCFyGxDzI1Eey2jfDh/VjLtj+lnkt9AF5HcgUWued
	 /TuC3RYkWyibNpkobw6+bhUale6Nrq1IL/chLz/6HqsKA9TV1p/gcXgXzeDj/gY6OpVcm
	 OdduFWYgGj4euz3omjuClS2VgOlKav/sYNxfFBhwpqrXBQSVCW5/wnOEUNpFIEh6jbvv4
	 bu7AkmQo3cZ5HEc2Qzm+NbTIDbIcTFfOaoGNGxbqQgnOARhdY9rL8+z1ovL0SWMeGXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HyRM1k3i;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECC63606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECC63606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HyRM1k3i
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so34049705e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:30:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796747453; x=1797352253; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fT47az1QJD2yzg2HVZ5JWjZHRjY90ccwJcpIWPy2ZYY=;
        b=HyRM1k3iwvDCWFWv4souLkMdJ3eAWWlTBoZrDeH6cABrP8LLHtuCCOy3YbiTcYZKkt
         ZIkh90nb3+9KkdwVsxsaXCK5bSjmv2ghQZxXm5Fz/c81Cq1/NfBws/tRxnFPXP/lRE30
         v7G3TRUzmge2qbwOMTkuNDZT4lr13nqvPb18b2UmmFoGuuvsTee9Vaf8mn5lJw51q0wd
         E/lmpsz5Of38xGCAK8RGgJnWbYHZPHuiGyRtrKIfkYhnDxqCsdRwiDVB3rEx6ZVqQdX/
         zcsMZ1Af4n5i28KywYL6Gr+KvfBv70BCYa5ZQ/oueaDNx5yMhumjCutMkrl1tXewzhxf
         r8XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747453; x=1797352253;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fT47az1QJD2yzg2HVZ5JWjZHRjY90ccwJcpIWPy2ZYY=;
        b=w1dbRIibxGLOTTD0dH5NC95S7afQ9K+skCUJaH6Mxsze2QswvNy0nnAo7v4R25SBpE
         1Zn49CNfL25YkMuHZTXuRygILxcsQ3GOfc9bTGzjdrn1osl2bOMTjhjToYB2pvEi0sCv
         Zz3QTmgEEm8l8RJcXNrH0VRkblHBt5jvSC0h8NWKr7UGoeEd8QLzQhonTqJ7gDjC1ALE
         0YeF1EReQSNuknQVs42xWBvo3PUWOsBR1C/+zX3t+XcEwuRozPp92fpzuyMfSc1yJecv
         Upgy0U4icAoSxWIVM05IDHZKdUZ/mecMaCsYJTx9BbE1ShwbQ3O5gDer8ZA6QYYGe6jv
         xZRA==
X-Forwarded-Encrypted: i=1; AL+hErGYnGqvXz736EVffiFjX5rpkBPr0BdELrJXsQ5jGnQQRRb5xxqF+Qb0PfhSDAXm5Gajpd4kqChB7ywM5qo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+qHvCa5EgW4wEiAwI0CYWflIX137bsf7ihWAH2RT3SjsNg8JJn
	/Kz2DiPbCaswdzrM4nj7VHym2w6OKvwnRXIqvQdqZv4ryBTFwcD1+Rjn+UHZUhvu2PY=
X-Gm-Gg: AZFdTZd0LPVc7GcvKbQaKNcQAd5Ur/zoyf+O791CuHZ/KodTqZVSVAKKQILiMV2b7Bg
	NnjOWEC21yC/RAUq1XBC+fcIvYwYJQu/bBLbV/A5caLEfGSe+rt9DzTg5SaQ8N/69SWKcMez4WD
	LBUJqJRXLv7oQieddsgAsjntqyDN+gMhidpGCYeAF2d+3Nwrpo3qCA3/HzbibYEO9mDAf4opeh2
	4MpDMoiaUe8iyJkt/ef9mEzymjzAkll9eXd8H4sCSfyT3UXbWv8p99STU1OiUu9hYWdKSuxEQSJ
	1vj3EQLYkqCZHrl/x8BCDaoVgCofUHax0186d3L1/TZnsMRpYksOacOAao5FKL9ALoawiMda6vO
	NEGhl18ZEq99rQo2GTe8UvhvCPxWzy7iG2OCwKYknBH90QexD+h1rqv3uh5+8wO/6rYL3oHDk79
	c/Q9iCq1/o4pH8l5CTk53mrZ9hTiSmo+LHQmhZ0eqUO7V3RdzkMVIdbE1PsjqYCFws2FHu9A2zT
	0qFU+zoPpXRTLyp86M5p+M5P92wpv57MtVRm4M13wb9tzO7t3w2AuAnFqvMzYyHLjJkKI+BE+ze
	lh+5tlNcaE3LuKDw/MZ8IL7zeniEVj3OpKCg1ppbbFMmmXW3wfWtE/y2CjX6XyT28DsFvo6F8Dq
	coH3HU3oM
X-Received: by 2002:a05:600c:4fc3:b0:4bb:52d8:73ef with SMTP id 5b1f17b1804b1-4bbeb913aadmr309385285e9.34.1796747453121;
        Tue, 08 Dec 2026 08:30:53 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:9658:bcbe:d2cc:2ab5? ([2a01:e0a:106d:1080:9658:bcbe:d2cc:2ab5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298ad703sm32205f8f.47.2026.12.08.08.30.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 08:30:52 -0800 (PST)
Message-ID: <312fc06f-8019-4161-976f-c26d552a4a08@linaro.org>
Date: Tue, 8 Dec 2026 17:30:51 +0100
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
Subject: Re: [PATCH] drm/meson: constrain the DW-HDMI regmap range
To: Zinan Zhou <zinan@mieulab.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20260718090710.70534-1-zinan@mieulab.com>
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
In-Reply-To: <20260718090710.70534-1-zinan@mieulab.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 7/18/26 11:07, Zinan Zhou wrote:
> The DesignWare HDMI regmap declares 0x10000 as its inclusive maximum
> register. A regmap traversal can consequently read one byte past the
> directly mapped G12A 64 KiB resource. It also treats the Meson TOP window
> from offset 0x8000 as DWC registers. On the older indirect interface, the
> address is truncated to 16 bits and aliases register zero.
> 
> Limit the regmap to 0x7e12, the last register defined by the supported
> Synopsys HDMI controller. This also keeps register iteration below the
> Meson TOP register window at offset 0x8000.
> 
> Fixes: 3f68be7d8e96 ("drm/meson: Add support for HDMI encoder and DW-HDMI bridge + PHY")
> Assisted-by: Codex:gpt-5.6-sol
> Signed-off-by: Zinan Zhou <zinan@mieulab.com>
> ---
>   drivers/gpu/drm/meson/meson_dw_hdmi.c | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/meson/meson_dw_hdmi.c b/drivers/gpu/drm/meson/meson_dw_hdmi.c
> index fef1702acb14..1004108fb7ca 100644
> --- a/drivers/gpu/drm/meson/meson_dw_hdmi.c
> +++ b/drivers/gpu/drm/meson/meson_dw_hdmi.c
> @@ -100,6 +100,8 @@
>   #define HDMITX_DWC_ADDR_REG	0x10
>   #define HDMITX_DWC_DATA_REG	0x14
>   #define HDMITX_DWC_CTRL_REG	0x18
> +/* Last DWC register; direct layouts place the TOP block at offset 0x8000. */
> +#define HDMITX_DWC_MAX_REGISTER	0x7e12
>   
>   /* HHI Registers */
>   #define HHI_MEM_PD_REG0		0x100 /* 0x40 */
> @@ -564,7 +566,7 @@ static const struct regmap_config meson_dw_hdmi_regmap_config = {
>   	.val_bits = 8,
>   	.reg_read = meson_dw_hdmi_reg_read,
>   	.reg_write = meson_dw_hdmi_reg_write,
> -	.max_register = 0x10000,
> +	.max_register = HDMITX_DWC_MAX_REGISTER,
>   	.fast_io = true,
>   };
>   
> 
> base-commit: b0a652436b892eb9a036a031b33099dca036faaa

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
