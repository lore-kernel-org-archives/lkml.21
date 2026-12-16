Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393624;
	b=txPi9BWBEBL4Wz/swCo7QLnzT168aYmS3Cp/AxpbpGOxeEIxrSPl610x7INVBb49gpOu
	 7EnJNjSUkmcYjTY8aNrWk2yHoIMp+jct5w4lZ6C8Qx1UfubxIWgn784bnZKE5SI8Yt+HD
	 bia/r6SJ30gMfsDjvi7Do3Gz7tFfM1FpLGjNbH/GfriHjJiAQYI9Gk70Vsya9JQrV6y1m
	 P9qFejzVOKPNYZ57/rfiVSi65eLsMjrttkBHd9RQ2l0B99t8WOqatlgh/OLfU9HwxyjQD
	 rtbArClB6Aa1hLXTcP0oheooguKILBsTXO/IbXkjzA9kVA4pEo09i6+lmBSUHHBPLug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=aTJrPwuhx1jzAokzpYUDScxOJB1yFo6CLCYBBAzlS6w=;
	b=i3MGWskDtqPLhTu3qcTY00Adt0HmqP5mKYQ538KBI+D4ATZi9g4Pz9ey6wBu4wXq8j36
	 aJj5XiRllTn3x5OZCnp+vUTyqyHYBP9VbZsRwbcMEEZve8VvrUd+X7pI/yd6EQ4Yy1Jxa
	 lVloUAPC1dc9YHRuqyacupFvB/jyOfsoYVMb1w4o7yXDSAvqB+RCePlg57jERusa4/9Ws
	 sEtlW5p009CRmKNrbje3QUXrrssv9Sy9CNyg8oYstOvbBUfAjzmOYr/+hozs+Y67pScfb
	 R0OIc7rXkubu5+p0Vsu49bsVJHUQatG3wyFz/dEG5PuzyevYcznFgj8oYpFZZUY9JOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kaEScoYe;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16824606A332
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16824606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kaEScoYe
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-170135e43c7so2078058c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:00:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797393622; x=1797998422; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aTJrPwuhx1jzAokzpYUDScxOJB1yFo6CLCYBBAzlS6w=;
        b=kaEScoYeYx+KTRom9942NsFp52b1r31nPmftHkAon8J4yH0lcbt6xhMQpKsocrUs+5
         WTOCbGRpM1H86iTkVP7txzdxrZYiifZiALJR4akkRMT01bZyxZ0r+BZaXKByENsfG4sz
         lILLW++kMo+rA8/y4AqTNIxnhSixzC+wylobsqYwg/IKdGNt29XSly0+mQABr9tuHAlc
         MmXQWCiH3vqlvNW1NnxAbRWX/j5eOTTuT5fLiasaif8+E83uWEsmbPxa3vzX1vS5lhdx
         xxnqJxqiSQfjJ9m5SVhr7tg8V/I0Z8xovSxRczjtAEWrUbPln2QtkImW2l3mTU6nyPQZ
         EI3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797393622; x=1797998422;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aTJrPwuhx1jzAokzpYUDScxOJB1yFo6CLCYBBAzlS6w=;
        b=ZECJV1kmnBB5FJQbRvhaRNPETZzNbfWr9cDZ0JdkOxz4/jB5Tx4cAG05c8juX7TJQs
         D6I619Wh+Itlw64p5d2bJerEoR89NjjMrS58WHLoGTI/4l1JXnkC/4J4WtpHg7UXw3vj
         4KwgbjQ/TVfMpGIVpaJ8yNEI97ke1YYUAE0fL0VLWAPvyNkdngQxrc473Ux5jM2qaVzH
         yyGv4EIjbiN/LcaKzyH7rTx+ItEG7MjIoizC6P9nuLy6P4Iu6lWS/hqo4G79CD8bPwjx
         JXCgq7p752fSNJGV91RFJ7GvtGF8D+YBHP5tbuUrFfumyxqS8vSlIrXGFvbD496wB4ka
         1CAQ==
X-Forwarded-Encrypted: i=1; AL+hErHcxu4BZdxZnl5cy0KPsYsZdJ+BlYwfkp3wTt+ZRS3q7z5QgJmiZyutXyo/KRd31IFhFK0tFgD2LZuZLPs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGR6rInUvlVATyL370wwLrry4Xp+uuqbQii0OIR/g2uRR2fmZJo
	83emP1roP3tmfT1SDEC+o5A4mI89/76aA5Hlf6twGbpGyADSwP0ARhIf
X-Gm-Gg: AZFdTZdftxhguPXNeRM/yAqtvlAEwKrHC2EVVm8FvKa9PLFoXU+HUv9tb/rUnxekr7r
	HdJZ1JCl8QSkwROtsy5gUxMkWfweocfqUkWUaevTabnB3eQYOiRbmcyeEWgYtEhFh92c62ZMDb8
	0Yg0onXFO/GYuEKLdDLZV6gECLlfCQyG0x+Q8olhFcpvCeN0JNy9RU/0NiiR3XYKuuwaVoUoIP5
	VZQerM1Y9Bu8HOOLz4R85IljalCcFhCrUmXIAOHDgi+H/bTEeLfB9Q0ho0ILWpXHhfbp2reTQYW
	vyvJQ7Nqv9uDk4oD8b6tvIODMFgdI68GgIdrb52bDFkum9vF6DjypAFD0QKl8Q060ZHO6pSoIPP
	xB0ttp3ReXAVIO6HTU8s8VAzz0/xxM3NjduIO5pQUsl9MxNF6cvB5bA65yRw4003cENR1LSuD8j
	eDWpf0XQ+EFDUntVIDc2hKkKrFk/rGmAR7bOXd4aKeG8+NfSzcbZ/vnmumR+fDQN8VVJo2N0IAH
	Hz2G8JZ3/7FQeRC/GzwaJ/nt39Bcx97doVJ6/+feaakeZUrn045FS1OiY6BFCcircZ/IFSSAzpy
	LzZciUhO5FOwJ4ALJa9CWu23txzFEwNLDwL+ZXkJ4p7qYGjyQ/Xz+uSSrTddEPs=
X-Received: by 2002:a05:701a:698f:10b0:16d:1e24:5cc3 with SMTP id a92af1059eb24-1b8ed24bf85mr869331c88.19.1797393621950;
        Tue, 15 Dec 2026 20:00:21 -0800 (PST)
Received: from localhost ([20.89.137.63])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm8067245c88.6.2026.12.15.20.00.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:00:21 -0800 (PST)
Date: Wed, 16 Dec 2026 12:00:18 +0800
From: Mingyou Chen <qby140326@gmail.com>
To: tsubakui39@gmail.com
Cc: Ilya Gladyshev <ilya.gladyshev@linux.dev>, 
	Hans de Goede <hansg@kernel.org>, Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, 
	Guenter Roeck <linux@roeck-us.net>, Armin Wolf <W_Armin@gmx.de>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	linux-doc@vger.kernel.org
Subject: Re: [PATCH v3 3/4] platform/x86: bitland-mifs-wmi: Export notifier
 registration
Message-ID: <ayIMeb5lQh1i54z_@qby-laptop>
References: <20261215-huaqin-hqwi-tm2127-v3-0-f24c0525c877@gmail.com>
 <20261215-huaqin-hqwi-tm2127-v3-3-f24c0525c877@gmail.com>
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
In-Reply-To: <20261215-huaqin-hqwi-tm2127-v3-3-f24c0525c877@gmail.com>

On 26/12/15 10:37AM, Miqi Zhang via B4 Relay wrote:
> From: Miqi Zhang <tsubakui39@gmail.com>
> 
> The MIFS WMI event GUID (46C93E13-EE9B-4262-8488-563BCA757FEF) is also
> used on laptops that control platform profiles through a separate WMI
> interface. bitland-mifs-wmi already handles the event device
> independently of the control interface.
> 
> Move the notifier action types into bitland-mifs-wmi.h and export
> devm_bitland_mifs_register_notifier() under the BITLAND_MIFS_WMI
> namespace so other drivers can subscribe to events directly.
> 
> Signed-off-by: Miqi Zhang <tsubakui39@gmail.com>
> ---
>  MAINTAINERS                             |  2 +-
>  drivers/platform/x86/bitland-mifs-wmi.c | 33 ++++++++++++++++++---------------
>  drivers/platform/x86/bitland-mifs-wmi.h | 33 +++++++++++++++++++++++++++++++++
>  3 files changed, 52 insertions(+), 16 deletions(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index ba7650cb86b..87a84141d7f 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -23697,7 +23697,7 @@ M:	Mingyou Chen <qby140326@gmail.com>
>  M:	Ilya Gladyshev <ilya.gladyshev@linux.dev>
>  L:	platform-driver-x86@vger.kernel.org
>  S:	Maintained
> -F:	drivers/platform/x86/bitland-mifs-wmi.c
> +F:	drivers/platform/x86/bitland-mifs-wmi.[ch]
>  
>  REDPINE WIRELESS DRIVER
>  L:	linux-wireless@vger.kernel.org
> diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
> index f032aeb775b..595c1279f9b 100644
> --- a/drivers/platform/x86/bitland-mifs-wmi.c
> +++ b/drivers/platform/x86/bitland-mifs-wmi.c
> @@ -17,6 +17,7 @@
>  #include <linux/device.h>
>  #include <linux/device/devres.h>
>  #include <linux/err.h>
> +#include <linux/export.h>
>  #include <linux/hwmon.h>
>  #include <linux/init.h>
>  #include <linux/input-event-codes.h>
> @@ -39,6 +40,8 @@
>  #include <linux/units.h>
>  #include <linux/wmi.h>
>  
> +#include "bitland-mifs-wmi.h"
> +
>  #define BI_HOTKEY_CODE(id, low, high) \
>  	(((u32)(high) << 24) | ((u32)(low) << 16) | ((u32)(id) << 8) | WMI_EVENT_TYPE_HOTKEY)
>  
> @@ -281,18 +284,6 @@ struct bitland_mifs_event {
>  
>  static BLOCKING_NOTIFIER_HEAD(bitland_notifier_list);
>  
> -enum bitland_notifier_actions {
> -	BITLAND_NOTIFY_KBD_BRIGHTNESS,
> -	BITLAND_NOTIFY_PLATFORM_PROFILE,
> -	BITLAND_NOTIFY_PLATFORM_PROFILE_CYCLE,
> -	BITLAND_NOTIFY_HWMON,
> -};
> -
> -struct bitland_fan_notify_data {
> -	int channel; /* 0 = CPU, 1 = GPU */
> -	u16 speed;
> -};
> -
>  struct bitland_mifs_wmi_data {
>  	struct wmi_device *wdev;
>  	struct mutex lock;		/* Protects WMI calls */
> @@ -972,6 +963,20 @@ static const struct key_entry bitland_mifs_wmi_keymap[] = {
>  	{ KE_END }
>  };
>  
> +/**
> + * devm_bitland_mifs_register_notifier() - Subscribe to Bitland MIFS events
> + * @dev: Device for resource management
> + * @nb: Notifier block for the events
> + *
> + * Context: Process context. May sleep.
> + * Return: %0 on success or a negative error code on failure.
> + */
> +int devm_bitland_mifs_register_notifier(struct device *dev, struct notifier_block *nb)
> +{
> +	return devm_blocking_notifier_chain_register(dev, &bitland_notifier_list, nb);
> +}
> +EXPORT_SYMBOL_NS_GPL(devm_bitland_mifs_register_notifier, "BITLAND_MIFS_WMI");
> +
>  static int bitland_notifier_callback(struct notifier_block *nb,
>  				     unsigned long action, void *data)
>  {
> @@ -1111,9 +1116,7 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
>  		return ret;
>  
>  	drv_data->notifier.notifier_call = bitland_notifier_callback;
> -	return devm_blocking_notifier_chain_register(&wdev->dev,
> -						     &bitland_notifier_list,
> -						     &drv_data->notifier);
> +	return devm_bitland_mifs_register_notifier(&wdev->dev, &drv_data->notifier);
>  }
>  
>  static bool bitland_is_ai_key_scancode(unsigned int code)
> diff --git a/drivers/platform/x86/bitland-mifs-wmi.h b/drivers/platform/x86/bitland-mifs-wmi.h
> new file mode 100644
> index 00000000000..f19e4085e44
> --- /dev/null
> +++ b/drivers/platform/x86/bitland-mifs-wmi.h
> @@ -0,0 +1,33 @@
> +/* SPDX-License-Identifier: GPL-2.0-or-later */
> +#ifndef _BITLAND_MIFS_WMI_H_
> +#define _BITLAND_MIFS_WMI_H_
> +
> +#include <linux/kconfig.h>
> +#include <linux/types.h>
> +
> +struct device;
> +struct notifier_block;
> +
> +enum bitland_notifier_actions {
> +	BITLAND_NOTIFY_KBD_BRIGHTNESS,
> +	BITLAND_NOTIFY_PLATFORM_PROFILE,
> +	BITLAND_NOTIFY_PLATFORM_PROFILE_CYCLE,
> +	BITLAND_NOTIFY_HWMON,
> +};
> +
> +struct bitland_fan_notify_data {
> +	int channel; /* 0 = CPU, 1 = GPU */
> +	u16 speed;
> +};
> +
> +#if IS_REACHABLE(CONFIG_BITLAND_MIFS_WMI)
> +int devm_bitland_mifs_register_notifier(struct device *dev, struct notifier_block *nb);
> +#else
> +static inline int devm_bitland_mifs_register_notifier(struct device *dev,
> +						      struct notifier_block *nb)
> +{
> +	return 0;
> +}
> +#endif
> +
> +#endif

Looks great!

Reviewed-by: Mingyou Chen <qby140326@gmail.com>
