Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659166;
	b=EKvBDsMnPQenAPqTvpkQP6jPwdHl2UNF6DXBklm5Hw0FZgapRZcfSD0dNCNtZ5dKDzQK
	 vYFsvl76tGaDalbWztayBKtesQSN1KWpge31KWPN3Ewqm9Es6rlowns/JeqUThnMDQ+Bs
	 IbR1gKvEyS5cUzlR19alhZg+nEN3W3UVtJWeVNSyjGe2FfSxo7/wbY0XXeMDhjLCDjBV5
	 7ITSaUiX3+Us1QqtKZAspqKliY3vBtRs4R/HEFGGbo6il+b5RBHN5HBwlBQkqmenJ5X6l
	 AlO7TfEMqEyxkVgUNYOdz7UsyWkrlxBuHWW7YAM6++8RPmLc+tBDSAC6W06ZbmRPevA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FvSjVyPMU2WGBoMkDqt1nujiFlAk/cC6d7hwUQiKWHo=;
	b=OfuAlVSNXG93RUOHCE8HqvUKwCQkvJOivhRqsmRCo+tN9ASJp0IMQHFcLeItdv1IrLYP
	 JrtPZHjhOIkhGGLUYhFd9GMAvooZMiozpoc7+0wpqZq9SMsqLMz7rBWwPhDMh9xJKj/7e
	 cYVbhu5NPBNKOGhEBNjsHrKS+tBAWUokdBJZ/tG4tLF7s2GkK4m2mBptBVk2rrRrIaJVq
	 UQHgJYH0lvkvwUwZHL3pkHU3rDEPJBww4uR7+K7AKnBnF5f53iwqWQJhvnD9a78o8RsRO
	 BJu+yuEd7Jf8CIToN4B+ZiCMHEtERJkZbeDvXVtzFm5cvgjFFWmthM4/DOQpNfPpT8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tjbIh6l/";
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 236B0606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 236B0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tjbIh6l/
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f5a03b2257so45486855ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 11:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798659165; x=1799263965; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FvSjVyPMU2WGBoMkDqt1nujiFlAk/cC6d7hwUQiKWHo=;
        b=tjbIh6l/iTKR9MNlPEELaaYj14tgkiMMUEU3KP62+My4nBVfmJh6gGa8HnnlI8B1y9
         BWSdXPKR2U3CTLXTyRx/5IaIRZyfAq4l4MMrf3R7B3Vq11dDejPQtRyD1TKzHjwp4Ic2
         0MJCQxPYiGrdMySY3knVY8Z2IRia6d5YYR8lT7yu2i+bugg583kzAhC+TfVj8V47dJzK
         B6DFdPTHNMRb2m9pfRUEC+EGVejTAyZZLN/6NiN/YSLstbHBkpYJcMl3vWr8myS4xIsL
         IBgSV9F+c6HNxcPmaiVNERMTJCK4CoziN8NN9OCbhj7JJJTmKCYjQAh+2P1fpAEC6mzA
         8UsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798659165; x=1799263965;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FvSjVyPMU2WGBoMkDqt1nujiFlAk/cC6d7hwUQiKWHo=;
        b=VNvLDr/hsAGmC3LGFfvapwl+yB8q7PeAeoTko6f4GaI75R9TtH9EXaZy9Kn7yUy7Ev
         5lO6N1eDHya9QKmJTLtdpTTPof2NcaayVf2eg96RRZwgMGMpQfhBd/zzf072JlIYSZZ8
         v1Wx12kq9lOB4DKcmZBV+XcWFLQHJLjCWph5XoyF2+FjwvmtdUTIEhe/Tcm9cbPdLqPb
         KWXyQHVpRpyvZTfnkhQ2CXHaJT4AvvTZ1VzCBO8dMWxF5A35MlgzCHngacbQ5TfnPzXU
         a96SYa1kj3wwlNzL0Rx21M/Pzju28qkTTop/OaYn6C77Rh/iP6ltioLJ+bKNqO0N895H
         L3nQ==
X-Forwarded-Encrypted: i=1; AL+hErFQu9q9MyHd8ItouIFL9CKqGhWL91YspM2fX1863JK3iMW6YVHghTr6FUGPnETd207ASfTijFGwMOhWAK0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXTdLH61BZ6tyuiB7nQgY131y5AsylsIhocwh/os3JOIILkLgr
	XE40EtxrXBqBE13zdcOokIdBFVZF0UHSF3mtLNu+jk5p7Fl4t/OkbelF
X-Gm-Gg: AZFdTZf4zC4L7svPQc5aH0d/zp1OvKqXzn0SvFUzlUj+9atMF4RYvXOUZ3EiWbFVvmM
	hdBFDW/UxEn8gd8iESRzhlys8/gnbbV68IGcW3xhejc6PCdcRHNW4sLliRo2OSH9AGxjqHb4S60
	qISS0Wd3zs4sXQI5mkP4ywM/8XAI4ccgeKH4xmSMfT4e25XWMrBODZJlc5Ur+Ylv8cSSxXzDE5E
	fp40zoH0RbGE5//wNMtb+KRA8Y7m1qmRhFXwaMmHHMravKmH0fk1ka8DgT86kxP9LNV0K5k7G8n
	YtBQSKouPtBMumAVdtTetHfuVov1QovcvWMunWM4dfkT7VuSCzdGn2xrFANlVs5GYmfOjwOIiXW
	yXyGiUPpMX1rMCs/5c/2urBvtp4RQpJkfhmp6uRFTvDCw235cJqvDTrfAxfB3T0Mdg0gwXJNd8X
	lk1VSYCA0Pedem9xKeuz3ibd5eHTnzOtHWVi1USdVvFZLOikWY2UVhUPc8hYNbxtwr/NsO3Hcu+
	QFuY2keJN0HJ7/2vFVd/7zVC/BuRXIhPDi0+nDRjLHGfLgSGvq6ICih6VBNGlFseOKiyB6VL3IE
	xVgsLoqYnw17wD/YhaZoRh0qsO+zaz9LuD1aerKlJ77TdIpAUaLHv0EK7/Y=
X-Received: by 2002:a17:902:cf42:b0:2f7:2723:667d with SMTP id d9443c01a7336-2f77237525cmr205698495ad.38.1798659165458;
        Wed, 30 Dec 2026 11:32:45 -0800 (PST)
Received: from Arvin-PC.lan ([2001:56a:7f05:d500:970f:9522:a715:8755])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f69fa6a9f6sm221637325ad.39.2026.12.30.11.32.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:32:45 -0800 (PST)
From: Arvin Sonuhi <arvin.sonuhi@gmail.com>
To: linux-media@vger.kernel.org
Cc: mchehab@kernel.org,
	hverkuil@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 1/4] media: cx25840: Preserve CX23888 saturation at initialization
Date: Wed, 30 Dec 2026 13:32:18 -0600
Message-ID: <20261230193221.23758-2-arvin.sonuhi@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230193221.23758-1-arvin.sonuhi@gmail.com>
References: <20261230193221.23758-1-arvin.sonuhi@gmail.com>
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

On the CX23888, changing saturation from 64 to 63 and back reduces
color gain. Initialization overwrites both gain registers with 0x82,
but the control writes 0x80 for the same setting of 64.

Use the current control value during initialization so that
non-default settings also survive a reset. Hold the control lock
across the write to avoid racing a saturation change. A fixed
0x80 would still overwrite a non-default value. Replaying the
whole control handler would also program unrelated video and
audio controls.

ChatGPT and Codex helped trace the gain writes and draft the code,
tests and changelog.

Fixes: ee61cd9f1238 ("[media] cx25840: more cx23888 register address changes")
Signed-off-by: Arvin Sonuhi <arvin.sonuhi@gmail.com>
---
 drivers/media/i2c/cx25840/cx25840-core.c | 18 +++++++++++++-----
 drivers/media/i2c/cx25840/cx25840-core.h |  2 ++
 2 files changed, 15 insertions(+), 5 deletions(-)

diff --git a/drivers/media/i2c/cx25840/cx25840-core.c b/drivers/media/i2c/cx25840/cx25840-core.c
index ec942082b621..cd9245c2d2d8 100644
--- a/drivers/media/i2c/cx25840/cx25840-core.c
+++ b/drivers/media/i2c/cx25840/cx25840-core.c
@@ -881,10 +881,17 @@ static void cx23885_initialize(struct i2c_client *client)
 	cx25840_write4(client, 0x414, 0x00107d12);
 
 	/* Chroma */
-	if (is_cx23888(state))
-		cx25840_write4(client, 0x418, 0x1d008282);
-	else
+	if (is_cx23888(state)) {
+		u32 sat;
+
+		/* Serialize the chroma write with saturation updates. */
+		v4l2_ctrl_lock(state->saturation);
+		sat = state->saturation->cur.val << 1;
+		cx25840_write4(client, 0x418, 0x1d000000 | (sat << 8) | sat);
+		v4l2_ctrl_unlock(state->saturation);
+	} else {
 		cx25840_write4(client, 0x420, 0x3d008282);
+	}
 
 	/*
 	 * Aux PLL
@@ -3986,8 +3993,9 @@ static int cx25840_probe(struct i2c_client *client)
 			  V4L2_CID_BRIGHTNESS, 0, 255, 1, 128);
 	v4l2_ctrl_new_std(&state->hdl, &cx25840_ctrl_ops,
 			  V4L2_CID_CONTRAST, 0, 127, 1, 64);
-	v4l2_ctrl_new_std(&state->hdl, &cx25840_ctrl_ops,
-			  V4L2_CID_SATURATION, 0, 127, 1, 64);
+	state->saturation = v4l2_ctrl_new_std(&state->hdl, &cx25840_ctrl_ops,
+					      V4L2_CID_SATURATION,
+					      0, 127, 1, 64);
 	v4l2_ctrl_new_std(&state->hdl, &cx25840_ctrl_ops,
 			  V4L2_CID_HUE, -128, 127, 1, 0);
 	if (!is_cx2583x(state)) {
diff --git a/drivers/media/i2c/cx25840/cx25840-core.h b/drivers/media/i2c/cx25840/cx25840-core.h
index 92c2da5b32f7..a0c496ee3541 100644
--- a/drivers/media/i2c/cx25840/cx25840-core.h
+++ b/drivers/media/i2c/cx25840/cx25840-core.h
@@ -39,6 +39,7 @@ enum cx25840_media_pads {
  * @c:			i2c_client struct representing this device
  * @sd:		our V4L2 sub-device
  * @hdl:		our V4L2 control handler
+ * @saturation:		video saturation control
  * @volume:		audio volume V4L2 control (non-cx2583x devices only)
  * @mute:		audio mute V4L2 control (non-cx2583x devices only)
  * @pvr150_workaround:	whether we enable workaround for Hauppauge PVR150
@@ -78,6 +79,7 @@ struct cx25840_state {
 	struct i2c_client *c;
 	struct v4l2_subdev sd;
 	struct v4l2_ctrl_handler hdl;
+	struct v4l2_ctrl *saturation;
 	struct {
 		/* volume cluster */
 		struct v4l2_ctrl *volume;
