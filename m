Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339535;
	b=w7imxlYv9sz7PzZYh/ZzYD1Bb6kElWNLtw+U5VtomorhW0tOHA590UIkAI8kbhPZ1uFy
	 1hl321vfeS9pnTQdS+Cxeug2q8w9AKLiPfQQlpUzk5iO/fa69/KV2qaYYCtzacYvCvRfp
	 eiqX+dh18E615/Oqw5wDPQJgu+FsTHgwFpXRmH8Bmylz2CLT5P9yppnGnkYKl3EBN8Wxi
	 snJsvR6IFKkLDyI8VNH3fwdiFH7Owz9UV0Z76xClMG87E1LyaWTVdF8nKaoT0/nC0H2rO
	 y5pVQY1kdjNSFhy1t1yB48rT9LFp59jbwg4QwM+IuxKmvsKc7Ht5uhzFdEvHvZYpwNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339535;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=A6RgIbAS9erAdMrBj7J7wLFdFhvDEYvSBXjzulBsBMY=;
	b=JpFdKK89mzythnrGbq7xgcxCHm4hzrLmhZsJziec80rD5YDToy/jbewJMNhYvu3Gd7Rk
	 RNzvHH1tscPX8gI6yvHM9K4YyB8G++m4rCxcyx1FrXyAKOwXvbsjDKk8CsLhdDEoMsoiO
	 TYVmx4QhzN9LMVGIrOHTKB6dySVe5iMBBdUyvbWpsX4ZJ0ITlChmpjjJ0xHTeGoxb00eV
	 i344c8RJGq8JA4QpDd3Y7k2J82YKEc5h1J5vtiCQkYIRYsgyF1r70LwHeJMVILl8EO02Q
	 TCJRE8KtQ5r+7NbAsu5n3AIo5bqt/cJgWiT2sESbhg79Sg0aFIWBnRLv38ELFnN0/OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RalJChMq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77EF6606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:58:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RalJChMq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 993C11F01564;
	Tue, 15 Dec 2026 12:58:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797339535;
	bh=A6RgIbAS9erAdMrBj7J7wLFdFhvDEYvSBXjzulBsBMY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=RalJChMqHgydDRK5WzThv0FWZGhbVNzZrca54eSevJ8hNQ7oLF479UyxHSQPE9+73
	 FIs0iN8c4zKt2LSp80KAjdQ1NMonAJKm/IHllI7Mp2eDd5WdMAyEd8jJfUopGh2VHV
	 pLNEsNOdhjdxNUb9nk3ww16zLxNoqSrR4rs0trUT9sCEh1PsWjrm01k8FeYGHdOBos
	 aoEFFkJH98N6bUqnkP2v8deighuZu5SfYuPZHs3meP+QxYI8oGvLUWKaa+PWZ5BquR
	 R+Dj1j04XP4/6jZEjiGXGYZTM8I7Bsi2yCYGjnfO/sZP+SpMzgitiW0mVjgUASwtEQ
	 KcAA+s9tf6wjQ==
From: Maxime Ripard <mripard@kernel.org>
Date: Tue, 15 Dec 2026 13:58:37 +0100
Subject: [PATCH v14 02/10] drm/atomic: Add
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
Message-Id: <20261215-drm-reset-state-flag-v14-2-40835a6ec943@kernel.org>
References: <20261215-drm-reset-state-flag-v14-0-40835a6ec943@kernel.org>
In-Reply-To: <20261215-drm-reset-state-flag-v14-0-40835a6ec943@kernel.org>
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
 b=owGbwMvMwCmsHn9OcpHtvjLG02pJDNmKlg274rzrNpYYK7ydeWTlBkkH1YnnvsxrWv14bzn73
 JYasyfHOqayMAhzMsiKKbI8kQk7vbx9cZWD/cofMHNYmUCGMHBxCsBEQkoYGxoXvPrzQj/drUKn
 QnrqyiyxVT82WOZsDc2Suvt5xpNG0y3rfs+caxgoXhW5dbvjZPkZexgbNjt4vZaWVFx75c+yYwe
 2zHARPfbHLKT91qGN9rIL62fLfuLRDdtf9Vli90r1fEvrEFYNAA==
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

