Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207676;
	b=zZLklwqRn4NsllN/Le09Bz3/wlMOSjvSe5tCRkhFz6NENYdhVF0CgvS05HLbMEAjf5s4
	 PxojL4ZYIpuGJqidDybyC5ZSAq+XgLok9Fj26Lseha8ITMRXs0CAmVbKzrSUQxtDe0PSZ
	 iRKAoRiRJBhQVICyOW1iL5FPvnZv+M/Tq4a7Ys+gbNrdg9x9Hp9W65w4is3UFtQcbxKfq
	 1dTEj26l6LNoAU9Wboypc+wSmUIPGTpT4sfhGjVYflW2s2V8S/NUibVb2JzXgc/EpUr0m
	 9SlJ/eIHXD4VmAUa9fCbSS2w6Tcm/SX1pfQ+QAF7lD0QoqWksNWw8YeVIIT9CRlAn4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jh43YwiVok78MGR0TzYDzoQq2i4j5KaBWoytYAwkhek=;
	b=Dgzr+8y6ewrpYWQPQg4e9ss1mYiBeC2tQGylPHykYNld+Tu/4BR+7+nBsYhRBMaVQKtl
	 HOVwYmchYBvGFanqzhedrQDRgBP8iqxMSe9M6rY75J8LaY0fxEZkLnO5pmKMvFA7oyBdW
	 ql/SdjkkAlCI6oKtiQQ88ybMjWYU6VwBQjlyYUEWR/IkJpqxZH1zDDXKhr3HVXOS5t9hg
	 Lt1gz3Ef8rVIh3HVZFpqzDe8GDPfQJTkIvDg/U/FHLWkXyDH0YdKKSZhRX6OfGgsCo4wP
	 rZEgllO+sS5qVPyB5UX+b8hkzFT02I44lY5dTojacsfL9ZcHTG1kxXp2NScHnoxpT4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=f1FNIF7s;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13624606A6AA
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13624606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=f1FNIF7s
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so7646000f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207674; x=1796812474; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jh43YwiVok78MGR0TzYDzoQq2i4j5KaBWoytYAwkhek=;
        b=f1FNIF7sj3dbpR4qoVKGHEVpi9mViOuJaqfLeREGBfkitwocLbB4zDu44CxB1QdY2T
         2KKkCNruXxz8uZCDQHUPKkvHywiTWZoO8cEGUseBvmEkGpq/oi1KyG3ikn3EmHZ8IheC
         1aFd17FsuI9q3FALoSeIlPG5dUiNp5oHxtasTIoaRuBFpSrY9iqTGTYFbxYlmdiWpTTq
         +RoGWOzNTSCyI6KUbH5bLkAc3vf9LeQC5xGtkKRRa+gRvKYaQlrJTZ8B0f9FZoRlUh1m
         OUFigunT/W9N/CTvEPsoVB/LmpjEn/NzyMNTk3SUx18YSv1jUcrq1+MdNNWGGWgXbxim
         EFGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207674; x=1796812474;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jh43YwiVok78MGR0TzYDzoQq2i4j5KaBWoytYAwkhek=;
        b=CW33AEgUPNa5t8ysdFUvcJ9umTN3c6MYKp1EudX9opPiTBXYLTg3upPAcoA+dU885o
         j4XZxoDwiHXwyN2+MdleQNhe6NBcePXFtH13tA++d0ftEa7SBQNuMTOG5UMrPD5162dQ
         qJLw24w8IZcU532Gdu44+Waj+f9NQrgT0uSkoDypM6faB0rddrfDnbnfAeb3UnhP/QXx
         DSsCozr8k7GwDxkJBi/0qUQi4H56gF4ds+N2/uO4nMVpnXXNJIcFHEZT7M2OVLjBja9x
         6tXliCM8yutF5rMu2Z6ZtoskMa1AvKT+iPdGguWq4Mh7s+UvBpOtIyVgFBqTGUC+fbDj
         zMkg==
X-Forwarded-Encrypted: i=1; AL+hErFBA3s5AXevoxnyZFIGm/xDWTjw/0qqtl4wWMDrnGUUDkc1sZ1LK5QZDAo1U6c2BXFGI0V6XKkF9Ju/h4E=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ThbrfHhUAqC1I5QJzPct0MLY2T7s3l6qmH8hSksqzJJ/Bu4dI
	x1FkmuPONiZoYQatr7jAc+fRYgAo4lrWJ8ry1XxeTCqXo8dsCh7z8/4S33lJQisMp6g=
X-Gm-Gg: AZFdTZdLeLNh/XkaGDlpobSIRH57XBwjQp4Y5htHFNij2tUSfL2IN7Lc+r8tPa8e7vO
	SGsFi63d9U+6u2IIyLDfuRg5tn/1h1ULFzv3lXMcyd35h+3wR7bU30rfHz6Sjdh23TUzVjh3zjV
	TdIh6c9McNYTkDbKHuCwwevi3VFhneTE/8YBUTuDKEUtNtZxSnHtHoXGPDZHUWBQdRqs4DzChbQ
	PGRSk5ztot8ui/RfweRFY9EmBQdlhQ7CdSfTUQV2lJ6tUB5VT5K7rScVwsNHeBcXfK+naTC0K3W
	6QO/VXYS+Y/9kxxHnKaNQpFNBP9FHTiCwvz5jkrO9CRthqGHeJtSy8eyzQUw8zGwoFiPD7tBl80
	W7cnGrawl1GnXfDMvSRnJy8vRcewSNbIpkDHW9R+gmy23qdZAjxmbFIilJxsmS/vX2HkAy5o7VH
	+hUBmezKLo/DDn8cLGSUHLt7Zbx0dl7koVm0biHhsrsJo+baG4sMjlELoGZVUrXxWprC00dpy7Q
	iHerLmjFpISJLf2NPHHC3f5q0/ucumC52x9xaJkDq5xi/zIikI2uVnURdA27ZSBkUzKbrxQl2VL
	f68J5p4zxZ9r5EKGUbvqgXozqyT2heciwXJ7X2VxjjY/va5kuONs+tnXWUHWvxp//Z/54FYvdH1
	ck7anf7pMYGsRwxdCE5a4qVsAnCAMUvpXGuMt5jzanpTWicD8Y5MYQrzpNX41yshxKTACo2bz6i
	bEOjt8v2svv6jGkjpMeQItB8Hrki72Sm1y71ScDZqw3HC9XFbc05HbeNpEpduqPMgJZQ==
X-Received: by 2002:a5d:6f1b:0:b0:4b9:15d1:46c9 with SMTP id ffacd0b85a97d-4b915d146fbmr46820663f8f.5.1796207674351;
        Wed, 02 Dec 2026 02:34:34 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bc8ce06sm72763697f8f.47.2026.12.02.02.34.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:34 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	Pablo Mazzini <pmazzini@gmail.com>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v3 03/12] wifi: cw1200: bounce SDIO transfers that use stack buffers
Date: Wed,  2 Dec 2026 11:34:22 +0100
Message-ID: <20261202103431.3727508-4-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202103431.3727508-1-arthur@aheymans.xyz>
References: <20261202103431.3727508-1-arthur@aheymans.xyz>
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

Register accesses pass stack words to sdio_memcpy_fromio() and
sdio_memcpy_toio(). Use a heap buffer for stack and non-linear
addresses; keep the direct path for ordinary packet buffers.

Fixes: a910e4a94f69 ("cw1200: add driver for the ST-E CW1100 & CW1200 WLAN chipsets")
Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 drivers/net/wireless/st/cw1200/cw1200_sdio.c | 35 ++++++++++++++++++--
 1 file changed, 33 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/st/cw1200/cw1200_sdio.c b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
index 2b6afe221268..1894359ee9b4 100644
--- a/drivers/net/wireless/st/cw1200/cw1200_sdio.c
+++ b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
@@ -10,6 +10,9 @@
 #include <linux/interrupt.h>
 #include <linux/gpio/consumer.h>
 #include <linux/delay.h>
+#include <linux/mm.h>
+#include <linux/slab.h>
+#include <linux/sched/task_stack.h>
 #include <linux/mmc/host.h>
 #include <linux/mmc/sdio_func.h>
 #include <linux/mmc/card.h>
@@ -61,14 +64,42 @@ static int cw1200_sdio_memcpy_fromio(struct hwbus_priv *self,
 				     unsigned int addr,
 				     void *dst, int count)
 {
-	return sdio_memcpy_fromio(self->func, dst, addr, count);
+	void *bounce;
+	int ret;
+
+	if (virt_addr_valid(dst) && !object_is_on_stack(dst))
+		return sdio_memcpy_fromio(self->func, dst, addr, count);
+
+	bounce = kmalloc(count, GFP_KERNEL);
+	if (!bounce)
+		return -ENOMEM;
+
+	ret = sdio_memcpy_fromio(self->func, bounce, addr, count);
+	if (!ret)
+		memcpy(dst, bounce, count);
+	kfree(bounce);
+
+	return ret;
 }
 
 static int cw1200_sdio_memcpy_toio(struct hwbus_priv *self,
 				   unsigned int addr,
 				   const void *src, int count)
 {
-	return sdio_memcpy_toio(self->func, addr, (void *)src, count);
+	void *bounce;
+	int ret;
+
+	if (virt_addr_valid(src) && !object_is_on_stack(src))
+		return sdio_memcpy_toio(self->func, addr, (void *)src, count);
+
+	bounce = kmemdup(src, count, GFP_KERNEL);
+	if (!bounce)
+		return -ENOMEM;
+
+	ret = sdio_memcpy_toio(self->func, addr, bounce, count);
+	kfree(bounce);
+
+	return ret;
 }
 
 static void cw1200_sdio_lock(struct hwbus_priv *self)
-- 
2.56.1

