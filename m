Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536562;
	b=lwg3/uM0uxm5F0ZBNStdnB+AkDd1i1m0z7VF3cghlHhZk/5Pgny1NpeXuMsNns7IZrtQ
	 XsTghwvWhv8nzFci4ExQ9zHN/i3nNm+cRWIV23WepjQbMBcBOwbMQ0UcDltzduaPhH4ps
	 yES2ew5mWNlSKyEa9nH+aHRXTLqtSQyGRTIfM1O+qY3LbhXH7NBosGDtR2RglAFHbU8UU
	 sVzsoMsO2K+08pUyxCuTqAAb8rtvHIe2okhFoPaPq+8fkRbyVBe/aV/MN3I0x+rlmuWQ5
	 V17/VOqmKLXTBsO0TGxabP2wk9FcuHatldLI52QrDbPscuYjT1FYwaCKZvCGzqR8HBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=JnzO8xzBMHdRnwyljLfwe/a36XN97UqdwUj+fHw/LXQ=;
	b=nO2XBpeqh7+A8dtFRaHUr70EfQYYT9xq27fhSvLrYAWpvp4wpImjHJ48FbmP0Kg467b7
	 s4Ma9gey3TQGbQfZ49p8WeAaLAxWiw1U00yJhGpOrOU6L+NE7AuH86t9E6uv78KK/aUk5
	 uCTP9aefvb47fB2rx6S6e63AsxI194qn0DBX8Uo+nJraCDsMhdhnGWtzpwvH6ASi3nv6f
	 kf6FAe69MBa2BSdaR/jFqhIqXRYwGTBspSKhkAHXWiWcPVlYS4diFB3Hb20dg/svVxw6T
	 CmP5JxGW9vl5R3dmH0d/kxAUVpCSex4NRc++5saLoqA+EAw5CUAw38MdRsFaVEpZAgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ks9UOWRT;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 035D2606A333
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:42:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 035D2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ks9UOWRT
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so6203655e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:42:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797536560; x=1798141360; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JnzO8xzBMHdRnwyljLfwe/a36XN97UqdwUj+fHw/LXQ=;
        b=Ks9UOWRTVK+ezjptX+cSG5gX9n57NubBtM7UImunbaC8rpqxYzZwdbaEq4GuKyRXBr
         mQPFzGSat7JVsHVtPXwQNcfT6OiiTD32k2RuwD/tdgq2oVWxley0kQiiaO/n+9L9hgx0
         8Qk+JL7L3IVGAHuOdnDXv0CNPXFjv6DwSEone9eBpvRvsOh3emzrPghHMgh3zo/6cojY
         3exhIGbCVO9ZRmcwQlCP/sR303dbvXqqSRWBA3IP9mifqkbmXieavu41vCb+dUohK/nJ
         iaRw/6YAzfvFTLltp3sOLmMc9UAy8tgx2tMcfemqFEhg3n2KhCTjBbIABtr5d9dRb+aA
         fTOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536560; x=1798141360;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JnzO8xzBMHdRnwyljLfwe/a36XN97UqdwUj+fHw/LXQ=;
        b=fXq8+0vA5V3Dl5lMv6sCb5hqmSmFSPdIoMopcy0+JUIiLGGW6F1xkDvT+e25W8kg23
         vT7xHCVr82IJf1IZ5w/fC5o4hNC9YxXxcElvEzh1r/oMjP2rIHRoHVIkO0cENF4YX+aH
         GMYAnShETai0WXeFyS/kACss3IwrP8Fw2wlopb5RuGMGGT+eG9EQi8eFi2OGbKeF9v6f
         PMYwGleiXlYF97djwwnVXMkhsrlL0Ls1LKlRUJQqEjIGjU2F16wQFqd8dsqf/GkRCm1g
         kOuOzEGLrE2vjHvMZnbe+Q72RpdCV0K8epawOhnX8n5c5cnsu2RiKRFM4Riw4WaSo5Ej
         EZQw==
X-Forwarded-Encrypted: i=1; AL+hErG3O4IAme/hfOlaCW7h4Xpfkr9zh6AjGZz7g+iAhnWDPMtaefoHcPmmL+qsO4IpQceTFG2Vz5x2lX8123w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWKP+VNtNHBVBcCUiINWFakK+jyMVAHdwbTJwdmG7ANLdOG6H7
	MUQufx5eov1DMFrkdHrtybpWXUryawLA4vN82h7zLY6Kguys+mHKJzs3
X-Gm-Gg: AZFdTZcPBH8kxz4DORr4WsWlTILnHtNskZ6Ck8LtkLZhoZzuVAATN0duo5oQHqb8PrN
	/jKEURXDH110qrDJjs4Lv9dv4bvQegcibgeBmBCVflGd11/kCuMw+NjG4cbO0Esx/xmmNdFiTld
	XNJOszBkJprBUpomqVTFhiub/zbT8CpGAagm7jYuOupwFplYIUQ44q/gLJQGEvPv7lon2F68SrF
	yU6/jTxIbl/Xj0gN3JATU1byWvNwvy0AxjYYIV9q6OxXPieVKMvKgm3vnwBJr+FDs51cGKJ/fo5
	HQnbnzVEAh8kOYOfcgOyn0sM77FzFoIhakA3SnPkV6pSuZz3eZeCpKp81piFsB8NUYD+CxfeM73
	rinY7EZiYyu8ecoLKHOhLuAll8hB2P2T5TLfqdz5SxdkANaD5zICb+x6sGTGOnnA1DEsrRxjMMZ
	3BPr6oNpwHjC9Cf07MvTddwugb7yH/6bLkqJVoblj6/UJ+mGpq9GLFFT4FDGf6h5CDRfJ6wxnjX
	kcTGv+G5yBr2UyvPmlSanQ6BvZLcan4JjxrehzRHgDafB+CtltLSzS2zHLPT1nk8pbQETfPaLKw
	P9BDxcJxd+v2EsU9DTcgODFz7GmuIID1kNQPphlS8kngFNJyOB+s3aICfcloMcbmn3iHo4ynThS
	69QslMOKHaAy3dqy4xDNDqqE74cTlenuk2mrNc/A/CNEQ/0C4sET5O0TEfHz40CSGu1Aip4LiCD
	RxYBZ4SpL66/6ffVi8sWI98XhpELsD0DyTSOpUgfQ6hrjU1w==
X-Received: by 2002:a05:600c:6308:b0:4bc:3399:c9a6 with SMTP id 5b1f17b1804b1-4bd9e0cc8e0mr52893055e9.16.1797536560411;
        Thu, 17 Dec 2026 11:42:40 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b559fsm220453795e9.13.2026.12.17.11.42.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:42:39 -0800 (PST)
From: =?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Ayman Bagabas <ayman.bagabas@gmail.com>,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	Cian Ruane <cian.ruane1@gmail.com>,
	Denis Yakovlev <denis@mfthesun.ru>,
	Fuwei Xie <12313607@mail.sustech.edu.cn>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
Subject: [PATCH v2 1/6] platform/x86: huawei-wmi: List the features one per line in Kconfig
Date: Thu, 17 Dec 2026 20:42:31 +0100
Message-ID: <20261217194236.15777-2-christophm30@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217194236.15777-1-christophm30@gmail.com>
References: <20261217194236.15777-1-christophm30@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The help text of HUAWEI_WMI lists the supported features in a sentence,
which has to be reflowed for every new feature. Turn it into a list with
one feature per line.

While at it, add the keyboard backlight, which is supported since commit
9568b9489f9d ("platform/x86: huawei-wmi: Add keyboard backlight support").

Suggested-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
New in v2.

 drivers/platform/x86/Kconfig | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/Kconfig b/drivers/platform/x86/Kconfig
index bd72bc156dcf..bef2cfc39218 100644
--- a/drivers/platform/x86/Kconfig
+++ b/drivers/platform/x86/Kconfig
@@ -26,8 +26,13 @@ config HUAWEI_WMI
 	select LEDS_CLASS
 	select NEW_LEDS
 	help
-	  This driver provides support for Huawei WMI hotkeys, battery charge
-	  control, fn-lock, mic-mute LED, and other extra features.
+	  This driver provides support for the following and other extra
+	  features:
+	  - Huawei WMI hotkeys
+	  - battery charge control
+	  - fn-lock
+	  - keyboard backlight
+	  - mic-mute LED
 
 	  To compile this driver as a module, choose M here: the module
 	  will be called huawei-wmi.
-- 
2.56.1

