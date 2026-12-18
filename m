Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584510;
	b=eAjvumG7m0kCGeYfAma0duM5TrhKVxuzIqrmchHuvTJGvW9/499Di8zIMtZQD7aDPeej
	 o+LjJaMSmk2FDeENZTMnM+IugIgSQV06p+VqyErF/vaVxqKYV/F+eGiPP3Um1U5UQw6+3
	 mS4J0jqLSlttcnJ+DEpaY/UdLLHZsJo3TWD2aM73yB36DxCR1qBtKlQtztW2rwLw0Y/Rx
	 tkhS86qqL/30Asq+3erYi6+igSIreIU6IAdZkZG0fVMD/L6YWPJYG09C4Wqp+vgDjfj3C
	 do2DLeph0FhX6opKIPZBFNvL8WqCFOh7l0CN/HRgSLKpF1/nTBMiqk/FctLBgpDg1pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584510;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=A6RgIbAS9erAdMrBj7J7wLFdFhvDEYvSBXjzulBsBMY=;
	b=iXbb87lPgoaZWqCBVHfnanRxx7R4CefSAKm/MVvtxz5qUT9Axz2qgViBfUKfQTliNvH4
	 1y7E1KbHnRqWUCn+O7U7HwcilgFMhJQDRUjvzzMrwvM4JnBukNRcaZLjSP4S5UOQukopS
	 Q/RmxFM2SazFoSrZZhTX82hukQ03zv4LrVanptoxO0P2CNXobbNb+srimYeQE3VmlWNxW
	 38xDZpSf+O6A6DWv+xRVT+Qk79joZe8BPO+LXlKAYXDOnEe+ryXHk4m0sQAULG72zCDL0
	 qcQNeNWFtSqHAUY3HdJHO61YR8wNBAQzRohTQyOONfWefEJ+7w1G/6jkcO4dorlOV6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SnF+Z+w8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39C88606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:01:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SnF+Z+w8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4733B1F000DA;
	Fri, 18 Dec 2026 09:01:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797584509;
	bh=A6RgIbAS9erAdMrBj7J7wLFdFhvDEYvSBXjzulBsBMY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=SnF+Z+w87CqgzJi/5w9EpWTTxPLhkbukSV1QMG+7xORcKudx/f64RXqJdgtYTFjKd
	 jclc2VWqzxXtPS0EWZNOXEKMg+8c7KINphsRpLj4MNEKZ3EKIJ79CeJMf3nQGt9lR7
	 VRuqeych9qoTz314njT8RhEfANuOnYKCn10+S0JOT2lk9rbAodc/lbc8K1vpIEKun4
	 ICnmVa4YNNOg9eRQgSKHYGrQjKnYGsdp0Q0vEbWI0wiDgvRww+J2z+zSUIyFGAlrpY
	 aDbBsMfNrsnk/RD6srXdQSH+duh6DnBDU0/moBj4gaaiJQ73OeWQ3MTQt5q3u1/mFU
	 UT6FhyTt7fKLw==
From: Maxime Ripard <mripard@kernel.org>
Date: Fri, 18 Dec 2026 10:01:34 +0100
Subject: [PATCH v15 2/9] drm/atomic: Add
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
Message-Id: <20261218-drm-reset-state-flag-v15-2-3e176d137240@kernel.org>
References: <20261218-drm-reset-state-flag-v15-0-3e176d137240@kernel.org>
In-Reply-To: <20261218-drm-reset-state-flag-v15-0-3e176d137240@kernel.org>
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
 h=from:subject:message-id; bh=rKW8DA98aCEg3NqRoxz5AvHxJ9V5da6fVnqSuTD+Tp8=;
 b=owGbwMvMwCmsHn9OcpHtvjLG02pJDNkq3wpieV8X2bQ8eLFWaurVKOU9+lvXMKXoNTs2LF9qv
 GjehRvTO6ayMAhzMsiKKbI8kQk7vbx9cZWD/cofMHNYmUCGMHBxCsBElFkY63Q42K+WCd5p1EpZ
 uSFg1SJG67Oc3AbPi3OZv4c/cnNNnNNw+2zAGSGTCUu2PzQ4PLWeh7GadVYj2/2AVRaRa+rnvpx
 e9j87eorh6hWn1ig4CnAt7n6lXdx6P2TXdPHv6+et7Yv9K/MUAA==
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
index 61381faf1186..b6f9f2536d63 100644
--- a/drivers/gpu/drm/drm_atomic.c
+++ b/drivers/gpu/drm/drm_atomic.c
@@ -1670,10 +1670,59 @@ drm_atomic_get_new_bridge_state(const struct drm_atomic_commit *state,
 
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
index 6babffaa7733..4d5063141e10 100644
--- a/include/drm/drm_atomic.h
+++ b/include/drm/drm_atomic.h
@@ -705,10 +705,12 @@ int drm_crtc_commit_wait(struct drm_crtc_commit *commit);
 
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

