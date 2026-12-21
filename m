Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850585;
	b=BVsQnSsAzex1IJY+qH8LrLn+JKAJ/UVhXXdYwJlghDWmpJvOV59sHf0qZFuriPi+bJ9z
	 lMqaK/P1WsEeGULLB0FRwhek1L8nDrB4e+4bx5EE72zZrpxh9mF2dxMwafXLH7Af5oG0n
	 IFtZikAUvSYJAM5z6XpOjgFR2VrvUF5mBUMzc8x0RHLV8pI8A/HXI2QYPqNtRd9ttPnw9
	 3/MmxuVgkJFMeLCmfJIIW1PaTfwUs7aZMGTkD4IwCXQlsc1gzE94Ssks380HR0LsdleVj
	 yRJ4PwYPWb2rHthJ+Ds2OZACxSpKuLZM4nvKzKmqzWuMR6kD2/twjIBZj7MEK69RkLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=S9Uf3yvfzfR4lRRANEhp9MXZA/DenhstPsC+Jqhy5M4=;
	b=3Hm5GT07iz1b/s0s0PUsWATCJujdTrbk3+i9pPQwqNK0UfidY1Vy7mW98cUiAFfShMOz
	 wQ92a1ZRwB2pS9DJyefVhtlPG/Cuo/QHjT0/TMJ7CLqt6zKHj4GAzj5ZNc78SkMsIlQHB
	 XhhM8g8dvuV6qJpDGV5iFe+8rc+6AjEvKNTMh17JRff6wCQGqoi8INMYabHLlAv8AMdZA
	 Dd4pQm6MXSVFVhEmu/EtV/jQ3t3q0gmL3Ut58ThvPPjRcpAez0OilSn4VwVjhFueJjwnG
	 NDnTQxE7Ju2P+knzRd6k03I3VR2fNkIs7tOQPu/e1XomRRX6WLYCzJfXOLD+AHpZy2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vlxu2Y+7;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB55F606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:56:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB55F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vlxu2Y+7
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f47db694b9so18800725ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:56:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797850584; x=1798455384; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S9Uf3yvfzfR4lRRANEhp9MXZA/DenhstPsC+Jqhy5M4=;
        b=vlxu2Y+7tVx/wlwosOL365G+jEPpLnTW82JoqukINwBUUzNK3VHExdogCkC7diPDZ2
         Lb7sMvcfIIz6Sq8yX4kdLrLAc1T6jHBCIHsSYp29XcXjBt5/ti4dIDSeO2D9XfOXc9aD
         MCEBq9eCrI/Qt/dTHI9ytMQv4fWIW48rXY41obQ7jKxns0NvvnlBhXty0Si8/zCp3PLw
         SlFiy0ObSty5qaE8zgM0TgnlQfNBjVRcnktLVWi5T4nRn6VxajS6tQxZElW6gaXMGN/m
         eWKIdNv1M3KPxnBZtq0s4v2PATL4kIdkTjlYd2llk9maBPSr/1OrvN43BWEkNPH8eXK7
         FE6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797850584; x=1798455384;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S9Uf3yvfzfR4lRRANEhp9MXZA/DenhstPsC+Jqhy5M4=;
        b=0s/QUezGoX6dBDKKXN5U1BozVan5U6j5mod34zaMVl5u91hKNsRLIGTYWJ9Homd2z5
         pS/+SN02yAALIa+vQ6yjVnHTiL99Tc5IajFe3posoPh/mdGn//Ae9H9t/KdJ/uLXEEN5
         4DE73scbG52VL5zetbQj1+eHbjZ7LD/2nMiFdvxV9R+TSFgh3T4vhj68U6nFpDZMq/EO
         7vX01CFnMKb4ShgAqEyJPcZgOKftWxcdbLXnCVmzhibth6IjCeRpbQNxIrUMRzMG0ucH
         B84KBGwKCTZXVilZdFplCqoE+EyjvGKKe/iSKskBKiG1BBw6DrqpQkETl0OA5OPn1TXG
         ZBZg==
X-Forwarded-Encrypted: i=1; AL+hErEOuJQIxXNPI8KkKjrQUreJsnsXfEM0gKCG5IUdliBhHWEZqfm0ViQiYY3qUIcz8AN7fIMKUePiW7vm/yo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGOk9vDaDSZjo2hdAMmSRhUjtqG6EHK/46agj90THhUOwu9g7G
	HjWWsRNRrI1pAAfTDwTOyNphCIC+KFOyZlkTbGUMwBWxBbmedWGOL6XS
X-Gm-Gg: AZFdTZeucFIpfd3B0V38i2VhKLTTImaSg3x4jt6fUnpBAH+bukz8hYl9t13naT2No8o
	tO/oqMZn5nQCx6OYC5HCReYnWyotmPpnqVOBzLfcxM3UKScARrktjkksR2KHn5pDkHj9QxO43Oy
	8HMSuvPWxXQPqhLaW09nUrmo/RcoSxt7yqG9zXd1tM9ZRQRoY/X2m36SF6hNb+Dqnx9tURT7TIH
	h8w1JGAsyRg5VsHwHO3mJlrBLtBnQJUtdzbV4nMXMMrk/L8P9n+mOrlQT+A67DwPsHy/BHbPyKN
	pdWzwNzTXf7OT3WNpUStkb8UAKeGu9yhEKQaaga5KXLgGRfJlZwQEJklrLS3q5UcSF1u53wZXtc
	2GsWsgBTRJKZ0CMCl0nIejeyaivPtIUJN6iP4nKyouKnnPAU5qgaasGzJHcE1n5q8RXT3cWEYYQ
	EGoMNs/fWDakpU/7OEMpn32y3NiQ9OWG9kl0kCO0npzfcV2gbKwToOY6n0pn2tOjIq7nLCZM5Go
	43JEy8krBYmhD50hYVLx6uCWc3uP7JqiFWj+TJYjGsYJz9F2YN6E8HuzW6zi29ifjw1MxlYo/yb
	WS5y0ZBYKKNdZoHEWC+Ezj6L4uxr/ugo7Sos+znDJyB215g64zhHcGLdDi4ICg==
X-Received: by 2002:a17:903:1b44:b0:2f0:313b:3f99 with SMTP id d9443c01a7336-2f58ccd6f18mr50388245ad.46.1797850584062;
        Mon, 21 Dec 2026 02:56:24 -0800 (PST)
Received: from [198.18.0.1] ([2001:49f0:d142:0:1fa4::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afd35cfsm5394135ad.51.2026.12.21.02.56.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 02:56:23 -0800 (PST)
Message-ID: <eb0dd38d-b3b4-4131-bf40-7045c8b447c2@gmail.com>
Date: Mon, 21 Dec 2026 18:56:12 +0800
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
Subject: Re: [PATCH v4 0/9] gpiolib / reset: resolve GPIO references via
 gpiolib
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
 Linus Walleij <linusw@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 "Rafael J . Wysocki" <rafael@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Sakari Ailus <sakari.ailus@linux.intel.com>, Doug Berger
 <opendmb@gmail.com>, Florian Fainelli <florian.fainelli@broadcom.com>,
 Vladimir Zapolskiy <vz@mleia.com>, Yixun Lan <dlan@kernel.org>,
 Matthias Brugger <matthias.bgg@gmail.com>, linux-gpio@vger.kernel.org,
 driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261220101410.70485-1-cyan2254650260@gmail.com>
 <92ad2e1432ed562377e51ea76abefda3@gmail.com>
Content-Language: en-US
From: Pufan Jin <cyan2254650260@gmail.com>
In-Reply-To: <92ad2e1432ed562377e51ea76abefda3@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/21/26 2:24 PM, Dmitry Torokhov wrote:
> Hi Pufan,
>
> On Sun, Dec 20, 2026 at 06:14:01PM +0800, Pufan Jin wrote:
>> This series moves fwnode GPIO reference parsing and translation for
>> reset-gpios into gpiolib and adds explicit bank ID support for
>> multi-bank controllers sharing a single firmware node:
> ...
>> Changes since v3:
>> - Rebased onto gpio/for-next (7744d7b5ca3e).
>> - Replaced v3 Patch 2 with explicit bank ID support on gpio_chip and
>>    gpio_device plus 3-cell software-node references as suggested by
>>    Dmitry Torokhov (Patches 1 to 4).
> Thanks for picking up the bank ID approach. I left some comments on the
> individual patches.
>
> FWIW, I also worked through the bank ID, software-node, and multi-bank
> gpiolib-shared pieces locally while checking the corner cases. If you
> and Bartosz would like to split that part out into a prep series so this
> series can stay focused on gpio_device_find_by_reference() and
> reset-gpio, or if you just want to see it for reference, I am happy to
> post it.
>
> Thanks.

Hi Dmitry,

Yes, please go ahead and post the prep series.

I'll rebase on top of it for v5 and drop the bank ID and multi-bank
changes from this series.

Thanks,
Pufan

