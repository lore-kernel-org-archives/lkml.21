Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492681;
	b=Kolf6u47xhg/N4cVhQP9m28OFpXIVc6b3qRKUyz5uk74RVU7gYqQ8PQNErzoCKTNdKTV
	 5pI9+rfvsc0lb4JKd9iPjSXKI4e5HWB2ObzV3pTy4vJtybMRlwIuN813uhONPx1TuJP8a
	 fdsL0rKWLQ7A93iyU5ISXBRhSjwus2U71eSERhU4+bkQAySJCKmAiAyQjfL/Gn+OgiKvG
	 aIRkCD9tIZXCrxILXvq/XojEBUJgV7jPf87h/x+SSghe8jIgQaVCHRJEXuehjApykM8IJ
	 kqtXBrgacZepRcX8qxqFv8n2OMhW5iWtqESbUAZIQPmtusi/MUfNZKTlWjeLLbBDa3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eHHfm83kcuBS07kCog0SEjaG9bcqJnib0K+GH7mFrdA=;
	b=07tOmPxJxCZconHjq4Xdk8kvProGTouwmXD32NWXoBxDenvVrdVNLnSqdNNL4rtSjp5i
	 X4cG6Pc7JkrIKIGqUs2aA0uYyFjYYZH+4w3Sdmqsftb2fTiO+orNlFw0iirakIqsh5Gfn
	 4KbA3mB92pySsPpflCJaR15psFPiwxVqYYMamP6Crc9woe1lXvQUOelzA2pLR09oH5JjG
	 uRKfdPg6eHx7bb/A8cUyqoDyoYrWdQUq5a3TRy6g++Pe8y2v1uqFW/qhy+5mNWpblWvg5
	 VUCunnCi2UHqjvaaFJI77hOxtkE83fXcUjy2dtlJWwmR5uqZa9vR1SNC+gY/aGgCVCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mBcZNEra;
	arc=none smtp.remote-ip=74.125.225.132
Received: from mail-wm2-f4.google.com (mail-wm2-f4.google.com [74.125.225.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F5A1606A68D
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 21:18:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F5A1606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mBcZNEra
Received: by mail-wm2-f4.google.com with SMTP id 5b1f17b1804b1-4bd84a945fbso11937415e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:18:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492679; x=1799097479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eHHfm83kcuBS07kCog0SEjaG9bcqJnib0K+GH7mFrdA=;
        b=mBcZNErakvZkYskaCYKZHbiJbfCdGLnCFL19hQmS0meyqcYR/hqHIui37NA9xsQ9R0
         dz/am0NZdgSp9A9bOTAo8hRjQUyNsOF9CifQAYNICw1qLunO2OluykeRpKt5ekDrmphq
         jnFJTP6LNzfdpYbiTq6B/s2I05M8fZ34l+C33afyns8S/TOhCk/7VvfYSqInGt8BaHrF
         qffcC9fm1KeJyyG/cty+6XjgIosOcecjMAuUui+yiFNy/kK7XZoFnk335VwcVsu7N3Uj
         HxhilClqyeE6HCw0wssIQDPZ6stLn+vm0LMLRjt8kN07JzwdipWVHEFt1gJ2Z/6wnzRH
         tg4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492679; x=1799097479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eHHfm83kcuBS07kCog0SEjaG9bcqJnib0K+GH7mFrdA=;
        b=eYRAfCHVTk8YUV/8RnlGQXaa4slevnefB2qyXR2wtM2D2/L0i7s3qc7zEd8PW5YuNk
         +BRWugzveGIkeNQ1zXlQroT5M0tmp1mwExmTPNJJ9vgi0RydNYSSpRLRnlyrS/ODXa7i
         7R1allv9HyVbi5Q8E0lVDgQWtun4/jQg4U0zIs68s1TdG1DzsbpPUtkB5GHxvMS2fZv8
         zT/RQ39+z066h/y8XEzKoSWsNtQcBKbyd1Ekl/xZ+idLyN/C2Pkx3W/GaV9EWXktWKv2
         Lu8zr0OElIC/+LM3ktST65hUfa6cqumauXMI9fGpj7Rnqv5LkHvfWWBFRSUqVTvzOZPa
         zOIw==
X-Forwarded-Encrypted: i=1; AL+hErH+oY2Nwwmrp/ORkSRs96+5j0qZX1PuRtBrOkjGogl9b60snQPOPsPydjpz9/LicoWKX7HvBldihLxUK1Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDnKv9ljVDJpetQGyKNDySCBew5atKLQAMSFXDqLVsxlfObDMb
	jxogEES169UAuPtYNYtz6yrMEhWed59RKteBoSQHXHtDKqeujg4OmNVv
X-Gm-Gg: AZFdTZfOQBEyjOizF66sJnC6rCf5p4S8ha3y466e1HheZ0bUZVhFvkGoWHECW8r60j8
	pvaZFAwj3edPqq9DRWzA5mqmFE78H2SPD84Pb7E6s1HiiS2DN/LF+0DiEM9ir6VVTNmHpcqtk2X
	l1UHtEKBX6GBljq7TrAyA/6B0Y0CX2TmpmOWGCkoYZ0v429W1cxMgT5BpVd2iRIQAWuFc0qbO4C
	aZhSkN6MCXKExQThjkoLahrTZt54BTGIvDBgVdtXbsyUt2jwMrrqae5yXgFy+PeVD+R1SM7JCgT
	poB5tlp9YSC3+/Xtmj+U21oK4xbwoqi90bPSEU4WDl7J+1v/mAnvS4Juo8k8owgg9EFef3SJFqf
	XTJkhk6x6sLJnj3DoHeCqP01Jqf1yUciKFAqRzYtIWCpO41+tVVC2xX8cvac6dbipKK9FtFxrV8
	uqltWmGMu/Ti2kBSl630wgRL1D1Ra0UF4eBOPm66U8DAKVhY/IxfcX4c2L6wvogIIYIXZXLcGiS
	LoY2qQZsWNbFQaRRoJQvev9P072P2ARnS4vlpQJNUQSlxfXZXtUCBeOFEdOygJwoKlZXjLTovL4
	0y2v27O/lnNvGfNzRtJhdwr7xLq4VinRMFNreQ1m3rAIE0tzAVIRB8L4ebaqpL602wPc1LMD5Zj
	/EKcJlIbLEK51SyHd1IeUZmJHMt+tB6d8
X-Received: by 2002:a05:600c:a47:b0:4bd:c30a:8d4b with SMTP id 5b1f17b1804b1-4bdcf8e4c44mr346823425e9.33.1798492678982;
        Mon, 28 Dec 2026 13:17:58 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm60222758f8f.58.2026.12.28.13.17.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:17:58 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: yanli.yang@bedmex.com,
	zhirunliu@aicsemi.com
Cc: johannes@sipsolutions.net,
	dijiaxu@aicsemi.com,
	chunqiuliu@aicsemi.com,
	zilinwang@aicsemi.com,
	cindywang@aicsemi.com,
	liheng.wei@bedmex.com,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v6 3/3] wifi: aic: Add the AIC8800D80 and D80N FullMAC driver
Date: Mon, 28 Dec 2026 23:17:56 +0200
Message-ID: <20261228211756.467514-1-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <fb5b4d91ba3d889743631c34e1a3bb9a75c2bc51.1797474519.git.yanli.yang@bedmex.com>
References: <fb5b4d91ba3d889743631c34e1a3bb9a75c2bc51.1797474519.git.yanli.yang@bedmex.com>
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

Hi,

I gave v6 a go on an Orange Pi 4 Pro (Allwinner A733, AIC8800D80 on SDIO),
built as a module for a 7.4 based kernel, with the firmware from
linux-firmware 20261124. It works nicely.

This is plain v6 with nothing changed. Loading, WPA2 on 5 GHz (VHT80),
reconnecting, scanning, two rounds of s2idle and unloading/reloading the
module were all fine, and nothing bad showed up in the log. After s2idle it
was connected again about 4 seconds later.

TCP over WiFi, to a laptop on the same AP, so both share the air:

  to the board:    37 - 111 Mbit/s
  from the board:  68 - 84 Mbit/s

Now and then a short transfer (about 1 in 25) hangs for some 3 seconds with
round trips of 250 ms to 1 s, then it's fine again. The laptop is on WiFi
too, so that may well be my side and not the driver.

The SDIO bus runs at 50 MHz here, so I can't say anything about SDR104. My AP
has neither HE nor WPA3, so those are untested too.

Two small things I noticed in aicwf_sdiov3_func_init() and
aicwf_sdio_resume(): "wakeup fail" is only printed and the probe carries on,
and resume attaches the netdevs before the chip is awake. Neither caused any
trouble here.

One bigger thing is Bluetooth. This driver and your btaic v5 both want SDIO
function 1 (c8a1:0082), so only one of them can bind and I can't have WiFi and
Bluetooth at the same time. How is that meant to work? For now I load the
Bluetooth firmware from the WiFi driver, before the WiFi firmware starts, and
use a small UART driver of my own. Both work together that way.

btaic v5 on its own didn't get going here either. It says the firmware is
ready, but the HCI reset on the UART always times out (-110). I did have to add
my board's compatible to it, so maybe my setup is missing something. Happy to
try things if you have an idea.

I also added monitor mode and frame injection on top of v6 and the firmware is
fine with both. If you want that in the driver, I can send it once this is
merged.

Tested-by: Alexander Grec <alex092lap@gmail.com> # Orange Pi 4 Pro

Thanks,
Alexander
