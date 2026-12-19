Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702968;
	b=PglJfzLQuQ4Zlwf/iXmK36hV9WDds5rUArsoX9cknCWTX0L6rfdT4wr24qKI3lRfXTTn
	 LBTqZ/Xw3yJdZFGFx1ziG3qKmF6gZ+kHv8+pBVpsFLAVsHmk+QesaZEF2Ihe8sf9w6HeH
	 KWCt9KkKckFgEZyMy/vZ67zIYb3CIHjWhQLsnOVyEws2N/OBL/xeaKRyr3rdr/HxZPEg9
	 vFtOc7Y0xdl7Xrtz6Fqtz3VXkB5dgH3/5LnM8sXeN+WNkTlB/XuYPxucjDrdfAh8M2vJd
	 eaZDoM3Md6ZOHilDkNGRKQZ78xrrdVKKnxQEnLUfpQyTPszrcWWLpKkJxbzmrKH5Erg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=WvJ7WtBWSQZ5tKTdrOlezv6FkcsSTgn7YmNVifV4TjE=;
	b=M2OfR/Y1ItiUN7z6B6ANoabPqZ6/OYgNW5QmrlAl8/LtNTGwaOIsQRsaYZJvbC88fqAf
	 ykkxO66fJNKEzBfHRvYMYmUBymmxR77yaN446ana1vL3aKXb9mozKpl79+/lAbBayuMIg
	 JUlKnrcvJTDWZJ4ff7QV2+clUAROuNOSd2uEfOkIzFfJ1blbgrQDBsvKz3zTdIgqiDaks
	 bOiQCGOfnZu25aEfTsLxWEvFk6rxSA5L375jjAjtWkNpsYh+yDxPiOHfs4XFgATY3IuWT
	 BBTKiFzatmARo/HFrokwXsfJpms5MvA/rl/wqUA3NbuDg8wn/VrebO99e8maLf6C4Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F4l5+LKl;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76621606A337
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 17:56:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76621606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F4l5+LKl
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c56ac34384bso423466966b.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 09:56:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797702967; x=1798307767; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WvJ7WtBWSQZ5tKTdrOlezv6FkcsSTgn7YmNVifV4TjE=;
        b=F4l5+LKlWQG5gpX6B4eE42ZactvuqCQN3onme75ZgR4G8lHDJRdWKrVHe8HhXbZy9y
         zy9yTJ8tFJEsh5vOsXOINQkvG7EMgaLtLItxDhaqyLokx6Jw5RFfVuqPybGvFHGv+GcP
         H9IKu/oNJtlSVqnDGPEMeMY/WMdYH64rRGY8iZ8RIS7+AZ50I1KSIriMAfFY4RW6e8k9
         25t2J33rZkfPdgq2k1kOHNPGFk0GOM4fkPEi18d2GqDO/ouMq4Jk1Kv47z1Un4c0jqGq
         VGr0IXHG00tyIBOpZweBAJ1F2Lj4ZxAtW3QOCKfnDF3rnI2qD2/dy22tiEQOdSj50DQY
         WQMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702967; x=1798307767;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WvJ7WtBWSQZ5tKTdrOlezv6FkcsSTgn7YmNVifV4TjE=;
        b=WltOTzAbbgceYF1xUM7ZXRHq9atUV9Cvgl7YU2ztzGbfqYES1K4xKTaIDlueW8isQ9
         8c+4Fs6AeTrU813EPvT29TjvRE+sNA1asXHt2ufxguS+c90KWdLpvu5Fxbf5zQKdxKkO
         5cJPNUJ9xivVBvkRvsGomY97BBQHGZyCcfROFHlQm9/ke61zRurjT2Ir9thqUEzMX14z
         14ByZbb6Ja5YW7AGQdYhBKvLFdHYoLoee2aVdEyd5A+XBfK5u8bekHJdUdeCpwJmGmcS
         pfITGRLd4oy+sRIn53LBQyZ9QY2z+C/jb3Vm54aEugh4uYe6361/zMAv6+oGFso/GS1t
         ZAfw==
X-Forwarded-Encrypted: i=1; AL+hErHb/uJqDNt6XwLI9EpyOd5R3O4XiDpvIVQ0m+nMKnzDEknX8jXxNQwZlSbm0gNZ182kRF2JgC5h6JoOdC8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBrobuRw6PDcrihdI3jkUEhAy436lwaA4fQV7bk1gjb7JAGyMm
	MKLHGFplDZGx3Eh/BZB/G7394cbUHEvrY/3sxzyB5C57di4Y9rP0d6fR
X-Gm-Gg: AZFdTZd8QI5WMd0hc6qYRy1/cqhLfrdWDOiTCEbj8gMTc++gfdw0TYM7QzvinWkxeu2
	+faCsLTlsu7QnXC9aIrjjHpf+9OWLdfpfTE//xRPKfzm6pktadlgUXqDBX25q9er8LoQkwMBZ95
	ZrxrRgeBOFoB8ZW8jE/FLf/g6FQVQwCT4MabEvSupyQtolt7QePkX0QwF3zeChw5q9Sn4sE4fgg
	3e0FAcSfwBN3h1ruCpff2VvYL/7TPp1wScq6sqAKrrpoAverOH/t3PMbdk9SSB22whkROZt4lok
	vu++4cJxRXgVDf53A/vLehTwe2uoC5ZvSdffZtAyZzy9TuaLGeYk0hgktfVVzSDFDx6PQrhu+oM
	1CD08uhN2KbhGyQLpcGCQ9mD1plxm1AIsCoXQlYPtvGnB7Esd5gohvbxyRZmUHWJ41OaO/U3gLW
	SQt6279IHe3x5lSdOg0r062c7C+/uEDTU1YMopa1lzqeOM+6Dy3yYlMth8vnTQKa53TlVbpF5WU
	YsQIk6j90Ok49d+sOe0rK9LhwMKLNH+3o77E6qty85wcfhJ2BAIS997an3784PesRf89uomELz5
	Ztageble8s7EkB2Q3d49sS7jRAJ5wA8tiq3v0RfoRIuPZqYLig7us4Mqm/E2ky+97AbIvbKESjK
	FLonYjad350iOxVGYJKKxKDr/U9inTQ==
X-Received: by 2002:a17:907:a289:b0:c56:40cf:dbf0 with SMTP id a640c23a62f3a-c599c20dddamr121833666b.7.1797702966929;
        Sat, 19 Dec 2026 09:56:06 -0800 (PST)
Received: from desktop.home ([46.205.206.71])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a773964sm53490266b.85.2026.12.19.09.56.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:56:06 -0800 (PST)
From: =?UTF-8?q?Andrzej=20Pi=C4=85tyszek?= <andrzej.piatyszek@gmail.com>
To: amd-gfx@lists.freedesktop.org
Cc: Harry Wentland <harry.wentland@amd.com>,
	Leo Li <sunpeng.li@amd.com>,
	Rodrigo Siqueira <siqueira@igalia.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Ilya Bakoulin <Ilya.Bakoulin@amd.com>,
	Ivan Lipski <ivan.lipski@amd.com>,
	Alex Hung <alex.hung@amd.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Andrzej=20Pi=C4=85tyszek?= <andrzej.piatyszek@gmail.com>
Subject: [PATCH v3 1/2] drm/amd/display: Apply requested TxFFE level right away in FRL training
Date: Sat, 19 Dec 2026 18:56:03 +0100
Message-ID: <20261219175604.404346-2-andrzej.piatyszek@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219175604.404346-1-andrzej.piatyszek@gmail.com>
References: <20261219175604.404346-1-andrzej.piatyszek@gmail.com>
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

When the sink requests the next TxFFE level (LTP request 0xE) in LTS:3,
hdmi_frl_perform_link_training() increments current_FFE, but the next
poll programs a non-zero level only if FLT_update is set again by then.
The driver has just cleared FLT_update, so the PHY mostly stays at
level 0 while the sink keeps asking and current_FFE keeps advancing.

A Samsung QE65Q80T (2020) needs one TxFFE step at 10 Gbps x 4, so its
link mostly ends up at 6 Gbps x 3.

Program the requested level as soon as the request is read, as
hdmi_frl_poll_status_flag() already does, and drop the deferred
programming.

Fixes: cbb8e2044b9e ("drm/amd/display: Add DC link support for FRL")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Andrzej Piątyszek <andrzej.piatyszek@gmail.com>
---
 .../display/dc/link/protocols/link_hdmi_frl.c | 30 +++++++------------
 1 file changed, 10 insertions(+), 20 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/link/protocols/link_hdmi_frl.c b/drivers/gpu/drm/amd/display/dc/link/protocols/link_hdmi_frl.c
index 235588174..e9f002f51 100644
--- a/drivers/gpu/drm/amd/display/dc/link/protocols/link_hdmi_frl.c
+++ b/drivers/gpu/drm/amd/display/dc/link/protocols/link_hdmi_frl.c
@@ -640,26 +640,6 @@ static enum link_result hdmi_frl_perform_link_training(struct ddc_service *ddc_s
 				prev_flt_update = scdc_update.fields.FLT_UPDATE;
 			}
 
-			/*Set TxFFE = TxFFE0*/
-			/*Program FFE_Levels - scdc_config has this field at 0 */
-			if (override_FFE) {
-				if (current_FFE == 0)
-					dio_link_enc->funcs->prog_eq_setting(dio_link_enc, current_FFE,
-							test_req.fields.TXFFE_DEEMPHASIS,
-							test_req.fields.TXFFE_PRESHOOT,
-							test_req.fields.TXFFE_NOFFE,
-							link_settings);
-				else {
-					if (scdc_update.fields.FLT_UPDATE)
-						dio_link_enc->funcs->prog_eq_setting(dio_link_enc, current_FFE,
-								test_req.fields.TXFFE_DEEMPHASIS,
-								test_req.fields.TXFFE_PRESHOOT,
-								test_req.fields.TXFFE_NOFFE,
-								link_settings);
-				}
-				FRL_INFO("FRL LINK TRAINING:  TxFFE = %d.\n", current_FFE);
-				override_FFE = false;
-			}
 			if (scdc_update.fields.FLT_UPDATE) {
 				offset = HDMI_SCDC_LTP_REQ;
 				link_query_ddc_data(ddc_service, slave_address,
@@ -749,6 +729,16 @@ static enum link_result hdmi_frl_perform_link_training(struct ddc_service *ddc_s
 					ln1_pattern = pre_ln1_pattern;
 					ln2_pattern = pre_ln2_pattern;
 					ln3_pattern = pre_ln3_pattern;
+
+					/* Program the requested level now */
+					dio_link_enc->funcs->prog_eq_setting(
+						dio_link_enc, current_FFE,
+						test_req.fields.TXFFE_DEEMPHASIS,
+						test_req.fields.TXFFE_PRESHOOT,
+						test_req.fields.TXFFE_NOFFE,
+						link_settings);
+					FRL_INFO("FRL LINK TRAINING:  TxFFE = %d.\n", current_FFE);
+					override_FFE = false;
 				}
 
 				FRL_INFO("FRL LINK TRAINING:  Setting Training Pattern [ln0,ln1,ln2,ln3] = [%d,%d,%d,%d].\n",
-- 
2.56.1

