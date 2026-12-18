Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584507;
	b=YTAi3/gmAuMqtmN9tEcoZA48ExluDJbJfwY0BqWG0xQZfiamVApJ4eBKVXmRE06ohr8Q
	 OHfekGklIidfQ8Tqbx5DpJ2Ms+aPUNleZQVFS6MlyhBBv+Yj021ZtMqBCEuB9xxUCj0z6
	 lJDfGsmiEktyXnfkT4Av4gl3QKZqoi2RYHggb3LN/iHBI7Rmj4LK3li0+U2uySw4hRQMF
	 PDJVLy2195ZwHDFqFrYo4PfJ7Kel5J4NkSVZYzsj5+yhJaS/aWlg4x3cOsN/dZn1Np2Ja
	 /cpkIlG8VeTjjLnBqzxiJFbCkkHXgoYHbPUEiqV1PGrvoEL8nE1/oYqiIUjcVFPuyPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584507;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=eS5aaadA4nVg88bV78NSbyXZzKMSQ2Rc0NQ1diu5/Y0=;
	b=Gw80yQqbkK/vCC7EiCb2EJDqxQ2Wtyxcl+iAw15ff379QfsCrr8tu1Duvb8Ydq3iauCn
	 M0QS7yPHWOIqyDboA1CTnGQn8di9EwR0cImSsDB+VExFK29rId+dS3yyGvdn+97B1VguR
	 8d4M9Jj2Txtuj42fv/9q4k5pJ6RZcH3KyBmayMpj6YG2/Z69W2oEDNzDBC9VXg23kqTDx
	 P14fsbzOyRuB9VLDUGnx0Am5WE+vbcIq8iDTO416g6q+G5xNA9ON64nkIxE6GkipQltV8
	 ORIkJPHyEPI/mIqQpftErAYcYJvnoNCVvH5PY+iXcO10E+9V5KPYPr2+TnspvOrWCsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="B4GqWKr/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE8DA606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:01:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B4GqWKr/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EBED1F000DA;
	Fri, 18 Dec 2026 09:01:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797584506;
	bh=eS5aaadA4nVg88bV78NSbyXZzKMSQ2Rc0NQ1diu5/Y0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=B4GqWKr/RZJKcX5b9FK6yxwljFYuc07/FP4SyxiTSTqx4UpDcqGFF+dx8M8VxO8bH
	 ywCr3/+RYqs39hDNLETHtyJBsKRG+GcQjoL//An1it21533Pl6+MfjxXqV/L7MkCp4
	 7zF8/e+1M18WbYecPyioHl1pvuS5rKsYLaVj5JQQT8lAPJj55cOfVGaiK9+pzZrcJF
	 Fb4CKg4zpNUTsTnQSBlt3fGDh8RpAkW0XBs9sH6QQaqGw6uRIC2eATmr0BJ9OX5aRA
	 aNJJYgp0nPk9FKmxuzn+ZRnb6QhB3jhcGRnCEaqSiBgVjfcZGppjxZi9KHEvZqI7Sw
	 3s2xPWPKkO1IA==
From: Maxime Ripard <mripard@kernel.org>
Date: Fri, 18 Dec 2026 10:01:33 +0100
Subject: [PATCH v15 1/9] drm/lease: Add a helper to tell whether a lease
 was revoked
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
Message-Id: <20261218-drm-reset-state-flag-v15-1-3e176d137240@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3971; i=mripard@kernel.org;
 h=from:subject:message-id; bh=WeYab8EzP5zS4BUPAWgl7rPTtjtsaGhH4cTWZkhMUiE=;
 b=owGbwMvMwCmsHn9OcpHtvjLG02pJDNkq3wr2ec160SFidencxt/eXSLX2XdeXuRkNSPD8M+Mr
 emhlxOFOqayMAhzMsiKKbI8kQk7vbx9cZWD/cofMHNYmUCGMHBxCsBEXh5kbNhef2BF9j471+Yp
 WW2vevLPB+VpZfsmqa3cEzghaOaKhbv2p///ZZH8+fyZZl3l6uX9OxjrK3pL5DZe/5HyyoUtfbZ
 0Ta4DQ0qC23m/lV7r7q1Y+i7h09Zvelt1uRd8PJG3kun9dR01AA==
X-Developer-Key: i=mripard@kernel.org; a=openpgp;
 fpr=BE5675C37E818C8B5764241C254BCFC56BF6CE8D

drm_lease_held() only answers whether a given object is part of a lease,
and the answer can change from one call to the next. Code that needs to
look at several objects in a row has no way to tell whether the lease it
has been checking against is still around by the time it is done.

Add a helper reporting whether a lease has been revoked, so that such
code can bail out instead of acting on a lease that went away.

Reviewed-by: Thomas Zimmermann <tzimmermann@suse.de>
Signed-off-by: Maxime Ripard <mripard@kernel.org>
---
 drivers/gpu/drm/drm_lease.c | 29 +++++++++++++++++++++++++++++
 include/drm/drm_auth.h      | 11 +++++++++++
 include/drm/drm_lease.h     |  2 ++
 3 files changed, 42 insertions(+)

diff --git a/drivers/gpu/drm/drm_lease.c b/drivers/gpu/drm/drm_lease.c
index 5d2cf724cbd7..c3047934b81e 100644
--- a/drivers/gpu/drm/drm_lease.c
+++ b/drivers/gpu/drm/drm_lease.c
@@ -145,10 +145,37 @@ bool drm_lease_held(struct drm_file *file_priv, int id)
 out:
 	drm_master_put(&master);
 	return ret;
 }
 
+/*
+ * Checks whether the file is a lessee whose lease has been revoked. A
+ * lease is always revoked as a whole, but empty leases can also be
+ * created on purpose, so the revocation is tracked explicitly in
+ * drm_master rather than inferred from an empty lease.
+ */
+bool drm_lease_revoked(struct drm_file *file_priv)
+{
+	struct drm_master *master;
+	bool ret = false;
+
+	if (!file_priv)
+		return false;
+
+	master = drm_file_get_master(file_priv);
+	if (!master)
+		return false;
+
+	if (master->lessor) {
+		scoped_guard(mutex, &master->dev->mode_config.idr_mutex)
+			ret = master->lease_revoked;
+	}
+
+	drm_master_put(&master);
+	return ret;
+}
+
 /*
  * Given a bitmask of crtcs to check, reconstructs a crtc mask based on the
  * crtcs which are visible through the specified file.
  */
 uint32_t drm_lease_filter_crtcs(struct drm_file *file_priv, uint32_t crtcs_in)
@@ -315,10 +342,12 @@ static void _drm_lease_revoke(struct drm_master *top)
 
 		/* Evacuate the lease */
 		idr_for_each_entry(&master->leases, entry, object)
 			idr_remove(&master->leases, object);
 
+		master->lease_revoked = true;
+
 		/* Depth-first list walk */
 
 		/* Down */
 		if (!list_empty(&master->lessees)) {
 			master = list_first_entry(&master->lessees, struct drm_master, lessee_list);
diff --git a/include/drm/drm_auth.h b/include/drm/drm_auth.h
index 50131383ed81..36c55e1de422 100644
--- a/include/drm/drm_auth.h
+++ b/include/drm/drm_auth.h
@@ -118,10 +118,21 @@ struct drm_master {
 	 * Objects are leased all together in drm_lease_create(), and are
 	 * removed all together when the lease is revoked.
 	 */
 	struct idr leases;
 
+	/**
+	 * @lease_revoked:
+	 *
+	 * Whether the lease of this drm_master has been revoked. Since empty
+	 * leases can be created on purpose, an empty @leases doesn't imply a
+	 * revocation, so it has to be tracked explicitly. Never cleared once
+	 * set: a revoked master cannot be leased anything again. Protected by
+	 * &drm_device.mode_config's &drm_mode_config.idr_mutex.
+	 */
+	bool lease_revoked;
+
 	/**
 	 * @lessee_idr:
 	 *
 	 * All lessees under this owner (only used where @lessor is NULL).
 	 * Protected by &drm_device.mode_config's &drm_mode_config.idr_mutex.
diff --git a/include/drm/drm_lease.h b/include/drm/drm_lease.h
index 53545b4ca9ef..03f7ea36c37c 100644
--- a/include/drm/drm_lease.h
+++ b/include/drm/drm_lease.h
@@ -18,10 +18,12 @@ void drm_lease_destroy(struct drm_master *lessee);
 
 bool drm_lease_held(struct drm_file *file_priv, int id);
 
 bool _drm_lease_held(struct drm_file *file_priv, int id);
 
+bool drm_lease_revoked(struct drm_file *file_priv);
+
 void drm_lease_revoke(struct drm_master *master);
 
 uint32_t drm_lease_filter_crtcs(struct drm_file *file_priv, uint32_t crtcs);
 
 int drm_mode_create_lease_ioctl(struct drm_device *dev,

-- 
2.56.1

