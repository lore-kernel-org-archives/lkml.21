Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797791927;
	b=zrwR0+3XDIYs56QaIk9NBXmdEcwiRzxkOkrsQIPlAmpi74j04ipS2xbuy3dUY7yP9cK5
	 OronVPOjVDDM0qDnko0kJfQiDXJ/HMNYJ02hfKlCYYPQpEceEp5zJqnBsdV9DNXBHqNgj
	 Esy6zlpZOrODMFI+1osN4hrZ3T7Acx0ZSqc1+9BYKcUSiHBMhMhamauiqfZ1rxfDXkOnv
	 10je646NOA6U87Y2LvhzHKuvoh/CqbEG+SHdvVS1B5TVDYvjab/9+060IeWPhGlbJMkLn
	 RR+QSXBC4Ior2DEE27LILUUejtpF1gVBoTIHVZnicUupnOta0JO5LLgtJ2JKKRGSnHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797791927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=WvJ7WtBWSQZ5tKTdrOlezv6FkcsSTgn7YmNVifV4TjE=;
	b=gk8/aZLESGxu/YPTlPt1by/e68UjUX6mBFB+Oo5u5OKcyjzZQfFKImQbQE4/JR3ZtrIS
	 twj1Ddg6KHIkd5XdFnF1ncsgrjfY2jaeG1U5d3ZW25V1MRpm/DCQkBt0AYTFMQgFUXZ4V
	 nowSk1wPEpu7DaDD71fdjXOOzS/izkaIeoeOERpRG29EAvNiaR8vCn7wGjThY09fYWQwA
	 EVaHfKsg7DhURP3P5atQCxUuOEtCLq+l0jyMNUF6hgShQ9+jXpwWjI4uuEDgPaOSAJ0XB
	 e8iveHtzYOHf9E+DF5FbG4TLc0jVV5xcMWuAaDVHqoNCQetCsgdV6J/SZaN42c4VOMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CrO8Hx12;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95203606A333
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 18:38:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95203606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CrO8Hx12
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c4d28f75d62so494897466b.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:38:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797791926; x=1798396726; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WvJ7WtBWSQZ5tKTdrOlezv6FkcsSTgn7YmNVifV4TjE=;
        b=CrO8Hx12xdo/24SFmb+FAQAjSH95eO+6C7r2tUgcafztNBgXNyZjfm8oC/JKQrrdG5
         oXw0V6xGksRaMcAAfoTZMwIdRuLS2UAVWuM3e19xY6xbYDU7rfBsWR7o3CQpjojkwa72
         aQKYIghVgRUP9V00/7jz+BWmcNtk/iO6LsJ+XY06r9ukpII3lf2/1Yi9SWwm5E2yOL1n
         EJ+t9x/Z1fdbHEkDOhcVKtxwpvK3DC/RFR7gWhZZP6aemGt52FUikfPjRiltJ/m9NTB3
         PTQAJ8FJV8DpcONqu7az7f40l2isHBe0TvrqEhdBaMlJpnjylYjvLb4+Bjb23WhrYhpR
         Vo7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797791926; x=1798396726;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WvJ7WtBWSQZ5tKTdrOlezv6FkcsSTgn7YmNVifV4TjE=;
        b=rulffwQ8waRUfDxg9RIGocI389AnFk5V9ZGCi1CMFMzDmcBUBA+Tbh/QNC+Jxvuk37
         YQatoazglRYXgPFrtMzA3N+Tta1++/wRzlNBggazDy/inV40B8bfDXYdg7pfaiD0QfD7
         +QueMP5WGP3uMy5Ed072/jPL761fm9h+4wlcsgd9dYGvmxs0BdO+sEiQhuZ6v8gV/qtb
         y31MwnyQaAqFF0sijp+fSMAEvTFBlL6QqzKYtDZnblcJgjBMcZyr+5bIaNdvJmSK/Zvi
         8MtgFaf2QT5otXvOySGM4x1CpCe4I+MrSu3dQvBubwRe2U3wGaeM/xsOxzYrtvx1LkFs
         /7HA==
X-Forwarded-Encrypted: i=1; AL+hErFYelvznP5RjOjAvp9y5lHQJ4cIoL3LLoHmuJD7SQ5Flx8RRXRrHa9c38mrKpHlcJ+dys7hlZWk5krvG0w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfXkSp3/4iJ+N+eHz1OJ+LDJ2MyfFY1eRl/bs76g2+Xilg5K98
	GTDbAtYhvZ8dkajsVV1lN2wm9vQY+BzsDjdaH8hYkgpqg6ueexdTqggL
X-Gm-Gg: AZFdTZfnz8j8hRvDgUL+YtZyJu6A18hOhiKcIdjn5ZzNpwMLwTteL+phgSaJyMKkH2u
	XdJjSDCwC1BH4lzYqgnHbbFNH+9ehNPdw2k1qk0ly7MZ3pDIdpH4Q2i/PaLNJBJuT1mQRcsPn+v
	N+4Syexs0aadagbJn+sZUZW0h9mF3zEzzwOVsl6sfQPrGoR1vUBKZMW7h4HSvWosBrfh0MFlQ0r
	xiv+UZP+QZLkmIJTsWxixIvLBv6MfnIadX+1vlK3NVODmccsFMwiVXSTgQ1FdHFnOwfwG3OOpNQ
	vwKmeEshsLu+mZrY/enN507Axl8KsqClYltTe/RfLbAULg10V9++bBpM48NZJxWzrAxuOcWbIlK
	j1rtQzfyBzGd0ksqWh5y1tLhk3Sd7bAxdv+sEfNho1PBh2k6nlQxcpqahTF03HQQ5R1LH17B5gk
	3sS0bDzXeQkV4RrP8Puom5CvY20S9T/A+gSC7bbhR+jXEHWNgDXrsJBAm/DLSN3lDd91nHvxpfp
	0qjBx8gY8Z1NnHYemr0/ZUGMNWDuN8quUjfGf/JjoAsu2QmO6m3+9f6u42ncBobcEdy0pzSm+9E
	nGd2r3NQFYwXu96X5r+d0zw38yTLEWJoprfDT1V8KqEsY/6WTe4oT0IFvKk59kAxtfVjbZU7/Pm
	2S4aDT5ki+prPeN+QoOC2qILu2Hg0CA==
X-Received: by 2002:a17:907:72c5:b0:c25:afb6:2d91 with SMTP id a640c23a62f3a-c599c20066bmr273550166b.2.1797791926054;
        Sun, 20 Dec 2026 10:38:46 -0800 (PST)
Received: from desktop.home ([46.205.206.71])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a633975sm121052966b.54.2026.12.20.10.38.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:38:45 -0800 (PST)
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
Subject: [PATCH v4 1/2] drm/amd/display: Apply requested TxFFE level right away in FRL training
Date: Sun, 20 Dec 2026 19:38:42 +0100
Message-ID: <20261220183843.344130-2-andrzej.piatyszek@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220183843.344130-1-andrzej.piatyszek@gmail.com>
References: <20261220183843.344130-1-andrzej.piatyszek@gmail.com>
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

