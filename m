Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795910708;
	b=0hy7Hjmr5HzRpC/Fwr0S+i2kr8JWYxGBhsnk8QkG1kLGlUU/nZAmvZLicrpaOl+GD9Aj
	 hxrvbNHaCnWsrNy172vI81h+UbZfmedC3PxLSsmXm8YjRo1YExgY5V1PR/lx0Qx/SrudG
	 oxJPW/Tef204Sat/R01BL8SOI6jGFEpQQbNJFlzXK6gi43GcawbxduVUg9M2uebRAIzO9
	 8Hrq0DIDUTIboMb05VxHHJBoqRQXAIyuGLTAGtonR15dULBj577j568Ycqgky7am4UHwe
	 F5YKSFhNy2/RoXWxiCDfByVv/nyu9OAAZlueyJUT96YrbQk6YWx/P7ps/WR+mX1nguQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795910708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vQ6W3xYO82jyo5NebOgNoPYj81uNlPppxlMvspwHYL4=;
	b=ZEUewYx9LzBdLWI/0LEpqTiG/6rh4h3cI9xdcFw0HWjKhsyynnt3azQkylBZbO54DBxO
	 4YESSb7uC7BswGQx090ggvYUevfW1NN7aqtsm0a4Xw1TXPqO5ISNTkZ3AqeYgC1Q757jD
	 wj2T2GNQzAVyvWmtx22ieAxMGhl+thhQ8b8WQMyez+q06SGLNDnz58aL28iQXB5UbBLaE
	 oFaHQCwX+Nbpfm1Y9+vWu/X2098K/aB3LrYRIclT6c4A/XxoOZcB3pQnauCgC6+/qtG9g
	 L5gapFZ901RE4XgukqfMyIPH5v+yQy2nvKo9pr//tFnIco/E/W9raojbpOJtkDMzEEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BDNpZVaJ;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EA30606A321
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 00:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EA30606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BDNpZVaJ
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso83852955e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 16:05:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795910706; x=1796515506; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vQ6W3xYO82jyo5NebOgNoPYj81uNlPppxlMvspwHYL4=;
        b=BDNpZVaJKtE1GZMQxEPLM5RkYM5LEkLESDxVUS6QAl7cDw3yPdwppg1aTonxHk2v7c
         gqyb6YBWTD9T5yXigpEQ7Hl6OsOqfD+4Z9dn3WSc2iX/0X4cBPEswz/LAmQB4ScWegR2
         i8mipOVNi30S2eUntFwVgf3skEkhZsTnQMFqECdjuTZHdNjsrc3/kk1M4ipuvdXaTUar
         rPXouaxIPpvO+5IZ0ZzjZAGZwS7qykXx1Td/MwwAP8hjoUmYLwCAE30oB+Th9Pk6IIyZ
         I6osZC8Li487AEgNWPb8cMpBa+hDwsEBcgdU2UZ+/HJxZJKqDX/vJOiaMU0J5ZJuaTIg
         b2Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795910706; x=1796515506;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vQ6W3xYO82jyo5NebOgNoPYj81uNlPppxlMvspwHYL4=;
        b=qM3QtN6CTzxlEwREenaz04RriacSzM/Sumdcv/qk8JfbRZtqSnTdpopiKzD+7Ronfn
         Ffl3cfcRrYkJh1rel3uFDySeBldrN9IaZywl3Frf6+77HxxRrxAVGyKFX8N7WqD5UmBX
         AouswsARhz9+3Sm/+GCyURuyl8ToWvtqH4nRB51V3LJvfYtJBqIzf2lyAetx38X9eaPK
         pnImc98QK9gvpggAjuu+MocwUsLBkyenM1+SHqkMq19WkU0QNpdVnRF0KetesWeOvnQ3
         mxMbgkXfukSPa2WhpqIsBREQKDLe30xnvZkDM+q4q7NyHnRdweH72nIKmAZ9uzfoHowf
         p88Q==
X-Forwarded-Encrypted: i=1; AL+hErEJAob5T6Gf/usRakXq5LA4yEQQn7TdPa7Ci9+sOAicy2l7/2HdZTxtkmFCEsSX4S9PNlhuRdsit3vokRM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3VySb9usHmPIN7Gwa8hPsl8BMiR7gW/xnSD1ElVgFL0s5yt3f
	epIbkRMAmR+DgX0v2CO0ZZ2RX9MFLyvtSlKrJNYDVxBzEQX6wFpaCMQ+
X-Gm-Gg: AZFdTZca5mx4CV60oTG6mYUdMh5nrlLXqw0nOt6Q8HS9hhbioJiM4CzVzYSE8FzKZzb
	tdPYcTJTZplBrBzJp77vqWvBgqFYKOcr9xQUpTlMwCeT1IUErtvzVboVmTC9Kc9XeviV6ayaG2D
	TD9Fko+qgwLAY6SbmLgS1RQYqG7sgllo2WGF/rs4nhaKH62V46urvPwOXb0cDU17RqQECjnRMpX
	I/c8ESVxcwTJitIre3MtQfCGgy41kqkw/eTNm7e0zQKwS8xYMzVfyJB4Cssk2JoNtUGQmh9Ww0O
	pPTkdD5ydRhMq2kniS2t6CVZn/tIWDNkCvaKDXdPAm5v6tunujbwelrPuXvHVGrI8UtStFrh2g/
	ZLX0Bvl0khlfl4kS18kV5sgk7owFY2ZgsvtOA1VP0NzmhjAXVMuYlz4KxgF70EoIvLbYMU/XbWO
	9uTmB53F8xuLF2XVadnp41o7/oA/LjZ9XyfCZNjD2CxoXLum7v+2/VFLYbNZwko4oydjqsfX3cI
	bfeLBYC6+mHyoVrTgovNDNEnqelQVbuQIfJiRZ6LKdhAEye3onSkk+zpA5mgGYcOvdVJWBFBNvr
	6V44yf08r2cl9uaRhRSQSpEaUOldvNMAGPjs4QeRk+ZD9A/7arLa+Sb1CCdL9GocskvIy/VucRg
	=
X-Received: by 2002:a05:600c:8184:b0:4a3:5a7b:6002 with SMTP id 5b1f17b1804b1-4bb8881e969mr557106955e9.28.1795910706591;
        Sat, 28 Nov 2026 16:05:06 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb39dd4e7sm160689085e9.0.2026.11.28.16.05.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:05:05 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH] drm/msm/dsi: skip dsi_wait4video_eng_busy() when BLOCK_DMA_WITHIN_FRAME is set
Date: Sun, 29 Nov 2026 03:05:02 +0300
Message-ID: <20261129000502.983904-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Since DSI 6G v1.2, dsi_ctrl_config() sets
DSI_TRIG_CTRL_BLOCK_DMA_WITHIN_FRAME so the hardware itself defers
SW-triggered command DMA until the blanking period.

Software still runs dsi_wait4video_eng_busy() before every command in
video mode, which waits for VIDEO_DONE and then sleeps 2-4 ms to skip
BLLP. On panels with short vertical blanking (e.g. 24 lines / ~0.41 ms
at 60 Hz on Samsung AMS452EF01), that sleep always misses the blanking
window and pushes the command to the next frame, costing ~2 frames per
DCS transfer (~275 ms for a 7-command backlight update).

Return early from dsi_wait4video_eng_busy() on DSI 6G >= v1.2 where
BLOCK_DMA_WITHIN_FRAME is enabled, matching the existing comment in
msm_dsi_host_xfer_prepare(). Tested on MSM8916 (Samsung Galaxy A3,
SM-A300F), reducing a 7-command backlight update from ~275 ms to ~36 ms.

Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 drivers/gpu/drm/msm/dsi/dsi_host.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/gpu/drm/msm/dsi/dsi_host.c b/drivers/gpu/drm/msm/dsi/dsi_host.c
index d92659d80..1f13e64a9 100644
--- a/drivers/gpu/drm/msm/dsi/dsi_host.c
+++ b/drivers/gpu/drm/msm/dsi/dsi_host.c
@@ -1222,6 +1222,16 @@ static void dsi_wait4video_eng_busy(struct msm_dsi_host *msm_host)
 	if (!(msm_host->mode_flags & MIPI_DSI_MODE_VIDEO))
 		return;
 
+	/*
+	 * With BLOCK_DMA_WITHIN_FRAME enabled in dsi_ctrl_config(), the
+	 * hardware holds the DMA until the blanking period itself. Sleeping
+	 * past VIDEO_DONE misses short blankings and costs a whole frame per
+	 * command.
+	 */
+	if (msm_dsi_host_version_geq(msm_host, MSM_DSI_VER_MAJOR_6G,
+				     MSM_DSI_6G_VER_MINOR_V1_2))
+		return;
+
 	data = dsi_read(msm_host, REG_DSI_STATUS0);
 
 	/* if video mode engine is not busy, its because

base-commit: dca2f1b25860f8caa0406f858e76a3a21671a012
-- 
2.43.0

