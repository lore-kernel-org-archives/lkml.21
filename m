Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306855;
	b=Jjg6/JWXpqwfNTsQ4AU0w/wG1Et1D6TkZfSOvo+8BVi3WvEANb3LL4gHIEhBtUwntzEL
	 u5+xZjXkLKSXR5sRNJa570MTey97lq+mqb0t4/aPzogSK0NO43aCU8BSlp3rFm4DKC3qz
	 t7xlnGFUJpbSyUP0ctvyjC71KePhnMiEPjHcWvGIwYI2oOKYz25svaumEoyUyNeC2eebo
	 kPnoROmHqvTaZJtfTNploTi6V7Yr8Y989ETomL6XacjVEUfxsTD6+9PMlsstP6cs4n/zr
	 8//Iz0ekHjw8RaTrj7Q5s+Dk1idA7iaGqqKAXFTypHT2U9Nt2qizqWnke90EPrf9/KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306855;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=BZzGb19ptTpJUAVA4RAupDJkFtE5Lp2ewzR9UQeTeTc=;
	b=0LnsqUT1hGa5qpujtVPAO1+niQn0AxX4lnrbAu655Y7k84/b4fUrrJ2vo/yUpLy62gEa
	 jnZ9RI4Afc1gXZWr7xN3/Kj+LfioUZtJXaj09qrqZwEAJ4WCdE7XrFqgaAlnWMHZabsPX
	 c4md7CUO4nN7XPF1zrt+05G8CGedxBLO2P9/OmGLttFxz76aVZiMU/W4XCsmsDWuLGKJn
	 bG2MMe6MtKmebC8Nx39t2LKh0q9NvNcesKWj3pGp0hwlBYeT/KGyF/isbFIfpHw6eFIb7
	 keWOM+ZzaLjMXobApi394pm+lZtSTjIW7rSdOFR3210Yfc5wQHZijyY/s3mWUpfybgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OY3C6+d8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BAA5606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:07:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OY3C6+d8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E3041F00919;
	Thu,  3 Dec 2026 14:07:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796306854;
	bh=BZzGb19ptTpJUAVA4RAupDJkFtE5Lp2ewzR9UQeTeTc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=OY3C6+d8QbDBszm55jQRiv2twIB1Nppor0XtHFUZI5D2KrCfk7JdcuHaZ31HM1cN6
	 9/p0ivfb5g9G4bN23m3UgOTZuKDv6Lhe2M9uSN4rkApk4CN8GX9aoYkmMcYzS3d/W5
	 HVm/3TyRQH/xJGVbgFS/a+fe1NUZPs3LQPvsN7p+D3Wqr7uTBdgrOJknUTIa+S410C
	 WDBkwCq1MJFqxXURaKXLHMDiizRJifrfAvHJudL9QsQWDWFATcteHaeZrZzsxw0ksz
	 xOIOb24yhAR3F4QeqTNmzpUx1w5v9BcHxe3D06svXwelo+d0TPzIYv5Lz8NcMKMVwV
	 4pMPXScjG15vg==
From: Maxime Ripard <mripard@kernel.org>
Date: Thu, 03 Dec 2026 15:07:20 +0100
Subject: [PATCH v13 2/9] drm/atomic: Add
 drm_atomic_implements_create_state() helper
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
Message-Id: <20261203-drm-reset-state-flag-v13-2-b09f19f64e64@kernel.org>
References: <20261203-drm-reset-state-flag-v13-0-b09f19f64e64@kernel.org>
In-Reply-To: <20261203-drm-reset-state-flag-v13-0-b09f19f64e64@kernel.org>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, 
 Melissa Wen <melissa.srw@gmail.com>
Cc: Daniel Stone <daniels@collabora.com>, 
 Harry Wentland <harry.wentland@amd.com>, 
 Jocelyn Falempe <jfalempe@redhat.com>, 
 =?utf-8?q?Jonas_=C3=85dahl?= <jadahl@redhat.com>, 
 =?utf-8?q?Michel_D=C3=A4nzer?= <mdaenzer@redhat.com>, 
 Pekka Paalanen <pekka.paalanen@collabora.com>, 
 Sebastian Wick <sebastian.wick@redhat.com>, Simon Ser <contact@emersion.fr>, 
 Victoria Brekenfeld <victoria@system76.com>, 
 Xaver Hugl <xaver.hugl@kde.org>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Maxime Ripard <mripard@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3692; i=mripard@kernel.org;
 h=from:subject:message-id; bh=KShLUu5NBd/N89uoSL+kBe5iPK48E3CeU1yTM4bz7Ww=;
 b=owGbwMvMwCmsHn9OcpHtvjLG02pJDNmC5TMZysz63zHNv/rCc/WCVGt/L2bGkxL/0pye3nig9
 XKf/4uOjqksDMKcDLJiiixPZMJOL29fXOVgv/IHzBxWJrAhXJwCMJHPhxirWbLO/Lj0zWf3gevO
 +m+PHf7dnHJBw3DHSY+tndapa5bsm8S05105u/MtpTLf7FV3HQ+lMjZ8qa6vEhBctUL9oupry5Y
 FaS6cDDs5/9y+0rfy/kXpwksVKfOn29zKmS3NIcl+JEXwYjsA
X-Developer-Key: i=mripard@kernel.org; a=openpgp;
 fpr=BE5675C37E818C8B5764241C254BCFC56BF6CE8D

The atomic reset path will need to create pristine default states from
scratch for every plane, CRTC, and connector. This requires all of them
to implement the atomic_create_state hook.

Introduce a drm_atomic_implements_create_state() helper that iterates
over all planes, CRTCs, and connectors and returns whether they all
provide the hook. Color operations are excluded since they always use
drm_atomic_helper_colorop_create_state() directly.

This will be used both as a precondition before filling a commit with
default states, and to report the device capability to userspace.

Reviewed-by: Daniel Stone <daniels@collabora.com>
Reviewed-by: Thomas Zimmermann <tzimmermann@suse.de>
Signed-off-by: Maxime Ripard <mripard@kernel.org>
---
 drivers/gpu/drm/drm_atomic.c | 49 ++++++++++++++++++++++++++++++++++++++++++++
 include/drm/drm_atomic.h     |  2 ++
 2 files changed, 51 insertions(+)

diff --git a/drivers/gpu/drm/drm_atomic.c b/drivers/gpu/drm/drm_atomic.c
index 1c3fe07b327e..5036beb2762a 100644
--- a/drivers/gpu/drm/drm_atomic.c
+++ b/drivers/gpu/drm/drm_atomic.c
@@ -1657,10 +1657,59 @@ drm_atomic_get_new_bridge_state(const struct drm_atomic_commit *state,
 
 	return drm_priv_to_bridge_state(obj_state);
 }
 EXPORT_SYMBOL(drm_atomic_get_new_bridge_state);
 
+/**
+ * drm_atomic_implements_create_state - check if a device supports creating pristine states
+ * @dev: DRM device
+ *
+ * Check whether every plane, CRTC, and connector in @dev implements the
+ * &drm_plane_funcs.atomic_create_state, &drm_crtc_funcs.atomic_create_state,
+ * and &drm_connector_funcs.atomic_create_state hooks respectively. These hooks
+ * are required to create default states from scratch rather than duplicating
+ * the current state.
+ *
+ * Color operations are not checked because they always use
+ * drm_atomic_helper_colorop_create_state() and do not have a per-driver hook.
+ *
+ * Returns:
+ * True if all objects implement atomic_create_state, false otherwise.
+ */
+bool drm_atomic_implements_create_state(struct drm_device *dev)
+{
+	struct drm_connector_list_iter conn_iter;
+	struct drm_connector *connector;
+	struct drm_plane *plane;
+	struct drm_crtc *crtc;
+
+	/*
+	 * colorops don't have an atomic_create_state hook but
+	 * drm_atomic_helper_colorop_create_state()
+	 */
+
+	drm_for_each_plane(plane, dev)
+		if (!plane->funcs->atomic_create_state)
+			return false;
+
+	drm_for_each_crtc(crtc, dev)
+		if (!crtc->funcs->atomic_create_state)
+			return false;
+
+	drm_connector_list_iter_begin(dev, &conn_iter);
+	drm_for_each_connector_iter(connector, &conn_iter) {
+		if (!connector->funcs->atomic_create_state) {
+			drm_connector_list_iter_end(&conn_iter);
+			return false;
+		}
+	}
+	drm_connector_list_iter_end(&conn_iter);
+
+	return true;
+}
+EXPORT_SYMBOL(drm_atomic_implements_create_state);
+
 /**
  * drm_atomic_add_encoder_bridges - add bridges attached to an encoder
  * @state: atomic state
  * @encoder: DRM encoder
  *
diff --git a/include/drm/drm_atomic.h b/include/drm/drm_atomic.h
index c8d0f18fd0fd..6635999d6fcf 100644
--- a/include/drm/drm_atomic.h
+++ b/include/drm/drm_atomic.h
@@ -700,10 +700,12 @@ int drm_crtc_commit_wait(struct drm_crtc_commit *commit);
 
 struct drm_atomic_commit * __must_check
 drm_atomic_commit_alloc(struct drm_device *dev);
 void drm_atomic_commit_clear(struct drm_atomic_commit *state);
 
+bool drm_atomic_implements_create_state(struct drm_device *dev);
+
 /**
  * drm_atomic_commit_get - acquire a reference to the atomic state
  * @state: The atomic state
  *
  * Returns a new reference to the @state

-- 
2.56.1

