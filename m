Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797194740;
	b=JZESA1c/LyHLtcEIZiNSMfD5+GSLQiuTG2DXmZd+oIzO+eNOt/Wo9pPoGIWAzfo7Nyu5
	 PWvqfFkqL8FU4wOk2CVK1QiywpwKGKzlqOWl0cxXV5S90STbv/l4OL00DYy/faIOBpVaY
	 pS/ohh3lMlPxiRWnuqNiTPiioNGPmuKBQhrFpBKEtCvK9kL3c1CkX6FUeKR3cFExR6teD
	 5sBjj5Kp6HPwmS4H+71qYsCPsCGZODCjA3KgMFEyGtbL2Pxg+kQcZxR3DSz3B9acLSlLQ
	 REnJgws+C4ZqjHPqertNMaWSAK2h7yr4Qzcw1FdJIr3kC9+iC4pjuXDWPVEgxBb7xHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194740;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=u49IZjH/3601CYaywlyZcbJ9nGoKYEd+sT72xk4WwrI=;
	b=mSZ0/bIh2Q8GImQAc0q69LyRk9OKxvxdeUJ4y1Aj9NluuOWftJZ4kzabA3Us5lz5v4p0
	 gQ3EScvyqmEBAomFIfi8nCe6dRU74hPjw3EBJuYmQ7TK6oCRpTS2yp71z46KVHv/GXWHy
	 EEwY+844AzKbWIdSPa/2CsuAKpym3ZrIbJwdaPaFCWmGSV7lpt2AkE4eWh/yFREFUzP8S
	 CAUYrsEf/xKQkMxck2urKeJsm4GQS32ZBObm0yAD5dGAD2WIPAiLvxI5j6zyNVyX6YBfe
	 jH+sD/wLjKBywpHm6HYhJ/HgpnTDBPZbf8eOUgmIdyBlG6cVdoVAJJbzT09CfUqFOHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LTDYn2+q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A75CF606A6A0
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:45:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LTDYn2+q
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797194740;
	b=AZ8u5WMVys/5SP/gyRvOqn54ISHPfijILqJvyMN89RQkCxMOdFVnnk5Bd6usRfYTp9bN
	 qurhe3jqQjIXfHMnTR8WDNN6yjh3WZBHclTYqNw9lAT+zktR1zpzJpuZFhWwFRi+vsACW
	 0GP/2cIBrA1fuZ3RgdOfsZdDGF8hNSNl8iVM5zsCLgFASdhn94Hpj+SHvlLit7oOlgMkI
	 Pl+KAawXGfpgXU+U1NDom/TNpVulZiZkV/zv8VMShYUWPE8idhTDc8MWcWgmBDddAZ9Jt
	 st8sKcf08Cj39EH8scF/XphIMjGokpg+XONBdcLl+hcIlq+3ISjGHoufug60kdEDI4A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797194740;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=u49IZjH/3601CYaywlyZcbJ9nGoKYEd+sT72xk4WwrI=;
	b=oloGJHdEePVkan8k4v7VEOjqo3LrR1yvfMiToy2Ml5fDNRMxMlYEV4cDcNILim0cOAN2
	 GDrvkZMc1FXYsGUHqVRDghkG8EbQJBRaudcz2t65FEjAjQLtI6dDLdRNE18iCscjkFNbN
	 /pTrkvdbVxDUGQ/cbk6J5fLD/9w8SSCW5OjmSEEvAS+1vlgDAyQuOdmbq77a30Y3P3y8r
	 tEgn3yUja8JYiLD7bhOGqBeL++CVlw9Znhr03VOSc12I7qIMRAuChuatZnI3aSYkLF7l8
	 vufrPEOv1LcVjNG8wY5YXJj2BXtgVTdBPT68IxNPiuU2hKE5Cyw6YSPsJXBoONe8mmA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F38101F01568;
	Sun, 13 Dec 2026 20:45:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797194740;
	bh=u49IZjH/3601CYaywlyZcbJ9nGoKYEd+sT72xk4WwrI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LTDYn2+qfYqglnDQTcwlCE/Pi0sv4cD7xiEEGRErcG0Sdlh9RynPMTmQkcl9s1A8e
	 hyyfm699gf27te01lG+LFFUWWwbey3keS8prM8fa2oS/Ta61Rr0tkGQ8dt06RiefbU
	 aUcnic0z50L3kwOSdqP/Fdmux7Cdsua2BVc4OUCAe+d53NEXnSqRlXzWP4RAQYux0y
	 V2EGp/NaCsmTNegl6RWODQXcSgHGKjxDXE8IDnStTeyxmRc36vKGqdAXga1SybQApr
	 vrNyvbgGO63Yt5UMejv9a/dHSHTSAjy1PmirCyh4k6gcOQm8g2ROoZjVznJ1DjrFDT
	 iK+0wPPOCZ2rw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 66993536CE;
	Sun, 13 Dec 2026 20:45:38 +0000 (UTC)
From: Hugo Sales via B4 Relay <devnull+hugo.hsal.es@kernel.org>
Date: Sun, 13 Dec 2026 20:45:40 +0000
Subject: [PATCH 6/9] drm/tests: Hold mode_config.mutex for
 drm_connector_pick_cmdline_mode()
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
Message-Id: <20261213-drm-connector-modes-lockdep-v1-6-3d30b2915dfa@hsal.es>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1739; i=hugo@hsal.es;
 h=from:subject:message-id;
 bh=Ut58d+JFx/v/0e313cngVToZRdQtNh5IG1vISQpyZc8=;
 b=owJ4nJvAy8zAJVbLU7f+5A3TBYyn1ZIYsuWZ3y/v4J/yyIj7Gotvpe2inI6tlblGE87fF1/wt
 nTXDN8PR853lLIwiHExyIopsuje8GRgmTh5Zk7R8yUwc1iZQIYwcHEKwESqKxn+57EFM0fNX117
 nPeRhf7Z5lDbdxV6CaJeKVN37NQL5J03i5Fhq8T+RZLya/95+a7ryCtL+1N0YVmfftwLNhXd90o
 zbl5nBQDc/kh5
X-Developer-Key: i=hugo@hsal.es; a=openpgp;
 fpr=193D095149CF7E8737B39064D912B0DB205A91C1
X-Endpoint-Received: by B4 Relay for hugo@hsal.es/default with auth_id=1417
X-Original-From: Hugo Sales <hugo@hsal.es>
Reply-To: hugo@hsal.es
Content-Transfer-Encoding: 7bit

From: Hugo Sales <hugo@hsal.es>

The cmdline tests drop mode_config.mutex before
drm_connector_pick_cmdline_mode() reads connector->modes. Hold the lock
until it picks the mode, so the assert a later patch adds doesn't fire

Signed-off-by: Hugo Sales <hugo@hsal.es>
---
Without this, drm_test_pick_cmdline_res_1920_1080_60 and the four
drm_test_pick_cmdline_named cases warn under CONFIG_PROVE_LOCKING
---
 drivers/gpu/drm/tests/drm_client_modeset_test.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/tests/drm_client_modeset_test.c b/drivers/gpu/drm/tests/drm_client_modeset_test.c
index ec58fe064d86..63fbcc6b9af7 100644
--- a/drivers/gpu/drm/tests/drm_client_modeset_test.c
+++ b/drivers/gpu/drm/tests/drm_client_modeset_test.c
@@ -109,10 +109,9 @@ static void drm_test_pick_cmdline_res_1920_1080_60(struct kunit *test)
 
 	mutex_lock(&drm->mode_config.mutex);
 	ret = drm_helper_probe_single_connector_modes(connector, 1920, 1080);
+	mode = drm_connector_pick_cmdline_mode(connector);
 	mutex_unlock(&drm->mode_config.mutex);
 	KUNIT_ASSERT_GT(test, ret, 0);
-
-	mode = drm_connector_pick_cmdline_mode(connector);
 	KUNIT_ASSERT_NOT_NULL(test, mode);
 
 	KUNIT_EXPECT_TRUE(test, drm_mode_equal(expected_mode, mode));
@@ -148,10 +147,9 @@ static void drm_test_pick_cmdline_named(struct kunit *test)
 
 	mutex_lock(&drm->mode_config.mutex);
 	ret = drm_helper_probe_single_connector_modes(connector, 1920, 1080);
+	mode = drm_connector_pick_cmdline_mode(connector);
 	mutex_unlock(&drm->mode_config.mutex);
 	KUNIT_ASSERT_GT(test, ret, 0);
-
-	mode = drm_connector_pick_cmdline_mode(connector);
 	KUNIT_ASSERT_NOT_NULL(test, mode);
 
 	expected_mode = params->func(drm);

-- 
2.56.0


