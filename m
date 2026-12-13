Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797164049;
	b=Ylaq863FOMNSJuGWetbFxOJv7ldOTCvD0/mvrZ04U9Di6qkH7TkjY9iMZUu98Rn9u9NS
	 72vlbO6ZiAO5KdYVPFe1gZzpi4uK+8++UFPAQ2mSKpo1N4VB5X+oELcS5qGVW5Et8yHPL
	 rB7PuX9MGuufcVtBArT4eVQh/sAHOQcQxoIq52l5vZ0I1RG6juJ6Q0RfS25v+5xFly4jc
	 uzc3cH6dIMq0cT4eokVy//nGPELT7FtRw+WbOz8vMoADaDMg2MN6oxYLk8kw7bWpwOsNO
	 1h+wEFXdtwhV0x85cibqRyzH+heu/f+os1L0svaLSph+iorQIPpz4dqE1RssnaT9iEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797164049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=PxaoK2/adpUB0fgOvDcH6PnQnIBKzA3F9hmg67aG7+Q=;
	b=JUEKbzfnr9cZlQ5E14slQoRkmOqZPjx3PkE3aSwz7coEkb17ravUC/4DlysrVeY4FREe
	 vQacix3Ghq2EDKctc43qOMqAIEy/5K+6E/GIV6uol1/EDu3TpAfjlEWU6ei1Ch4VvOYKa
	 Qwhjm6m8rscZtpmmJgiwN2FO9tg6+gWMsD8VaCcOS0DDo/5ITVvkI8z4z4qHzTfN7u8IO
	 acoqy9oeU3svONDnT66PUwN2KrdxDAMaQ5zCGwEnuOGZAJHUW05tZK4IGMzRu9UgOLAmy
	 PjwGOpF2BIEwWEQAHwZzgzvTYVJMbEq6w6gfU0t5G02wras19TIpNeyGOCrawp73aVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F2RP8iHY;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31932606A329
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 12:14:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31932606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F2RP8iHY
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f06ff94acfso11692685ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 04:14:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797164047; x=1797768847; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PxaoK2/adpUB0fgOvDcH6PnQnIBKzA3F9hmg67aG7+Q=;
        b=F2RP8iHY8Tnac/nZ/di10z0Yv0WD+JURyxOZe0ZJILQ90PPB85rzzgIScKuc+1EfQF
         Idpt9+9TjFOqPibpajfeCV2ukFEGeFBgNfwVJQPLixw+js1VLEOJA2ApQSInbKUY9Ziy
         Gcnyz2QZhN1UQnBYhVmGG4EsUaReym3IRc//4O7gUATg74UgU0ZmMQj3WI83PPbh3XtV
         RIXWjOGP0Pxa9b5MEo9rk1wUtaferTcHEUwIde4AG9etI/iQ5+ORo6/uoBxC7azj629Y
         lTixkFrTa3Ww6LRWQbUdgjIqrUY1ClsWLJ8cmBuaJyh3fGkRnUpCcWh34Rx4vZwN9Mzf
         Ki6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797164047; x=1797768847;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PxaoK2/adpUB0fgOvDcH6PnQnIBKzA3F9hmg67aG7+Q=;
        b=yDLZhKP0RaduBEUqrXNdxuIt/faRtuw1dRZlR3QEzTa6R+AHdy1xhJyw5M0+ERTKRO
         LQ8RhZCzcvJie8xX0iP9UlNphGyvU8+6WondZWBc1FRGggK8FdWS6eKA13HbfUSN8SqQ
         GjzuaTfOR5r0smzvUnOOu+vFdquG+z/cgcDffY58nASj3jIuQZCTaGIjs6sA1GgiTt4k
         Xo9rnD0ZQLLEki0tahu/+3ODh9qAzvnxbb34rIMsHrhH+qbzncGU3k4mBxDIn8kxW5Q/
         gvBOtTNrPcOznLvJGTrywIJ5pXe4l5D/BMKuNg5REH7IIeRTjegsrza/qvoon1IimYs7
         7+hg==
X-Forwarded-Encrypted: i=1; AL+hErH3unnnroaGqbjW585d7h1jaAV4a9ZNiHkAHddVs/LKcQ+DSNGDy5+y7sONrdUP1v9fQUucxv31ivnRI3U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyTR5lQ370pfyqW1iCvSHEqGSL+vCjSccFfhB1U53Q9l5FoJAr
	Zh/FU1PR6loCuGbPSzuNtU/sDceuPBBdQHw/s9klgXQYUJ6u0tMF8kfv
X-Gm-Gg: AZFdTZfvvHFaXm1jQFqXTPP1gtAlIWKXJTfp+ZG2ebHkcoKBSZ32O4yV1zRMXgq6Otq
	7eVkFIcSpuV/QPSvsTiL4ZowrBHdaGFGkiZ4lGqE5+tJQ88EAEhjyuUp1q2Xixcojf1seTTY7wj
	plH45mjxR1XhwK+oxbEIfdgIzZuV6eGy+MVeJuNs251+lwB67EYWS8QJwyvixCJ88u49or3Z+Qx
	igrWLUSZDZdIEON4zqjHgJwlYF7cci3FMr85E4uCpw4kD7BZQ46bwe2H5tg/JE/JZKxI0ylZPHN
	BHZ6RrlQ2W+zKLsfmTWJjZmHvbyjOHBzQy2WBt5I6hdgPSbw2nY8SBdquCWvNmJ7hSVZNTareZN
	ea7I8DaCSCnjjZqbY6lF7apaHgp8O9LSHaPdmA4vp3Q5BzBhgElBsD4ufUjWMX1qOi8nIqIuKAV
	4K+Sa/r5s6/IHeazRz3njBFTFyRV5yrM5KdWxoXZJ/GBtUXXvCkxam6ClbpWfU6O2dLpjhkLgzZ
	mSVmahKDWCB14u0fiG0SfV3zqRlrfKM9EPlKiLG3/f2gHCiZ4ci/8foVyBFoTkv40w4Lr9msmYu
	y9E/qUuN+4VSKDgaYl1mMaI=
X-Received: by 2002:a17:903:fae:b0:2f0:21d5:7cc0 with SMTP id d9443c01a7336-2f49f54f931mr30834375ad.41.1797164047417;
        Sun, 13 Dec 2026 04:14:07 -0800 (PST)
Received: from localhost ([2a13:edc0:18:16f::a])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307b65fsm17552055ad.20.2026.12.13.04.14.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:14:06 -0800 (PST)
Date: Sun, 13 Dec 2026 20:14:02 +0800
From: Mingyou Chen <qby140326@gmail.com>
To: tsubakui39@gmail.com
Cc: Ilya Gladyshev <ilya.gladyshev@linux.dev>, 
	Hans de Goede <hansg@kernel.org>, Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Armin Wolf <W_Armin@gmx.de>, platform-driver-x86@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH 1/4] platform/x86: bitland-mifs-wmi: Skip platform
 profile on echoed GET
Message-ID: <ax6LQPkMqt4zK7uH@qby-laptop>
References: <20261213-huaqin-hqwi-tm2127-v1-0-1b315d8dd4db@gmail.com>
 <20261213-huaqin-hqwi-tm2127-v1-1-1b315d8dd4db@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213-huaqin-hqwi-tm2127-v1-1-1b315d8dd4db@gmail.com>

On 26/12/13 07:30PM, tsubaki39 via B4 Relay wrote:
> From: tsubaki39 <tsubakui39@gmail.com>
> 
> On some laptops exposing the Bitland MIFS control GUID, such as the
> TIMI A29R (TM2127), GET for WMI_FN_SYSTEM_PER_MODE (0x0800) is not
> implemented and WMAA returns the 32-byte request buffer untouched.
> Because bitland-mifs-wmi registers a platform_profile handler anyway,
> reading the profile returns -EIO and gets in the way of another driver
> providing platform profiles.
> 
> Factor out bitland_mifs_wmi_invoke() and check at probe time whether
> GET 0x0800 is echoed back verbatim. If so, skip registering the
> platform_profile device and AC notifier, and guard the profile
> notifier callbacks when pp_dev is NULL. Also return NOTIFY_DONE from
> bitland_notifier_callback() for events it does not handle.
> 
> Signed-off-by: tsubaki39 <tsubakui39@gmail.com>
> ---
>  drivers/platform/x86/bitland-mifs-wmi.c | 102 ++++++++++++++++++++++----------
>  1 file changed, 72 insertions(+), 30 deletions(-)
> 
> diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
> index e0f7911faad..a7d79925741 100644
> --- a/drivers/platform/x86/bitland-mifs-wmi.c
> +++ b/drivers/platform/x86/bitland-mifs-wmi.c
> @@ -10,6 +10,7 @@
>  #include <linux/acpi.h>
>  #include <linux/array_size.h>
>  #include <linux/bits.h>
> +#include <linux/cleanup.h>
>  #include <linux/container_of.h>
>  #include <linux/dev_printk.h>
>  #include <linux/dmi.h>
> @@ -24,10 +25,12 @@
>  #include <linux/kernel.h>
>  #include <linux/leds.h>
>  #include <linux/module.h>
> +#include <linux/mutex.h>
>  #include <linux/notifier.h>
>  #include <linux/platform_profile.h>
>  #include <linux/pm.h>
>  #include <linux/power_supply.h>
> +#include <linux/slab.h>
>  #include <linux/stddef.h>
>  #include <linux/string.h>
>  #include <linux/sysfs.h>
> @@ -305,21 +308,28 @@ struct bitland_mifs_wmi_data {
>  	bool profile_saved;
>  };
>  
> +static int bitland_mifs_wmi_invoke(struct bitland_mifs_wmi_data *data,
> +				   const struct bitland_mifs_input *input,
> +				   struct wmi_buffer *out)
> +{
> +	struct wmi_buffer in_buf = { .length = sizeof(*input), .data = (void *)input };
> +
> +	guard(mutex)(&data->lock);
> +	return wmidev_invoke_method(data->wdev, 0, 1, &in_buf, out,
> +				    sizeof(union bitland_mifs_output_buf));
> +}
> +
>  static int bitland_mifs_wmi_call(struct bitland_mifs_wmi_data *data,
>  				 const struct bitland_mifs_input *input,
>  				 struct bitland_mifs_output_head_rc *output)
>  {
> -	struct wmi_buffer in_buf = { .length = sizeof(*input), .data = (void *)input };
> -	struct wmi_buffer out_buf = { 0 };
> +	struct wmi_buffer out_buf;
>  	const u8 *payload_data;
>  	__le16 return_code;
>  	__le16 function;
>  	int ret;
>  
> -	guard(mutex)(&data->lock);
> -
> -	ret = wmidev_invoke_method(data->wdev, 0, 1, &in_buf, &out_buf,
> -				   sizeof(union bitland_mifs_output_buf));
> +	ret = bitland_mifs_wmi_invoke(data, input, &out_buf);
>  	if (ret)
>  		return ret;
>  
> @@ -361,6 +371,24 @@ static int bitland_mifs_wmi_call(struct bitland_mifs_wmi_data *data,
>  	return 0;
>  }
>  
> +/* Some firmware leaves the request buffer unchanged for unsupported queries. */
> +static bool bitland_mifs_query_echoed(struct bitland_mifs_wmi_data *data,
> +				      enum bitland_mifs_function function)
> +{
> +	struct bitland_mifs_input input = {
> +		.operation = cpu_to_le16(WMI_METHOD_GET),
> +		.function = cpu_to_le16(function),
> +	};
> +	struct wmi_buffer out;
> +
> +	if (bitland_mifs_wmi_invoke(data, &input, &out))
> +		return false;
> +
> +	void *reply __free(kfree) = out.data;
> +
> +	return out.length == sizeof(input) && !memcmp(reply, &input, sizeof(input));
> +}
> +
>  static int laptop_profile_get(struct device *dev,
>  			      enum platform_profile_option *profile)
>  {
> @@ -923,23 +951,51 @@ static int bitland_notifier_callback(struct notifier_block *nb,
>  		brightness = data;
>  		led_classdev_notify_brightness_hw_changed(&data_ctx->kbd_led,
>  							  *brightness);
> -		break;
> +		return NOTIFY_OK;
>  	case BITLAND_NOTIFY_PLATFORM_PROFILE:
> +		if (!data_ctx->pp_dev)
> +			return NOTIFY_DONE;
> +
>  		platform_profile_notify(data_ctx->pp_dev);
> -		break;
> +		return NOTIFY_OK;
>  	case BITLAND_NOTIFY_PLATFORM_PROFILE_CYCLE:
> -		if (data_ctx->pp_dev)
> -			platform_profile_cycle();
> -		break;
> +		if (!data_ctx->pp_dev)
> +			return NOTIFY_DONE;
> +
> +		platform_profile_cycle();
> +		return NOTIFY_OK;
>  	case BITLAND_NOTIFY_HWMON:
>  		fan_info = data;
>  
>  		hwmon_notify_event(data_ctx->hwmon_dev, hwmon_fan,
>  				   hwmon_fan_input, fan_info->channel);
> -		break;
> +		return NOTIFY_OK;
> +	default:
> +		return NOTIFY_DONE;
>  	}
> +}
> +
> +static int bitland_mifs_register_profile(struct bitland_mifs_wmi_data *data)
> +{
> +	struct device *dev = &data->wdev->dev;
> +	int ret;
> +
> +	if (bitland_mifs_query_echoed(data, WMI_FN_SYSTEM_PER_MODE))
> +		return 0;
> +
> +	data->pp_dev = devm_platform_profile_register(dev, DRV_NAME, data, &laptop_profile_ops);
> +	if (IS_ERR(data->pp_dev))
> +		return PTR_ERR(data->pp_dev);
> +
> +	if (!bitland_has_battery_entries(data->quirks))
> +		return 0;
>  
> -	return NOTIFY_OK;
> +	data->ac_notifier.notifier_call = bitland_ac_notify;
> +	ret = register_acpi_notifier(&data->ac_notifier);
> +	if (ret)
> +		return ret;
> +
> +	return devm_add_action_or_reset(dev, bitland_ac_notifier_unregister, &data->ac_notifier);
>  }
>  
>  static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
> @@ -996,23 +1052,9 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
>  	}
>  
>  	/* Register platform profile */
> -	drv_data->pp_dev = devm_platform_profile_register(&wdev->dev, DRV_NAME, drv_data,
> -							  &laptop_profile_ops);
> -	if (IS_ERR(drv_data->pp_dev))
> -		return PTR_ERR(drv_data->pp_dev);
> -
> -	if (bitland_has_battery_entries(drv_data->quirks)) {
> -		drv_data->ac_notifier.notifier_call = bitland_ac_notify;
> -		ret = register_acpi_notifier(&drv_data->ac_notifier);
> -		if (ret)
> -			return ret;
> -
> -		ret = devm_add_action_or_reset(&wdev->dev,
> -					       bitland_ac_notifier_unregister,
> -					       &drv_data->ac_notifier);
> -		if (ret)
> -			return ret;
> -	}
> +	ret = bitland_mifs_register_profile(drv_data);
> +	if (ret)
> +		return ret;
>  
>  	/* Register hwmon */
>  	drv_data->hwmon_dev = devm_hwmon_device_register_with_info(&wdev->dev,
> 
> -- 
> 2.56.1
> 
> 
Hi, the code looks good overall.
Just one problem: Please use your known identity for your contribution
https://docs.kernel.org/process/submitting-patches.html#sign-your-work-the-developer-s-certificate-of-origin

With that updated in v2, feel free to include the tag:

Reviewed-by: Mingyou Chen <qby140326@gmail.com>
