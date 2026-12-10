Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894435;
	b=j+obwNw/861C/7nCe4J2uoNZP3GBOstPXH+RyQy6fIOBzd4hCEhYZREexGAKTiwZ6tq9
	 PyLxvQuugXffZn5ICmjMLAMv5huLxBwaY/T2MKJ4LPgFgpYdGi5ClDf/XRBml5kSzZsmF
	 fasHOLbKNPOwwvnuuYT70rrCD+uA2xSHTUamSGmxQUKibRHDx0bbj/58ZphS+XKVxymRm
	 PFOt4kXsLYPgy4Kb2D8NkiLKGqVEdCWx6CVpcJg11JW6bl09fqWRYuUbyS3abcvlXFJVp
	 a1ZlMK8W1vaZb5snbDHuqdMqmibW6KEnheuyrgdENanhZ5bzETcixMhWx4nfum9SNSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WOpeZ7h6LhgM39gXe+/bKrlH/1FGryKuVWBATLpT2zA=;
	b=SHJ72RjkR5MWmzMc85BA+Svz1xBHdY+0rJKQmg4d8srP/Eol6Zi1/sm8xzaLTKoT4jQ1
	 N4xWMi9xBiO7o/peOjaHy+XPNE8Dfpf9zmamalzFsKM0QY7Z8+NP8/m0QXiVzG+DhnyD3
	 OAWijASqqFjUkl6DgXEEfS4nPHJm/CYCoD4XNUaUpmpS38QkJPAkYTRVES6IUndGNyDc3
	 eJjJpKCQU9vw5M6mkgi50JI6ndnFKvxDugtwWvdvhnrYwb1pZHCfXNnwhHp8wMGiaQ0J0
	 bnj1pRJIYAzpGRkjheJwRcL/wTK7o4wCD2XngnitWW1D5BbNc1U9jvxhIxsTC3a5QTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PgpsR1Db;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 439B7606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 439B7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PgpsR1Db
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3ae1da332bcso192303a91.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:20:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894435; x=1797499235; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WOpeZ7h6LhgM39gXe+/bKrlH/1FGryKuVWBATLpT2zA=;
        b=PgpsR1Dbqd2IsfbL85hrDGR1jR+SD0Eij3REn4npc+SlWzbHU7qlDYoC3719UG/Hk0
         KQDAFRU0G8GonB8vb5Jq13ElqIYiKIHNO7486r3TLnyQKeRBlIiXDNtnRhHhQ1jXg5Js
         QL1QGRhZDa0OzgtCRfGQ8yUz9UJzOSeYTGsHHwo53BjktsvwJuVSEOn6N9qb+HgiL/TJ
         NlID5lRlP3I9LURk951/MMv0c/i6U4rM00J2SXIDJBFJ360d+pmDJAd6DNcbuw9XllCi
         FOhvUx/olxrxpdYwigZK+fpkBUHCZ3MvOyE9Ap07BA/+b47v5Y9Zbz7PAnyoDd2DgDBi
         P+bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894435; x=1797499235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WOpeZ7h6LhgM39gXe+/bKrlH/1FGryKuVWBATLpT2zA=;
        b=0OyrqO0y2fydqaojGHBaGHoALgqkpZa0h3HJVzDSrcA59UPBxeIoiFP/JlWz1/WH3i
         WAnQa8ZVGSiKK8hriQeFlkueuq/1rC24tnQVAj3SkGH8cEfgYdNzMRXuaNfFeHR1+33a
         4bcHSFHLD0HzvY6hcR67kuqrjSPqW1QdQQ9fRgmZQFNHpv5l9UERmK5FLYp2IJ+KiDAm
         P/TeBckZ/7ZGhq2CS0+P/3ND2yU8F/wXeCeNH4t2bTuZYqYmGnWjRz1j3exDzFDglBCC
         rEjvbWxz6VJoN4h4oVqvGr/It07+cC+gMXlBC5M5Re4Q2dWqijLPCVdnbKKTvYqluJBC
         w8EA==
X-Forwarded-Encrypted: i=1; AL+hErEwwPMIFPUTryRPJNVYwnwY9W/5BBHYDIg5F140ANKfIPPAo9XReaHvCfpwM/LYJEts8+l4N9fU3DAwFAw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7gHaeSQpt4eX/QT+s3jl1X8XsnEUdKSHq2iyYK42VOvPuQ860
	LaRQuCI1lQW0T4xXijFcZHsfJ+Pukml0nJdBU7jkNdK49ttXZ6fvDL+t
X-Gm-Gg: AZFdTZd8x1u92EJOeHBINhbYcO4NGtWPndiZxK5Kv/fMNc4DchwqqEsYF9luyLChUoD
	lw1QzSCf/k8qS/KuLb+gINY9ptsnDcxhytfnp3zwxczu8q7RR3/Fx1m1HiDDhfVsj4Dzr/yZ5g1
	963wftJYkPkqB6WxZwbh2G3vmktJkfEa/8kH4elQDWe9QnFqj70ygJUfLz5WVea2lySNTnMQlI5
	Eo22aEJFiMoobDsQFlT7GLUAov+7UiIAHcENykWFCROvuIlqFsc2lX9HqKIXESU+9i26GRhvFlo
	tREy04yjezQV1btv4gqVXPZqpROERWEVhIfdy6Q0/f0EQbM3vtt9Qg5QUewPLtkfjDT/X/4bib8
	9NXM2UbyuA9LEzkHy8iX7k5+RphdYkN5kO5j7Lecb4G2d3vWl3F2MP+R2EBhv9phji7ClXkbjvE
	mXmslNP3yhE80aWm+Y0rf1HPnIinTdSyGQSgKwkl8rXELtPte/XVJ0m2axRmKo2i7B+mLaEc0p0
	PvzA8/n0FKLXmxSrKKbeNSrTNem/QIRYvre2lFHLlH3x9pnAXwuilJasENlEHkHE+jNRVXBo2y4
	RFzyLnn3AWyJZ+T2Z3UKbCifaefOLYpF4N6hM1Vi0V0UazNsXW1Eozo3vCO3GRibatKDdTDF
X-Received: by 2002:a17:90b:590d:b0:3b5:29e:11a1 with SMTP id 98e67ed59e1d1-3b86f748988mr6031995a91.53.1796894434592;
        Thu, 10 Dec 2026 01:20:34 -0800 (PST)
Received: from hcdev-d520mt2.. (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fcb5d2bdsm3367425b3a.54.2026.12.10.01.20.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:20:34 -0800 (PST)
From: a0282524688@gmail.com
To: Lee Jones <lee@kernel.org>,
	Ming Yu <tmyu0@nuvoton.com>
Cc: Ming Yu <a0282524688@gmail.com>,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH v11 09/13] mfd: nct6694: Rename driver to nct6694-usb
Date: Thu, 10 Dec 2026 17:18:09 +0800
Message-Id: <20261210091813.2572606-10-a0282524688@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210091813.2572606-1-a0282524688@gmail.com>
References: <20261210091813.2572606-1-a0282524688@gmail.com>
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

From: Ming Yu <a0282524688@gmail.com>

Rename nct6694.c to nct6694-usb.c to reflect that it implements the
USB transport, in preparation for the core and HIF transport added in
later patches. The module is renamed to nct6694-usb accordingly.

No functional change.

Signed-off-by: Ming Yu <a0282524688@gmail.com>
---
Changes in v11:
- None.

Changes in v10:
- None.

Changes in v9:
- None.

Changes in v8:
- Only rename the file; the Kconfig split moves to the patch that
  introduces nct6694-core.c.

Changes in v7:
- None.

Changes in v6:
- None.

Changes in v5:
- Split from the monolithic v4 patch to follow the single logical change
  principle.

 MAINTAINERS                              | 2 +-
 drivers/mfd/Makefile                     | 2 +-
 drivers/mfd/{nct6694.c => nct6694-usb.c} | 0
 3 files changed, 2 insertions(+), 2 deletions(-)
 rename drivers/mfd/{nct6694.c => nct6694-usb.c} (100%)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..0177c783dabd 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -20062,7 +20062,7 @@ S:	Supported
 F:	drivers/gpio/gpio-nct6694.c
 F:	drivers/hwmon/nct6694-hwmon.c
 F:	drivers/i2c/busses/i2c-nct6694.c
-F:	drivers/mfd/nct6694.c
+F:	drivers/mfd/nct6694-usb.c
 F:	drivers/net/can/usb/nct6694_canfd.c
 F:	drivers/rtc/rtc-nct6694.c
 F:	drivers/watchdog/nct6694_wdt.c
diff --git a/drivers/mfd/Makefile b/drivers/mfd/Makefile
index f8101d2a9ce9..af81e00b3573 100644
--- a/drivers/mfd/Makefile
+++ b/drivers/mfd/Makefile
@@ -124,7 +124,7 @@ obj-$(CONFIG_MFD_MC13XXX_I2C)	+= mc13xxx-i2c.o
 
 obj-$(CONFIG_MFD_PF1550)	+= pf1550.o
 
-obj-$(CONFIG_MFD_NCT6694)	+= nct6694.o
+obj-$(CONFIG_MFD_NCT6694)	+= nct6694-usb.o
 
 obj-$(CONFIG_MFD_CORE)		+= mfd-core.o
 
diff --git a/drivers/mfd/nct6694.c b/drivers/mfd/nct6694-usb.c
similarity index 100%
rename from drivers/mfd/nct6694.c
rename to drivers/mfd/nct6694-usb.c
-- 
2.34.1

