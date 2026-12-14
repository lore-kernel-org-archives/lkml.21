Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797219400;
	b=UZGazMPOQ6iFImpm/f6y5Sptc0pQTPhjxC2Aag0BcsNqnpOwnwVRDcVrRaKn1g0SLXAo
	 7whX6E+RjryNfU1lt+C0BCBzmMFj3C1Q5kv3gg/XsTFNxr04xjakKbSVbx/LO+z5544Bu
	 cUXsJaSWdPwNd1B2tOmeKAErnDQTiUIzYs9IFf3d8QXOc4Bfi/ppIpZoRseiGBM+ehtss
	 NGRfOxIyNAjvMOIt90V0HoKpCo6xqqiEyn5AwLFPIx6hysiJCdp2xc9+PTnmxXE0oLEOi
	 Dz/+i8VbZpbXWD6ChSW9ImnAiltS6y33D/M5LDxqowgU6rjfHycdhO3ad6IkAgRtwiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=0fs3sZ82wLh2MnA7lwgGZL3dkNewa2mk0X+AamPJZX4=;
	b=ZOimy/214Y7JSYs6hesJ9WQo7+LkppwfYq+Dc3zhzzS00IYnPviKB7+Ie+aNE2vk0woX
	 9ybe/P4xugJIzQlzfAGUFVzatW43vbsRTWV4jpPoFQ9OmV98Z0lTAE9ZGOJ6P5pvXgpqs
	 T43u7+L5ig7sJpQekzo3Cxax/Qh1M+eHPQ2XRIVRQPGYKMHsocQtujEBnv4ws4+8S68MZ
	 nBUBP+e1NToJvdBsT+0tTKNHxeDIiqZMq7gr8auIiSRlyS55Frizj9QtA20foPhE9FMDP
	 t5NZjFLZq0xewHS/lG0ykwRTQBfyjHG2o/J7W8ax/iiz6GeVOk1EuIVstN/FfaW8MiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vl2kbs5Z;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57DA3606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:36:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57DA3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vl2kbs5Z
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso7584003eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 19:36:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797219398; x=1797824198; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0fs3sZ82wLh2MnA7lwgGZL3dkNewa2mk0X+AamPJZX4=;
        b=vl2kbs5ZPoDVdo7tuagLcuG/wtObxJTuEK/pdF8m0wEzTdRlyFeT2M1yfGgu7GRm2K
         ck9NmJ2u/wCjOCGHZUqtGqErBm6GM2Hsr4TNUH1JHd53dtmq+TwQaujDh5ygvnFbEvnK
         dNqOT76eH2KISJUet7HSlx5UDAmiW41hQE1Hk+2YDEwG6zQneOnkEF1kLPn4tu7yFQ0o
         /+OBdfRmEZzfFcreMD8IKj9vtwjr2P9lUAYVeZjcIwoJ3E7uq0+bafoya65f1osKfsp6
         yiXDFFak7z5R5ZCOJXU5txiimnRfcOLRIII2/u+Kl5xGt27XRb0erCC/PvgbEvSsykts
         XuHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797219398; x=1797824198;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0fs3sZ82wLh2MnA7lwgGZL3dkNewa2mk0X+AamPJZX4=;
        b=IoIwkswlAhYBfc/rvCp4YvWJTcJoFDiAhklKguKuBZPWZ17GAz+ZAIEKUz8UsXtSR3
         2/LHxg+616YY9pNkINuwIWpte7eSu3dLBzaMmPrAzgPwGteP+CMUs/6fV9Rnc4m/6jUz
         zDiBY1YE6zWkjhJxojQ9+TxjbGpHT9c3GBH9bGepQZUFfyxZ4eX6Bf8tM6x/QNuX+puS
         ZwPVgsQMgdIG14c2RQ451GWVxHLWTC9CmKuK54EA3l5o44bzh0O0HxrlKJk4y3oOLhOA
         IW3DPkfLeGZPqWDN/U5i0KywqJrnmjF58seo8V2vUngwuHRWz/2E8w/r8VeqhEY7+o4V
         FTwg==
X-Forwarded-Encrypted: i=1; AL+hErGkxxE5ifhWjMnSM8yv9xmfNUxbzSqASpqSQZMkTYbb1LtL0sj/dmI2UL62aw7j5WEa71u3mf6iyxASB4Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z99SR09XMBdZ949Jr/rOFly2DQ0iDsuiTYTDW09phlQP51KNIDX
	DSkz9MVkPh3KOrdXcloihGu76TKezozeBwbE+q8IGmqrB/xpRKj2KVxf
X-Gm-Gg: AZFdTZfV6YJeFLUPKn7wjX8/lI2v8D57RMNFFkiZRLg05jFH4T1nrN5uJyfFd6DZx/D
	c33Y9TpM6Zdbzm7o9kUc9XQ15yROQXV7zikcwIQ9j1xc/0ErWeyHC7uvSFMKf9pEIGjGb1WHg1d
	I8yPPLeK4wPrkF6UsjSC392xfUJjYgMmFaTDdSooQ2Kq1W3m3isqk1IAvuVqxW25Z0bfeKtUad3
	WFyVqkvZFuJUGwpoKKRnw2Cq1lVF9G03oCjULZZAVJVAoF2GZuNOqaUMiyC0yYFOOP2pIB+1W8s
	+ZL0GdQQPrIW/H2cJGAM7nRabVAGJcDKMA8eCv2Q/3mO72VCvkEUmOLriESVxAIzptoXN6LvgUP
	WNCcoeNJoCihbZTfg4QM6kABm2kRGeoYcCYWIcwRrWc0CK8iII2C/RG1JoZNz6C6rR3z2labNcU
	6kl43LirIQJflapRyZFqjkfJj37WulHRo/ZI3J/312na+bsRBteIE8KCBL0eBxBksnLrinsWw5R
	9b2V3hn3Bdq++N+IvBVB1kmSbwOtMipQNr/Hj9ckW63HqDJi27SfjGhq56fyynoAV7QGUTOJqp5
	ajek/UInGtpIik+pTvJCDtU=
X-Received: by 2002:a05:7300:72cf:b0:387:533f:71d7 with SMTP id 5a478bee46e88-389fc953580mr6486467eec.29.1797219398193;
        Sun, 13 Dec 2026 19:36:38 -0800 (PST)
Received: from localhost ([2a13:edc0:18:16f::a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76dc8e5sm22250430eec.21.2026.12.13.19.36.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:36:37 -0800 (PST)
Date: Mon, 14 Dec 2026 11:36:33 +0800
From: Mingyou Chen <qby140326@gmail.com>
To: tsubakui39@gmail.com
Cc: Ilya Gladyshev <ilya.gladyshev@linux.dev>, 
	Hans de Goede <hansg@kernel.org>, Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, 
	Guenter Roeck <linux@roeck-us.net>, Armin Wolf <W_Armin@gmx.de>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	linux-doc@vger.kernel.org
Subject: Re: [PATCH v2 3/4] platform/x86: bitland-mifs-wmi: Export notifier
 registration
Message-ID: <ax9hyuteZftNCEZs@qby-laptop>
References: <20261214-huaqin-hqwi-tm2127-v2-0-54b6dd89a830@gmail.com>
 <20261214-huaqin-hqwi-tm2127-v2-3-54b6dd89a830@gmail.com>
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
In-Reply-To: <20261214-huaqin-hqwi-tm2127-v2-3-54b6dd89a830@gmail.com>

On 26/12/14 01:31AM, Miqi Zhang via B4 Relay wrote:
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
>  drivers/platform/x86/bitland-mifs-wmi.h | 24 ++++++++++++++++++++++++
>  3 files changed, 43 insertions(+), 16 deletions(-)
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
> index 4aa05b8b45b..f42a3b37f57 100644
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
> @@ -969,6 +960,20 @@ static const struct key_entry bitland_mifs_wmi_keymap[] = {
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
> @@ -1108,9 +1113,7 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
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
> index 00000000000..5220d1c3fce
> --- /dev/null
> +++ b/drivers/platform/x86/bitland-mifs-wmi.h
> @@ -0,0 +1,24 @@
> +/* SPDX-License-Identifier: GPL-2.0-or-later */
> +#ifndef _BITLAND_MIFS_WMI_H_
> +#define _BITLAND_MIFS_WMI_H_
> +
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
> +int devm_bitland_mifs_register_notifier(struct device *dev, struct notifier_block *nb);
How about add a stub implementation to avoid the undefined reference
error?


#if IS_REACHABLE(CONFIG_BITLAND_MIFS_WMI)
int devm_bitland_mifs_register_notifier(struct device *dev, struct notifier_block *nb);
#else
static inline int devm_bitland_mifs_register_notifier(struct device *dev,
						      struct notifier_block *nb)
{
	return 0;
}
#endif
> +
> +#endif
> 
> -- 
> 2.56.1
> 
> 
