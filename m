Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796320513;
	b=KAOjJs/0GXmFIGo7MXF6At+nXX3TFPsWW3lCRylbhk2tilWuYT3yqz58xc2wTTMNOtvP
	 HyjhRNLb1ODFcgY9fRjATbI6tVFUo2JtfTPuj5n/PV/3sJVpEVmdk+dIaoO0gsvcn2J4p
	 19SbjXYAETqWu3OC7Wqx6s0ktUAfOUB+rMuHfbxoN7JFIBU2u9/v6dbuhRWlT3DT1kfjR
	 PkKC1Un2eqKoGbTbsdKjT4FBITRPbaWENS/i4P5MWEyzyGRkOvKfaOeF6OEf/WMUjRNwe
	 bonlyLwdjM8KtjDDkPhmTRa3CYlxsYCjZsyiLS4cZL/Y5ZKLDmDzLOD4QtQgS6jbtXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=SHKaT111RctPqI4/Dg6vgIr3PjfUw4DdIvl8o44p78Y=;
	b=TkdX0YVCFLCjCJ6sB07p56Hif8wwxIWRTyEOiyEZyBljVVU51vrVsB8xwy5XHkj9ouzi
	 D45JeDcYpf+FNzlT6Lmw8JKIyTxlXRB40T4IKpa4ahUoP9CDSiXCIdAgm7waryg9QAkXx
	 Qte4AzabXeVWAjfhDcNlSd7HI0y4Thl/MgM3FlBs0p4vtFjwWXPJPHiwwLtSSHZoD5NZ1
	 BrlcSwHkeAAxSWuRKXtCuxb/pHmOcN1jxJ6ud3GziRmQfsl2L4sYqVDe5snkM4UisO1jH
	 rNOIW8iy/a2Kj/6Jpth3P6O0sNwYqu4O+Fp4SnDlXdFx7QBbj/R6TICATQ3z8XZOjSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lmREMoTL;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AD12606A692
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:55:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AD12606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lmREMoTL
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-49d05d51553so210605e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:55:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796320510; x=1796925310; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SHKaT111RctPqI4/Dg6vgIr3PjfUw4DdIvl8o44p78Y=;
        b=lmREMoTLL/SEztyJqMoCPqLYg0F9/2V8nNPYhPxzZdTHpnsgHS7o9+d0wHWdkDZT3h
         u6Qq8R362K06mB7QjhPGz1nV54FdmH6s0ZL1gFw9FMGKBi7ifmFrnbh9OeQ6AfqM/cC8
         JtHREbrcRpUeWExhCfOj/MZG18hrgBbHLuZNwCpoqEv/ttV5mufj6PyAeQmz0lApnTVq
         bDo9dx8JK9j2nCFB7Jie+Ka2jqsmKvp+gwKI65orJhd3umLnwEpV2iqhAdpbyUy3gfVr
         5dZSp32VECnn4EVqaxbK65uq4PMKUBDBU/BPipl3FEaiw1NG/ZSW0Tpg4fk0vH2/QpoD
         fCzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796320510; x=1796925310;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SHKaT111RctPqI4/Dg6vgIr3PjfUw4DdIvl8o44p78Y=;
        b=jhUGj5W0zhC2vLQI6G8E2zJh3b0QO0+LcH0KVvI4ig0P3SN3G4ZTJmD+p1KNR4YQRI
         fwMyEApxm1Glns30T8wr8h/42/Qgql0CBAO5QGSSMikg35blaZESzhcaag1e2Pt3UnU4
         ME/9qar/tvVL9Qc4bjWVNEm/7hVi1/vPGR8d10bmigzbXNu/TBMU+GctpXo3JTnU4qIM
         8nVLmkcOhUkmoB826oqJ+BPCmGfXEiQjQbWZuYcjvQ/4B3XDsTimor2oa51Ryo+QMGbD
         H8AwZC5t/3aznMshnniVrHxZaYrL4RaGa5Buqx6/fLUTmIvJAny3OW25aS1sy7JrWpSL
         PNhw==
X-Forwarded-Encrypted: i=1; AL+hErF31jhqMwx1zBQ8oIp9c49TDODZ0iCwtqYNCEugruGtOMpYAr+FW7Nq+d1FNIFJJqYUouXuGyOngu4Bs8w=@vger.kernel.org
X-Gm-Message-State: APuU4Z9o1H7yyu4DNDH4/R08gczDwYYEohK8YS/9hE2exALUiRzuBMLf
	gaiN37gf5d6iDgdRem2cLdleU9EKbRbYuNNZAAQ4k4ihd76abPhogTho
X-Gm-Gg: AZFdTZcIKXbtZY0ftvJy2/V1E/A/sSTmBeh2AoKE3WSC4o09AKEcLSORr1aAdNUCrNw
	sdCqklm4mIsxIIHIpbB2FhpbajeebOsPgG1ZMIecEWuwGZZjnI8e2mDGOTb66RUEEpKEKgSDZ0y
	LCkvy1kYkqoq7rTH58hjZ0bZ5eekK7ZTn7VpN7CxiZ2C+wOZVMAHNGhLCuocfe+Nn55FFrsXLBP
	Dd8zr2YM8KNtByNYE9WWpADD3IKWTMt6D+A34+Wxq9Bz5RIppnF0eZafCqOVulBjZsYTg4os18m
	AVpnW9uheFOHy8Bl2y0kzLa37cpDb3QdEADT3VJS7v0LdrjY+jU85iJlDh/k09LExo8rPliqS1k
	EQGEzucpDzn7YnGvGn9TscPCPmx32W2KJ/TbMd2PebS8lJ6r07TYNuSpuGntHdfNwFT44NOLrDd
	LhyOulTTg/GNWjYre8b6CaoBTD/cIeHhAgg0klBOLUIhGUWIoKIe39+bwSN5zT1aBuIxcA4Jy1P
	GIs++IivsKeKhyWeq4tC+EFAH79ru2hTGn2G01LxMoFyCadZRq+fH5DUHm87M6MbXnjmzxwSHKw
	tg6C0JAp7OOHsWoPo073eVOPszMrg/pE0uasBZDLP+VmSZVpsGhB5Z8uw+radvEjrgVQzCDthR9
	K9km2kq8OLQraQ8EexQI0vIYDyGlL1614f9pFweTC7fr6P5UJOcjS+8MiVacbeQORuuwG
X-Received: by 2002:a05:600c:4514:b0:4bb:6823:3d3c with SMTP id 5b1f17b1804b1-4bb888169d0mr949566935e9.20.1796320510246;
        Thu, 03 Dec 2026 09:55:10 -0800 (PST)
Received: from PC-Marco.local ([151.59.145.20])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174452809sm486985f8f.53.2026.12.03.09.55.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:55:09 -0800 (PST)
From: Marco Ziliani <rylos78@gmail.com>
Date: Thu, 03 Dec 2026 18:55:00 +0100
Subject: [PATCH 2/3] media: i2c: ov8865: Reset VBLANK on mode change
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-ov8865-fixes-v1-2-2bedf7e05579@gmail.com>
References: <20261203-ov8865-fixes-v1-0-2bedf7e05579@gmail.com>
In-Reply-To: <20261203-ov8865-fixes-v1-0-2bedf7e05579@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Daniel Scally <dan.scally@ideasonboard.com>, 
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796320506; l=1728;
 i=rylos78@gmail.com; s=20261027; h=from:subject:message-id;
 bh=8iVAVbrRv6sqvYhyRGo8NKqfco+4l8/0sJoN83uElyY=;
 b=uitMlIy5onEwLsfHDQTvvEj40EtbP5UMZhSCn1XjPc5kbvAYTAN996IgHS7sln6xYT3hCxKEL
 HWAL+Q90mcdC/4msbxHulj/ytNNXQYxUIPIT5RHKBCPLzWKKBT1FwdW
X-Developer-Key: i=rylos78@gmail.com; a=ed25519;
 pk=nXCfiK5yExPZCMp+lfKif3gdXkfjkUK2qk7bDW+ixMo=

set_fmt() updates the VBLANK range and default for the new mode but
keeps the current value when it is still in range. A value left over
from the previous mode then keeps that mode's frame length: after the
full-size mode (VBLANK 22) the 800x600 mode runs faster than its nominal
90 fps, and the VTS a previous user set stays on the sensor for users
that never set VBLANK themselves. On a Surface Book 2, after one run of
libcamera master, which sets VBLANK, a libcamera 0.7.2 run kept that
frame length and ran at 18.8 fps instead of 91 fps.

Set VBLANK to the mode default on every format change on the active
state, as other sensor drivers do.

Fixes: 9293aafe3745 ("media: i2c: Add vblank control to ov8865")
Link: https://github.com/linux-surface/kernel/pull/181#issuecomment-7234331346
Signed-off-by: Marco Ziliani <rylos78@gmail.com>
---
 drivers/media/i2c/ov8865.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/media/i2c/ov8865.c b/drivers/media/i2c/ov8865.c
index 855da1d04..e85e4c974 100644
--- a/drivers/media/i2c/ov8865.c
+++ b/drivers/media/i2c/ov8865.c
@@ -2756,6 +2756,14 @@ static int ov8865_set_fmt(struct v4l2_subdev *subdev,
 				 OV8865_TIMING_MAX_VTS - mode->output_size_y,
 				 1, mode->vts - mode->output_size_y);
 
+	/*
+	 * Start every mode from its default frame length: a VBLANK value left
+	 * over from the previous mode would keep that mode's timing.
+	 */
+	if (format->which == V4L2_SUBDEV_FORMAT_ACTIVE)
+		__v4l2_ctrl_s_ctrl(sensor->ctrls.vblank,
+				   mode->vts - mode->output_size_y);
+
 	hblank = mode->hts - mode->output_size_x;
 	__v4l2_ctrl_modify_range(sensor->ctrls.hblank, hblank, hblank, 1,
 				 hblank);

-- 
2.56.1

