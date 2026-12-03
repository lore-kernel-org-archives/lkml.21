Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293562;
	b=4DCV+KRvs8yzDZcgEn5f1BeG9hKODO4hoB2ybSwpm668G5v4IhRzgE3Hp1UDN6KpFc52
	 5BfyIVzEwIQkUY/cfmnR+nrpHVcL9xOY3Olvnt0zbgX37gkpiLuHv1UERatBAmd7QNzgK
	 KTuLVE2UR63RAh5n14tn9l1lVIY+wRyDSC7LpFG5h+kzy+C6S+IMMUzVicLm+9K0xI+ih
	 Q6koFbfATIhlaWpyHgGcFhyki2S68tINzHu7rJ1vGqSu5ori27ztJZbnGcmHIOl4xHaGD
	 ys5FAhB4vTWJIo2EWZaQL/MpmXaWklftds6B2r14YHU2NIMSqVT5q4a0TxgU/Vn8KAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=6J0SjAErLNlpqc35ipC9n6hhYVBpuygEHSX7KVdn0bc=;
	b=eSUQ8QkHQy2rf+tLApdHyGPVSo5TLe1ybC0fVqUFJE5V9sIy5EnHjVuO9OHqmI8XSBG9
	 aiZYabNn00U1BEnNGNLti4SZwVv9nALQEyxHnihyNVuNARVPQznrti5lvqeZutsxP3Kkh
	 IuZsYNigfFx0xt8CiitgSHw1qAF6muLSE7iKkKI+ZrK3HMl8GCF0gClYVLeyTpoBHKdhg
	 xVn5A5v6FhWFFvASEPUASXrNAxuCh/xh2pz6yECZp0sQFfRLfO1chsDVpdwBbJ03nGu8y
	 qPqv7GAqXdOLizZ+0lVGbP68SsRHR35nczGICuJ1mKBnh9t8KkENPz3xIbYfx7iWlcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vZ0qJPAH;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA8A9606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:26:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA8A9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vZ0qJPAH
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso391621f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:26:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796293560; x=1796898360; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6J0SjAErLNlpqc35ipC9n6hhYVBpuygEHSX7KVdn0bc=;
        b=vZ0qJPAHFPu4FNPUBpPQ3rhT1bKRjrbpyJQL7zv6bcNYdDEX4h5QZanl6dpG2kKNs8
         62SHe+5NyKnQJ0ui3cMqC/AMqJP3hu4KcAGiw2TsbwPSmgqyXhdofs8LduP/MBqK1xUX
         BdOPGvfM/vRBEpRDLDzCa8wjr0CNfhVfslJDedBDI6Rar1DiHJcU8LFGysKy7IkICqL0
         r394+rMSEbJ9Mi331dY2aaqSR6WUcupnFmG4wyWKjwKT8f6PbsC73wpjG72pVLdjA2Zz
         IR1FfU8PXRz8pBcVD3q6pUnVoSRVhpJ9jF1yIKOEXfUa+4zc4yxOpoLEVDLqLTDGZeqt
         BSSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293560; x=1796898360;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6J0SjAErLNlpqc35ipC9n6hhYVBpuygEHSX7KVdn0bc=;
        b=Y7PWdfrOUvy9KmooxbGQCjl3OvjSEdH8tc852aB9A4HIFFjldJc4s6tL0MtlCEgZc0
         E8exNO1htnvkOUQLBdoaolIxWP3d9SSNq7IR6u1AM9+xu3xkGDDJyh85hNCO+3kAmxC/
         DJyYApzOEFLzyPek53UCIzfPi568JBjCdRXOf7Kr0+Xz/SD55e1H3sUsjr77KQJ91Ael
         5kwAYokxaBPNttqlwYr6E3eauIC8LyibnR78SPl5v3CGme/fn5HEIDHACqZvcg+pFKAP
         HLBrKwm3V8GCeSkrfbD34M/bZzjlmn5m+fhTz1jqSBC2hVCRz/z97+y2xQ1uVKdEHpaO
         pBtA==
X-Forwarded-Encrypted: i=1; AL+hErGus1TlluuqXGw0PUNY+41JSzvYY7C5xHa16TfSOfUo8nz15LC+E22uo8Qhe7IcPhaUeQPM3SCFF6ShtIw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8J55M12JxpXvcatZQVfQNh3s862V/2dsI9sRbEBYXVg1dMBOE0
	mxcJ856IU3WgI+u5RgLx624EEYWGHmmLuhxFZ0p8xjL+tWbkKG24hVWMiky2ycvQ4Bg=
X-Gm-Gg: AZFdTZdcVov1yvfETF5+HJYvtSfze4a2f8RjUjNGG5QNZdUGncFb6dqh58S29IJBpyY
	lVgabxawJJrmvvuChmAt9gZvqw5RHrKMJIsu97tsb2BpSvLmxoRn6+PeXrr82Ff/fvSgOpg3dAH
	WjFKjfGPCNksQ22mz/bRxLn5H4gmID/CHaRx65Dz+7cyftF5SOt0NuYucD7JQggO/3JW+O5SzIn
	DpR2RXvISP2cg5Zov6ZO3PhFhmahdB6tMtdBfIjlbCLMLTLY3gQ7nOLYFVznsEzvGp47JtcPALG
	Exjp0OgfHbM664lOhK7j6SeYscBgInWHgyc5nDSqzl68sGoGbpJXEz31SfWActy4foCBW+mzbAS
	ZGqu+wx3tGkhDMhvBz8kajMPFUjamqKJTbO3b1ImY7Hilb/YSxHoyGFsJLSGV4fPCCwg/P5PZ7Y
	trNeIae7GxWPTc+fZ6vjvOpfFCpFd7MKJqaqlenAb/MfvrQIZT6039wp2NmU57yH6WC+PJ4nr3a
	gxoOMQfxYzBIDQWRwlfS8ZdE5wbsWKRqGsOzPP890psQvmF5ufeVgZSkywHbV1QCURGHGzU0/0Z
	JBMCO77eIOqjB3WSfrBzOjutD+iM+yE9BH2LbaJt5OY59MGjY9gt6g7u/Tuea7ElfD7nG7zZxrj
	7L8xougc=
X-Received: by 2002:a05:600c:6290:b0:4a3:59c9:a743 with SMTP id 5b1f17b1804b1-4bb8882a21amr790935275e9.27.1796293560089;
        Thu, 03 Dec 2026 02:26:00 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b? ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9067a0e6sm641111735e9.4.2026.12.03.02.25.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:25:59 -0800 (PST)
Message-ID: <326ae872-ca1f-4f81-82a9-2a6a8e09b282@linaro.org>
Date: Thu, 3 Dec 2026 11:25:56 +0100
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
Subject: Re: [PATCH v9 02/13] drm/panel: panel-hitachi-tx10d07vm0baa: Convert
 to use MIPI DBI bus
To: Svyatoslav Ryhel <clamor95@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Thierry Reding <thierry.reding@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Mikko Perttunen <mperttunen@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261130114155.72920-1-clamor95@gmail.com>
 <20261130114155.72920-3-clamor95@gmail.com>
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
In-Reply-To: <20261130114155.72920-3-clamor95@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/30/26 12:41, Svyatoslav Ryhel wrote:
> Switch from a generic platform driver to a dedicated MIPI DBI Type B
> driver.
> 
> Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> ---
>   .../drm/panel/panel-hitachi-tx10d07vm0baa.c   | 32 ++++++++-----------
>   1 file changed, 14 insertions(+), 18 deletions(-)
> 
> diff --git a/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c b/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c
> index 83c2af1be9755..8c17132728807 100644
> --- a/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c
> +++ b/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c
> @@ -6,16 +6,14 @@
>   #include <linux/gpio/consumer.h>
>   #include <linux/media-bus-format.h>
>   #include <linux/module.h>
> -#include <linux/of_platform.h>
> -#include <linux/platform_device.h>
> -#include <linux/property.h>
> +#include <linux/of.h>
>   #include <linux/regulator/consumer.h>
>   
>   #include <video/mipi_display.h>
>   
>   #include <drm/drm_mipi_dbi.h>
> +#include <drm/drm_mipi_dbi_bus.h>
>   #include <drm/drm_modes.h>
> -#include <drm/drm_of.h>
>   #include <drm/drm_panel.h>
>   #include <drm/drm_probe_helper.h>
>   
> @@ -25,7 +23,7 @@ static const struct regulator_bulk_data hitachi_tx10d07vm0baa_supplies[] = {
>   
>   struct hitachi_tx10d07vm0baa {
>   	struct drm_panel panel;
> -	struct mipi_dbi *dbi;
> +	struct mipi_dbi_device *dbidev;
>   
>   	struct regulator_bulk_data *supplies;
>   	struct gpio_desc *reset_gpio;
> @@ -40,9 +38,10 @@ static inline struct hitachi_tx10d07vm0baa *to_hitachi_tx10d07vm0baa(struct drm_
>   ({ \
>   	const u8 d[] = { seq }; \
>   	struct drm_panel *panel = &(priv)->panel; \
> +	struct mipi_dbi_device *dbidev = (priv)->dbidev; \
>   	struct device *dev = panel->dev; \
>   	int ret; \
> -	ret = mipi_dbi_command_stackbuf((priv)->dbi, cmd, d, ARRAY_SIZE(d)); \
> +	ret = mipi_dbi_command_stackbuf((dbidev)->dbi, cmd, d, ARRAY_SIZE(d)); \
>   	if (ret) \
>   		dev_err_ratelimited(dev, "error %d when sending command %#02x\n", ret, cmd); \
>   	ret; \
> @@ -54,10 +53,6 @@ static int hitachi_tx10d07vm0baa_prepare(struct drm_panel *panel)
>   	struct device *dev = panel->dev;
>   	int ret;
>   
> -	priv->dbi = dev_get_drvdata(dev->parent);
> -	if (!priv->dbi)
> -		return -ENODEV;
> -
>   	gpiod_set_value_cansleep(priv->reset_gpio, 1);
>   
>   	ret = regulator_bulk_enable(ARRAY_SIZE(hitachi_tx10d07vm0baa_supplies), priv->supplies);
> @@ -73,7 +68,7 @@ static int hitachi_tx10d07vm0baa_prepare(struct drm_panel *panel)
>   	usleep_range(10000, 11000);
>   
>   	return 0;
> -};
> +}
>   
>   static int hitachi_tx10d07vm0baa_enable(struct drm_panel *panel)
>   {
> @@ -243,9 +238,9 @@ static const struct drm_panel_funcs hitachi_tx10d07vm0baa_panel_funcs = {
>   	.get_modes = hitachi_tx10d07vm0baa_get_modes,
>   };
>   
> -static int hitachi_tx10d07vm0baa_probe(struct platform_device *pdev)
> +static int hitachi_tx10d07vm0baa_probe(struct mipi_dbi_device *dbidev)
>   {
> -	struct device *dev = &pdev->dev;
> +	struct device *dev = &dbidev->dev;
>   	struct hitachi_tx10d07vm0baa *priv;
>   	int ret;
>   
> @@ -264,6 +259,9 @@ static int hitachi_tx10d07vm0baa_probe(struct platform_device *pdev)
>   		return dev_err_probe(dev, PTR_ERR(priv->reset_gpio),
>   				     "Failed to get reset gpio\n");
>   
> +	priv->dbidev = dbidev;
> +	mipi_dbi_set_drvdata(dbidev, priv);
> +
>   	ret = drm_panel_of_backlight(&priv->panel);
>   	if (ret)
>   		return dev_err_probe(dev, ret, "Failed to get backlight\n");
> @@ -272,9 +270,7 @@ static int hitachi_tx10d07vm0baa_probe(struct platform_device *pdev)
>   	if (ret)
>   		return dev_err_probe(dev, ret, "Failed to add panel\n");
>   
> -	platform_set_drvdata(pdev, priv);
> -
> -	return 0;
> +	return devm_mipi_dbi_attach(dev, dbidev);
>   }
>   
>   static const struct of_device_id hitachi_tx10d07vm0baa_of_match[] = {
> @@ -283,14 +279,14 @@ static const struct of_device_id hitachi_tx10d07vm0baa_of_match[] = {
>   };
>   MODULE_DEVICE_TABLE(of, hitachi_tx10d07vm0baa_of_match);
>   
> -static struct platform_driver hitachi_tx10d07vm0baa_driver = {
> +static struct mipi_dbi_driver hitachi_tx10d07vm0baa_driver = {
>   	.driver = {
>   		.name = "panel-hitachi-tx10d07vm0baa",
>   		.of_match_table = hitachi_tx10d07vm0baa_of_match,
>   	},
>   	.probe = hitachi_tx10d07vm0baa_probe,
>   };
> -module_platform_driver(hitachi_tx10d07vm0baa_driver);
> +module_mipi_dbi_driver(hitachi_tx10d07vm0baa_driver);
>   
>   MODULE_AUTHOR("Svyatoslav Ryhel <clamor95@gmail.com>");
>   MODULE_DESCRIPTION("HITACHI TX10D07VM0BAA MIPI DBI Type B panel driver");

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
