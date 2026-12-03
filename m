Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316306;
	b=HUjAl2rQWa9zzaLc9g1X6fJkxLJtCJQSzZaEGlqWek9vVvnGQHiJ0CJNOBunzThIZrJI
	 uRy/T8i/iocbxEJa7YRWSTFoMYYRQBdA5ClZvbB4UiCxtH26HTvdxDhbfEAoevtdTye7W
	 dVwSac1fV8GpYScqhA8OJ3OXTKUieR6UQqPsU13u6hxZ9yPJKDpsEcBGRxl4eA2T7KjLe
	 p2D0SO2LmQjvaNv5SokupdjWf3ZkVnwvIEwP5nA8dF87L4t22Z6MWHioP/6BnH8BleLYi
	 aYxzoS2Bw5T7Yvhey+s3+YPQSg8GRokeGTB4nqwsWgXUFb6+2ilgGbRwDEZEnCh4xkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i0lASSWh+k4U18y98zNpSXMicgVvIxHaPdLXlyzocZc=;
	b=ckMQnepPCcx3L87wtQ2YrxmEIPyj6z20nyOJbBgM8vMnWhXwPX87hI4c+oCFpwYMAylh
	 6TfzitgmcTOJ+okyD/sx1LPyl7sdgtIj5KmqmZGB2/EDM7jLpiDHg3NMfQEnQUzuLj9tz
	 w8ZopPLzyloXMeP0mwOpYFUwlKd+uT9i6jFamxQnJ5/SCFt3RoN3RuA3l3O6oez5y5TYZ
	 xwHPG3RsrINZx5g4Mw/Sgr1ZX7cZ0Qg81lGQoh5/NXQ/B4zvXDGhNB9/GubhcjsrgeKPq
	 xTI116151mko6zubu7UzddR+EQ9Em+gBS/4CAbRnUrjYW/FrzJpZOdY5zpBUBiE7fRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tnxvhPfi;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F113606A330
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:45:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F113606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tnxvhPfi
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-385c497bf94so526267eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:45:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796316305; x=1796921105; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i0lASSWh+k4U18y98zNpSXMicgVvIxHaPdLXlyzocZc=;
        b=tnxvhPfiGRhXuzkJaTTP69zhI7+Zv5H1xQ/sr4FVMjXfroX4ETDgW+Cb0QQBnCYcSN
         Px4wzzWumUb7qA8bX5TFtVpoqjxOl4ndd3qQqLr+fHxOq8n6NAe0V/f1/5A1DdG3Z2Mg
         BncWl3PKdd6WgNIJeoilJ2p+rkBFAg3rYNrDlBt0eLbhoFlWbtSM4R3wjpBvc7arw5vw
         u9SbnoaECFbScdxf8x2oMcxpePUXWOjoiRWZuyzMh6N4RzoWNprJU/UhpBIjn25+QcCC
         ETfdRwWm2CPw0tQMzMwv8Hd1TMLws9G/bjk7sxJ///vUuG8gEBY10nuaGyXpmYCDS4nV
         gR9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316305; x=1796921105;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i0lASSWh+k4U18y98zNpSXMicgVvIxHaPdLXlyzocZc=;
        b=POTn8iKWBVl+iCVN8hi53ip6qpmlAwj4z+gQqAMsdcbxZUsL7zLOx88m5mnRmtu0Qr
         tzMxigzTHum0w+C6k1JjuRyW/yZDAMaqH9YwY550hBrxHQynOXLg1Ryt9VX4h4zTGNj5
         NGhNYvDCFX8h9VksmzmOSMzrRm/7Nr9ppbkjmkr3KsHAMSPD5frrM1P1bvDj/9HhnZDS
         GWc8Ox7Pq4mvuwBeKhpFON7z30MDAphIplqUysCaC7mn1UrDJjLPYSUsiqV2spdcwpdv
         rT3MZMWNmnJRlZM4diXBWNi5kXPwt2L3BPjP5KXPRvF/wf5E3j6fJMIQEwHko/N8FtWU
         bQrw==
X-Forwarded-Encrypted: i=1; AL+hErFD3OuXKyjlBaqSorOHlJPm7V7g1XuxBt7qHCffphP9a2Ar/1FHUtwX2m69xSpiwBm0cp6ipPYXBWkTZME=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZVsxjG/uLQ5ZH4YtQncDhO2/PWSA2w4YWF1jvd86dHyjnP7gy
	YgckX5uTw+goiiKmic7Ctvv84aewd8r469BVxSblSZYZ0t3Isw5e1Svi
X-Gm-Gg: AZFdTZebbsGiUvkbiCmC2scpRKYIjnyJUQtUAV7ITTpj0jtM5jH1u4+Hby4OrHzVjW3
	KnSriv5zb3kRP1a+VXmp/VNEc+KCAd8f18bt3wQfsYbcKkpOw97/jQiesye+F0r5uERTowjFuHO
	rg5txPRDLJPx7NIx+MxFrHBLN0f9YywJAOzEXXNJGW7GBXw4mrR1o7to8nUNrHDMxs339fSuuxm
	gGKkwINJ8VazVw8KRqF6ywRB5vEBaXbAqpsyhxvDJ4GYbum2oB4fZSjh0BEEZNwXvcqaaV3YHjY
	CB+0a+0WxCwrt8TnUxGCiQr3nn6lK/mN9Xbzdxm+3Nu/T6eUJ+biHD874Yv5AIv92tQJF6DS2DH
	RVvWIa2H+l4FX8v6wfaWSA2aoEhq/lEdHwiVKkvpOV2VBvjd0JRK8PehHuRRW2TeeDCIptw2SH5
	gtTdN0FtGCZZM20JAB4lptYfdqvfGkRCNUuhYqrqB1sRYAA74QzerxZLMfpMn8c5wnUbUJSxN1S
	HPjPiFQmbCHWF5xYGtOCJbkVFK66ygEzLBNIAvP++jTcc+KdSOsaHzb9GMuqVdMH/cIgqAs38fo
	3zmAXf5izb6vDbcYq8aAGiSqFzXjl69UFhrShVvGKfCmOnNNOkD2to3PKFXMCM42RZUfPbLt2Pq
	S4IESIfDC2BcTTd4tMePfb4Kpy1wRKg0myGiGBlwHkM31BB6MzZvlt/2khQSv
X-Received: by 2002:a05:693c:8957:10b0:386:b089:3520 with SMTP id 5a478bee46e88-386b0893ad4mr35157786eec.19.1796316304958;
        Thu, 03 Dec 2026 08:45:04 -0800 (PST)
Received: from 0.0.4.7.1.0.4.2.ip6.arpa ([2401:7400:c804:b668:b272:9904:c32b:2ee5])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567cafec4sm143482891eec.26.2026.12.03.08.45.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:45:04 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Maxim Levitsky <maximlevitsky@gmail.com>,
	Alex Dubov <oakad@yahoo.com>,
	linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ho Jie Feng <hjf3108@gmail.com>,
	stable@vger.kernel.org,
	Thomas Fourier <fourier.thomas@gmail.com>,
	Maoyi Xie <maoyixie.tju@gmail.com>,
	Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>
Subject: [PATCH v2 1/2] memstick: ms_block: keep the power off during a full msb_reset()
Date: Fri,  4 Dec 2026 00:42:27 +0800
Message-ID: <20261203164240.31581-2-hjf3108@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203164240.31581-1-hjf3108@gmail.com>
References: <20261203164240.31581-1-hjf3108@gmail.com>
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

Keep the power off for long enough so that the card properly
power cycles.

mspro_block already waits 10 ms when it power cycles the card to fall
back to serial mode. Move that delay to a define in memstick.h and use
it in both drivers.

Fixes: 0ab30494bc4f ("memstick: add support for legacy memorysticks")
Cc: stable@vger.kernel.org
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/memstick/core/ms_block.c    | 3 +++
 drivers/memstick/core/mspro_block.c | 2 +-
 include/linux/memstick.h            | 2 ++
 3 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/memstick/core/ms_block.c b/drivers/memstick/core/ms_block.c
index 151dffb636c1e..d3cae3a40dca2 100644
--- a/drivers/memstick/core/ms_block.c
+++ b/drivers/memstick/core/ms_block.c
@@ -740,6 +740,9 @@ static int msb_reset(struct msb_data *msb, bool full)
 
 		msb_invalidate_reg_window(msb);
 
+		/* Allow enough time for the card to fully power off */
+		msleep(MEMSTICK_POWER_OFF_DELAY_MS);
+
 		error = host->set_param(host,
 					MEMSTICK_POWER, MEMSTICK_POWER_ON);
 		if (error)
diff --git a/drivers/memstick/core/mspro_block.c b/drivers/memstick/core/mspro_block.c
index 215f4c3759c41..7da1ca4c2268f 100644
--- a/drivers/memstick/core/mspro_block.c
+++ b/drivers/memstick/core/mspro_block.c
@@ -867,7 +867,7 @@ static int mspro_block_switch_interface(struct memstick_dev *card)
 		       dev_name(&card->dev));
 		msb->system = MEMSTICK_SYS_SERIAL;
 		host->set_param(host, MEMSTICK_POWER, MEMSTICK_POWER_OFF);
-		msleep(10);
+		msleep(MEMSTICK_POWER_OFF_DELAY_MS);
 		host->set_param(host, MEMSTICK_POWER, MEMSTICK_POWER_ON);
 		host->set_param(host, MEMSTICK_INTERFACE, MEMSTICK_SERIAL);
 
diff --git a/include/linux/memstick.h b/include/linux/memstick.h
index 107bdcbedf794..cec27e2372758 100644
--- a/include/linux/memstick.h
+++ b/include/linux/memstick.h
@@ -202,6 +202,8 @@ enum memstick_param { MEMSTICK_POWER = 1, MEMSTICK_INTERFACE };
 #define MEMSTICK_POWER_OFF 0
 #define MEMSTICK_POWER_ON  1
 
+#define MEMSTICK_POWER_OFF_DELAY_MS 10
+
 #define MEMSTICK_SERIAL   0
 #define MEMSTICK_PAR4     1
 #define MEMSTICK_PAR8     2
-- 
2.56.1

