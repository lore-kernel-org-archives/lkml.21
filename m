Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801333;
	b=YvronezlwZ8SWu3kno3WSjEAO9a9LhgScQm+bsT4H9VPi5xGCzEstbT0KLYZnTz5sBp6
	 ggEkf7yvn547U7dvM+Wy4X8f+h5IH8IYmexGe1E/ApD7RQQGE9ztPmAsrZ2eLVmlgjeYi
	 CcD5BSlrWJ4QF1IRGQoDY6VrydHSiJTCwhn2SLZ4ObNopBaDC6vD0O9qVcAe+TJegXsZo
	 ICTIJMeEyveeRjRtK2twn09VP7+avjU/NwEh1rNXXKWkfdM/52DW8XAyXf5rz0jkOv1VW
	 1/Flh2n2T7uwIyvcb83KtJDRL0dxKvF3Tp7iMp1J14Gaz/xCthtKVaQZC/7MVPxbJAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=/nhhgEb2OIg/VjU83kgisY6lCq7wkq8KHmfPsCyDjkg=;
	b=MVHsG5rzsZNboWfkzIWjCo09zWwBoHC7n/8YD5yE2eBT2wbOMVRuAcXcn46TGvHyFLc1
	 BgOKm75N8U0CuJmF2Ejt4AHDWYLP3vAmKRawGtY8jw33b92Q2vBUoOFmW6Fmew9YGJD7P
	 ELqslUKZ+zSbgPIzfTJevSBOk8sKoFZA2Z6l3g4FSOaRCGMeQkXUTxoTkRT5fNkI0fqM+
	 /OFID9BDN7IJXcAhm4txQactdSp38J/aOGWMf3rZM7jPCwDWVRdcV3hT2XKkHpiYRB+a9
	 7FzJgVAZ9/XOW51ZS69ynZIkxGsZCxe6Xug5pZoEtX9ZbRg3pYGUCd2tNeF6KEUpeHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d5NT82PV;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27FCC606A336
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:28:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27FCC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d5NT82PV
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso384816f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 23:28:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796801331; x=1797406131; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/nhhgEb2OIg/VjU83kgisY6lCq7wkq8KHmfPsCyDjkg=;
        b=d5NT82PVXwyzgVnLEJErhW5xLfbZO13n51I8b5UhBKPyT/k2n6poSdC4H0a8/ETzN8
         OsNRCXHaqJ8/YwnRGmnK46W1c9Xxb2wEe96Oe7adOcgRuCSpUxF5WBp8LJYt+SygRVOs
         wrhyEwYgHuYNVJzMh/O2k+Xt1O72GAs63xLRFZvbbanuA0Rh8oe2fxGp9l8eqRT5+epp
         SveEQlgfkZVl1T6sonZM3YVGdJdUlTCV+n+V53oJO+a3rGPrsOpEIHEUYYF3hVOrY0sS
         K44t36bnqeRIDVjAKW4hMJ7uScWuLifYGrkj1dwim9wJ0To0T8z/yuLkX6GdpXlYWgJP
         4vDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796801331; x=1797406131;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/nhhgEb2OIg/VjU83kgisY6lCq7wkq8KHmfPsCyDjkg=;
        b=woQgMdk0EkgZS6XYKrLdb6Di/r9tqz0finA7knWzF9RvgTkQe20uB0LtXeV0xlbpXt
         bKSg8ioTpgKWMaXG4kSWEwgz/Nt31LSbSPHwQDikhUqvkTV3E+laPgQMr1T+LN2GzRZm
         cLBe2rqFZX1/tSw+iwy05MI99jKG4L6xZt6smHSHnu1ehY9lglWEEYXPX7bb9tYD3U+1
         /+VaDE58tOgd1WngTxaMDCtB57qaMsYdZW4uXcVS1t78RvnYVPh0csKF2ah73W012Dap
         gNt68ltb4SKiIuM1eYrb/hFF4LriX96b+IKMF9BRrP9A+hF8aoomC+Bf2XZlbl064Mio
         nclw==
X-Forwarded-Encrypted: i=1; AL+hErF37yMHCkmfvl8jXq82fC9FgyrZ/ZXQL0C2fo6yZ89u+FkBKgYG41zmN8tImXkjWe0R6FyXtpd3JPOrxNE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYIk2RzozSPJC4/hLYQLAGR+/lm0GxFeHd6hF8Q53B4uEyWJ0v
	2jszMeoJO6vqQBLuZXp+SY9wQuQc3BmIBa8eAKZQAFgxdSUeKl1sRe2v
X-Gm-Gg: AZFdTZdrp42xRFvlwxiZNFIovxGIv15a7Nkxd9dez95Idn0QClSMnxUDAtI2L0v8b2F
	x11Adohupe+mq4WL00bYrcxmVOetB8KGPW97Dc5g8OTTg5RZAFJMiRhAilOOSwWifM5DwkTqNAl
	CU/Tts8dkZkawiEvboW+1ozLQzM5mpmVDG9OtraQzABSnxzCyQRYI1HnKpuZF0WjcVxefcgZ4UT
	RGWX7vf2BJJwmO/3S9wHKCjOWOCLCnaC1OyY4S+bRMBtZ0letmOyZtwGfMZxiaD8YqKypKOWB6O
	DH//UuOt35KaCHvFGS5ENJy6gc9/8a2pF72fjiGNK6+wmMVf23Hb5Iu1RCJnEsA5SePJHEAc8Kv
	rc+r9GJ+f7adOxoemH7xA/RBRRfzr+FyB/Hj/Tq4Lb0S4/QMPY9ZAHMQ/cs1xIIycacLmUfdufg
	65JchOHzK9I6g8DFytK4vCcOgELuPg6YI4TLPClr11o502cH1tEWbk2FJKqt0XcMFPvkwl7kRDt
	q+l7oDrmNctdWlsfhV6XxRU9qFaaAXGg1/TDeDEuHZlP9eSBdrW/X81hjuEX7x+yQcGckuTzexL
	109Ca7ffBDYL9QjPaztG16USwzqEqObjdVBDBA==
X-Received: by 2002:a5d:5d89:0:b0:4dc:aa9a:aedb with SMTP id ffacd0b85a97d-4e04d624ed2mr3255974f8f.52.1796801331425;
        Tue, 08 Dec 2026 23:28:51 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029006239sm4104600f8f.33.2026.12.08.23.28.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:28:50 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Wed, 09 Dec 2026 08:28:34 +0100
Subject: [PATCH RESEND v2 1/4] drm/vkms: use the gamma LUT of the state
 being composed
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
Message-Id: <20261209-lut-v2-1-38e1ed2ce47c@gmail.com>
References: <20261209-lut-v2-0-38e1ed2ce47c@gmail.com>
In-Reply-To: <20261209-lut-v2-0-38e1ed2ce47c@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, 
 =?utf-8?q?Ma=C3=ADra_Canal?= <mairacanal@riseup.net>, 
 Harry Wentland <harry.wentland@amd.com>, 
 Pekka Paalanen <pekka.paalanen@collabora.com>, 
 Arthur Grillo <arthurgrillo@riseup.net>, 
 Helen Koike <helen.fornazier@gmail.com>, 
 Vignesh Raman <vignesh.raman@collabora.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Oarora Etimis <oaroraetimis@gmail.com>
X-Mailer: b4 0.15.2

The worker can fall behind a commit, so crtc->state may be newer than the
state the frame is built from, and the frame would mix planes of one state
with the LUT of another. Take the LUT from crtc_state->base.gamma_lut.

Clear lut_length and channel_value2index_ratio in the else branch as well,
so that gamma_lut is either complete or entirely empty. Nothing reads them
while y is NULL - apply_lut() returns on that - but the next patch
decides whether to rebuild its table from lut_length alone, and a non-zero
length next to a NULL y would have it build from a NULL LUT.

A zero-length blob takes that branch too. It used to leave lut_length at 0
and channel_value2index_ratio at drm_fixp_div(-1, 0xffff), which nothing
read either.

Fixes: db1f254f2cfa ("drm/vkms: Add support to 1D gamma LUT")
Reviewed-by: Louis Chauvet <louis.chauvet@bootlin.com>
Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vkms/vkms_composer.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_composer.c b/drivers/gpu/drm/vkms/vkms_composer.c
index 7a6a7875520c..c0c36768ee2e 100644
--- a/drivers/gpu/drm/vkms/vkms_composer.c
+++ b/drivers/gpu/drm/vkms/vkms_composer.c
@@ -696,6 +696,7 @@ void vkms_composer_worker(struct work_struct *work)
 							  struct vkms_crtc_state,
 							  composer_work);
 	struct drm_crtc *crtc = crtc_state->base.crtc;
+	struct drm_property_blob *gamma_lut = crtc_state->base.gamma_lut;
 	struct vkms_writeback_job *active_wb = crtc_state->active_writeback;
 	struct vkms_output *out = drm_crtc_to_vkms_output(crtc);
 	bool crc_pending, wb_pending;
@@ -712,19 +713,22 @@ void vkms_composer_worker(struct work_struct *work)
 	crtc_state->frame_end = 0;
 	crtc_state->crc_pending = false;
 
-	if (crtc->state->gamma_lut) {
+	/* crtc->state may be newer than the state this frame is built from. */
+	if (gamma_lut && gamma_lut->length) {
 		s64 max_lut_index_fp;
 		s64 u16_max_fp = drm_int2fixp(0xffff);
 
-		crtc_state->gamma_lut.y = (struct drm_color_lut *)crtc->state->gamma_lut->data;
+		crtc_state->gamma_lut.y = (struct drm_color_lut *)gamma_lut->data;
 		crtc_state->gamma_lut.lut_length =
-			crtc->state->gamma_lut->length / sizeof(struct drm_color_lut);
+			gamma_lut->length / sizeof(struct drm_color_lut);
 		max_lut_index_fp = drm_int2fixp(crtc_state->gamma_lut.lut_length - 1);
 		crtc_state->gamma_lut.channel_value2index_ratio = drm_fixp_div(max_lut_index_fp,
 									       u16_max_fp);
 
 	} else {
 		crtc_state->gamma_lut.y = NULL;
+		crtc_state->gamma_lut.lut_length = 0;
+		crtc_state->gamma_lut.channel_value2index_ratio = 0;
 	}
 
 	spin_unlock_irq(&out->composer_lock);

-- 
2.56.1

