Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798221;
	b=0Hk9Aj/XdL+wABSt/WKLOHS5QNK1e8mDC32KCfn0pcF9iACpLPpgA6N2SXmmLwSHylhF
	 Q9qJIYAwEvbF2rEL4H7SUhmVW2kfNrbIfrHDxwarZP9tqQo1MuZV3iKi0VN7E8tKQDhIn
	 mfmiUfVRPaZCE0XHET/3Js/xmYtp1R4NT2F8CZ4oEPOmWEJdfBTATfT3KJ0pIjOOhBzON
	 vhR7aqZCnCxFm/2ZTu6sgvoSqEm8tiQRvUJwPUEGweIS/c/YZn0vvDYRk+x9c0xgADA5J
	 9UZOdXRIZ6ku0f6gKJ9wdGC+wJOZSDZLtwW8XTJhlhILhcMyDS+Lv6E7BKvSt4sS16A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=hgLxpH3LEm6Qly6PZhos0Gifa/hrNOwM+ajMDoFp79c=;
	b=klXIQ1/2mariK/qqyOQDL4VgdHhVMUoUaW2zcGX0QpXOLakb+d8WW0Ce84Aag1KgaTZK
	 MZ59H3Bnq9U9GSNANPvOaBbgXUfOoA7mlBmVqCFkk2mkDl3rBF4TkErhRGtOEqi4zJBIL
	 ll9wBiG+3ymj+b1QTSjJVCeRBPRCqSIEreLBDPaz9h6AqngV7Zr4j8I+Aydy5E/usI/8s
	 5R6WBk3zerXz2rO0k4elC87tbvLq/C9syqL763N0qkHNHT0aq+RCe9CArnQD05s0MIakb
	 eaqIzKWgAiAOLzjxUYFn1CjEoVdZElHA0lqV4z1Cz1mWgHwMyHZvStYzgAfk1SW1xpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kEhw4tV4;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70EED606A336
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 06:37:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70EED606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kEhw4tV4
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so949330f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 22:37:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796798220; x=1797403020; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hgLxpH3LEm6Qly6PZhos0Gifa/hrNOwM+ajMDoFp79c=;
        b=kEhw4tV4mipjC1WUd50QjaWvgFU9lyI4BKm9uVA4FdVVaj3yu4wxuXL5JSLR1vyAQf
         s6GOdb2pdyUTo6NcfPmkm+lXi+Srt48ZRyGuSAUrixvMx2Vq6cA9bC8KicZelJJGDMjg
         QRMGqMA5itZIy+TNRH2qaJTfRS4g/ADdtbWH9sfKq1nMJrTqm5wZoMjkn/YU0EKPiXeI
         8DwY6u1EzErARWf9MRxoWq6tJOD24xyoDba5p77nRNgIRneosOiqCwx1N2yggMOr9wYa
         U4caNLvbs3OIctigA3x9d1PlYnU+810ENZSE/aARTD46RvfraCmKuq2Cpo0Sy9k9ywxe
         JMGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796798220; x=1797403020;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hgLxpH3LEm6Qly6PZhos0Gifa/hrNOwM+ajMDoFp79c=;
        b=hUGDnAkB3rpyLgM9BeXouNj6hMEZMVMnRaXWbxSDOaQltjV2/dls/7dhbW6S++l2Id
         NIfWwQTHkSYeCMQ95vXvQAdzSCl6uMC/dG0i0oqLATisnTFIOAObM0hudYT3JY/BmxNQ
         H61a+O/PjLmKC+Jetp/pR9WOZoH18G7XP4wV1jo7qFW3HWZ9lU6V7bBYC96OYh+av5YC
         RSS2jATBEviCmuSn4d+Wd26NdI5k+FKePQmKfVolkUDAqTYDImETSdgLicYCm1yl29RO
         arRkQoJPXN7pyPjOeGZsVeKxeIvs5FfyJmIxXg16Z+VOYTyQouWaYYjSSsmII+n9o2iZ
         ZB/w==
X-Forwarded-Encrypted: i=1; AL+hErGBdLc2JunLPXkiOe1pw7lcGiUMRVOd5/1KTsX4pSuOxKTarBZbzmcmdw6yY+8kO0S0hnEkjqTLUVyNaWE=@vger.kernel.org
X-Gm-Message-State: AB4q+uESPQRzNxnUQWLiR8+eEj05hfGV3+z1ARhTyS8FS45QokSYFRTi
	nLGMFMm9ieID4tN8M8eifosTLSXC75zuoThstGrwJbit857INc6N6YQG
X-Gm-Gg: AZFdTZckr2pCwstRXWKTn5CGEpR8Z4IOGb+ggI92Yqb19o7a4iGCnVj70iIrzOoeY8c
	CQ/GBFLFz7FTY5BjZon4LFKuSiOUzq6MFLCeMgJf2d0MhpkgFPTaNq0GTSmorHiJeri9W7q8B5A
	wM29nf0GJ7b5/f1W45ZnUhGrguzeu37ZJ8LugubZJBZEYbbYuu6daD1iXJxCGUxkzpHucV1gAJu
	c9n3F6ciS5i1Z1V4rxn9mbHWnRgMf8Jgx78NjpkUm6wgqOzxCa/XXwRGNDeH5zgTjJrWel3hYUF
	xJnNVee1bS82gE5aVTajfkBIClu5Q5WGVY2oJKFv4M5uQCBeib4PmgS0Iedg/kLeeOdG5Ziqolf
	ncKG/BURyarnKNEhPMB4+R/i7kMtaR5JBG7yQaaTf4F7P0sryM1vP5Txu5dXgELRf6Gswq7vKiS
	j9UmFYRjPvyo3dheFxUBEsEKu4STd0DSb7jO0SSyFX7hqUe7AixvPoBiLgl7h++fNuSFppm1o9g
	3qWsJV8TebnuOgX+HgldB+70XUL8QvHT8hNh+UrtzJBLsZ2BnFfLfq9enTZSfkpAn50oqNIEmhC
	a9rxp4PYZO1he/Nft1YZ9DjfvFlGHoDMxJ/fiA==
X-Received: by 2002:a05:6000:2306:b0:48e:6651:5956 with SMTP id ffacd0b85a97d-4dd725e1ffamr11579968f8f.0.1796798219662;
        Tue, 08 Dec 2026 22:36:59 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c81365sm4133837f8f.52.2026.12.08.22.36.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:36:59 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Wed, 09 Dec 2026 07:36:38 +0100
Subject: [PATCH RESEND v4 2/2] drm/vkms: queue the composer work under the
 output lock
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
Message-Id: <20261209-composer-v4-2-ca5df3773e80@gmail.com>
References: <20261209-composer-v4-0-ca5df3773e80@gmail.com>
In-Reply-To: <20261209-composer-v4-0-ca5df3773e80@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Liviu Dudau <liviu.dudau@arm.com>, 
 Rodrigo Siqueira <siqueira@igalia.com>
Cc: dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2

vkms_crtc_handle_vblank_timeout() reads output->composer_state under
output->lock, then drops the lock and queues a work item that lives inside
that state.  The commit that retires the state frees it after flush_work(),
which does not wait for a work item that has not been queued yet, so the
queue can land on freed memory.  A legacy cursor update and a CRTC disable
both complete flip_done without waiting for a vblank, which is what makes
the window reachable.

Hold the lock across the frame accounting - including
drm_crtc_accurate_vblank_count() - and the queue, so the state that was
read is still the state that gets queued.

Fixes: 88ad7f3a5660 ("drm/vkms: Reduce critical section in vblank_simulate")
Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vkms/vkms_crtc.c | 5 ++---
 drivers/gpu/drm/vkms/vkms_drv.h  | 3 +--
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_crtc.c b/drivers/gpu/drm/vkms/vkms_crtc.c
index 4e15abfd92a0..d2c6ffbad07c 100644
--- a/drivers/gpu/drm/vkms/vkms_crtc.c
+++ b/drivers/gpu/drm/vkms/vkms_crtc.c
@@ -27,9 +27,7 @@ static bool vkms_crtc_handle_vblank_timeout(struct drm_crtc *crtc)
 		DRM_ERROR("vkms failure on handling vblank");
 
 	state = output->composer_state;
-	spin_unlock(&output->lock);
-
-	if (state && READ_ONCE(output->composer_users)) {
+	if (state && output->composer_users) {
 		u64 frame = drm_crtc_accurate_vblank_count(crtc);
 
 		/* update frame_start only if a queued vkms_composer_worker()
@@ -49,6 +47,7 @@ static bool vkms_crtc_handle_vblank_timeout(struct drm_crtc *crtc)
 		if (!ret)
 			DRM_DEBUG_DRIVER("Composer worker already queued\n");
 	}
+	spin_unlock(&output->lock);
 
 	dma_fence_end_signalling(fence_cookie);
 
diff --git a/drivers/gpu/drm/vkms/vkms_drv.h b/drivers/gpu/drm/vkms/vkms_drv.h
index 4f9f1614281a..290eeb988498 100644
--- a/drivers/gpu/drm/vkms/vkms_drv.h
+++ b/drivers/gpu/drm/vkms/vkms_drv.h
@@ -213,8 +213,7 @@ struct vkms_crtc_state {
  * @composer_workq: Ordered workqueue for @composer_state.composer_work.
  * @lock: Lock used to protect concurrent access to the composer
  * @composer_users: Number of users that currently hold a composer reference; the composer
- *		    is active only while it is non-zero. Updated under @lock and read with
- *		    READ_ONCE() from the vblank timeout.
+ *		    is active only while it is non-zero.  Updated and read under @lock.
  * @composer_state: Protected by @lock, current state of this VKMS output
  * @composer_lock: Lock used internally to protect @composer_state members
  */

-- 
2.56.1

