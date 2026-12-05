Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431902;
	b=GTnLsJ00jFcICFf55NQDi8CPimCA8t1tO5qlxYO/br4IHrZLK9Hp5eEx9xFCQOmUQPpg
	 HLsyGu0dq7Z69Qjt6WK6M/Chfq03FNiXg8QcdXV2sgVFI973DDm9HezCZcimOOYmA5v2Y
	 ypxBlm6Zw1d1T2FTEHaDs6D5QYJ8DSUlF+rJ0ghY4UdpRQH/SXzuO70K7iZJ/pH4gJ4wG
	 Q4Vfb+7dkKykZ8G9R9Sim4VCtSp9sOQErtJo5Nj/si48dr0Tq3ZpJClJU6YMZFUX+pyT5
	 SF2iNzUVToyPMm0yNpSHW3TwdYc6BScV+yVr3XKw6od2ZNf/xkCadBqvEafNf6nAe5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KJ/asylHft8qeI8dYGDEeBJx4HVC2uh5t5gXtYr3C5k=;
	b=VidLDMc5y7Rng1DAo7jPAnILbIjP3iPyflFK6KwozF8nAdh+NqCTORDvX5Te2T3TJ03A
	 xc8TuTE23FHx+OEIMzO82R6TnjiLjDf/ONABxN6EGmgyJVFiQha49ydcBuIaDmAuZ+IDh
	 4xmPV3h4AwVOZmF4JwZZWNqNEISvDZLGlEvqbRJLvsRqYlwk9qYdR3XcLvki9XAuItwXm
	 epoD+S63S/giDJbraaaYXiIrLeK/0dZ76h33rp3LPPLNwEO2hP46XRPGcb6gFIOue2TQ/
	 DsxrdGj3GsOeavxNpMdHD+lEV5WfK/Xj8kuHHu5tf9T1bdLe0MEow9zjn3kNfT80E0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OiQxr/18";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EB83606A682
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 00:51:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EB83606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OiQxr/18
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso1377346f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 16:51:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796431901; x=1797036701; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KJ/asylHft8qeI8dYGDEeBJx4HVC2uh5t5gXtYr3C5k=;
        b=OiQxr/18mMrxOFnJb7cmdC+dsDuXcvZiMt4/zXsA5tmh+S6makJAxvXdQ5AC7NQwbB
         RwhH/YK85d1W4QYS+jSDyUMeIuZYoYxHrIMWDTaLFCk5kXYKCl+3jiiAyGVZjW+ynnxS
         9pHxJR3QvWWBHCmWgx5Kf4mdiDUsboN8AisQp4HSLCn5aaeVPPmVE6wdG1Myda1R26G/
         pcb9RwqcA0DAHQFsvqrofYpLx+yU5P7ocLumQ8gJBjndk7OG5hy0mVyjZcjlVXsWsaDu
         ZXr+3C8HjqPodGX7/XpSBqIIjFaaGXmcCTzP+q+PGGXrbAx49eYUaE6+PKlJB9m8HrB0
         cu/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431901; x=1797036701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KJ/asylHft8qeI8dYGDEeBJx4HVC2uh5t5gXtYr3C5k=;
        b=kwTc4sL5Wk3SXVD2HhUYYKghNdyuBbx9v5jJxcZn2ru82DRN0kborIWuMu3qwOtlNd
         1wGhKM9+gNa9GbEscdZ9NXHwh0VJkZwGUVY32qa/mAuBu4xT7sI2SyjyG/Zl8tgXaQsH
         OXmKa7lyoDD3FBIZ3YtmDsKJ3TMgyS1WfKo9Zs5nPieZTklu0g0rEvuzdUEVF5BQmDf4
         m4thmla2ziFByMlNjeqPnbqz+/FHzCqMFzB91eLhZC3PpxxEfrqEcskEdvVoethPA+Ps
         cqplmV+6LWILwSdlh2T2Bd442tbasoy8otGLyAMFoEcn3+TOGtSupkhd57qWItKDH5fO
         rEjQ==
X-Forwarded-Encrypted: i=1; AL+hErGmzBnKITPY64Jr+Yar9mu6Fgd3aXpocEvzMF9gMj7SWyaMc6iGFzuH+FYOWrZ7IPCCIca0cIpvT4l3joA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHswP37KIjuNNlqPIIFCz8+qAbbMgrBZW6odCoemQPobsRHogJF
	d0o8z16KqMp4r/Q8JmB9KUfEdf5MnEEygAsKZ7mDHyUmr+muUEQ8LeOj
X-Gm-Gg: AZFdTZd6kf7jvmoBUrAK+xtzYxYKo8y+n1tQs5UJBW6VEAoyYTf7a3gLoXzJdCBkIhx
	wqxVTDr+Oaw+S77Wki6n7F5ISEfCOfDr0e1r9ApASX0vDI0eoRZ9cBRA7E3cYg4qnzetdmyOMUf
	JVid6zL1WlRpoQS/y0cXHByXeFP7F5g4CFtLaLWygazOQtddZl/woFVVKne7j7KBr0Dk35NqnJg
	7FqF6QpMBKrVggVD+2WPQ84i4iv+9MaAoVpho8vWIBPw076VkNKN438UQyPg0miq6NU4Qf+d+Pn
	evQzlp0u3fhcSph7B8qjvawUXQ1IIksU9/HrzLMeP3Zgnoqnk9Z8Z0W6HdPCwwAp0yeinm9opyN
	148HWLfgDsiKM2EYDehNQrM8uI9+amhR5aS5k83CM6v5D+yP/qIupa29ppX0Veel7gC5qyYzWgq
	ZTCXt9RZrCU3WrNCto030P0YGO9udq5DbHgxaZ7wGR8xZtcONMDubZ50uTGEp5veTYcuy8nKOZQ
	XZh7wkFu+NJOYKwfrGd21Sx6WxiIOoAA5/yAsYL8NJczxDE4ZjUFlhqct3sq+dKeystUHBzWzzX
	BrXfuhFmK6Gpu74pfu/0BxArf1koF4vIn/5FNaySmoXaQUzWKregknG0zBu0zVQvf7F9RwUP+lu
	vicRHh1idA4vl1WHigvjPRpD+Ra/5CWtVHjBjNgb5bUro3v9/a2w3hySncaLz1lxTAtWgQzeBb+
	xfnQg=
X-Received: by 2002:adf:ffd0:0:b0:4b3:f000:1bdc with SMTP id ffacd0b85a97d-4d1eb8cc6eemr5795933f8f.45.1796431900718;
        Fri, 04 Dec 2026 16:51:40 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::100a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm8901839f8f.41.2026.12.04.16.51.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 16:51:39 -0800 (PST)
From: Luka Panio <lukapanio@gmail.com>
To: lee@kernel.org,
	danielt@kernel.org,
	jingoohan1@gmail.com
Cc: pavel@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	deller@gmx.de,
	griffin@kroah.com,
	junjie.cao@linux.dev,
	mitltlatltl@gmail.com,
	andreas@kemnade.info,
	dri-devel@lists.freedesktop.org,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Luka Panio <lukapanio@gmail.com>
Subject: [PATCH v2 5/6] backlight: aw99706: Support the led-max-microamp property
Date: Sat,  5 Dec 2026 01:51:17 +0100
Message-ID: <20261205005118.884885-6-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205005118.884885-1-lukapanio@gmail.com>
References: <20261205005118.884885-1-lukapanio@gmail.com>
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

Signed-off-by: Luka Panio <lukapanio@gmail.com>
---
 drivers/video/backlight/aw99706.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/video/backlight/aw99706.c b/drivers/video/backlight/aw99706.c
index db12ee1c979d..5e0f8ccd3c88 100644
--- a/drivers/video/backlight/aw99706.c
+++ b/drivers/video/backlight/aw99706.c
@@ -77,6 +77,7 @@ static const u32 aw99706_ulvo_thres_tbl[] = {
 
 struct aw99706_dt_prop {
 	const char * const name;
+	const char * const legacy_name;
 	int (*lookup)(const struct aw99706_dt_prop *prop, u32 dt_val, u8 *val);
 	const u32 * const lookup_tbl;
 	u8 tbl_size;
@@ -147,7 +148,8 @@ static const struct aw99706_dt_prop aw99706_dt_props[] = {
 		.def_val = 3000000,
 	},
 	{
-		.name = "awinic,iled-max-microamp",
+		.name = "led-max-microamp",
+		.legacy_name = "awinic,iled-max-microamp",
 		.lookup = aw99706_dt_property_range,
 		.min = 5000, .max = 50000, .step = 500,
 		.reg = AW99706_CFG2_REG, .mask = AW99706_ILED_MAX_MASK,
@@ -291,6 +293,10 @@ static void aw99706_dt_parse(struct aw99706_device *aw,
 	for (i = 0; i < chip->num_dt_props; i++) {
 		prop = &chip->dt_props[i];
 		ret = device_property_read_u32(aw->dev, prop->name, &dt_val);
+		if (ret < 0 && prop->legacy_name)
+			ret = device_property_read_u32(aw->dev,
+						       prop->legacy_name,
+						       &dt_val);
 		if (ret < 0)
 			dt_val = prop->def_val;
 
-- 
2.55.0

