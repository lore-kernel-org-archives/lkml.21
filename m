Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798461388;
	b=PtCRewP//HHboAz0XMsS8dvqeBNL8UzI1LbgD/9LD6TvpxegFzSEUhdc6frBJJ5wOXdF
	 HeyNCuhTCfQP6/8B3/SB+r0nKzEXiRTK0+UeOB8XWRFRpOIf49WbBNPQBUhtRvsTeqwjg
	 cI0pMWXNsu1OUZfTzC06fjZzMjETN00gclKE8EmoHbccNbW4Hq1U0OJBYLq0HPiupNiKo
	 Nwm5QP94i/O/Iw8A0IevBPp965U+3NJEyTu1N/CrHsiTI8cXxlyHTpLkj+myzBaPUtYDp
	 omw0KGeaQ33NvM/m5artTNHDhsUnVakB4NLhTNRSqGHiRCjatAGomLcr3XN2gmQBFlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=NzaWvFtW6N5/8Hq2VQnFPlkpjGX62K8Fq35/jjGFapc=;
	b=XC87EuhrFaQz4uTNujYD9W8aLnhEK8OFIzQPDkNDyH24BJL1PYcHriDAxb/IZOTti7/8
	 rzSDVqLipMU8MTXo5GHhPa7cip/cVuZvUP1JzqAiwl9BDvs8b9lCodio+qswJIO3hMqB7
	 NoE2/KClz2B2PiaYtyQX05/TWU3VQcrhgkalHXekaimRsqMDN8G/4FUn2XiJqBzY9mTlv
	 kBFEqOaH8Z5UV97V8EKTq7IS8DDVbeCi6frgoOnOYecr3QHT1jDpyFsVoLhDLxy+DRBFm
	 JtCJDNI6gK3qDa9Q4kmcncrbnkgdKjEk2LwRHOS166nnxlXUEKxjsSd0hMkAzdGcC/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eQVGnTXs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.75
Received: from mail-lr2-f11.google.com (mail-lr2-f11.google.com [74.125.230.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F2BF606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:36:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F2BF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eQVGnTXs
Received: by mail-lr2-f11.google.com with SMTP id 38308e7fff4ca-3bd32b6aee5so37060901fa.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 04:36:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798461386; cv=none;
        d=google.com; s=arc-20260327;
        b=AXzwwGfpnYFYuBDsfkueBaIY4DSpJVOmI7019gaezOv+X5dh3spLgCS1pRMa8B+hgo
         7QOqx2yqPgoIn+TL7E+jKPqElqjDKnS4TAQaIAueMpkonyWhBOuBE7fwpfvmNLlpxL0o
         ldH3+LEYBbP0I4mn0ajeNNH09oWSoBmMkHLielA1N1M2W8l0TbnUCF0wvG/64yfkcXQv
         oh9BdjSzqM7qnNhrZPvpDpKGaI/WpFj6jh92POyZxHSvlnfVNjdAhrCFtvQXu2IN2KBR
         H4FTEc3lcnRm276ZkhEF110nL6id/XoFaoF5tZrcVXajOQI3zc9OYdztp0vtG2mJRoQR
         3dJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=NzaWvFtW6N5/8Hq2VQnFPlkpjGX62K8Fq35/jjGFapc=;
        fh=e4UmeYyql33qblRdz0Rd3ouG0dBrwiNq0tzx7Ei0RXU=;
        b=Uf8Rzu4sZW2Sho432g6XSbfbJp7XJJCW0lfBoUjtThD3kEzKItmuBHsWXWpKdvptx/
         zShuGXFanFemEoZ8Si6X16lstp6UlO4PdpIXsiXVFNN+LsEINcrPLK8ORWCE2gfi4hUK
         YYsMEdJcl2hJY9/jrdVZIbCZf7uXy8D1njYXj0IK0hd1hb/mBBmpgkZjJffj0/zYUYvl
         S07ns1SGrDDYlZbOYeV+Psp7qNqWPtj3lkdu2PqBG4IuzKWnkSOpJng3u34w9PQ34+Gw
         UGcTYUYqDlZ+PwcYVanmw3BhKc14dghde6tAOS4q86iYwZttoObmPonwvNNI9Mh5lLYI
         LebA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798461386; x=1799066186; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NzaWvFtW6N5/8Hq2VQnFPlkpjGX62K8Fq35/jjGFapc=;
        b=eQVGnTXswHxelyXNAP+M06mbuI9VkNi8IazcT76LE/Imkf1ycK/Zd0FILb+S2HqKn+
         iXWuvJrUi+072aTHOsAC1MUwU9+BDh+7kl9hTweDW6zJF8w/eBAT6e09/zFG3LqjgB/J
         Xb23erPOJozsuJs9FV2E9/RZ689MsGi66KQwpEUB5cGc+YzTtxd9MhXIwWGb+RWTBEcI
         WlutGOMyJnr1d/wHbOPIvRu7fPwknpwDxXyFy0SU3Mt52w1QxjNoqVt+M/R9XQuubxZA
         /xFgG9HL4kjRib2aPAu1AEfmLX2gtcb7xYVJCgfs+KUaZpa60D4qcL5eSs4QyRfRT0R7
         eXzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798461386; x=1799066186;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NzaWvFtW6N5/8Hq2VQnFPlkpjGX62K8Fq35/jjGFapc=;
        b=wbLUrI/txIx4E3GKwV8uNScg8ThtNmTlodNIY9Wb0Kxe5Q25U6mQjmjneNfZHPSPSc
         E5DP1SKbDaqFum27GIJH0kbzuFn/UwJqyJMNEnREIhWTOIsZMMG9DIUUO5yYvw88iPiD
         kyTHPXfSBdDeSQnaN9IyxYrMWUXQirlg8JcfQgRK+h65e6cjcnoxT64Enom9aiuG25HV
         zQoeH/GXrjw2dm0MYz+5y/LMCEJyDffUE5EgPjpvyE17H/2xA6UQg7ZOfdYk3q2r/+2E
         68HhNxOho/QdfbINPYzOSfbu0hZ9gfcRpqpxxS+t/Pf1wvrnSRroqfVji9zTG7Qr1FWn
         FHnA==
X-Forwarded-Encrypted: i=1; AL+hErH+ynWAA9ArjMRAFeKU4Mxy7WhdhauWOT3HKZ9lcusiM1hJgbdgGRsOyaHBUhsklkEaqJoUTKzLGhmjLxQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE35hW/k73GX6teWVihcI1lpm5O689t93A4te7eviTBE+sLYTvl
	C2zn1dKdGcY2L0B+kVbQeE6PW/WqbNQCJVeqCkfFvCyz9h0TGHmx8h0EKBd7WKYBLI6PZEklv7S
	JojgK6bYiGFbsLpbPDKn1/R16Ws+/1a5rrgGNiMwUxUl703c=
X-Gm-Gg: AZFdTZdJ4CH+vBc3hGvx22O1Pmk4GzSysp1lGRF9XOJsb2yyPLkPwQgMX8QWFOLcULw
	1s89Btiy+KzVLe5GV596ll2RnPyy39+pooCR1RzMRaGJR7j1Q3niDDEI5YWSducIxX7nC94gpHW
	EKdsUUmMO4F74l8NTbRvKHrZpMqjPJrEllelzP0pUPW5VVqLpt52Frlv5hHfM/gF3OhJgRdy5iG
	UVyLCTufZKT/p8fxX4KKlZW/8RmY7wt5DXm3tyGXO6M8UM6sAhkanU2T/EU5eWBmhfWrxC5Mr07
	eZPi7MXySeahjeSNRgqWHdGCb/zsFhez9Ih0yP724uK+XFclt5FuhGosuG54iQjek7kZg/eKoHi
	uRWlqSaaK5eHRYg+Emoaa7iv5RYN06Ui09/a/XOCtqHYrfjXnC7X+NKVQyjSK/1kl1jB4XPJyNI
	FKMyV6INow7ShNWQ==
X-Received: by 2002:a05:6512:1387:b0:5c3:17b2:e3a2 with SMTP id
 2adb3069b0e04-5c5a3d09715mr4347349e87.29.1798461385779; Mon, 28 Dec 2026
 04:36:25 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 28 Dec 2026 04:36:25 -0800
From: Bingxian Yan <yanbingxian86@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 04:36:25 -0800
X-Gm-Features: Aa3M54otuTMoj5HJyEH75IXuCUsrEoKzJiLWglf1tKRQqsQKbwabfa1rPz1ZTKg
Message-ID: <CAKoTxXNSm6+SwgwocqY_sjKvHz_ygx2M0gaGtz=pOgX6Dw3uDw@mail.gmail.com>
Subject: [PATCH] drm/hdlcd: use clipped framebuffer address
To: Liviu Dudau <liviu.dudau@arm.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

drm_atomic_helper_check_plane_state() clips a plane that extends past the
CRTC edge and stores the visible rectangle in state->src and state->dst.
The driver uses the clipped destination height for the line count, but
still computes the framebuffer base address from the unclipped source
coordinates, so scanout starts at the wrong pixels when the plane is
clipped.

Use drm_fb_dma_get_gem_clipped_addr() for the scanout address.

Signed-off-by: Bingxian Yan <yanbingxian86@gmail.com>
---
 drivers/gpu/drm/arm/hdlcd_crtc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/arm/hdlcd_crtc.c b/drivers/gpu/drm/arm/hdlcd_crtc.c
index f288a9c7775d..dc380d00e40a 100644
--- a/drivers/gpu/drm/arm/hdlcd_crtc.c
+++ b/drivers/gpu/drm/arm/hdlcd_crtc.c
@@ -280,7 +280,7 @@ static void hdlcd_plane_atomic_update(struct
drm_plane *plane,
 		return;

 	dest_h = drm_rect_height(&new_plane_state->dst);
-	scanout_start = drm_fb_dma_get_gem_addr(fb, new_plane_state, 0);
+	scanout_start = drm_fb_dma_get_gem_clipped_addr(fb, new_plane_state, 0);

 	hdlcd = drm_to_hdlcd_priv(plane->dev);
 	hdlcd_write(hdlcd, HDLCD_REG_FB_LINE_LENGTH, fb->pitches[0]);
-- 
2.98.0
