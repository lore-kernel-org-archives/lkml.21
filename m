Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795890011;
	b=DOyg6U70DNFgM00hWKIAPnuRcclL2tefCjJVW0oxSZ6nffQ/xIcdze3D+upsYyttmsnT
	 URblq8X54B/W7Hm+wSkPBL/Ygrhf8EfsVOWJj+vKt1GF4yBFJ7EK/kqZgBC7lZk+tOmdh
	 gSzcQQvZUT3Ecy9DElOXI+HtiFxeeT/kse+keoQVj1zjW2nz8QEriBWIJK4vpixA8b+c1
	 G+uvOSoxRFUIuvd/HIEbAgybT98YQ8yis+TFpqY7tNR9Dtp6Ny4TJ9AslqXw0CHNGAxUG
	 7VvRf0bRhQq/TzEUE+ezv2x3t/I2NLLaTVluE/ngK3aiKEyBKfvoOxFq3j7U+IAG+vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795890011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=x6sWMLFSiwe8IzSsAJeMU8+i5M78gSjDCJNNe9rSNYw=;
	b=BWdXesYPKY4EkpyDH4L+kTFQnA7bagxpeStz9kLfPQ1sLcCvA5g0qQlndPZwkPvMON5X
	 Gy7N5yuVGcfkvLwgE8ofvZ8aGlQpwl/tSrSodmtzlXKPiMi2zDrA71KoyBQOxyMOKpz2x
	 Srids2Tu0q2+3Bj/sPK5IxGSWxuiThbiAvfxf9AbNkuV9ivI5j44wlp1bjw6QDbXH+02G
	 vcdmqaH3MPx8kg0FMsqge4bK1+0/6u+GywL5d/Ayf8WRkZMATosjJOxlYtNKUhaNrjloF
	 FkBO0FI6oNcTlF+WnPMOyA/z6vQC+UsteiaVl4WqBVxuf9jdpIBRJ+z5eCUB4/H5KYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VpNi9b5A;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 801C6606A31C
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 18:20:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 801C6606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VpNi9b5A
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so79107475e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 10:20:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795890010; x=1796494810; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x6sWMLFSiwe8IzSsAJeMU8+i5M78gSjDCJNNe9rSNYw=;
        b=VpNi9b5AnCtCoNN5aNEbVjn2ufbrUkQgOMvlPaLpd/WVEEHaOtO+Aoa1xvOSxvzxof
         ysf774TRrywmFuyvnoDnC8ERfX1ZQGeMHqFRt84PA7hcU0kE7Sn3K6P/mj7dK6CI4eBk
         3HEzyRXM+4KCziUZMSOkfxTJK1sTIb6XfPIY8eTzHZqfg1ahS/BLaB34kERmIa2dpDOs
         unTeaexEFhJkCW3wE/mkaeVV+HhIeCJ/41qSQENYVUS3PS8M4JILjJG3DpmUVzcSafCn
         fkl7OR3qFmYiy/0aCNmryy1XskiYyAj5DV9vwjzDb1WDqWaNH92TtjVmJvZ6pcn61JsZ
         i0pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890010; x=1796494810;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x6sWMLFSiwe8IzSsAJeMU8+i5M78gSjDCJNNe9rSNYw=;
        b=dQGTEWlyax00eHnyRdF7n66PB+hPbfRw8cVtU/aHbOUC4UJcuWIg3nX9/Pqt3jD/eQ
         Mj3LDjQCJGMQzvyIIn8xoNmqOd9kh8UdiG6ks9RKNwWDDLWnua5Tt+XhnhP61GgBnB72
         9pT/qs984mrGTNG2v2YqLoDGI5OSXBTt9iaZbB2hAPO4rhrwlV3AfyXSvvOX7mPzR+9N
         wOP0F37rSJrtqcqq/6oJ42rZz+sOM7s77ASuiS4TBOjYSSjYV5uM2kehl/BsOsCV4p15
         1aMQ01N28EYbq3WHz/35GVM5f0d8NhROyfQtSIVzO0pXU25OH41yoS18FaTu1JuXw/wu
         Khlw==
X-Forwarded-Encrypted: i=1; AL+hErGDurMQzkZopNbwJK9N01Nhw8uWZ6S+VLXDIhw2kXCjGxXSX00P9eszZOIdiFgQ/1RUC4GQfxdVGp76nAQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+cx023pa6bRGr1xtBIOM3AUWAsfDS+HNLF10E5SOV0bBZio+LW
	LWTHHHVEKVzQgZW5vDmUm5LROyrQGGkJo1LupWe51RNxzgEwl/CjmOLB
X-Gm-Gg: AZFdTZcc6afTlbAO10GVzArbOM58hzduPJEH9LLg0+hkovtoZYlB6i3TqRPmqSeLU/Z
	3aln21o7f0KSUPEjm4P1hwCSuQjurSVqC1ibOY80hFJsFc234iuAzARdzk7NiG34cHhPAD3t6d/
	bgE6j3YzKi23Mz3zTmhwBUxnV8Ps5hMyS0PX4JlLuptMfJ+sG9taE3/B5mQ+MVs1IEsxpqhGiOf
	UdoAl9wD2A4oLv5tRR33HlvryMkb/NBiyn+b4jUUrIGaoQD7hnnUlut73Z+zIZnq5bbmuWV2DW8
	16vUmsyYGJXsJMYD8nEXvu25m9c2EHbtCB4r2/HgBPZoZDksAXlOpvY1dIXGEqpUme+jt6kUO0V
	FYEDLNgSzvggeoZJVJmdd6XDAFB2nZ2Fj/iKa7Y4qECtHnsMyaUAjlq3hafzzuQ0WhQR3zp+3It
	BxBYYcwuCt/h8saMojtdHvzjPmNW6HdNuFSrgHZ0Zh2T5jzY2jMYycerh1vXzZ7d/6Z0w97KIp0
	tRImQcm+2Csipt6w9psBlcvW6qrW9ckHVQlfblm0SI9ZX/jui7zgtweCxOOfBxEwc9kjJfBBX7U
	gWKqPy2V5DwbHSFLzULYIfZwrHw48kOv/JqhvA==
X-Received: by 2002:a05:600c:a317:b0:4bb:a5f1:fb56 with SMTP id 5b1f17b1804b1-4bba5f20897mr214480945e9.26.1795890009809;
        Sat, 28 Nov 2026 10:20:09 -0800 (PST)
Received: from [10.56.169.198] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b2437sm1101005055e9.13.2026.11.28.10.20.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:20:09 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Sat, 28 Nov 2026 19:19:40 +0100
Subject: [PATCH v2 2/7] drm/vkms: free the colorop whose initialization
 failed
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
Message-Id: <20261128-colorop-v2-2-6e76c66cf1eb@gmail.com>
References: <20261128-colorop-v2-0-6e76c66cf1eb@gmail.com>
In-Reply-To: <20261128-colorop-v2-0-6e76c66cf1eb@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Alex Hung <alex.hung@amd.com>, 
 Robert Mader <robert.mader@collabora.com>, 
 Harry Wentland <harry.wentland@amd.com>, Simon Ser <contact@emersion.fr>, 
 Daniel Stone <daniels@collabora.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2

The error path of vkms_initialize_color_pipeline() walks ops[0..i-1],
but ops[i] is already allocated when its drm_plane_colorop_*_init()
call fails, so it leaks.

Walk ops[0..i] instead, and call drm_colorop_cleanup() only on the
entries that were linked, since init can fail before that.

Fixes: c1e578bd08da ("drm/vkms: Add enumerated 1D curve colorop")

Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vkms/vkms_colorop.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_colorop.c b/drivers/gpu/drm/vkms/vkms_colorop.c
index 9424b1994239..4e6a82193f2e 100644
--- a/drivers/gpu/drm/vkms/vkms_colorop.c
+++ b/drivers/gpu/drm/vkms/vkms_colorop.c
@@ -126,11 +126,17 @@ static int vkms_initialize_color_pipeline(struct drm_plane *plane, struct drm_pr
 	return 0;
 
 cleanup:
-	for (j = 0; j < i; j++) {
-		if (ops[j]) {
+	for (j = 0; j <= i && j < ARRAY_SIZE(ops); j++) {
+		if (!ops[j])
+			continue;
+
+		/*
+		 * drm_plane_colorop_init() can fail before the colorop is
+		 * linked and has a device; there is nothing to undo then.
+		 */
+		if (ops[j]->dev)
 			drm_colorop_cleanup(ops[j]);
-			kfree(ops[j]);
-		}
+		kfree(ops[j]);
 	}
 
 	return ret;

-- 
2.56.1

