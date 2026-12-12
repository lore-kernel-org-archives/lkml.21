Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797039478;
	b=5n4gTn8wWBglQ893TWEhnjjf9kfxZYwl9oK163EgNptnqlp0vjZWihyIb0qAD/jZx9BR
	 4AmHDRpKRbGb3JTb12e6YD0sftg7y5NBhzL0+cQtjB1SRTzqdabDSCPPAWuY2accbXweF
	 sZ3PAuNqw+ugTSxzvvMistiV4zsZWohW4VdKycuLEl4bJ/N76nvQCmVd552xMbR7eiZLi
	 YwEhSrFARoh4A/8GM43NUPLTcho6nBqvXvmWl+8HDw47DAkzylg99DDQX82HNUeQY5qeu
	 jl6BAeitys8q8/VfLmK/hfBnx5NfoaESl7JA2AQyaWo70NqxH2ao//Z4DpKrzTfyCRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0VvCuLeEsMRG32um887z4kisvaVm8WKdauoctiWoF+Y=;
	b=dRifL25p4EWzY020K4WVCvbSEhv7ahnsfmIst0O4lGoqvbG0mxvDK8/f8k8TOaNU7APX
	 JfH4hzfLcEnvtEAqq/J08DFfTWoi+BlTtRlkKq/n663COiwBHPKtUDaN29VhMv1VXDnby
	 YiDNjftOicnKcUjvwqJoo0sxbk1gWMmIDWY5jvqWoaCy5EqLjo1fRtPvG27UTCPxM7Voo
	 Bsm/T/jvbczFnlV2GlQcWLOZyLb7HIp/z/6E2BHPcvZAOVHhZjapVafXcFgdrCKUhnh7m
	 r4lMP8alHokWR9D5CzXrG3UTJ5keCANvQGaZh6PQ6ACbpvK7dL6jyz+2kLy8H/10vCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MyV9y+ka;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D2DD606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 01:37:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D2DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MyV9y+ka
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1aefd1bf74aso966283c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:37:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797039477; x=1797644277; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0VvCuLeEsMRG32um887z4kisvaVm8WKdauoctiWoF+Y=;
        b=MyV9y+kaNwY2QmQM6mGOzehJD7ZC3DPYuyiGAF1OkUDRzqW4knaQeCSsT03yokCxN4
         j+EqPXezz6bqB6BAqzqAB/TgqLT81K6asNMZNC7tWy07QBnns1moDmMpV0OM87kHJif6
         72SXtC1TojCmJOm4HTFnV3zzM0a7ZvuWN4WSuEXPeuvL/+HuV48a4lrHMaBNK+wL52Po
         L1UsLdwVS2CIJtdXbqKLIXTg8WLAWB0dT1V+96aw2j/RoCaA7KfaOnq03izifubET08o
         uK/ZkzK93QrXZDLmGWtmjNahDMrut9HPHdnJGj50mlYncOkP0oeBiHthTq+d7QimP/JE
         /3Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797039477; x=1797644277;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0VvCuLeEsMRG32um887z4kisvaVm8WKdauoctiWoF+Y=;
        b=HKwXubJ99pgQEboY62B5MwP+n/WqjbgbdSu7oPF+rF5isijn5KUk/c2ef0gKn8uKkf
         3pLh3kGvt9H/XnjihuTueNIvJerkUxO1OeWrjYwNF1M/SCL/W82DxApp2RNcwgAFI0QE
         +sJOHiCVsYGpe8e/Wsld4dhBJOpBvcSnFQUVZRZ7mKn5WzkoAErWJ1K8r1fEE+tSH5+y
         bGvQWRp5SdPwOMPtUW+9fX+JH+Xzyc8r5HJJD519em9VjXCZCY8vkZYu3nGbQTNSVCg8
         tn3n5F7p4jR4iy++jPRLOjvXlY4B6Z3JQNOdHFaI9zyLdq/MFj8NSeJsLBp6oB4P+zN5
         pFjA==
X-Forwarded-Encrypted: i=1; AL+hErHxZxuJuB/raqrwlBfEtewJL2PGh60RR/kn1rvKmbr0FehOLq8ozSKdqQQ13ozOcZbVukov6AHIITkoOQs=@vger.kernel.org
X-Gm-Message-State: APuU4Z889HlhRhwpg6Vo6m5Kt5f185whozActUj+v/gV8JEdRaLVxlPy
	pH2UUzcTA5j1CHoHu7+YvSrs1jizI3E8/z+0jGi2hV5RqIMiYMxkE/fY
X-Gm-Gg: AZFdTZcRjHpxwCsazYfgC6OAZO2d73lPCVGeXtB4rdsnYsmq6qO3UgidxAvKmnHLWyl
	dZM3a9GUly24GR1Et+BQjzDT1ZTOPZT4UO+DkzEnAi2Cr/ihC0vx5yaHGhgVXsa9KF5/AKxmo0C
	uFcou6FOnmciXl5brSqIo94CgG9Vynk+NS2fhWN/T3DOfitRy/Ra2w+a9TzZRaTeQu5MOZflCEt
	sho6BEb7EsCoNmIhTI7+XJmvgPAhZzgDbviPSWq94Qz/7SHJSq01xjQYj9YXZaMy2KGGLB/Hpml
	01vP4LMZsCpAj81OxTsBejo477leuaQ/9mSLjxzO7+7prTdBDJWYO+EJTiRW3RxaDak+TzzmDvp
	gs9ZR1O24GBrobU6DoT92hx4aD21f1SeDyUyaXtg8/QE9u3lIFc7XWcNFnjqxt5tG6RXHQGinG3
	cl3JRfGaSf0Uq6/bPkI25h+nZYxUhZ+Phv2tThgtZMAb5HyX/VF7IMU8eXbdQajhQByDtlgCXCJ
	c/BDo2EIvxhr5BRZpHopoWzy0nW2ogRsHUj+aP8/sADVF21NsFgolmDlhuVPywP4pLRbZg0Mqyf
	qL80Sci3LvWxGv3bGvLz+o+NAzPrzlW57+zKZwf992LhAvqwlH4CWvKhcXlJsgv7eLotU3gQITU
	=
X-Received: by 2002:a05:701a:cc03:10b0:1b5:ea0c:15eb with SMTP id a92af1059eb24-1b621657455mr421735c88.7.1797039477288;
        Fri, 11 Dec 2026 17:37:57 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622123a51sm1119983c88.3.2026.12.11.17.37.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:37:56 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Alex Bee <knaerzche@gmail.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Sebastian Fricke <sebastian.fricke@collabora.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/7] media: rkvdec: vdpu381: refuse HEVC jobs without RPS sets
Date: Sat, 12 Dec 2026 01:37:40 +0000
Message-ID: <20261212013742.1736179-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211172839.1695733-1-weihong.guan@gmail.com>
References: <cover.1795217229.git.daniel@makrotopia.org> <114caf6a80ded7185458027c729bbb4b4a4ba17b.1795217229.git.daniel@makrotopia.org> <20261211172839.1695733-1-weihong.guan@gmail.com>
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

Hi Daniel,

A follow-up on the nine streams, with what I found since.

The difference from GStreamer is use_delta_flag. GStreamer sets it to
0xffff in every set (7.4.8 infers 1 for an absent flag); my FFmpeg
patch left it at 0, so an empty, explicitly coded
set from FFmpeg was all zeros, the control's initial value. I'll
change FFmpeg to match. With that, JCT-VC-HEVC_V1 is at 143/147 here
on next, on next with your series, and on plain 7.4-rc6
(DELTAQP_A_BRCM_4 included: its set 0 no longer matches the zeroed
cache, the case your 6/7 fixes).

An all-zero set is still valid input, though: the uAPI doesn't ask
userspace to fill use_delta_flag for an explicitly coded set. So I
tried V4L2_CTRL_FLAG_EXECUTE_ON_WRITE on the two RPS controls:
cluster_changed() then marks them changed on every write, whatever the
value, so rkvdec_s_ctrl() sets has_sps_*_rps. It has to be set after
creation, as v4l2_ctrl_fill() clears cfg->flags for these controls. On
top of your series:

--- a/drivers/media/platform/rockchip/rkvdec/rkvdec.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
@@ -1261,10 +1261,16 @@ static int rkvdec_add_ctrls(struct rkvdec_ctx *ctx,
 
 	for (i = 0; i < ctrls->num_ctrls; i++) {
 		const struct v4l2_ctrl_config *cfg = &ctrls->ctrls[i].cfg;
+		struct v4l2_ctrl *ctrl;
 
-		v4l2_ctrl_new_custom(&ctx->ctrl_hdl, cfg, ctx);
+		ctrl = v4l2_ctrl_new_custom(&ctx->ctrl_hdl, cfg, ctx);
 		if (ctx->ctrl_hdl.error)
 			return ctx->ctrl_hdl.error;
+
+		/* Count them as set even when written with their current value */
+		if (cfg->id == V4L2_CID_STATELESS_HEVC_EXT_SPS_ST_RPS ||
+		    cfg->id == V4L2_CID_STATELESS_HEVC_EXT_SPS_LT_RPS)
+			ctrl->flags |= V4L2_CTRL_FLAG_EXECUTE_ON_WRITE;
 	}
 
 	return 0;

With that, and FFmpeg still sending all-zero sets:

- JCT-VC-HEVC_V1 143/147: the nine pass again, and DELTAQP_A_BRCM_4
  still passes.
- Without the RPS controls: 3/147, the other jobs refused, no
  "Frame processing timed out!".
- RPS_A_docomo_5 with / without / with / with the controls: 0, 44
  (refused), 0, 0 of 44 frames differ.
- GStreamer: 146/147, the same as on next.

The four streams FFmpeg still fails are NUT_A_ericsson_5,
RPS_D_ericsson_6 and VPSSPSPPS_A_MainConcept_1, which pass with
GStreamer on the same kernel, so I take them to be FFmpeg-side, and
TSUNEQBD_A_MAIN10_Technicolor_2, which GStreamer fails too.

I also tried counting the controls as set when the request carries
them (v4l2_ctrl_request_hdl_ctrl_find() in the HEVC run preamble),
with the same results; the flag is smaller and also covers controls
set outside a request. It does show in QUERY_EXT_CTRL and sends a
value-change event on each write. Fold it in or do it differently,
as you prefer. With the FFmpeg fix the series is a net gain here (143
vs 142 on next), so I'm fine with v2 as is; I'll send my Tested-by on
v3, with or without the flag.

The snippet was written with an AI assistant (Claude:claude-opus-5.5).

Thanks,
Weihong
