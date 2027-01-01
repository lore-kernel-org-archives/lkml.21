Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762644;
	b=jRuiTmJ+gZvSsELIlcc8c6J+O3D80mvuNg0y/NtylX1HwgTixRna1x8jc6nfoA4IrB41
	 lnG3X5IGMqNwO+75x8osmKw470voy+P4OgQ44xTBFdBggIg0P5BnmWjw0vxinl+XoIn2N
	 iZl3BxNQRkv+ju1Pd8V5MrGSM59o5p2a3VNkGWjexOzTpwM+9uNmJ7wtSHFpsb1n4jbjN
	 tmyPEAnPQbwMDd/kL4vgiKCmMvvrD6UB6Aey8Au/1Yc4a85ypIGQXQxqinsjGRr2va2nR
	 bhKl/feWtqYkpNhKquFdozk3hh4PJBkLulyizMo8rdWuCxZsh5OpAXP/JLdp607rAag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=WUvFxva+Bf3w5tM7YmSpiM7cSOCPfbIIBIdMO7ld6SM=;
	b=C+UPQVTlQgrps+nRrz9LTYFlZmYFxwL29osLr9t1Sj1xK/ehjR31MdxObWXsI7WZSoTE
	 LixeUA+hbBfZQoBkyUehB7sJ0TvthErvz/0qOQtDHb/XRRsSMq4ATLBI2weEiz/Q3MD7U
	 YdvEAT0rSn33EHCCgBrzUUzM/qExYMwcqawHCbCR5h+7b2xlttwjSOtXiIlJSgM9Sz5aq
	 vTZsB9ULAkFcJF/BSi7JwRd71FWSaXaxNGMCiaQAIUeZewP6tWd4yitN5WGkK4vJpG9m7
	 dVNBK8/Z6tYR9ubFAUygYbXftHNraNGmQVZSD73DHq3JlsYz0Rn3+VwIdULZAfkkUCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fEPPcVbd;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60888606A697
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 00:17:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60888606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fEPPcVbd
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4eff4679153so7262269f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:17:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762642; x=1799367442; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WUvFxva+Bf3w5tM7YmSpiM7cSOCPfbIIBIdMO7ld6SM=;
        b=fEPPcVbd35tTl5gN2jmv0DC/mpcRUmh/Uhe967oD8GaL3PCkOSKDg+5ha1/foHHYwT
         4We031hn/qD9OlzD56Q7vMFvQsfSBSBOxUFDD3A7ge/e4Ah/8HRUhuawBYHS5DDy3six
         qBAVldA1po6SAd87skbGpkwUpZyiEjR0KJ+hkVIgnX5SeaTvgX8jExo6s5zkYk069C3U
         XniQ/ip7UGwyfBQZ52EjANUrQ4F6gitHdvV3M3XMrL0VqdD4dagMwVxtoTx2T8pdoyRs
         FjIEyxNrOO4i9U4oQHa6oobiHZ4kMPu5nKzw6I5KYGsSEyZ+Kqp6Pk4HEmu561wcZDSh
         rsPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762642; x=1799367442;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WUvFxva+Bf3w5tM7YmSpiM7cSOCPfbIIBIdMO7ld6SM=;
        b=Egbw0BCl3V00yE8zppV8UgdG5Xp/BVfk9GZQq0xK4zDQIgFx7q7fXZ2TQnjgYdXVMP
         3tRYofGxK2ZrmkZoTKldUjF0uMQE6lV3rV00ncKVNyjVF6rrTH3WOUYBOSPudtR3BtWq
         S9SZ/JxUa0Az9On6EjJAqWoZbY90D6Ux7EszF0tYgRHOYa7+xK2hVy6uxtU/t0a9IzkF
         3k9uUz/Oy4XAu5dNZM7o3Hs/stt0RODVgTElZBzq/607j6PLqKmqQllcJqHFqjAMVpuT
         9nF1/fiyJzKJnAXe+mOwbZd/7uTau4vIdWEh7Z6s3S1Egq4xPOCNdHrS6cH9U1iOVjFC
         xXHg==
X-Forwarded-Encrypted: i=1; AL+hErH1EpJnYzH1tdpOulIGpkOK30f55CUzfCS51twvUxVpzTjBNg0aSft4dQEaHKFNUINrAlqMML2f1iQTVjg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQsrKRu3BCIa8sAh5pUzHxUhfugSd/SENbhaBdDjNWvszpbhK0
	LsO+RSJeW8UNxwT9X6LEfmpA2UHOihDX6ZeZxLm8y1Yv5uP+5ErzGuR9
X-Gm-Gg: AZFdTZccrfBECyLt+BeJIcoERK2dqHo2hBAfoK1HHW3YJILKZaLT9XAkedIPb8dFtsj
	26zY1KeskNMhINfef0GUQP931ia3ZdcST8jsPg8EjfFcMSFV18o0ZJ9thsTtsevyHidTjCSLgBr
	O4CM3S9TuQYrxD/N2iAUIx+A6YO0weo7bdk8zEycLLBn63lS0BEBJSp11iouJvdXtaJXrf3eyy1
	83XG2DwuKN/aBM/cUANhstdaWAc9+SnQw+YO5KHDe78RJkHJPDhFJGPMv6RYMEli7RL7/rUCije
	DHFXb8BKpZeAdC6JBkgntxc4/7GV+Msh10zp8a3JwThHaIwiAoISmc0kR6wf8Q89Slu2m2+nzA0
	KOZ7sDg5aMYKJbtRYmz1XHoadQNLZlesf8040CE42i9kDp3urCAxWwZzXzplJQO8Ng4I05O0t37
	oI16uW0re0Qft1exnz7s6vjfpQ4LZ/rmuuySVO/jUKfdyW63FFAAZ39e0ZuBcEi/ijS/JFowR9a
	IBxkN8KohWNHEzksppuedo4aUGlmOocO9aUUsxkXXEYsYgSVJRct9RfPshXXQzYydxsVT4kIYI/
	p28yCXv0vaabcHMmPZQJH0GSKLvnV7BKEtK+pgahOm59JCaMraE6L7aLZwz10UQAg1jIpaf67tu
	ZGAQ=
X-Received: by 2002:a05:6000:184a:b0:4eb:ef33:8fec with SMTP id ffacd0b85a97d-4effe8c3a0amr51625477f8f.15.1798762641792;
        Thu, 31 Dec 2026 16:17:21 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm72202096f8f.25.2026.12.31.16.17.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:17:21 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:17:11 +0300
Subject: [PATCH 2/2] media: rkvdec: hevc: don't index the DPB with a
 missing reference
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
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-hevc-ref-idx-dpb-v1-2-4e0a5c5e8604@gmail.com>
References: <20270101-hevc-ref-idx-dpb-v1-0-4e0a5c5e8604@gmail.com>
In-Reply-To: <20270101-hevc-ref-idx-dpb-v1-0-4e0a5c5e8604@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Pengpeng Hou <pengpeng@iscas.ac.cn>, Maxime Ripard <mripard@kernel.org>, 
 Paul Kocialkowski <paulk@sys-base.io>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Detlev Casanova <detlev.casanova@collabora.com>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 linux-media@vger.kernel.org, linux-staging@lists.linux.dev, 
 linux-sunxi@lists.linux.dev, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762635; l=3027;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=7gRLesle9ovbJyX+iIds9CcYaxyUmIkplf2qQ/BuAuU=;
 b=wEtMSwonanbB+hfuHnnMQb3o3mBdsg9dc1JOyd0c5NV4JkpmlZUTQJlQBpXaNRpXAF+zIcAxV
 hBmTqNA3UegDj6cb5au/OTXJrMHixIFR/fi2mej5XrNaC6WtWqKA5LK
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

assemble_hw_rps() uses each active ref_idx_l0[] and ref_idx_l1[] entry
of the slice parameters to index the 16-entry dpb[] array of the decode
parameters. The entries are u8 and the core deliberately accepts
out-of-range values such as 0xff for missing references, so such an
entry makes the driver read up to about 4 KiB past the array, beyond
the control's allocation.

Only look up the DPB for indexes inside it, and treat other entries as
short-term references that do not affect the low-delay decision. The
index itself is still written to the RPS as before.

Fixes: 3595375c2301 ("media: rkvdec: Add HEVC backend")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
 .../media/platform/rockchip/rkvdec/rkvdec-hevc.c   | 38 +++++++++++++---------
 1 file changed, 23 insertions(+), 15 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc.c b/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc.c
index 88e90c438e..32eb6719f0 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc.c
@@ -338,26 +338,34 @@ static void assemble_sw_rps(struct rkvdec_ctx *ctx,
 		memset(hw_ps, 0, sizeof(*hw_ps));
 
 		for (i = 0; i < num_l0_refs; i++) {
-			const struct v4l2_hevc_dpb_entry dpb_l0 = dpb[sl_params->ref_idx_l0[i]];
-
-			WRITE_RPS(!!(dpb_l0.flags & V4L2_HEVC_DPB_ENTRY_LONG_TERM_REFERENCE),
-				  REF_PIC_LONG_TERM_L0(i));
-			WRITE_RPS(sl_params->ref_idx_l0[i], REF_PIC_IDX_L0(i));
-
-			if (dpb_l0.pic_order_cnt_val > sl_params->slice_pic_order_cnt)
-				lowdelay = 0;
+			u8 idx = sl_params->ref_idx_l0[i];
+			int is_long_term = 0;
+
+			/* Indexes past the DPB mark missing references. */
+			if (idx < V4L2_HEVC_DPB_ENTRIES_NUM_MAX) {
+				is_long_term = !!(dpb[idx].flags &
+						  V4L2_HEVC_DPB_ENTRY_LONG_TERM_REFERENCE);
+				if (dpb[idx].pic_order_cnt_val > sl_params->slice_pic_order_cnt)
+					lowdelay = 0;
+			}
+
+			WRITE_RPS(is_long_term, REF_PIC_LONG_TERM_L0(i));
+			WRITE_RPS(idx, REF_PIC_IDX_L0(i));
 		}
 
 		for (i = 0; i < num_l1_refs; i++) {
-			const struct v4l2_hevc_dpb_entry dpb_l1 = dpb[sl_params->ref_idx_l1[i]];
-			int is_long_term =
-				!!(dpb_l1.flags & V4L2_HEVC_DPB_ENTRY_LONG_TERM_REFERENCE);
+			u8 idx = sl_params->ref_idx_l1[i];
+			int is_long_term = 0;
 
-			WRITE_RPS(is_long_term, REF_PIC_LONG_TERM_L1(i));
-			WRITE_RPS(sl_params->ref_idx_l1[i], REF_PIC_IDX_L1(i));
+			if (idx < V4L2_HEVC_DPB_ENTRIES_NUM_MAX) {
+				is_long_term = !!(dpb[idx].flags &
+						  V4L2_HEVC_DPB_ENTRY_LONG_TERM_REFERENCE);
+				if (dpb[idx].pic_order_cnt_val > sl_params->slice_pic_order_cnt)
+					lowdelay = 0;
+			}
 
-			if (dpb_l1.pic_order_cnt_val > sl_params->slice_pic_order_cnt)
-				lowdelay = 0;
+			WRITE_RPS(is_long_term, REF_PIC_LONG_TERM_L1(i));
+			WRITE_RPS(idx, REF_PIC_IDX_L1(i));
 		}
 
 		WRITE_RPS(lowdelay, LOWDELAY);

-- 
2.98.0

