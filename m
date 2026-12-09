Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800888;
	b=yJBVNNA/wufa8WG9sVznFwbq5hHHBM+JiREEJ444CUN28v5dxwxm0QR7gX44ofvBW2N+
	 eh0Hro4BDVOBU0X+9e6P+uj3Z/6S7JRTId6eGVY/lOdK7t9rSN/JFm2XRzbzwvUDBaqpZ
	 k949kkZgGEGFFp8P9FvWlKataruTKWR7pveIgKfFnVoLEzzus1847fSgeZbH2nYucrFQN
	 BqEO8YGBf/I1R16M/ZGok7U2u8//hZUFJCiGTej6oduOjZGYaYp4KYrhtc/vbteYvRYHD
	 EJDWO6zRmOPF7etd/YYETxd6GutxfDE7r1YyqJjmm8mKkof5plqjEOo/0EWo0K4B7nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=RWvYHeZfbUv/A2+I38cMTwfh4TwUqGuWBbVNKchBzA0=;
	b=VQs6Yk4tiuhNhD3cC5Ecu67BPeAqC9vkNDLICPP/EP7k3SWjlYMETYtVuCDlQehSTE93
	 cnEFJtjaMoy1XMkkJgLJoo2CjoSqVe/f19L5fULqX909Ad89iGPPvl3LkrWiguHZZuQMY
	 U+/ixa3KriBogG6SEkeNCXBk/7/tGkzShudulzEF8aO3y648YjZkEm0/aBqgRIHlZZVOQ
	 ATwdclZZhGJZ8WH5cnMIEVwcWtMvt4oVyYg0ft+XpmqIxRgE/KzlK+TY+EAgPGy3Tr6cy
	 PZWWPs0t/3Sqw2dUze1CEV8OzIXB8cKE5z2DJM13mHUe94mGy/2Fa0wThgVCUW2/hBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fKgkOAaS;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18B69606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:21:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18B69606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fKgkOAaS
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so3270815e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 23:21:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796800886; x=1797405686; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RWvYHeZfbUv/A2+I38cMTwfh4TwUqGuWBbVNKchBzA0=;
        b=fKgkOAaSIdeOq2tWFGeGZEEE42UT5a/vDYMe6xl4RLo8odP6GxqjeCKPDqxRFRLKen
         PuduJH3ltkHd7gwmMgEslwBoByECULXbtaSpJHKOX17A3nZKXtjqnL9FKZwNQY13ozF4
         BnI6NrJJbUtf8p0C4dhtQPxBwj61YSVhs/3x3kYwNlFRO3dx2AR+cOPuNl34Qt6a6B17
         cEHNBOfted1NeDZTNkQasdHUexqdca1NgIOMnB10+wpqRu1BR36FtnHJ4xeiobriKTT1
         UCRsmfZm+FfDOkclvoVQOLUA1lPZILEoMvI6bZ9JxAyzZ3d31toNnru+ujUixrZ1s2FB
         tzhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796800886; x=1797405686;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RWvYHeZfbUv/A2+I38cMTwfh4TwUqGuWBbVNKchBzA0=;
        b=a6i4OQwMruHM+H3dwijbwpv9yphBCYze3XimS4YDT6dRASa8EfKN8QvRqgpihd3CL6
         e5TIl/nwdPgFpqAj9souvaUfANKMj/FkSLGQMilB/xJj8IU08UaMAiDFxUHQI22aZqX6
         5yryAsZtiDTfzynFN1TGjW3mYIzaW4Rk9kxZsG+MuhhY09Ewr3LW1MP3xFwmO5pk39xM
         ZJ6yp03CTuu9j6w1EbJUX2EPhgKlOryDiqb8lPsYRW7VhoXyQx6lz6c8jLaa8lFGPzXl
         l10v8/8hq11n/ihMzOqK2mswnN4lFMcl8m09SAW4JiReTEELNx0N8e16z2W0BJElOIgv
         Tqbw==
X-Forwarded-Encrypted: i=1; AL+hErGBL4HNVszyJmQJXAuiVqz6z6X7/O+Le9xmn9Eg61kWjD7TYgNA/Jmq6DyMIJcdmSD4fyR3y/bVIlfj+4Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z/DsSSZLws75ZXHmnJJyZSkUiF9YWFr6mycTIYnmvdWMnIAJDg4
	a0c04KmVEdhJX0Dx4cb4uVM89++i5QNPHuohvJCee2xsl0bWouAtI1dm
X-Gm-Gg: AZFdTZd2NOekhiCsazdchgyvXcEMTWY9cspbXZWBrqzR03t+88I1eGX87w3t2pKOq1Y
	dULyHqLSuOxkmQjd72yfJvnX6SHo0xyvGVs8moQ7slTEkfUBrak5FgNUZP1uv0XURm72Ual6Fpi
	dljilBMP3WK5AHbDgLwzz5lXS7eD2AZ9GKqhp9q4RiNqNxIbyik6rVx3fYK/ePUxtjq/+V+b7yZ
	G6T/a4kNjcY7Xypy6OgGX8mH38ymZAI8cywCgWYAQIlfd4skUiQ2gwNhZQuk4edIElsi35cesZ4
	KsVGXcJ4HqZ7jJq1LlhrNKLTeSdKCdTjxUPI4lCKVmtBpnJiZCNq57qUyv1+HqWxnAq4mqnwv2/
	7gw9Ytjw5JMA7buZrzJCoPS1Kp1fYIRkFWwqZ081uLBEhp7uEmp5oLw7C9kFHJiRs/m1Kx3h42I
	jWIZ5Gvtq08lkCG9wieBdr7wAyXTc8+imBNfInP0Ut3lrlvOCUUGTxKh50ftQUCEFmuhZ2w2+Jw
	t4OG+ruBTqOuy5dPFFmgsY5CTWqrnFjhR2AePYMv1qpZzTJZpmePWJCrlAsH33GZ1dzG0FqChUs
	JkToouP4V/H1O1foUawQ+pQQWxaEvKP7jKDjkHjfx3a5XL9gQWGKof2qJrM=
X-Received: by 2002:a05:600c:3545:b0:4a1:da58:1ee with SMTP id 5b1f17b1804b1-4bc0ed341a9mr33546585e9.31.1796800886275;
        Tue, 08 Dec 2026 23:21:26 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c81365sm4376523f8f.52.2026.12.08.23.21.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:21:25 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Wed, 09 Dec 2026 08:21:02 +0100
Subject: [PATCH v2 1/4] drm/vkms: use the gamma LUT of the state being
 composed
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
Message-Id: <20261209-lut-v2-1-2011a8ad0c5f@gmail.com>
References: <20261209-lut-v2-0-2011a8ad0c5f@gmail.com>
In-Reply-To: <20261209-lut-v2-0-2011a8ad0c5f@gmail.com>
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

