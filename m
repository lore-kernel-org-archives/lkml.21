Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797194740;
	b=UVhCi0fB/t+nuiIgimSuipuE+loiARDrdPlL44X/5UQ0+0jBrzNGoV3bA/3s3eYJDJRF
	 Pma59j0p9jVd8YaU26lPocpUPMApVXIs5NaqPfl+AWZXsqGl3eD7lI4tHJKw0HTq1AeNE
	 n81ngEGTV1c1XaeQmlVxmZQiCDdmwzhaMSb+ccaF9zWiYIAHQuR12HLXfpTgaYHCyp2x5
	 R4FlqXv9n15xsBDdyB5qEC8oJGJEd357fyxEcg1r50QgFTDc8jGlFBQ7HiQvCcWpfZAtx
	 awonPIUq9Ngw089cBX1tnSZuTwsaujglszAJU+DEsbPjpnbOj84HXFGzz6FkG2/zP7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194740;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aO5PGxGC0JwAIA1obVYX5HahGKbpyfEGot39oAprxTg=;
	b=xhzuxW4eFYvuGyI/KMQZVnDxmywNwyt0dDU56bC8ZUabCAmgOLkfglA1EIAZC5xBrqBA
	 FNQu8kK/qpmPSX1ifVh8sCVnTwI6Q8rPKBFd+SGLpxdxwrosDQekfJlo2zfs0xs7v/sGo
	 zky7khzfNRtimqFlaBHCDbwsVE5KExUYwJQX3pUvE+T8evh/1kAJVGaED2O6k8Sq8Bv96
	 SPLCFsZNOP04TrH+3xLUgKLIuDq1ACRMaEjbjXI0VOwRIm2O2Omqjew9I6WiC2FW4t2Dw
	 tfN3ys0gjACZ93ng8Bpx7B/MvHKYlLpid7olad3uUrsD2eMeIgtJyTSWWOrmjM8CVaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AmnvZDXS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B08EA606A6A1
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:45:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AmnvZDXS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797194740;
	b=3LVwF5ok7th7bozcmDQfqttoOtI2prAjyO396Hu++KE+GqigmWXLFX82uF8S48CQGRPH
	 HWfEzlLlQjYmVCBnvGRW7mByuHChzAWp9GDbKsMR8znR/TmDOXxSBHaMXNTDCmnb9SVJv
	 5WVlnBcDrGufkpRmaV3iDNuqc8qGMU5AcSUKbmtbxeYe2whF2BmaPAe9fgdRveOiOAOyU
	 r8ErNBrPyb37ekGAPnvariqB8YqYRaHtdEB2jVcIrdKL8YUVH653lPmB2cWCGS6WTPFc+
	 1IScIwy03GGiWkiGhVna+EyNI/XuCu5UOtWkJzB5G1ymv08bUSMqGvv/9pHoON7nAJQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797194740;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aO5PGxGC0JwAIA1obVYX5HahGKbpyfEGot39oAprxTg=;
	b=AzaH6u0VnYj5QKwcfk2V1QrCmi8bYB0hvhIuIWmWfvfOiRyuoNHt+Oiv/Quk00ef0yeg
	 FKxqNp6W2I1TxUkCY6Sfi4RtF+02QJNH4VCA1MKOnDU1D6icfvFNajhN5Q1LxYnhQQhjb
	 A3ArihSZcc/ZgHmJ3Id9z+s0lKxtiYClwRGkBiGOr4Y1JAe+gMBxQEwxtF0Z67Hyiyjzq
	 pdcWpEtLdfbiHemS+IopxxLYznUC0yreypL2Ghoht/4tyCufRVAPbqaiuWI6krt1BVDlC
	 gVNr7Lp/CmmqpCW9AHXiXU8Oulhs3/RZaxrqxKUz/4Al878D92C0OQP5LFgbNJRxqyg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 94CC71F01563;
	Sun, 13 Dec 2026 20:45:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797194740;
	bh=aO5PGxGC0JwAIA1obVYX5HahGKbpyfEGot39oAprxTg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AmnvZDXSuls/ODwN6NkvxORWWtOlJQiy5hK81G6PZ4fqBSFZfXyYMTndqTdonZg4G
	 e4eKBvrA1p7x2roOT8i8RBVXtMpRyquAxFYCkPqQZntWSOjdaZU3lK/WAMj8jNjqeg
	 3DdQbQurSb5Q1sCjsQ1hBffwbf3gjIzVu/1J3PHJZXXJw1kxxfdVpqhgffkcbNESNd
	 gLgGKUWbI4UjlKN8sVZtRm4jcSO9FjekebIgQfoIWF1ym3/Tsj6e1bYS638fMtDQCy
	 oE/XhQzrbsoWzKI5jYryxyOymMelB3qoyHyGDW5WKVd0AVVG1SDj67/0uO2svUe9P3
	 dvVkc0JLrBQoA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 11B0C536D9;
	Sun, 13 Dec 2026 20:45:39 +0000 (UTC)
From: Hugo Sales via B4 Relay <devnull+hugo.hsal.es@kernel.org>
Date: Sun, 13 Dec 2026 20:45:43 +0000
Subject: [PATCH 9/9] drm/tests: Use drm_connector_for_each_mode() in the
 HDMI state helper tests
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
Message-Id: <20261213-drm-connector-modes-lockdep-v1-9-3d30b2915dfa@hsal.es>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1862; i=hugo@hsal.es;
 h=from:subject:message-id;
 bh=YSr/JUDj2B03NCZJPSb6lLmgRKYEGvSQrjmiYK/1+Mc=;
 b=owJ4nJvAy8zAJVbLU7f+5A3TBYyn1ZIYsuWZ38ed2JHvk72zsyLyXs1+Fmsz6wd/J05Zr9Byd
 V426xb1k5s6SlkYxLgYZMUUWXRveDKwTJw8M6fo+RKYOaxMIEMYuDgFYCIOIgz/Q6NVLVcpMmxh
 VRW83qxU+rjKKkvZoozp2M6dHP4mark6DP8T6m1fcKo6Z+nscNgzudvAUPnen3UNs8PD0w2iVjg
 ISvIDADFbQz8=
X-Developer-Key: i=hugo@hsal.es; a=openpgp;
 fpr=193D095149CF7E8737B39064D912B0DB205A91C1
X-Endpoint-Received: by B4 Relay for hugo@hsal.es/default with auth_id=1417
X-Original-From: Hugo Sales <hugo@hsal.es>
Reply-To: hugo@hsal.es
Content-Transfer-Encoding: 7bit

From: Hugo Sales <hugo@hsal.es>

The mode lookup helpers take mode_config.mutex before they walk
connector->modes. Use drm_connector_for_each_mode() so the loops
assert it

Signed-off-by: Hugo Sales <hugo@hsal.es>
---
 drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c b/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c
index acfa0932a6dc..b1d24ce4a0c3 100644
--- a/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c
+++ b/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c
@@ -52,7 +52,7 @@ static struct drm_display_mode *find_preferred_mode(struct drm_connector *connec
 
 	mutex_lock(&drm->mode_config.mutex);
 	preferred = list_first_entry_or_null(&connector->modes, struct drm_display_mode, head);
-	list_for_each_entry(mode, &connector->modes, head)
+	drm_connector_for_each_mode(mode, connector)
 		if (mode->type & DRM_MODE_TYPE_PREFERRED)
 			preferred = mode;
 	mutex_unlock(&drm->mode_config.mutex);
@@ -66,7 +66,7 @@ static struct drm_display_mode *find_420_only_mode(struct drm_connector *connect
 	struct drm_display_mode *mode;
 
 	mutex_lock(&drm->mode_config.mutex);
-	list_for_each_entry(mode, &connector->modes, head) {
+	drm_connector_for_each_mode(mode, connector) {
 		if (drm_mode_is_420_only(&connector->display_info, mode)) {
 			mutex_unlock(&drm->mode_config.mutex);
 			return mode;
@@ -83,7 +83,7 @@ static struct drm_display_mode *find_420_also_mode(struct drm_connector *connect
 	struct drm_display_mode *mode;
 
 	mutex_lock(&drm->mode_config.mutex);
-	list_for_each_entry(mode, &connector->modes, head) {
+	drm_connector_for_each_mode(mode, connector) {
 		if (drm_mode_is_420_also(&connector->display_info, mode)) {
 			mutex_unlock(&drm->mode_config.mutex);
 			return mode;

-- 
2.56.0


