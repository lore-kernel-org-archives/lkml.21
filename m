Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256880;
	b=hpVkfXgN5cegB1LLqwwpXTw81pw9f6iA7ZMjbRc9fc1pbve+u5GyUiM9y25qklXRDTWO
	 L0sGziY1kahLzPH4knH+gVDPlfBMN/Kn3MgAX4abJSFUqcQJb5bt4QRuwEGFyd25Px1T+
	 8r/eDuTRN568SmA2Sd2kQ5JqU58BM8MubuILCrEXgK1boVfFqN7Yc3Jcli0TAQEjMl4WL
	 GhsOlKOuOcH10f7OWU8W7zRAG1+iEeZ5n3yNbmwRfwffs+IYVPjGc7RIk3+VPEJlbUvvm
	 N1HzG24wtYxB608XRByJfJXYSxTCpIUjZrH/PaUmXJ2mS+0BTrxMcTrdcVbInX/wtYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=WQPUrEVZWsh2tp0kr0jAQzST0U9Htl8oWHmSdK7tYfs=;
	b=qdHnEaBEAYqtDQ+HCK8aGGDrdwHV8f/mvTGAZZXR7uYFRo/Txu9BRjdUgg3yoSB7RCYf
	 IDKb2OvxvbPkIKyZP1Awa0y0qKWGysfUHNsKqNohUVUga4txFXIN7/yrZVRD6t26zxvRW
	 NAiLHKJbYlcTuVUJeM+85MOiJGSHUFDoz/WECQcaAz5wbpxLnpvVDO/DXoGeSNmzj7T9V
	 dO6haIL6it3VLbCjGhXKzR2ixw/KIaHzzeJxLUuhFr7knai+FKX2cZ9zGgABGmj1XWffA
	 TgsLk3ARFAVc1SkVkisKOSr8UTbfmXzrYxkMQQaMAS81oPXOJbAGSEFPOna6I/Hix6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rOtdGjRM;
	arc=none smtp.remote-ip=74.125.227.202
Received: from mail-pi2-f10.google.com (mail-pi2-f10.google.com [74.125.227.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A86D606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:01:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A86D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rOtdGjRM
Received: by mail-pi2-f10.google.com with SMTP id 41be03b00d2f7-ce116651417so1924068a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:01:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797256878; x=1797861678; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WQPUrEVZWsh2tp0kr0jAQzST0U9Htl8oWHmSdK7tYfs=;
        b=rOtdGjRMry/7+SkYIxegDHglhdW3K8Uj2HCIRVhLKSFIrkoDuRCN8XdHyw6Xo5lq4v
         Scg8RYr85jObVq3UacTJ4EDlpPNDfnpr4cAnWSAO/J763TU5lFrmGxJP6SJIhAeW5d3F
         OV2TiGG/oQ6aXA6AgqJMdQR+gkLgdIrZ2WVY9coi1fqeU92WUx1CT5MlK294CnKMIRLq
         8glu4SuC8aA6jQyIu4K9Rj6tkQlGF8z2Lc8VSPSQzPCzLlG9W/bTIsDzYiR8AY0P8jxH
         nOvfOwyBxUfuCDCV7yEwCDTC5Dc5ejDNSS7djukawIcL/OIiFGQGej2vUIZt+Iail4jP
         kkLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256878; x=1797861678;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WQPUrEVZWsh2tp0kr0jAQzST0U9Htl8oWHmSdK7tYfs=;
        b=ggN/ZVeprEO1wU2G9wjeRNBR3BTBZinaZq1Gf+ICEr5GmAOERjFQoriEFPtYnvFL6q
         RUrF2tECaRyYFramUA2qsuaCLY/c8hso7ZWBTjZXVuHzH42BtiCFZzmmrzEQwk48xdsD
         9797YQScCVooIIn4E09xnsIaZFwcNz4/T1q1l4z99Sv43A1fdGfwI/nsQh7QEje8Mj5n
         0voHoQule1e+rkFiyHYjX/0J9CDAzNPWmgHZ8lM0SMoLhgck0A1tOSy/0vgKo4524aLd
         ZEjr9vxjNZhrvv41+22+xPUjpjjw1qtKxRk3V4ntumoawIiJ5kCZEUiAy0ghPiMVa+vH
         Y83A==
X-Forwarded-Encrypted: i=1; AL+hErFPXSI7QbZSxCiLQwP+NFPKVNHAIeapfwzupQdjhPzmak+IlDBv/ZoU0HmjD6CPdMPdttqsNmI5P5O9lC8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE278zocCj27irAGo3cVUtt7dO7UGEm+UZs6wppGsRgZX3Z/Owx
	FrxSs4b2pVMe4CiB1gW2okHdBrU3wy4eMvid2TL6HIf8ste3G0XFoq9C
X-Gm-Gg: AZFdTZcr+tTHEi0/5bErn31/1nVDaIiJnOwB9QxJDtPffLapdJVsszuy4dAq6Ip43+w
	jDlHulK4xywCQAZvmu91db2mhJKb81qhX38+vPakU9mcqdjN80JVzF98vonisorp8Pi2zjL+3it
	jY+mlnrexLUvEwgKcOyEuRsZ6eyx1WzWq1RjPX45OIYWTFxwgwjZXUNN5SGDfy6ntqtkdOU2AqF
	StHym3mjAvfeJ/Ik5hUkROr+RAVNMDXX6kh2PlbSuRkvjmepgPQF4Hm6MWU8nBSviX1rlyWXMDd
	mlzTlxcOByTBq68a2nW4HXocjsSXHrDbtYT7tBLqU63t9ey7XvO9NHTcvGNv07HblbfVUUC8iiY
	MVSyv8cLBDwXJIGr83gZ+0WOosBemJ838wsa3CL+Xed+e2AdcWcSKJDMplYAfhaGlr2mZmY4Bwd
	210wZzNG5b0T95LcvYF8BQ0Cj7YdwHqxcSesOsj/B3vq9h/KJZtY+qMDdQEHZul2FK4qtPC5u0x
	/pCdHfwAvGl/hsrN5etLWJbdWibuUAqclX82r6jJSIOFUbCK6WsuAj9G6Ji92ACauMN66nLznct
	w8IOXY1CaOThRVMw2WamCt66f/C748Bh3l4jrLXT6mZutHQOjWQ=
X-Received: by 2002:a05:6a00:2e93:b0:8e1:3062:d2c2 with SMTP id d2e1a72fcca58-8e9e97178dbmr4532808b3a.27.1797256878237;
        Mon, 14 Dec 2026 06:01:18 -0800 (PST)
Received: from [0.0.0.0] ([129.126.71.118])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea451741d2sm3645516b3a.34.2026.12.14.06.01.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 06:01:17 -0800 (PST)
Message-ID: <d0ae66b8-582b-4bfa-9e92-ef25d5e04cf2@gmail.com>
Date: Mon, 14 Dec 2026 22:01:08 +0800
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
Subject: Re: [PATCH RFC/RFT v2 02/18] clk: meson: pll: add support for
 fractional mode enable bit
To: Ronald Claveau <linux-kernel-dev@aliel.fr>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Jian Hu <jian.hu@amlogic.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
 <20261212-aml_pll_clock-v2-2-e23b60e8a3d8@aliel.fr>
From: Chuan Liu <chuan.liu686@gmail.com>
In-Reply-To: <20261212-aml_pll_clock-v2-2-e23b60e8a3d8@aliel.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Ronald,

On 12/13/2026 4:44 AM, Ronald Claveau wrote:
> Some Amlogic PLLs require an explicit enable bit to be set when the
> fractional divider is used.
> 
> Add a new `frac_mode` parameter to `struct meson_clk_pll_data` and
> update `meson_clk_pll_set_rate()` to set or clear it depending on
> whether the calculated `frac` value is non-zero.
> 
> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
> ---
>   drivers/clk/meson/clk-pll.c | 3 +++
>   drivers/clk/meson/clk-pll.h | 1 +
>   2 files changed, 4 insertions(+)
> 
> diff --git a/drivers/clk/meson/clk-pll.c b/drivers/clk/meson/clk-pll.c
> index c7ef84c8a23f..2caca36f7105 100644
> --- a/drivers/clk/meson/clk-pll.c
> +++ b/drivers/clk/meson/clk-pll.c
> @@ -490,6 +490,9 @@ static int meson_clk_pll_set_rate(struct clk_hw *hw, unsigned long rate,
>   	if (MESON_PARM_APPLICABLE(&pll->frac)) {
>   		frac = __pll_params_with_frac(rate, parent_rate, m, pll);
>   		meson_parm_write(clk->map, &pll->frac, frac);
> +
> +		if (MESON_PARM_APPLICABLE(&pll->frac_mode))
> +			meson_parm_write(clk->map, &pll->frac_mode, !!frac);

For additional context:
   1. On older Amlogic SoCs, DCO-based PLLs supporting fractional 
division or Spread Spectrum (SS) typically have an explicit control bit 
to enable the fractional functionality. Newer SoCs have generally moved 
to VCO-based PLL designs, which do not have this control bit.
   2. The frac_mode bit enables the fractional functionality, which is 
needed in two scenarios:
     - To achieve finer PLL output frequency resolution.
     - To enable Spread Spectrum for EMI reduction, where the fractional 
value is dynamically modulated.

Since our PLL ops do not currently implement set_spread_spectrum() [0], 
setting frac_mode based on whether frac is non-zero is sufficient for 
the current implementation.

However, once SS support is added, this logic will need to be extended 
to account for the SS enable state as well. The condition would be 
conceptually similar to:

if (MESON_PARM_APPLICABLE(&pll->frac_mode) &&
     (frac || (MESON_PARM_APPLICABLE(&pll->ss_en) &&
               meson_parm_read(clk->map, &pll->ss_en))))
         meson_parm_write(clk->map, &pll->frac_mode, 1);

In other words, frac_mode must remain enabled when either fractional 
division is in use or SS is enabled.

[1] 
https://elixir.bootlin.com/linux/v7.4-rc4/source/include/linux/clk-provider.h#L293

>   	}
>   
>   	/* If the pll is stopped, bail out now */
> diff --git a/drivers/clk/meson/clk-pll.h b/drivers/clk/meson/clk-pll.h
> index 1100bd795056..c8ca0a037413 100644
> --- a/drivers/clk/meson/clk-pll.h
> +++ b/drivers/clk/meson/clk-pll.h
> @@ -24,6 +24,7 @@ struct meson_clk_pll_data {
>   	struct parm en;
>   	struct parm m;
>   	struct parm frac;
> +	struct parm frac_mode;
>   	struct parm l;
>   	struct parm rst;
>   	struct parm current_en;
> 

-- 
Best regards,
Chuan

