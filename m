Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513380;
	b=3f8T6FsXl3850Z4w6E+350uYbYOuD7fmtWCWnSq1aI3RDaedZnot7vk2MrUY39/DVSye
	 r432F6h9bnDJpfpbZ/u0H6Sf2XBqnL8NZFppATYAvmHxK8zuQo8Pon1qMCD+hel2J05m3
	 CSt/B3sQ9WpJS4flqDVaacU3ox1KayjsOI2cFapvqKjrjdYbG/rEaGTxOyE8JwuDSH9cN
	 thnIcPfpwMzkfwmQzVJ7InM4kooJOwXxfNx1XJDAQ7iWoGt3AHzgBf1weNu1eFX+hArR3
	 m1KOBXndLaM9Ns7afGUfgMmTNwcvv0S39x0+o9hXYIjYPPwT/DjcPQNx1a9nyAwoZyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=54uboOSCbYpILj3lLLzbR6AP8Y9F5doy9ypq06xlk/A=;
	b=5jjS7XpcD8wscO048HfFcn1f4srY6PhjoRb48UgxlzCWDnkkvgfOQ+bEbvTdZhsAvcvH
	 GbuXaQtg98lO/kU/jGfCGgg+F4rH3+s5ogAS5gRi0FSe2xkZCZOn7MMxQdAvlkOjxuisE
	 XWCVgtR0mzfcl2K8Vrr6bohrf+ysPYg1pwtxGn1cYuUTS2jx3kGWR0HFNJEVPTSBhFbuS
	 pLSQNlgE0pCS5d5vLe2KCbpvahrMjLecXCPlCaQJmKnd2/Yrk321jYzTBDY06Nf8SyMO5
	 wd8XpTBhJ8JXkKFvahTP5WjVVDKAz3UCOoh12E0b5GYs04VMT3eHJyVbPo/uOqd59Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T6DIvZIH;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4073F606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:16:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4073F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T6DIvZIH
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-49d05d51553so5305295e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:16:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797513378; x=1798118178; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=54uboOSCbYpILj3lLLzbR6AP8Y9F5doy9ypq06xlk/A=;
        b=T6DIvZIH11/GJnT8n9r4uYcLYiuGebsGilUAIoH6OBUB4uA4+egklQpbTj0fo0qFwv
         oZQDPeacrfFvEVF+x7E5Iq2Q5VxETI9kGcrzotYvI0V1R69XhkfDm8klhao6V4opeSix
         Yy5ad6aGDzVtaY7dNHs7K8duoxEX3X4Xy5UBIooRyGsYlWdQvRPqddSrZ137nwSyyfPW
         E7dUv7r7Lf1bBJS3mJ6lSXOVt6BRswuUQ+T1Qs0+UfQxoLbtQGg5FKpDQRaPkOQYb093
         h7OE+DC2bq5+wSkL+g3KkiyCFZLZEHpocRIH7wk+oXXWMINFvbrshAp7zky0T8xAaUFI
         eHZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513378; x=1798118178;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=54uboOSCbYpILj3lLLzbR6AP8Y9F5doy9ypq06xlk/A=;
        b=GsTc0K680nz7QnPt6OrMvYb1t5EgKqJe8BAsZKpj9lvFc53tGVgSaDXA34k/GtLFkf
         4TFTpEfkSlF2AzGjX5bnqfw4ZQz4K2JUl7dbHbZQSAioGHVk2daFkplzUnvD0RD8V2Mb
         6gjEmwUEVLCp/Hl9f7HgLMAyLjBjRQ4TlSGDTSWIbcdnJ1s7diRP8FNCVpGESq0j3yX6
         01FXWx5FNbPkck5EXEV1tGUKxF2OssF//7xJUXJw2gs7CZXn+OzPWjuecQYFd1Xwc31V
         cZ1bw3v88hPK/nQcUcBDwDLzdVe7Pn0lnuQcBEsmLRRbIPKgylFEtgi+xRHdKBTDO4JQ
         iAXg==
X-Forwarded-Encrypted: i=1; AL+hErEpqOhJkxM0pdTeavRJNaLBsvBXzwWBPEdEIHWKmjHwzQ1cw4iBJSZj6OUXLwQ2Yo8D98Hsxu3NnCTjdVQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcKXm2rgDJyp/44ruQ6xvlnjhnLhlPrZNipT+L+PIvcycv6HqN
	HjvRdR7YsP4wZP0D/XfH1Z5ZA8OGEHPxeR7zYskBebGGy/7ebNNsaRyf
X-Gm-Gg: AZFdTZdeRtRKMStP8Zc8Swm9cnHS1BNPju2ByDfesXwM8xsntBkd1YZxJ3MQZn+U2CI
	dP9imBCwEzuRgzXHWJAtBUAdltkFkaP0eSMEQFJCUVIFy1UYj5pvhh3W6/nhVfpBPdN4VBfM/Ia
	tt1pSeEGrGBqwRb39l2+tR6T7OUInq/3vXDPBbjcmGShDZphjixcML9H/PRPnf6uPTl9GeO+eub
	mp/EqTiDiU/5xkSbRR9KEnoHZiGBJaYlC1qWkGkoKRB01dkPP/JxqUJzkhpM3FBpB+lPdzQLfGr
	T0vD38dlEi9M5h+l1edoM7HNbSmPWPPvDcHAyQqJWPA7orfJ9Veli4aoT8iJTIsbfCA8DBE4jti
	aK27qA3e2KPbU1rE5NVUh158NiagBsLopuBw2JhC0V0ZygksORdkbNg+Pau0gTC2PY8chYNJhe9
	zighL3S6npeqc9LyrqWi/YioaL4c/ucKu6+Eo5/nqL/WQz8IL/xpvcAr8p1aYG3WpWj2VrZSe58
	CPj2R6lz+HbyxvPDkrzCh4WCZ3Yn0F82c2JvEiepDLEwu0uBfHqXi/OTgq7vxFlCZWDK/BnGcZd
	mu5//m9fI8a1VbIpWM2p5biSlILQdiOh9wdhF3LD06FHTnpbnBbgML+Kz4bVS6Wtrw4jTl1+Bmh
	sNIFg2PolBxuMgGnqW7mfqJnfHc0JGN8=
X-Received: by 2002:a05:600c:5246:b0:4bb:e7b4:31e8 with SMTP id 5b1f17b1804b1-4bd9dee8b68mr35861005e9.0.1797513378347;
        Thu, 17 Dec 2026 05:16:18 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8a50d642sm199797395e9.5.2026.12.17.05.16.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:16:17 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: Bartu Alev <bartualev@gmail.com>
Cc: Corentin Chary <corentin.chary@gmail.com>,
	"Luke D. Jones" <luke@ljones.dev>,
	Denis Benato <denis.benato@linux.dev>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-api@vger.kernel.org
Subject: Re: [PATCH 0/7] platform/x86: asus-wmi: expose the firmware fan floor tables
Date: Thu, 17 Dec 2026 13:16:16 +0000
Message-ID: <20261217131616.694807-1-killallthehumans@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261101-asus-fan-floors-v4-v1-0-b8d1c31a99a9@gmail.com>
References: <20261101-asus-fan-floors-v4-v1-0-b8d1c31a99a9@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On 11/1/26 10:46, Bartu Alev wrote:
>  3. Registration API: floor attributes are added to the existing
>     asus_custom_fan_curve device via devm_hwmon_device_register_with_groups(),
>     matching existing auto_point attributes. The with_info API has no
>     auto_point channel, while hwmon.h marks with_groups deprecated.
>     Is extending the current group acceptable, or would you prefer
>     converting the device to with_info with auto_point attributes carried
>     in extra_groups?

On the with_info question: the other hwmon device in asus-wmi ("asus")
would convert without any trouble. It's just fan1-3_input/label, pwm1,
pwm1-3_enable and temp1_input, all standard attributes, so it wouldn't
need extra_groups. The fan curve device could stay as it is.

I've just done the same conversion for nct6683, and I'm happy to send a
patch for the "asus" device once this series is in, to stay out of your
way. I've got a Vivobook X712DA here to test it on, though it only has
the one fan.

Hans, Ilpo, would you want that, or would you rather leave it alone?

Thanks,
Darren
