Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798496703;
	b=h4qqmZvhOxrswafTeRc3VA/aVc5w5FW7tWPY2j8hYPZSOkef2aV7PMYicWCnMQK0vCUx
	 8qjPKrkydL8FuzyovwD/WZQyyUz1pupg1W3em0MKieJjl8l3nthH2GzSaGBdNF0wIKuq6
	 w7bBYZLTI/Ab3EgaHpnfzCChKiAl8zSf7K3PFIh8IOvgiGzxSoHG08mZKz7lU8J35hCFn
	 53zZiiiRgubZUh8jleguSgf2K3AkbQ49z7jRSWiRLygQOFhUw/wkexEb/dZjwRYa/ZPNN
	 miCl5NSXJLkbt0eBH0YzA8cIRHZ5+CrR8PuIoQSUkqbV0xo8mGoojZL1UIgQndrj0Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798496703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9MF/LReh1y06dJ9dm7fr2LZ8w+YOuAq5dBYenAfuAQ8=;
	b=FIucjmldoJlRYGsIkV4KiTSAeIsfwBKE+Rz2Fwk4RGz1ozNhrYUqO0yu6f9JJuB7NtF9
	 HVdaK+KwnRt1rSHZuRFuKw8ZOA9BRS33/2b1793kxnl2FSeZ7U5epwGa+TAli5oAyl5bt
	 aHihLw+La8i2WvFTFjA2c0V0yFYEjV2q5PPP+Rwj79s5f4TT92x2Kz2ds4jfvVTy5V917
	 wucoRl0FxJ0+iOsBiZXdSDDm7x6+nMsPgUhyZe6PfKhp9GsZB/yO1zYFFkyrWJPk2WQm0
	 N9NxRJIWjEoU85AEMtoArEZ7wHOEQDdE4AX9W19uBwAgJSmrtCk5AzqOxkjV3NybaGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cuZ+9pcG;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3FF4606A699
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:25:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3FF4606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cuZ+9pcG
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f15bc78cabso1709851f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:25:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798496701; x=1799101501; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9MF/LReh1y06dJ9dm7fr2LZ8w+YOuAq5dBYenAfuAQ8=;
        b=cuZ+9pcGr+oKh8bmj34m68vjJ5dM2Xgf+/QDwHFzpo6MdLub1RQhiGOlKJ+ReKSAdZ
         vBLmLIPb8vyeZM40Kyt3kk+M3kPp3Sf9NbnbFdVch3/NIUtY3sD/5xFk7mRF0J053WhP
         HlwV9M1CVxtkpb1v7BSvSZJVKjMyvcJUVWUyq2dXJWrLyJEIH1fXKa2Vm7RuL/MNDC9g
         qn5LVK80vyZJXmspc77AkCYJPTBwkZGYgEyVE4+QAspS+ecNZGmNmWyMtqUzrMFPWCRq
         /CeSa3KGtxekKkjPVsebI54F7HZaoU6gOK+WtGn1J6PYBI8xCmk4l0a4vMcssk9MHna0
         cg6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798496701; x=1799101501;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9MF/LReh1y06dJ9dm7fr2LZ8w+YOuAq5dBYenAfuAQ8=;
        b=LgMDZgD6ZFEqgYu2BhPSPPKvK9Wn0SZlS/sDZu2kxa9oDwDJWgurphupopKDwwE97g
         baI0PgZ7gJ1FHYX0hf9VmOLmZXkjdqNvIzRzGFb7ubxo9vWyhIZbrP9Hz0vpoGuSALeb
         JUeMH+pJKqkDyahSXal0Jwjcej+OLpOgBBtiKSj1QEyfwpuUPAwrhCHc0VEqhY6MoJm1
         cPQkwDy46K7UkO2cGMp30gjh0uSaxR0OlBsIx2zI2DewJFxrwebuiSYyspqKMLO4Uazl
         ZT4uB5VKMIhI2TVGiH2HIy/DZz5BimETACXrGWXKXivwFfk1RwifI6D139kxXIIv4tEv
         EHBA==
X-Forwarded-Encrypted: i=1; AL+hErEG3IPx7/kpwMXZ13kmbLHXyyv0HyBmYfLq+3LyJpVALlBZV3xislUS+QYwiESCBaWYZUKItBpDPf9QoQg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGADYrxhde5G788heN+OApWz0Yd/9S432GtrsMthiE8VnfKk98d
	LAAd0yrXG+ZusWJ0m8abj6cyKMqXn3hGgVLJqNaKEUPreEkNWLC6KdzY
X-Gm-Gg: AZFdTZdvTctfbsiIu5LAe9aUrXoi3MVcC8NvGpxJ5XTkdT8GHRClJ8NsJp9nNKJ4fC4
	0W5pe31+xqejwrrwz4YVyN1wpZc/Y5yDPR/OlsSAD7dOcvDNcPnVS8OEKj30bsl2M0J9vN2WfbN
	syBgYcQnNkCsMx6D3Y6e8QwEZugXsk+TJ+4JgF1kdI0jd1t29KU53xQXC31NEuSiodDrLaD5IUX
	UShhAh6/2nznrzxhjQkwLQ8wpMsQOUdPccPR72stba3sSne+VAFmQjYetPe1MfdPGNGlAaNAy3z
	pgPwQPc6lx7KuM5vc/BeSk4rgN279U+aGrfPg3T5g/3mUr1zMn/A6hAnW6vK4vtvRLmFZVyUyj6
	IRrcqv4rsb3qD4qmosE5TSjoN7z7ZEDfkvM8kM6GFJjcumJSeNr+WLSvl8FAeVrMAH4ugvjRlNR
	+Z2Um8U+XkHssqaef8bgGrFkLAC3lVHqxN7uo820wbvDIaOWLYQZz64s4WedQtGaV/opvuV2277
	LQ6ln+SGFzXM0O58BaBQ/7qs2OmneFlLPBxaGgX4vkhIhM3UGxHiIBcCNJF40As4dKHeyjaKTGU
	hBgbBeaEBXJ/MUPu/QZl663U1Nf8JiFfpBGwV3MM3QErpLPBOd3Lyi1nAUMFxMJAu+nQ/10w
X-Received: by 2002:a5d:5d86:0:b0:4f1:37a2:ce2 with SMTP id ffacd0b85a97d-4f137a20de6mr27779611f8f.40.1798496700885;
        Mon, 28 Dec 2026 14:25:00 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef7e07b22fsm62304755f8f.44.2026.12.28.14.24.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:25:00 -0800 (PST)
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
Subject: [PATCH v3 2/4] drm/mipi-dbi: Fix buffer overflow in 9-bit SPI writes
Date: Mon, 28 Dec 2026 23:24:51 +0100
Message-ID: <20261228222453.624081-3-angelo.compagnucci@gmail.com>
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

Without a D/C gpio, mipi_dbi_spi1_transfer() converts each byte to a
9-bit word, stored in 16 bits. The length is in bytes, but the loop for
RGB565 pixels handles it as a number of pixels, so it converts twice as
many bytes as it sends:

- it writes up to 32 KiB to the 16 KiB buffer, for all the updates of
  more than 4 KiB;
- it reads after the end of the pixels;
- it skips every second block of 8 KiB, so the picture is wrong.

This needs an SPI controller that supports 9 bits per word. The code for
the other controllers is correct.

Stop the loop at the end of the chunk.

Fixes: 02dd95fe3169 ("drm/tinydrm: Add MIPI DBI support")
Cc: stable@vger.kernel.org
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/gpu/drm/drm_mipi_dbi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/drm_mipi_dbi.c b/drivers/gpu/drm/drm_mipi_dbi.c
index 1583f7248573b..463dd72f35dd2 100644
--- a/drivers/gpu/drm/drm_mipi_dbi.c
+++ b/drivers/gpu/drm/drm_mipi_dbi.c
@@ -869,7 +869,7 @@ static int mipi_dbi_spi1_transfer(struct mipi_dbi *dbi, int dc,
 		unsigned int i;
 
 		if (bpw == 16) {
-			for (i = 0; i < (chunk * 2); i += 2) {
+			for (i = 0; i < chunk; i += 2) {
 				dst16[i]     = *src16 >> 8;
 				dst16[i + 1] = *src16++ & 0xFF;
 				if (dc) {
-- 
2.53.0

