Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076045;
	b=b7AwvG+uLSo4DEcXccDrFWsiap2Ue1PkeFICrHSbCX5HO19IvTcx66UONGl5gaQvSN+2
	 UwK0glutb2Wo56uv9lzkXiJrKLrK+BpZqJlZDHX9sg8Mr7OhVHuiuC++aZsZ8S6jEAMHj
	 saAkjI1Bl+6GMNyqHLMSE0B9tPxtw9fB4DjW1DPxK1PmqRjkIpfPXEi19wmfuywXi6vu/
	 36icZj3xzIEIBlJTCOBN+J/CENy7twK0IE5MZwBo03cHOuUPspExyNrwzQlSfoZ9veVxe
	 w8T3VBaxo3xqqj2TidE549L+EJl/ijlp9Md35EelRZHXwofnnJe4GmgFtbR1xXq/vtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IDGIAsCBxsU0dhzOvIatgmMOXbxc9q3zW3pvzFx5mAQ=;
	b=E7CNYOVIol38O51Bhs4zFBOXvbZ6dzQWOzUudjSzYalcD84mJ8BvB6mPVoFb8aBL9QYU
	 Ne18Ax32poSQikbhR8Ac4i26MjeG7Q4c8c5Eyl2KLmmWaGDriTPMwt6Vz8LWcXwR+dp0o
	 0kWEe4SxDTq85JVslma+SOh3Jan6ctfk5XGUnYcQdU/YroTB15lvZ6lKR5CKaey6nA6kV
	 ndhZS3Q8k9Ec5Eh/7JpAYekn7LynM0QwHQJoXLnqWvMClfVwEmpKVSAe7CzSk0TS6zyMH
	 4SsPw2Jxb2YyR3XBWhEP/okv+qu+sqWeXa3682AptakcUTgdGQlFaWyumU5ICOlLQqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VwRyg4PJ;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B9FC606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:34:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B9FC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VwRyg4PJ
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38af265f23cso4745155eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:34:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798076044; x=1798680844; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IDGIAsCBxsU0dhzOvIatgmMOXbxc9q3zW3pvzFx5mAQ=;
        b=VwRyg4PJUlsHEAtYHUVoRJ2zQkWuvi55nJ0lVuGixmSWK12eaNOI9DtPu4lQHtc028
         +MWTiAQFDJ/AXuK4OfxmdWL4rP0dNUj86oooxRitsvnbpirGxeQVAABFBn1cmWy6n8Kp
         B27GxChFKMicq7iHGSDjRnBQgNiaYY1L7X3eQrPk9BpXaxu6ZTxcbTDgnm8kZUZT5/Dj
         Wuufgquhs4iSg178pV8mEQW0zwDarTuTXa3Fidxg8NSITs5x/sxW0KeCD5LrAFvF6eq8
         ptD+QWvx4qtvsYJuL5+xSek0y+MGAhdVdk7/IeamubvozD7VtDvtJ4Vef4ThI+aGbd1n
         wlUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798076044; x=1798680844;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IDGIAsCBxsU0dhzOvIatgmMOXbxc9q3zW3pvzFx5mAQ=;
        b=PiGg+jxofHKF9KtbLekHD07cmGQ++q8N+kOxDs6OTnuVeuQVwlWBsHI7fW6dgRg6j9
         nbGIE/7ZYnL409IkVxbgNNWuCPZbzwPx4apaD/PCG/kXLcg0iyYC9cuZzoEDTHe/gh9T
         9A3HxVCX3UxQRTp/yZEc7wvUyiQNgVSVLwQCps26zTvq624zkVnxmX7yQ3I+OcDrQMg8
         zgCnmKNZEDQ9QqfB+ylTjL4bYsxzdO96qMqtkeMEbZ35CdFCU6Xvy6a2uZDwUkhzq5Fs
         Qsafrt6VrakSqW6h0qeyMVJOKF/48xYDcAy7b1NAlS6VGDfRRBXuWZqmaqAMOKWiibUY
         eE6w==
X-Forwarded-Encrypted: i=1; AL+hErFW0tp3B9y/eeN6DJnOljEIH0k5EdyKDhRJBEVEFOqLA6Tj3Og2Rw6WHFvWb6pvTD/UKbe9Uf8YJOk4Th0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlUSGr7vm81Yo0Inb40zSzC5jHxN9DevLPJrp9eDIHJYMuLwlU
	+8uvEtWPfse/h3ltZgp90ltIkNJUU2KiGDhP7KtV5jPq0GeCJLPnqOdI
X-Gm-Gg: AZFdTZeLf4CjcmnxsC1FNocU9wcyEgl6HZo9+WHwOyPq8oeIZPgGnlMoL9dpPCijfcZ
	oRx5mvIm+MSM6I6dEzds3ROJ9czETOgqJQSvYx6SzwtgcNQVVwc3joBkZiVzcmqo8f0nLcpt2fy
	QFN1CHfTD3gOYo5MwdODlXSF3v1occOk+yY2p0L+ztbpoIjG7cwTXxOWX/7Odx8/KZH9nAejCgB
	7XR1s+EMue1sYTkilhOAG9XhWv029GMvRdrq9dYbVe6FLVkOTVp+VhP27OoeoCy+xTRWxfkD+mR
	G8BnEckJ33L6n/US9RVzGp5XxZ3UKBkwedFIURW5+VzCaEdkasJZRzWTC2mh94E6zZs1fkIiUvL
	nS8SWhs73/7Kq4T4s0chC/PZbYGMynPMNdBqP+f9AmKMqE4lXyao81FyGy7Bl10/b06ZiQP1/o4
	fe3LLVI7V7b1zg345syqJWpWJqi9f0qTGbWjBc5yEee7fh/EZUX+aN93v88j5SQ3Q3yVQe9rP+g
	a1PjLHevRIvKZhBZI/oDNssIW89mu5oyW9fRrioIavRZSiz2soKyWCNrWvoTkJTESDrbZOi1xyg
	VLjnVtGefzYQ2JLITc1ROHBpt7G+6jUiHvIdb6Sh7EiN4LsUqphLDGL+bvU=
X-Received: by 2002:a05:7300:7256:b0:38a:44df:5d19 with SMTP id 5a478bee46e88-38b277eaaa9mr8238570eec.19.1798076044248;
        Wed, 23 Dec 2026 17:34:04 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:21a0:c046:b8ee:b921])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d065532a6sm12228697eec.25.2026.12.23.17.34.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:34:04 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Munique Feitoza <muniquefeitoz4@gmail.com>,
	syzbot+0f999d26a4fd79c3a23b@syzkaller.appspotmail.com
Subject: [PATCH] drm/atomic-helper: Cache CRTC active state before signaling hw_done
Date: Wed, 23 Dec 2026 22:33:33 -0300
Message-ID: <20261224013333.136410-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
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

drm_atomic_helper_commit_tail() and drm_atomic_helper_commit_tail_rpm()
(as well as tegra_atomic_commit_tail()) call
drm_atomic_helper_wait_for_vblanks() after drm_atomic_helper_commit_hw_done().

Once hw_done (and flip_done) is signaled, a concurrent commit can complete
drm_crtc_commit_wait(), tear down its old_crtc_state (which is this
commit's new_crtc_state), and free it while drm_atomic_helper_wait_for_vblanks()
is still dereferencing new_crtc_state->active.

Cache new_crtc_state->active in state->crtcs[i].active inside
drm_atomic_helper_commit_hw_done() before signaling hw_done, and read it
from there in drm_atomic_helper_wait_for_vblanks() using
for_each_old_crtc_in_state().

Tested with DRM KUnit (667/667 passed) and the syzbot reproducer under
KASAN with VKMS and fbdev emulation in QEMU/KVM (zero errors).

Reported-by: syzbot+0f999d26a4fd79c3a23b@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=0f999d26a4fd79c3a23b
Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 drivers/gpu/drm/drm_atomic.c        |  1 +
 drivers/gpu/drm/drm_atomic_helper.c | 13 ++++++++++---
 include/drm/drm_atomic.h            |  1 +
 3 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/drm_atomic.c b/drivers/gpu/drm/drm_atomic.c
index 9bb761eda59f4d..25414f803f11cb 100644
--- a/drivers/gpu/drm/drm_atomic.c
+++ b/drivers/gpu/drm/drm_atomic.c
@@ -318,6 +318,7 @@ void drm_atomic_commit_default_clear(struct drm_atomic_commit *state)
 		state->crtcs[i].state_to_destroy = NULL;
 		state->crtcs[i].old_state = NULL;
 		state->crtcs[i].new_state = NULL;
+		state->crtcs[i].active = false;
 
 		if (state->crtcs[i].commit) {
 			drm_crtc_commit_put(state->crtcs[i].commit);
diff --git a/drivers/gpu/drm/drm_atomic_helper.c b/drivers/gpu/drm/drm_atomic_helper.c
index ccfe3840d50522..0f5e62144ddac1 100644
--- a/drivers/gpu/drm/drm_atomic_helper.c
+++ b/drivers/gpu/drm/drm_atomic_helper.c
@@ -1890,7 +1890,7 @@ drm_atomic_helper_wait_for_vblanks(struct drm_device *dev,
 				   struct drm_atomic_commit *state)
 {
 	struct drm_crtc *crtc;
-	struct drm_crtc_state *old_crtc_state, *new_crtc_state;
+	struct drm_crtc_state *old_crtc_state;
 	int i, ret;
 	unsigned int crtc_mask = 0;
 
@@ -1901,8 +1901,8 @@ drm_atomic_helper_wait_for_vblanks(struct drm_device *dev,
 	if (state->legacy_cursor_update)
 		return;
 
-	for_each_oldnew_crtc_in_state(state, crtc, old_crtc_state, new_crtc_state, i) {
-		if (!new_crtc_state->active)
+	for_each_old_crtc_in_state(state, crtc, old_crtc_state, i) {
+		if (!state->crtcs[i].active)
 			continue;
 
 		ret = drm_crtc_vblank_get(crtc);
@@ -2740,6 +2740,13 @@ void drm_atomic_helper_commit_hw_done(struct drm_atomic_commit *state)
 	int i;
 
 	for_each_oldnew_crtc_in_state(state, crtc, old_crtc_state, new_crtc_state, i) {
+		/*
+		 * Cache new_crtc_state->active before signaling hw_done, since
+		 * drm_atomic_helper_wait_for_vblanks() runs after hw_done and
+		 * a concurrent commit may already have freed new_crtc_state.
+		 */
+		state->crtcs[i].active = new_crtc_state->active;
+
 		commit = new_crtc_state->commit;
 		if (!commit)
 			continue;
diff --git a/include/drm/drm_atomic.h b/include/drm/drm_atomic.h
index 3ae35b09c0cfb7..7b22892cff25bc 100644
--- a/include/drm/drm_atomic.h
+++ b/include/drm/drm_atomic.h
@@ -231,6 +231,7 @@ struct __drm_crtcs_state {
 
 	s32 __user *out_fence_ptr;
 	u64 last_vblank_count;
+	bool active;
 };
 
 struct __drm_connnectors_state {
-- 
2.56.1

