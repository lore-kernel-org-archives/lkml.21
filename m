Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335088;
	b=yax/68aYiVpE/IUDt3JMpOHl0+iXXrXrvcp2iPvTOdzAF5f0Wm2y3TN0PqlW57+aYqDs
	 YgK3pj29lOOmiyXKYSNUwvXgaXREWIj/N/eLjDuY1pDe83QrMfn2nDqjeJ/wjpwPUdNs8
	 aGB/sgraENtsAeYAf3vCPgjr2chRTF6mFoDIzI3vKwFIeaGVG1+5E1qzfjvI10l0rUa6F
	 3f4UO4yspy3l0b370NGed9iVU3kfzw6DT+8T7xEmBY2Z9wXRRuegsIqojhT2R+/8nQAvk
	 S96aq4A1YNudI2KYyMU7jYHvQ/d/2EAt6kmmdP61HrARaJmjHQUFsn1a/jP2lBYlaCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=13i9beLKU+48REGleN52dPjgKoWBI/qz5EXtxDUoEcc=;
	b=1MBBYZEYMFwn0mw36GGcv6Hj+McBuw3egyGnF93Hajpm14hqpP5e806H9shvKexu/TLZ
	 fe4DknjvTC742K4w07mQ0wa8YSNc5pBxnqUOXlAhHt33WSyWAyvozgrQdxh/nFZZHXNs4
	 VzUgotVZLuB74nmHMQ9yeWXZ1QnPUtqK6YJnIzKfn6rR9NyUW8eTEOLxYUMFugmhA0kxg
	 qlvwN215R0jbnhzYfiqmqATJ959r7oPpEUsiwkXay8Exw3/dZUqnaqLrRzoKiDlOv4SpU
	 FfWPVeYSIz3Jq0grFABAf5LnCI1aqu4dDakuzePLSSW8yO6kN52zwssI0AQwdGq76Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLFATuXg;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A118E606A689
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A118E606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLFATuXg
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so261790a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797335087; x=1797939887; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=13i9beLKU+48REGleN52dPjgKoWBI/qz5EXtxDUoEcc=;
        b=gLFATuXg6wJgbBkUJTZyJ/4jlHHx45pb30aJnLV0waD5xbkRBwgYz1SfJsnOrESa11
         ttfgPVdMLwYQ6A2KWrC2i9YSefqxmoklprguboOJpWu4XxUdPz5elwbNRxGuqJY8Cn/a
         SHgLsdSov9WB59CyhbcZfi9RuGVulbzCUjROz+CQf4RRHbSeXDFfby1ECSsSdjLJ45wq
         dlCX8LuU8O88F8Rtu3begh+rUMYhdQSthtvPjXN0ygrmtQsJj/lQa6fKK5WMNp0s/GfJ
         +qCyN0FzVsy54WJX4/wvaSTql1QX2mtrmA9nnOCDc0LY8XiIwsy73IooW+RokvyzVRwC
         z5ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335087; x=1797939887;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=13i9beLKU+48REGleN52dPjgKoWBI/qz5EXtxDUoEcc=;
        b=1cfU+t6RInsVCnundX9g/pmLXooPQBJ7Ep3riJmojBYqM6618ZZek2X5/5F9/BzKtm
         CRzl0b7oZijvwMcDnCvUY5G0plHrsg849ho9gnspQ7R7iL7KjBOwGTEaRYJ9v+bk9iis
         Fg4SF3VLil8yOgYjgcgEinWbabYzF93MygXGr6Kksmv6AkioRUvjJHR+QeQPK8qDpNLF
         C+tMRsHEv2Jbg/T0Din4GDYPqe9YkRipSHEpVX1lBXRWzxWj6pUQCo6hYyo0uVtTMext
         IrNamy9kij1etHhWEf4yeAdUl/+2HIOuoYBmKfUJQBhD1NzuY4BShoD+znWq78qjZ/8l
         VR+g==
X-Forwarded-Encrypted: i=1; AL+hErHmCE2Brm7HCgYwvO641xqxVW66giNfDyH+nqBWVLqmj0AkArbenGI8/GB2Dy6hb5RbGE7WScPahMGJUnU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1Z5X8B2yOyYK3EjVdmtnVXnIJsIIi/3Rfgxq1CqGdK2RCwdz2
	BxTuz69Z8HGUEct+ziZC6F82tKrQ4e1W16Z2rbWeX+KON2DM6dWjYZac
X-Gm-Gg: AZFdTZdPn2RU2f4EPe38PeQJsT1haxHpXYa5Bl2SAltwnqOjvnLcZfGeIX22OfQHkiG
	tmUkp292IHKzgzCDp3GKVmlTso+c3spjHiU75yOX51N9o1Pngz+oATgQlbrdHs+yemV/O8dLeeY
	oEYls7/+RGAXpnRxEoQFsJVs1RQLPXArZMoGGqImFrENagxt+jDoB+KVXhF7IJokB4AdBMACqLL
	LvparMREqrDKzt+lcHUlkkh9pW8Efebo9VAXL85m3ysljxtXz9lv/6Sz6aSCOwLMx3X6Abu0sW0
	YSrWOQCMbvqrzycg1YsJPV01Cqgrc2D7xA7O0VL5SfTovmjACt/7SDbaijwX/ZB2E79j1GJ3FTI
	aVySaopyT/cSKaXeXY1CB7tYg7fUsPYXcDmJXsASzTWs0wDoAZbdIzJg2olb0Yus9Bc5w5UyBju
	TKmQDrQoogFVKs6MdKBmdQu0/5UPeyn5Ye4M19rD/aUg21w1cBo41H0KLtbIFTyW0yrFu+0fb6u
	/Zwmq91+TvMnF9BFdN+GGnpJsSPCzQqDaPBq6XGd9i9yJnXrXxT9gsilqJRo4XRpBQ21aqo7c9b
	G58gEJF2u7qachJO8g/10lJR6eI+dtZN
X-Received: by 2002:a17:90b:558b:b0:3ab:413:49b6 with SMTP id 98e67ed59e1d1-3b8ea02d6e2mr7856472a91.41.1797335086865;
        Tue, 15 Dec 2026 03:44:46 -0800 (PST)
Received: from omarchy ([122.186.156.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4c75sm4676336a91.9.2026.12.15.03.44.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:44:46 -0800 (PST)
From: Vaibhav Chahar <vaibhav.chahar26@gmail.com>
To: Marius Cristea <marius.cristea@microchip.com>,
	Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vaibhav Chahar <vaibhav.chahar26@gmail.com>
Subject: [PATCH] iio: adc: mcp3564: Pass new oversampling index into FIELD_PREP()
Date: Tue, 15 Dec 2026 17:13:47 +0530
Message-ID: <20261215114347.137106-1-vaibhav.chahar26@gmail.com>
X-Mailer: git-send-email 2.56.1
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

In mcp3564_write_raw(), the IIO_CHAN_INFO_OVERSAMPLING_RATIO case
calculates the new oversampling index in tmp, but passes the old
cached value adc->oversampling into FIELD_PREP() when updating
MCP3564_CONFIG1_REG. On the next line, adc->oversampling is updated to
tmp, leaving the hardware in the previous state.

Pass tmp instead of adc->oversampling to FIELD_PREP() so the hardware
register matches the cached state.

Fixes: 33ec3e5fc1ea ("iio: adc: adding support for MCP3564 ADC")
Signed-off-by: Vaibhav Chahar <vaibhav.chahar26@gmail.com>
---
Note: Not hardware tested ( Hardware not available ).
Verified that every other mcp3564_update_8bits() called in the
driver passes the newly requested value to FIELD_PREP() before
updating the cached state.

 drivers/iio/adc/mcp3564.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/iio/adc/mcp3564.c b/drivers/iio/adc/mcp3564.c
index 494b5d1c13..79ad4d15a8 100644
--- a/drivers/iio/adc/mcp3564.c
+++ b/drivers/iio/adc/mcp3564.c
@@ -950,8 +950,7 @@ static int mcp3564_write_raw(struct iio_dev *indio_dev,
 		mutex_lock(&adc->lock);
 		ret = mcp3564_update_8bits(adc, MCP3564_CONFIG1_REG,
 					   MCP3564_CONFIG1_OVERSPL_RATIO_MASK,
-					   FIELD_PREP(MCP3564_CONFIG1_OVERSPL_RATIO_MASK,
-						      adc->oversampling));
+					   FIELD_PREP(MCP3564_CONFIG1_OVERSPL_RATIO_MASK, tmp));
 		if (!ret)
 			adc->oversampling = tmp;
 		mutex_unlock(&adc->lock);
-- 
2.56.1

