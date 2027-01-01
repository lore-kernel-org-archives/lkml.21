Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798825655;
	b=Vi7azJ0i8PiOL62iV4tsEWyzU9owNZ5UmLg0DWRK0QwySJWhoR+rUWoACh8XDdDUk52D
	 /h4HcMSLU7gqSzKSJTJTL6zVKxkA9HoA8GcQaVzGREkyZSiz0LLyDFQXvMqiwrp5Rbvim
	 sRn+AMxkQGlzURAq53KaN7SHufYfgDzerq+sUcGaff6SRVnIhI46VQul0S7ckTa+eNVAn
	 Dyfe0EDEpeWYBeLKmdeBdxGEWDxRMEN5PJ0URQfchBxBVRtn5hsrJlcK2jkWaaUh+R7x9
	 5l5TihLGbLfTNsYKZh8OVnguof5n+7iUbpov2uokQ54icOD70grn3wne/7wDBcrsqwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798825655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=0HxnedjbfEhGiI75IvOo1mdJwQjybRMqXh92wkaMtys=;
	b=NYqkNbmoo7Y3HVOjfcEfN2gbdRshXjwxaMrVu787QTESgmkGNxxCrG/KqRUVKxFAjk2f
	 0BvrZf9twm11gF594kcN6pVOqz/zyNq5cXmHTdxmnsvBEq/7rbgBC3CVk//sCJOCAa+3b
	 JrvXKmgTD5gYmus/ksxfqrmjsJgV4RnMPJcUS6pSZmb6+Ym+kw1AJwTOKo6MBLgUoOLL6
	 9dDyPYCaaMLLT5ppvvATGTyXJ9s0ji4eA5KvXaL9QLcop5yxppSK6o8j6zpCOC6vtM2Ks
	 Xlgb0Gt5MDERjxxFxEn/AgvotZlEQ+m6Kavkut0vRookpmS2yBKGoy8clRMS3C9xH/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J9GBEYZP;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC20606A693
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 17:47:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DC20606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J9GBEYZP
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so62172315e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 09:47:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825653; x=1799430453; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0HxnedjbfEhGiI75IvOo1mdJwQjybRMqXh92wkaMtys=;
        b=J9GBEYZPNmn5DbAYWAYAYvEJWuY7B2zkjQl++Q65P2IgdsTui9V6M3BvPhUTX3//3A
         axSu/J7FOu0mQh7fbIHXkCxQBayKdTeMKc3vqAC1BAH/e3Etu5tPv1zDEkp7FDrqSM8/
         0Zh27l14V4oGeRbFvEFaHXtHJwBQE/QES10afHg5Cn7g8elSC27GedyDiqyaTaWG92T1
         4NTZ6re+/DW7C7HkPeuBw13QRfgrmHfgKPkxF7AhyfDryQDdZEEqJNVVSXyX0eYT3vPM
         Dd7tPR7IbCo4DUkWasuQfDM3rQ3lvfEZeEf5IjPkxQTw7tjN42yeiQmyYQIx2ozrZTVF
         8CuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825653; x=1799430453;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0HxnedjbfEhGiI75IvOo1mdJwQjybRMqXh92wkaMtys=;
        b=Lkiw5BprOJoiTowDoOxM4cABIeIhpYLCiqvywsu+02lPTOxL1eEyLLAPEPtN7vtSot
         OryVLNkj4fwHXfcoKV9lBCzn+DG8+Xcr4+V/D+NC46cUqa4Ijr/RZj9x/jnDAgQ/dR2s
         QxRSCp5QZZDqmnX20KquAD2VMRzLMIYcWVJcQPX2ltpwzPQLZhUXsgqr8jrWB+yWmiJ/
         yx0W9Zw77vDyCFIK3HJce3Fy/fV7sYzdOGNH7b8NSVkJz7HDrG27vPFWSNli/YhW9U/Y
         Fbx+v9QgeoceaDhFdxSr8xXbckXV5rC7IXIObTBAmYsJTW96C5/4UXWY45yvfsEfm7Dz
         1L7w==
X-Forwarded-Encrypted: i=1; AL+hErFVV03J7AuQt9uBnKI+eDw/bQ16sR4yq9evHNA3qBI+/rfSvT5zIbeueWw8RQTZzvw2v1/ZiOwo495MqHA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEihChH9s+FFgtQ0TFc1dX3sOIrQagNIqmaG84OfQ2NX4NwDtE1
	BCf06sHeUHSVKqTuSJUVRw+PtfkZdu27HE+1LNNQsy9odXalgrhgzmRp
X-Gm-Gg: AZFdTZfvOgJhwhAEwSXkgd1gj0WTAGOHPDopGlyg3+2r4o7IAwnk3698ZKcSE3IXq6r
	8cEUWemvCfpybrqWTWtB3XiQa4f/OVn8yZKXmUrSHLSaepJoq/bIucpm5tFw8gNbkNJ5ZTOQ5Au
	ADQrYbdmHKIT4zT9dVSKxGap66N3vybT9a+CiJliZ2Zt3WvKsdHGI/ORke/tf8kkLTDVaSgJ04N
	h+gzP0cfw0uPJfhowhU08taw/3sU4HGLbgruZSAVxgXtGL/FnI5fO8xt/jP7mO1uCfid91+0BSr
	hFERoUWOtJo4yfGqNInG7vJaSzPjjjlL9Pl0p9fgeMaVBbOP8XFrPePlEBQfczwjUWjnMqodetI
	VzoYgwIb7TdHP3u+OztEyca2lYcF9mGm+SLbDIohskrd3/PK2PZfScxSo4Qpt6ECpmqh93XKzNc
	94lRddS/gMpYeRpTe2Yy0QiIKVHcWRbexjT8WxqBcnQSg/t4OwR1ZWn+g0JdUZQrXJHfGig1LRS
	JoAubevnI/GgaOPkZ1HBCjm5FCKuFcUGlLNgaGDKSBfJwcheTC67RplgHyP+TDvJDzhelA1ccvG
	Va2HWeT7ST24MH9D6dDfAVp9iHIlFHjmjBOR3MpKhEnG69l+UCo5oGoGjPn1bFwOgauS9/87r/M
	hvK1MGa5mAjKxM982iM0=
X-Received: by 2002:a05:600c:470a:b0:4bc:23a9:d35e with SMTP id 5b1f17b1804b1-4bdcf8beb35mr516137205e9.10.1798825653305;
        Fri, 01 Jan 2027 09:47:33 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:32 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: linux-media@vger.kernel.org
Cc: neil.armstrong@linaro.org,
	mchehab@kernel.org,
	gregkh@linuxfoundation.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	martin.blumenstingl@googlemail.com,
	nicolas.dufresne@collabora.com,
	doruk@0sec.ai,
	linux.amoon@gmail.com,
	christianshewitt@gmail.com,
	linux-amlogic@lists.infradead.org,
	linux-staging@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	sancelot88@gmail.com
Subject: [PATCH 02/10] media: meson: vdec: vp9: do not deadlock when the buffers already fit
Date: Fri,  1 Jan 2027 18:46:51 +0100
Message-ID: <20270101174659.883-3-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <20270101174659.883-1-sancelot88@gmail.com>
References: <20270101174659.883-1-sancelot88@gmail.com>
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

codec_vp9_threaded_isr() calls amvdec_src_change() with vp9->lock held. If
the CAPTURE queue already streams with buffers that fit, that function
calls the resume op at once, which takes the same lock: the IRQ thread
waits for itself, and no picture is decoded.

Note that the resume was asked for, and do it at the end of the source
change, once the previous frames are cleaned up.

The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 00c43088aa68 ("media: meson: vdec: add VP9 decoder support")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---
 drivers/staging/media/meson/vdec/codec_vp9.c | 29 ++++++++++++++++++--
 1 file changed, 26 insertions(+), 3 deletions(-)

diff --git a/drivers/staging/media/meson/vdec/codec_vp9.c b/drivers/staging/media/meson/vdec/codec_vp9.c
index 263744f5d..de7ccfb27 100644
--- a/drivers/staging/media/meson/vdec/codec_vp9.c
+++ b/drivers/staging/media/meson/vdec/codec_vp9.c
@@ -438,6 +438,10 @@ struct codec_vp9 {
 	/* VP9 context lock */
 	struct mutex lock;
 
+	/* Set while the IRQ thread, which holds the lock, reports a change */
+	struct task_struct *src_change_task;
+	bool resume_now;
+
 	/* Common part with the HEVC decoder */
 	struct codec_hevc_common common;
 
@@ -1359,13 +1363,13 @@ static void codec_vp9_process_lf(struct codec_vp9 *vp9)
 				: (param->p.seg_lf_info[i] & 0x3f);
 }
 
-static void codec_vp9_resume(struct amvdec_session *sess)
+static void codec_vp9_do_resume(struct amvdec_session *sess)
 {
 	struct codec_vp9 *vp9 = sess->priv;
 
-	mutex_lock(&vp9->lock);
+	lockdep_assert_held(&vp9->lock);
+
 	if (codec_hevc_setup_buffers(sess, &vp9->common, vp9->is_10bit)) {
-		mutex_unlock(&vp9->lock);
 		amvdec_abort(sess);
 		return;
 	}
@@ -1374,7 +1378,20 @@ static void codec_vp9_resume(struct amvdec_session *sess)
 	codec_hevc_setup_decode_head(sess, vp9->is_10bit);
 	codec_vp9_process_lf(vp9);
 	codec_vp9_process_frame(sess);
+}
+
+static void codec_vp9_resume(struct amvdec_session *sess)
+{
+	struct codec_vp9 *vp9 = sess->priv;
 
+	/* Called back by our own amvdec_src_change(): finish there first */
+	if (READ_ONCE(vp9->src_change_task) == current) {
+		vp9->resume_now = true;
+		return;
+	}
+
+	mutex_lock(&vp9->lock);
+	codec_vp9_do_resume(sess);
 	mutex_unlock(&vp9->lock);
 }
 
@@ -2152,7 +2169,10 @@ static irqreturn_t codec_vp9_threaded_isr(struct amvdec_session *sess)
 
 	codec_vp9_fetch_rpm(sess);
 	if (codec_vp9_process_rpm(vp9)) {
+		vp9->resume_now = false;
+		WRITE_ONCE(vp9->src_change_task, current);
 		amvdec_src_change(sess, vp9->width, vp9->height, 16);
+		WRITE_ONCE(vp9->src_change_task, NULL);
 
 		/* No frame is actually processed */
 		vp9->cur_frame = NULL;
@@ -2164,6 +2184,9 @@ static irqreturn_t codec_vp9_threaded_isr(struct amvdec_session *sess)
 		if (vp9->frames_num)
 			codec_vp9_save_refs(vp9);
 
+		if (vp9->resume_now)
+			codec_vp9_do_resume(sess);
+
 		goto unlock;
 	}
 
-- 
2.43.0

