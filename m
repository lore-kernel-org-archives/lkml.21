Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325729;
	b=fRf8acGvwH7RYCYeV16N105hOglf7Ks9ucvcKcLGB7LUm2xn3s+ciwkSsCpW+7pYyIIz
	 SQ4CtAUu+yr8/AzNyVBu6V6xwXZbksNlTxGW0+IGPgoC+/ysryIGdq6WhpnqXbV7FjQ/l
	 kiIuJeSqyrZYQhPJZ+u28Th32cpfQCA0p9MulSvFjCBV+MN/FXL8k+kKUinHmu3eexAFA
	 B7jH9OfFt2/Z0ouviYDtZuHgxpxElWIDOAGkAA9eSEcfRFOCO1lD+C8Eq2IPTevWvkFAD
	 DHXwwILzVc79VkISuAd5QE6GJcW4YpT9CbUGeJb3L1AE8flIC4vR6zYximGOO8r62xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=VdxcZG4OM8ECPb/h/0+QO11S7Z0pWnqAD3HuWbsha2k=;
	b=3R6aFh7KhJxi6tJuVg3GoEGIHt2Ky/FV/vkb/KGKeKLdXcc7UJB1vualftBHEiBSP9CC
	 a29yQYD0w0QRzVn9m9fTZmrWCcLwSYPmn9jzLj9o8FwOqbaYqzqdrmDSFfccdDkcUC0eF
	 lu7oN6QpTQgcVSROqoS5n7T4fJbCnO73jlBVKcBeG2WJkwAxnRqOTHCFV1LdgSmdxnHn5
	 xhiQfAfHF2aYQHyBOGaINvtYjhBdKsz0x8lhatkVJyapeoQAUIGbIgYcKDcfd86dCqu7M
	 PzI7DPxUVeJvpOnXXum16RimOvyXzYIDeXD3lZeAIwwhAktDJsxdc+S0E8xNzwX9SIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cle6EMia;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11171606A697
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:22:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11171606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cle6EMia
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso1426745e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:22:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796325724; x=1796930524; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VdxcZG4OM8ECPb/h/0+QO11S7Z0pWnqAD3HuWbsha2k=;
        b=cle6EMiaIIlkIU8sfF8zAAL7QqHHLwdGAH/sFeDDKnoUTv97zoJ+U57gsevwx52rGQ
         XnbRlkjJ5M9fKtIT8vyVbudkzf8OCjHDV6I80fFdMKoRw+79NVrJBx3RwcvfuAmUQpP2
         7TgQGRlVSSfdQBw1VzowPgh7JROrlWKQ8YZ5AQ/Fb1d/OnvNOxlg4rlv1eDkGRxSFtpF
         png/p/2izhOtamKbp5/9KDAJCe0Gj/qh9ud++mfH+WoOyuALiHrAYV5XhQ/55vW9/5yC
         LjZBty9xA+1t7S7VMBigDFsVOmM9SuC9fMVRW/rvNjfRvSOWAAsFsMF7K49GB4GV78T9
         fsEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325724; x=1796930524;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VdxcZG4OM8ECPb/h/0+QO11S7Z0pWnqAD3HuWbsha2k=;
        b=16ZGp3Hu3tBTUQorSoFIKOcOR1ny5yDGyvoIzbPbhqFRvKw0dyTez8G0I+BUm8u9q8
         N7hQWwRBPcc8af5DFlBGgSDPUgLdnbmZ2prQLeG3Bq9RS3n+H8P4Zc8PaRWwzTaLomUy
         if2C6lOkasc6xkWt3zV+jXIAu9oiupxHyDa88NmknM0+6gDnGcFRhIZnFKlq9x1ZMRfr
         tv/S3OHzfj0ke5gWAyR13c25KitHC6jbWdTuejzuDggNvgwjtu8y+7s2hlOooYlQcXNp
         b5O4bmlz70KAQbozbrgHgaAFSA7OT0WFZDqdUdGGhNawLvkRL/BkW0CPwF30K8eAaYUl
         dlgQ==
X-Forwarded-Encrypted: i=1; AL+hErFvLiJjH3j+TH6PsOXfN1W0VorANBg6R1qXjhYEMVGREx8iulwNX/TnirZyLcCYjjg0TKSH0E7WScvzNPY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/OJXJnwvOhr1YN6ZlmuUSzsKWy71FY4xP4q78E7+2E39RkFG0w
	iwVPTNFYngKc5Dux+4h+u9bPY7n8+QUoaZD0fy/zVic0EsG7oCQWskATyCoCKtFVeKI=
X-Gm-Gg: AZFdTZc+QkMyDg2swG0WwqOORhtFvhIatfaY7sxxFLKD8h3Xk4u6SmEP27fnfq+/wB4
	Sd/sYJ9MzwERf7hKVDgVyy6UVIfsMkFyxueCjLB06D9W/yFlGqkCeQIad3R8YP8+8jVhRT11jOT
	+MdESnKYC7ybLG8NSupPzqt+tob+162QDI67kQejar+gxlF7TWSEp7A1p9XHU9LvEOfstgE4d2I
	YN59oRdNS7juSfc/YsXl0SU8nVJo6YinbysbNZR+ec/Af1AvqiKWpFl7qJiT4IRrgqeljWNmXt4
	S+BKqxvlaNjstholSgvFsgef+WopyGOLZmfQSWLjo6lwVstWNkbVoXwfXIifvs3LTtLnSGWGVyX
	pGqQdz62rYFl+AELIDFzZie/68yNLxBHFEDtAjZfA/l2iXKAJ0Y553kUbnHJrTsbNHIAtdZ7H2F
	FIu3WJPDIrxaszx1W8N5noAGjndzPs/OVngxwXTElfRdaqdw8YuLxIvjiqwJOhVgTiUqK7hrTsL
	ldI2PchYHQ6gXZPQD8lpQY6NhiHvWTm0T3XYar/yKBqE5GsVQ1eo2RvUpWuPLwpzIYo2XwX0c1k
	/sM+83qr3Xkk3yMj7P/08bNvy/NO/0X3yuYs7KisEOM53pj79gC0IRRiLUTjwd0WGnCpS3R1Ydo
	KILKlqssBu9hnCvoubzgzSVi8PpVnk1s=
X-Received: by 2002:a05:600c:83ca:b0:4a1:9661:14b5 with SMTP id 5b1f17b1804b1-4bb888176eamr933399475e9.29.1796325724197;
        Thu, 03 Dec 2026 11:22:04 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b? ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9066f6e6sm632898625e9.3.2026.12.03.11.22.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 11:22:03 -0800 (PST)
Message-ID: <6c4e3c7b-ee1e-4769-a4d7-6ea534728f9a@linaro.org>
Date: Thu, 3 Dec 2026 20:22:02 +0100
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
Subject: Re: [PATCH] drm/panel: boe-bf060y8m-aj0: Correct display pixel clock
To: Dang Huynh <dang.huynh@mainlining.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Sam Ravnborg <sam@ravnborg.org>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 phone-devel@vger.kernel.org
References: <20261109-pro1x-display-pixelclock-v1-1-c81453fab5e4@mainlining.org>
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
In-Reply-To: <20261109-pro1x-display-pixelclock-v1-1-c81453fab5e4@mainlining.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/8/26 22:32, Dang Huynh wrote:
> The driver has been using the wrong pixel clock ever since it's
> submission.
> 
> The panel is 60Hz, but the mainline driver ran at 165268 Hz
> which is 61Hz and the following formula can confirm this:
> (1080 + 36 + 24 + 96) * (2160 + 16 + 1 + 15) * 61 / 1000
> 
> This causes the panel to show heavy signs of ghost touches, making
> the display unusable for anything practical.
> 
> After the pixel clock is corrected, the display no longer show any
> sign of ghost touches.
> 
> Fixes: a19125a28112 ("drm/panel: Add BOE BF060Y8M-AJ0 5.99" AMOLED panel driver")
> Signed-off-by: Dang Huynh <dang.huynh@mainlining.org>
> ---
>   drivers/gpu/drm/panel/panel-boe-bf060y8m-aj0.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/panel/panel-boe-bf060y8m-aj0.c b/drivers/gpu/drm/panel/panel-boe-bf060y8m-aj0.c
> index 84c21c62a43e..b1f428e0808d 100644
> --- a/drivers/gpu/drm/panel/panel-boe-bf060y8m-aj0.c
> +++ b/drivers/gpu/drm/panel/panel-boe-bf060y8m-aj0.c
> @@ -168,7 +168,7 @@ static int boe_bf060y8m_aj0_unprepare(struct drm_panel *panel)
>   }
>   
>   static const struct drm_display_mode boe_bf060y8m_aj0_mode = {
> -	.clock = 165268,
> +	.clock = (1080 + 36 + 24 + 96) * (2160 + 16 + 1 + 15) * 60 / 1000,
>   	.hdisplay = 1080,
>   	.hsync_start = 1080 + 36,
>   	.hsync_end = 1080 + 36 + 24,
> 
> ---
> base-commit: ddfe51b0a0f5dc9e415cc2c8ad8db17532dd426b
> change-id: 20261109-pro1x-display-pixelclock-8b00f09972fd
> 
> Best regards,
> --
> Dang Huynh <dang.huynh@mainlining.org>

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
