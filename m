Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627603;
	b=3TLuGYJVyLJufzymWK4bLiaf2xamlYFHC3bYq8792NJVrU6kzoZzqN4VoNyu2gVEdbIs
	 GohWjwgxNy3ctHKOzu8aDF1N8B0vfEAe4qA70hJ7fzW/GVJyQ2KHY/4S56JRrXgqwPZXE
	 jb43cZ4CSHEQRS83CM+WpPvSGOEdY2sqCLurEJwLypIYQCmva39ul1LlMX48CPw9rtuO0
	 C/r7Sd2DOMQ55lv/GYP7+eacAszhnm2uDG87YcHKkFeOxCKkTvbPU2p9vX497JUeeGlwG
	 EQvbtJHvqqmZ7K8cw9JhkFt02KKiBO/Nu5RgkleyiJl0tn85ieWDxeuop1LKjpLxMkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627603;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2AhPw74UBUGh9Nh1vqkgDQz+u3Gf2iuMi5/XhoMKom0=;
	b=R/umaatYANa5QtRNPGILKyg8jBvyS5C5INP9nyOr/fkDrKuNWGn9zOnkK2Wbt4H46Im1
	 FVWQAeNDfdNdCUySr97jMeOVUfxdA+4m4YF1iOCjWpIyBi285hnzGSb/BlFIuZPYK3TnY
	 sFDxAwDFlnWfBZVBgWcLkb+yw/l2P8W8lD1swsUg488vLOe4HM/9jymX/LcwqJM87oqJ8
	 ge0cZsodcUG5q9AbONIVdi6JUrn/+F5Qaj4fjBAOPr3HlDyXJJlDBFT82asTxJMxyril/
	 3ThPKVloBAKlqvzZkHcCixKv/XZmsWfs1lKGR9DHUEJHFCIu8YGDi8I9zlu7cOMg3cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YFT9JgT5;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCBAE606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:46:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCBAE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YFT9JgT5
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38adaf3b69aso7627939eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 02:46:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627602; x=1799232402; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2AhPw74UBUGh9Nh1vqkgDQz+u3Gf2iuMi5/XhoMKom0=;
        b=YFT9JgT5a63t4vr48lM0sOkFvfUlnRniLr/r5XUOHvCi0wjMIjbsPhqHiDrRTGKKFw
         a3Z5ZB68JdiQTbax9Mcl8q5jcUJfOOY9e3iuDdw6YsjKBif2KORDG46LBT88is93T4MG
         4q4r3MimQ+TbrTrWjLCxC5B9auLPNcOqLKHSJ4cV2FG/MCk+Q4DIJW6R+65RidfZaSbQ
         u2UBhfAhVKcvd7tXoCvWF3BFHdPkX23wr38PLUlMN/xI0UApEfknhhQ+oOOJRq5OYp6q
         jhJG8s+YpVq5VFTCI4GsIIpQ2QbwrpzlSPqLhQpoD/QXpbIlmjgzGPBwo3eOu2ZJkrEX
         okig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627602; x=1799232402;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2AhPw74UBUGh9Nh1vqkgDQz+u3Gf2iuMi5/XhoMKom0=;
        b=uN2M3QClZPxIsHYtCszIONN0wqQY+BVqllnPcYtpjjA6y9BYYPQhvY48ll4rs6cXTl
         2J/BL68jI9RzTKgtLZBlf8YUXA6PUuTUQWYJMOG/moJ8J6IJVDZ8fqf/DPVsjVehMQpQ
         yMr7A8d1gkgjXlm5o/MsRhO5MSAErnV97mp4EpsVzEXbwck9e3nut5oV6T8f58g5U15y
         kqJ2hrgv6Z0ksAeTvJyASrV98WoG4b1E218CitljwfkEhdcZvGwMZ2iK6JfJjGUB9/Ll
         +nN/N2wFThxLOjCTZICKBdpUHJDvNrUivODCi09nQVReMEFi0jvs02mJeKkNbjudazo8
         Craw==
X-Forwarded-Encrypted: i=1; AL+hErGV7a/3dOc1Yv7ybi2YZHh3CB24oT9pwiOwsxcabnrkIrKgFzOST5xpBjoukdKagQE3KR8vWlE8++82Tyo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGG8hQXiiI3AAMyLZdclgdXsK+P2BnBk8yXs0FBfZeMnH2u9h2M
	dup3q1BA8CzeSv3GryK4HIfQRFs9v4KWDkf65yua2LBjn2apMPnHCBKa
X-Gm-Gg: AZFdTZf24Hz3CNGL914RNKrPUuShoqUfRxj8T2GZcoU+qhiPfXC+f0aDA8FB7w/7Fi1
	RWd4SlHS3VO9iJyiBePb9Kaj0pvIgH/u+fiX1Fe99vzlyubu6hznETIDJLSsL8ZXl/5DBun40YT
	D96Jg8P+DzO+Yy0q27684gsx0XAFC4HcsM35sogWMzn9SDZAYYlHpwOu9K9MfPMyeLy/2CUJPse
	YYRzyANI8fIiuclfwAvs9zZ1alQK7ldMPR/F87fPA0mlC9TQBCELDAu9fVdv4A5UJF5uyh5aRsM
	a4YlWGV7FMGjNZZNXjZT+JSQfeL0l+uvbi6Cen+1rsOLhalXKTqx6fdFfIIE1COmcd4+xe6x3MR
	D+5+Owlb6SwcLS3deiaZQgPmRT/8icjSdSL5uwrdg12CdeGkb/8h8cz4B90OdYj26yBKDGLdKvt
	n6i1yS4kr/2I6nrbuSyveVZtFbGY6Tesvl5uFL9J0rGrbV639wAt6mlW2TziCdlHJE8T9bGM9yK
	BlVTcQ8sdFcrdVvesevCkPR/Ml2NLErUmxxmA9HzBO/pOvXimUVqBYbzJ5pQu/1NmaHQ6F/LvjX
	m2DBvfqxoEmUx/RqkPKGtqv/UrfxAv2pyBlZcHYRxRSG0GwFvU+XxTb1ViCy3qd/P/gLJsNoM3V
	MsodF9DA0uzE0gZYK
X-Received: by 2002:a05:693c:65c4:b0:38d:3eaf:b7e5 with SMTP id 5a478bee46e88-38d3eafbd80mr14863937eec.18.1798627601734;
        Wed, 30 Dec 2026 02:46:41 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm38176368eec.17.2026.12.30.02.46.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:46:41 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Detlev Casanova <detlev.casanova@collabora.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] media: rkvdec: vdpu383: Write the H.264 parameters where they are read
Date: Wed, 30 Dec 2026 16:16:30 +0530
Message-ID: <20261230104625.4f4c7c1c3bea-utsavbalar1231@gmail.com>
In-Reply-To: <20261230104625.65a1d1fa1c79-utsavbalar1231@gmail.com>
References: <20261230104625.65a1d1fa1c79-utsavbalar1231@gmail.com>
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

The driver writes the SPS and PPS values into an array, at the index of the
PPS id, but gives the hardware the address of the first entry and the size
of one. So a picture that uses a PPS with an id above 0 is decoded with
what the first entry holds: nothing, or the parameters of another picture.

On an RK3576, a clip with PPS id 0 is decoded right. With the id changed to
1, in the PPS and in all slices of the same clip, every picture is marked
as faulty. If another clip was decoded before, the decoder also reads
outside its buffers: that gave up to 11 million IOMMU page faults in 15 of
20 tries, until the watchdog of the driver ended the jobs. With this change
the clip is decoded right, and there was no page fault in 30 tries.

MPS_MW_A of the JVT-AVC_V1 suite uses several ids. It gives wrong pictures
that are not marked, and is decoded right with this change.

Rockchip's driver has one record. Do the same.

Fixes: fde24907570d ("media: rkvdec: Add H264 support for the VDPU383 variant")
Cc: stable@vger.kernel.org
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 .../platform/rockchip/rkvdec/rkvdec-vdpu383-h264.c    | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-h264.c b/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-h264.c
index 5ec755733916..b2aa9a9bbaa9 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-h264.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-h264.c
@@ -79,7 +79,7 @@ struct rkvdec_sps_pps {
 struct rkvdec_h264_priv_tbl {
 	s8 cabac_table[4][464][2];
 	struct rkvdec_h264_scaling_list scaling_list;
-	struct rkvdec_sps_pps param_set[256];
+	struct rkvdec_sps_pps param_set;
 	struct rkvdec_rps rps;
 } __packed;
 
@@ -102,13 +102,8 @@ static void assemble_hw_pps(struct rkvdec_ctx *ctx,
 	u32 pic_width, pic_height;
 	int i;
 
-	/*
-	 * HW read the SPS/PPS information from PPS packet index by PPS id.
-	 * offset from the base can be calculated by PPS_id * 32 (size per PPS
-	 * packet unit). so the driver copy SPS/PPS information to the exact PPS
-	 * packet unit for HW accessing.
-	 */
-	hw_ps = &priv_tbl->param_set[pps->pic_parameter_set_id];
+	/* The hardware reads the one record at the base address, for any PPS id. */
+	hw_ps = &priv_tbl->param_set;
 	memset(hw_ps, 0, sizeof(*hw_ps));
 
 	/* write sps */
-- 
2.98.0

