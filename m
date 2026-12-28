Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798496700;
	b=M0xLIiZa6+aaXGBtmTWaHnQ0EyF1Q9JXP0x0lDQwRlssiua4k/siOqLfKd5YWpI7ovVg
	 yCek5DEX8cd72waoFSSIIOxAc5WkUlsxZ2V7BT1qgi8OXYrczawVBboG9DnsX99T3yg2M
	 zDsSiVXlpuZ2dB+NPls6VUsJ9qJ8z/8GZpsZcjselHPd/cUWMoafMMXS1vDtvcJ473A/h
	 5/cl0Fz8iMJxob71UWSVXy1526gBTGj6jGSlJj2SkWQOFbnxom4n/JtaHVytYDyAttAHw
	 vK0toydXsDAtzSv7Cl677NqfsQR9kiOsF1So7TaF8GHnhI/lfp/krc2aFl6B/Kxd6uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798496700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4OmYNwUV3uSAuD0wDpDhF12hsv2yoVBE6Ay585c/Vik=;
	b=sVzcNjh4/0nkZd/5VAsFPPxRm6x6Op/dERXOyv9po8hirUH0YRixK5qLnYlEcSbh6bpz
	 LA5dVMtgfWDsuazBwqenBYoJRdDpHHuO8gmGxqHjiK6fVZrQ0uoJTdspVMZd89HHQf96O
	 RBHIrzvGxcUF4zPOc+hq0R0coZIn7rCBsxNwx4luRTzAp1Gugf5cFjd9v6ktERhKAe9wb
	 NAPMf3UwHEV1pUlfoJpxZO2blAQozomwqmfRxNRDcaNTK8v8Sy4nZUoa0kpi8gY5xykQN
	 kB1Zavv+vgO9TPXX5PQm/ZxdNaa221yoQAAiXZ35oGJS1UNZdPxKXRpAZqdnBvPL/Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TTE32Zkk;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D3CF606A685
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:25:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D3CF606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TTE32Zkk
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso2572979f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:25:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798496699; x=1799101499; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4OmYNwUV3uSAuD0wDpDhF12hsv2yoVBE6Ay585c/Vik=;
        b=TTE32ZkkMJcY+sNF/ha1zo4tQaxd6ounEazV9g2raZTfxkjAobc1soRClX50KZpy+l
         uI6/xdaXEL9/6fy7rmnymt7jIXptvr6H8rWEIV0ytQpqtuDr6JnIZy+xg8a63XlEWFWp
         SVnYLrc81kPcezbIheCNyoSXFeaDC6M0VimPXKqF7JvO4JjwbqrWakS2oJDkB8hMXkyF
         301z1van7gf82GOxX1FeU+dqN0brafEd3ZJO6Hb6tuv9257ipyi94222Dnc+RkcmsHb+
         7UYtvfi/O9Nm93uv6OZxvMgPTAuBG5rdxyAIHSLeUSphZ3cb+HdLAwP2Xj0ZEUNpqJaL
         r0NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798496699; x=1799101499;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4OmYNwUV3uSAuD0wDpDhF12hsv2yoVBE6Ay585c/Vik=;
        b=CWCp1lUSecS5/3dgEBGO8zqhOvMa21GxKRqJnIL/bdPJsSIbDM5rD6955fOopqDIuk
         zGt4aNxVPB00zIDyBgHlFF2pufFWbfjWNtUeB2KlkjJYs2E7OFpVY0X1nZz8QA96sQsX
         XtrzDpYUcq2PhyrPfsx8a8v44bWJC//5P3ILbVrH025gmViGZ9Q8AtpZXDo47wjry2t0
         sNVWzLBWtYqfvNAWWwSOeod0Ud1PaIHWpNj9RpHeKZ16u1ERaOKEIDR9wv7hJ9gpiH2i
         s5310yEFgs8ThHSKKtlx3yQKFVlG0gHs0RgmGz5CLi/AYuVnph2EZbLa4LZSc/Rm0Njp
         XrJw==
X-Forwarded-Encrypted: i=1; AL+hErFk9v2R7dizG7cfhsh61dqWAR87Zs3t3eVYoNaSOLo3lWRei4lNnvbw/Co149tch4lmtIujoq6Hq5Jsr1I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWHGxhjRkEpeVa5cMao7EgwlFxKiAZ3Np++wD2L8AB/EV6+V+K
	saSCOs5nSMinGZPUM9XSZd3i+aGzkvUxp/1aCsdJdYiyzpMqsO/Rjs8p
X-Gm-Gg: AZFdTZcTit+VajzOQ2Ifmx+racdDiH5/KFb84MJbzpjpn4XUgMeefNuAslA6K3QfqHs
	Oj1YhfFcmvR9AJf+IsH6lOZR22qtb2IvXyBCyGPT7T1Xgc8834ZQnF9r+nfeijCyrhfgyX8KFau
	37zv6IEMFFWGDJYpHEidJSOwWoWk8uxgxIJJWrX56K5l52VueaFfwzvQhHKm8SYHcUYWNwKaQtd
	fzyMV8MVKT67shXVW/rqYmeGBIOLA/D72QNw3KbxMg5tRAq83+7AJPwgT9F2VaMuw4OeNg2rz9J
	jWmcWNoQAX8IDQZI2Jr7VBMP7lZXr+vavZzcu8bcYQFtihBiF72wCGk0s0VriNg+zhPKE8F8ZWB
	4X6/KRLsIlFmAJXAnXG6YzhasJhjcCOkTnyqzp8GTZrrAQY5y+GRuXKvtoddvmfal7vTu39W3Vb
	ldCzeheXLAz8E95uY1B9OZ6B4PS9LvuWUL4fct76XRJ0kRP6zHm3TsfoYtU7v8BrWNxxXn3A+Sl
	WY2Dma5ut3pXXP4PuWS24rOl/TNQ0wrxIkq4J9xWrksOcJrprAdUXNawoWjSXCbQXvANzWQxelj
	5dCdSghOSAYC2Y2fbU5bBL196NXjm1AC7BvGoCFWNKQVwmqjfSKA2csY0isx7cJiwlmYZTwa
X-Received: by 2002:a05:6000:25c3:b0:4f1:6db0:fc29 with SMTP id ffacd0b85a97d-4f16db0fdebmr4325381f8f.26.1798496698812;
        Mon, 28 Dec 2026 14:24:58 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef7e07b22fsm62304755f8f.44.2026.12.28.14.24.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:24:58 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Thomas Zimmermann <tzimmermann@suse.de>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Kamlesh Gurudasani <kamlesh.gurudasani@gmail.com>,
	David Lechner <david@lechnology.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 1/4] drm/ili9486: Don't widen small pixel writes
Date: Mon, 28 Dec 2026 23:24:50 +0100
Message-ID: <20261228222453.624081-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228222453.624081-1-angelo.compagnucci@gmail.com>
References: <20261228222453.624081-1-angelo.compagnucci@gmail.com>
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

The Waveshare displays need 16 bits for each configuration byte, so
waveshare_command() widens the data of up to 32 bytes. It does this for
the pixel data too. When an update has 16 pixels or less, the display
gets twice as many bytes, with wrong colors.

Never widen the data of MIPI_DCS_WRITE_MEMORY_START.

Fixes: cdb702a65558 ("drm/tiny: add support for tft displays based on ilitek,ili9486")
Cc: stable@vger.kernel.org
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/gpu/drm/tiny/ili9486.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/tiny/ili9486.c b/drivers/gpu/drm/tiny/ili9486.c
index 755aac1f749bb..7167f164c32a5 100644
--- a/drivers/gpu/drm/tiny/ili9486.c
+++ b/drivers/gpu/drm/tiny/ili9486.c
@@ -84,7 +84,7 @@ static int waveshare_command(struct mipi_dbi *mipi, u8 *cmd, u8 *par,
 		goto free;
 
 	/* 8-bit configuration data, not 16-bit pixel data */
-	if (num <= 32) {
+	if (*cmd != MIPI_DCS_WRITE_MEMORY_START && num <= 32) {
 		for (i = 0; i < num; i++)
 			buf[i] = cpu_to_be16(par[i]);
 		num *= 2;
-- 
2.53.0

