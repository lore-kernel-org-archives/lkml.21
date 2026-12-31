Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713709;
	b=uZ8i2056UcuulVcy9Z28/PLXQnLSGPcKnUc44ffZcrCNGrjQmymGTjDHz4LBdKJapQIc
	 ygrq6bAFPB/0JY1LmeqdX40cwSsB0u86j0/fQQf3Q/vsRwVJ41tN+Fj0RKOZaXWTELaGh
	 K0uh7rVPndGKFGU5jHOcXzax3DfdioDh9FMN5txev0WBpQF8oKpxn4F2m3K49GtAtq1PT
	 dSr0B1RMTPjgiDuNXNqBNXH4wn5l+N2QIMA1YIG0VZmMYSdPp70+zZ7Mxicoho5VdEPd/
	 bEdhJkv1Gvy2Cuhyxhbpapph/vYcdQC1DVqyJ8/D4HGnM0c42Th8xIUwspcV++S5yxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7v52NytcsP4lBRtY/WzGkLWHCc9jmKCdk1lO9GkRJ1s=;
	b=qIQCvIvelUaHW+j+/DHe9oUT5gqLFzx+tR5LVEWJMEN11Bc1InRe9j/VBNursQQ0RSzu
	 1fl/Ky6iDUQCiD3Icz4Yo0cV8Od+U/zncex9A+s8irlgsPz/Fa4Xj+gD5LwOVAa3IIC9A
	 PcgIcPj5kPHXeySJuKch/zWK3e9xxZq6bOelHhkdXd2/xG4UUvoJp03yPNefamMub31Dz
	 fcg00ZpFE1DXmo0/rZrdsyCTuPjLyw0MQ6kPVtQatbDGNvN81jrN3fybG/7r9zfJO5zrn
	 s9VAm4YLpPX2kjLCyMOXXd07ja7VVoyB2B/uvdbZKT7OhtpnrFSnaEq/eYEjKAgH9JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zkbrJdVL;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5581C606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 10:41:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5581C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zkbrJdVL
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so51894825e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 02:41:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798713708; x=1799318508; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7v52NytcsP4lBRtY/WzGkLWHCc9jmKCdk1lO9GkRJ1s=;
        b=zkbrJdVLdhHxOJaPNo0P3gTvxqONpxlHfMVdg9q0GrZD99otioOT68qK73LnpTmEvh
         M+pKRAzZ9e8Mr2lWLpH4B72zOy87VJFCcq1w0sOirHJmTjpo99viclJkKeKfQiq4ha+I
         OW0xAdKOkyEGHMYjdtWt69OAKNx/B2kVONOnViRX9HzFRb3/00uOZKlnRwFnICq+VVRH
         Wnv4+rocew2SvWkb2ZTqbNuoXwH8ae75moGQQp3GuQThX6NY4flqHzkpCyRYx3dG7jMl
         wcdTvrFlT+f3Ld81BRt6NUmOck4kdHESr8u5b2KtjSyz8FAudrQAnjjuvAX2Ouow7X0V
         skhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713708; x=1799318508;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7v52NytcsP4lBRtY/WzGkLWHCc9jmKCdk1lO9GkRJ1s=;
        b=Y9Ff7BgoyUtVE3GmjhUNlPZmsghzSWJR9p/IJhs+u4DBw4F0/dS6pEBDZtdjZKgaYl
         7QqeFeyxVtgi4RqDIHw/DkXkdNaMCf/Iokh1FUQ57ImUA1Iy+qqDs0KNRB4rTV2NicEy
         hRPv8iKI53zAU2HGEy6anc+joEPZuOjCapmcA/VANvv3gnQAq/XyJouDfoMX8M8rtRTe
         NOI3aVyasN4yzn24EB1Qy6z9IXoDcKBQsDM8QvZV+/LNRRUusUuGaZDujMSrxoJbeKpE
         YBCCOl9RTouPCHobzbHelkJhAQy5NFRrdzT4HwIIyvxOnop5m3EUC+gsmQmDWO1vf/bN
         r4uA==
X-Forwarded-Encrypted: i=1; AL+hErGMvs/2P0PhSw5GLLxhDTOqrOQsTr0vi8l//BoiJul9cbhkDldGq5trRefMnXEcUbWsaR20/evP6u0NEs4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHyeDKQbaHxK6E5ObDmnJdn/tdjNeQI51htLAIgnWcIxPLk46N
	zG84mkCPKMc3LapTKMFmTXpFYM0RtSIpOySidcnABg3w+b4ksD1fz2PqaplhMVxVJco=
X-Gm-Gg: AZFdTZf43tWUR+zneTT8KXpoQ2uTCeft+VksXG64uSwaMjEHqn1e/j0MF3pI5BPD8ZR
	YfFh5USRCwmp5orWepQmdnkvaAs4VU0jqkCZrpfdTj9deCVGrLn6fycPbSCVGIH7K7XDt2fMafy
	n4CCRPzeGGRK9ieg4bm20UqhF0DBteQ47EN41RadXrQJzP00w73COs5KnOEIn5VaoHXLOk1uNV/
	MUBDzxGHPswuDUquqaL5SCcibc49kbkNpJmX0P7+0yehtJ0kwQ9Cn2Qzmc3B6TAbSwEfu4ujdHq
	Kq7P3viL9/bGBKHOaz+BluZcnCAsVBIfBukOen0w0bFUG/EUXNFVebgA0PBgTFSzOBfZ4KxPqwD
	uvjfvxygu7trEeXMUE9npIymS3JePrG8dANce1NSdm3JbvpFoPDEul6i1XpFWK00to4q0ky4uRR
	8HdrHXfwFTc+kmsBpQBhREo5oC546X9fYnED3BzYBvUUR3ou/TfybO68v9w+DKkA/Ne2iyvm6FB
	Uw+C/0LVjA/Zg7zwFnsMuqBvaQqsGXTO3wcqAm1L5Zdb9ZmrNFWHL5e8Jlpypbt9ifwvzMnzCXi
	37e2nwxH9DU9N7c/VBN5ENNRG8MinaDOzIwy0/Bsn7Fd+W8PITDOdrGS
X-Received: by 2002:a05:600c:3e0b:b0:4bd:b730:83b7 with SMTP id 5b1f17b1804b1-4bdcf891a75mr466491965e9.5.1798713707543;
        Thu, 31 Dec 2026 02:41:47 -0800 (PST)
Received: from [192.168.1.1] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf4456d0c0sm108251355e9.13.2026.12.31.02.41.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:41:47 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Thu, 31 Dec 2026 11:41:07 +0100
Subject: [PATCH v2 3/5] drm/vc4: Fix async page flip pointer update on
 GEN_6_D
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
Message-Id: <20261231-vc4-async-flip-fixes-v2-3-a1f55b96d443@gmail.com>
References: <20261231-vc4-async-flip-fixes-v2-0-a1f55b96d443@gmail.com>
In-Reply-To: <20261231-vc4-async-flip-fixes-v2-0-a1f55b96d443@gmail.com>
To: Dave Stevenson <dave.stevenson@raspberrypi.com>, 
 =?utf-8?q?Ma=C3=ADra_Canal?= <mcanal@igalia.com>, 
 Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Iago Toral Quiroga <itoral@igalia.com>, Eric Anholt <eric@anholt.net>, 
 =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>, 
 Alex Deucher <alexander.deucher@amd.com>, Simon Ser <contact@emersion.fr>, 
 Mario Kleiner <mario.kleiner.de@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Oarora Etimis <oaroraetimis@gmail.com>
X-Mailer: b4 0.15.2

vc4_plane_async_set_fb() only uses the two-word pointer format for
VC4_GEN_6_C, while vc6_plane_mode_set() also uses it for VC4_GEN_6_D.
The async update therefore writes the address into the wrong word.

Use the two-word format for all generations from VC4_GEN_6_C.

Fixes: b7b14b31c886 ("drm/vc4: plane: Add support for 2712 D-step.")
Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vc4/vc4_plane.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/vc4/vc4_plane.c b/drivers/gpu/drm/vc4/vc4_plane.c
index a4971024e2d5..dc8fbbf74e51 100644
--- a/drivers/gpu/drm/vc4/vc4_plane.c
+++ b/drivers/gpu/drm/vc4/vc4_plane.c
@@ -2268,7 +2268,7 @@ void vc4_plane_async_set_fb(struct drm_plane *plane, struct drm_framebuffer *fb)
 	 */
 	WARN_ON_ONCE(plane->state->crtc_x < 0 || plane->state->crtc_y < 0);
 
-	if (vc4->gen == VC4_GEN_6_C) {
+	if (vc4->gen >= VC4_GEN_6_C) {
 		u32 value;
 
 		value = vc4_state->dlist[vc4_state->ptr0_offset[0]] &

-- 
2.56.1

