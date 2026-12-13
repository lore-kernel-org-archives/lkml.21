Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797194740;
	b=y2ykDDffAA2mgvkN9rEBozCl/hnkeSGtb42bbQxwyQP7EyfeH00kOiMBAr7UvofdAGbH
	 7xVRS5l/VivNRRUN/oMn8X+WXh7Wibjn9Dn/j3sUFQEIl2Y+2aZgiyHVkRyD70Hyv4Q6G
	 jCdiTBsi5tiiv2Bnk10BP6IfBikbJcYWG9y0Mo0S62WLKG8It1ZsNxJkjYW/h0ggGncEq
	 0haUt0rgiaFdmmOeZXCjjBSn3dTdK1Suq6Nf0zPdRwU8YnMK0VSwTTZpZG0DxRj1SGWRo
	 /j8vf+V82Gz2l76VX/AnqPCrGBGG2+Iqf65rwNpU9iY7gnLTS1zNOqKrPiBmabPyd6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194740;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vi8cGxpPVOQT+UxVzeLGYaqdv7s3EN242aDF2PwWk3Q=;
	b=UUV+35oyDl5PinRcYZ+Ucxkloa9Kq1kWVSi9yr6IztvP5VrTG/TA8vD+F26icChOyIHy
	 uVMDhYswHU4Eg1J7MrLoBzJhxjimfPAAcnfyjNsowsEMNaKegfLNes5DsF+8gpdc8YFfT
	 +OpYyu3rBD3YB8vx3Vlk26puXGJTwl/9jNW0YCeJMQ/Zpnmzlbz7D9BmDr0QVmwtmNpEq
	 i+SMp9a9iekiZh8rek9ttSg7W6sJtjwAyV5PDa/YML5OSyPuEfcr+o1mHPgQZc3pKxs+K
	 Khw9QUCLIpnxGVMFWKMwqBnKSPvnkpTHUNm/q8sJIVrRp2saV5OUKWv91osw4QBhMRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+2IEvVa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED315606A687
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:45:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+2IEvVa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797194739;
	b=ee9OEiy1sxzizGpBxIezriXeeZBTjBYXZObr9XSNfXwmnwAlYlQ+Isn+2Y3uXv6IGN07
	 3yr8IbjKum+z3uEhugKHUEmHCFH8EuucY8zcSAcJR3/UrFm5RSyVNxgaw6Vz4i682x+ZW
	 wrSe7Jnjatte1sXb5UUERPK9hYyQTz8PXwFTNw1/tRHrQtnZZ5iG80T5CWLBtoI653991
	 /hAeI9uKL5+XywIKnP+Vi1e0DWkdBtND7jQ9QFRySr4tIjesL9SfY4U7k3UTu8MBXk/LM
	 tTypkK4lWDcRLIbPQDGRCpaXF9Wd8aLE3zPb+QD3DAIzneh1HxZQ+uqQN+8DOQeOX+g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797194739;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vi8cGxpPVOQT+UxVzeLGYaqdv7s3EN242aDF2PwWk3Q=;
	b=OxZYDK6yifB6njr8Rz2WuRY4Bt1qedw2EFqp0748KLfhIboXyVpNA6VKntI0aFJxW65F
	 SBmJyaLEJ++wq/4haQ8uGYeoQEIPFTVEe8/WabjZ+Fq+goBexiLtLoD4oAh1fNFncfI0q
	 m+Wcjd6z4qpSrJjX5my2Tbjo9oKv8mgEI2m62LFef4IJW3gZQ+B6jCX+gm5f8aL/RNhIb
	 A17yyTut0Rbs/qJF/U2XSSnFBXd8Hhi2XhKb0ce3AvFVN4ibjCzNQfC1KzEXqf06bTFP/
	 Ru+iYAAPgidWdWMgumlKhv2X9+RhmTfBaX2wbxJUdyKIKAleufyyqMvqbPgT6jLw2Kw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F0BF01F01567;
	Sun, 13 Dec 2026 20:45:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797194739;
	bh=vi8cGxpPVOQT+UxVzeLGYaqdv7s3EN242aDF2PwWk3Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=M+2IEvVaTYruwj8wkzwCOg9dSMg99VmqQfN8zU3zCCjTWMs9sw2mptB2mtQeJHhc0
	 FtM2PHEeciPJ11k8U3mIRp6j5wuVIL4XfK9eTJba66Z4bssq88GPYLZw1kL2SneVQM
	 fBwjetT2UUyBA1Fvo1l7zc9UfLENx0uacpxyyrkoxv+hTyLJMMegTbsRU5UIKp0Wek
	 g57+UfiAaFuGKpIplNUYSgz98pO0hBzuD/zs+ECiZ9J/KEVcdahCxF1GoB0hCmDuun
	 k9yWdspeNFXiQxg3dKCj1IPW93D8pf28ErDwXSCsYq8qgKKmL24vPwv2vNDhA2My7Y
	 WZ6a5fOAOb5cQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 300B5536CA;
	Sun, 13 Dec 2026 20:45:38 +0000 (UTC)
From: Hugo Sales via B4 Relay <devnull+hugo.hsal.es@kernel.org>
Date: Sun, 13 Dec 2026 20:45:39 +0000
Subject: [PATCH 5/9] drm/modes: Use drm_connector_for_each_mode() in
 drm_connector_list_update()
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
Message-Id: <20261213-drm-connector-modes-lockdep-v1-5-3d30b2915dfa@hsal.es>
References: <20261213-drm-connector-modes-lockdep-v1-0-3d30b2915dfa@hsal.es>
In-Reply-To: <20261213-drm-connector-modes-lockdep-v1-0-3d30b2915dfa@hsal.es>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, 
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
 =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>, 
 Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>, 
 Kyungmin Park <kyungmin.park@samsung.com>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Yannick Fertre <yannick.fertre@foss.st.com>, 
 Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>, 
 Philippe Cornu <philippe.cornu@foss.st.com>, 
 Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, 
 Alex Deucher <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org, 
 Hugo Sales <hugo@hsal.es>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=826; i=hugo@hsal.es;
 h=from:subject:message-id;
 bh=NtkBoHPhuxDAY2caKAkG42KbMBefQbB5IjT2pES1Veg=;
 b=owJ4nJvAy8zAJVbLU7f+5A3TBYyn1ZIYsuWZ37uxV8ZdW/G/tixVt2Xauedr9jYvebX2b7rGL
 Mejp8sTnxZ0lLIwiHExyIopsuje8GRgmTh5Zk7R8yUwc1iZQIYwcHEKwEROmzMyHEmtsfhbqRSx
 Q6yXfW/4K4HWlT4WSlpnL9zYoioSU7mljOGf6jfGVsnv9ztdHut3FqV7LQtb/zJ00/ENeQfMpJ5
 OUnLjBADsbUsc
X-Developer-Key: i=hugo@hsal.es; a=openpgp;
 fpr=193D095149CF7E8737B39064D912B0DB205A91C1
X-Endpoint-Received: by B4 Relay for hugo@hsal.es/default with auth_id=1417
X-Original-From: Hugo Sales <hugo@hsal.es>
Reply-To: hugo@hsal.es
Content-Transfer-Encoding: 7bit

From: Hugo Sales <hugo@hsal.es>

drm_connector_list_update() runs under mode_config.mutex. Walk
connector->modes with drm_connector_for_each_mode() so the loop
asserts it

Signed-off-by: Hugo Sales <hugo@hsal.es>
---
 drivers/gpu/drm/drm_modes.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/drm_modes.c b/drivers/gpu/drm/drm_modes.c
index e1eed13a8e94..365d52539d5c 100644
--- a/drivers/gpu/drm/drm_modes.c
+++ b/drivers/gpu/drm/drm_modes.c
@@ -1918,7 +1918,7 @@ void drm_connector_list_update(struct drm_connector *connector)
 		bool found_it = false;
 
 		/* go through current modes checking for the new probed mode */
-		list_for_each_entry(mode, &connector->modes, head) {
+		drm_connector_for_each_mode(mode, connector) {
 			if (!drm_mode_equal(pmode, mode))
 				continue;
 

-- 
2.56.0


