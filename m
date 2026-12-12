Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087945;
	b=2rZo9N1PN57srMU4pYRUr291dsoig6bAFOFOyi/Wt1b1D2vTmplUdFdKZoAZs4MjgRaF
	 OlOmmsNr7AyfL2x74ayoGZygvFbCosFfwgoLgiPVR3dq0lcVtJOaP1YFPFZW9CKo4eMo4
	 VuuRccAmOwLBYy4mbQ74MptG3xVkujjU3yq793x6dxyipR1r0Atdq0NPp/DkSHDgOnkpG
	 ysdcor3ElnrwYToxH0LxyYp4x3Icd5NRDZ3fVHbA1pCRwrjlycQzjNshkp0euKH7SAAfY
	 cgS4nQBvDiFKDEBt29bgAvpzUkJF1m647eY+oxgBuWwPPqJx5hpucrBta9f6FtDzGtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087945;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=eGSabHinswlPJpSiigpMkC648hjzkgNwyrO4deI4nVw=;
	b=FYfdAEWOnfDrmirUmK+jRZNihQ0ppnlnZqBs2x/eXPjd/7hI2RT4+NudfWIW8WnTJab9
	 0c7O9XuGSf5WGF5zlClbrgWStSBDPb5T768RrAWTHejKm+5/vW3SWN1NgmB5O3F0dMiMP
	 SGAIfbn8zKuGlqqnNBBEWVXpn+04Zy+D7VUlZq1zhpQQHcV7iKiTEDHHZSpDrSHFHqG73
	 AU+gUDmfj/lT9xRMWxFSNtmzQkTNOkrr7cpLf17W0fx4Au8QvjkpxH1PVUPzqPQm2Niha
	 a8nBgyuF0ADskuVej+dEdo5/vCWZVcqQgE8kXxHkyovfydiO8/S7T8bO/2o6hR7iFQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b="fb67/8GE";
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E290606A33E
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E290606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=fb67/8GE
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70b06c765;
	Sat, 12 Dec 2026 23:05:41 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: dri-devel@lists.freedesktop.org,
	linux-amlogic@lists.infradead.org,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/meson: encoder_cvbs: assign priv before drm_bridge_add()
Date: Sat, 12 Dec 2026 23:05:41 +0800
Message-ID: <20261212150541.3853719-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa26ac9d45103a1kunm92c57e981210a2
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCT0lMVkhLQk8eH0JNH0xCQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=fb67/8GEl4vUA9ynPoXGn+4crNf1PQ8kkWMg0NZ/jkUqbXVS77JyjL9MbRrNGGxVFsYCpp/zoVVG7VD0D7LH+qH2OPRAvm7MAGwECTjVSH3b3RGU+7JO2MQjjioKTJnbT0WqMrOnUgYGPPvnmo2i5ep9NtGTzPqpxhyQ3aUD4LY=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=eGSabHinswlPJpSiigpMkC648hjzkgNwyrO4deI4nVw=;
	h=date:mime-version:subject:message-id:from;

meson_encoder_cvbs_probe() publishes the CVBS bridge before storing the
driver private data: drm_bridge_add() runs at
drivers/gpu/drm/meson/meson_encoder_cvbs.c:255 and the assignment
"meson_encoder_cvbs->priv = priv" follows at :257 on v7.3 (both are at
:259 and :261 on master b3b75d4f18c4).  The bridge comes from
devm_drm_bridge_alloc(), which zero-initializes the whole container, so
->priv is NULL until the assignment.

drm_bridge_add() links the bridge into the global bridge_list and
releases bridge_lock before it returns, so from that point a concurrent
of_drm_find_and_get_bridge() can obtain the bridge and call its ops.
meson_encoder_cvbs_get_modes() loads ->priv and then dereferences
priv->drm with no check in between; an atomic_disable() would likewise
read priv->compat.  A callback that runs while ->priv is still NULL
reads NULL + 56 (offsetof(struct meson_drm, drm)) and the calling task
dies in the oops.

A v7.3 KASAN kernel with the unmodified driver, with a test module
looking the bridge up from another CPU and calling get_modes() inside
the window held open by a kretprobe for 1000 ms:

 BUG: KASAN: null-ptr-deref in meson_encoder_cvbs_get_modes+0x32/0xb0 [meson_drm]
 Read of size 8 at addr 0000000000000038 by task repro/81
 CPU: 1 UID: 0 PID: 81 Comm: repro Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
 Call Trace:
  <TASK>
  meson_encoder_cvbs_get_modes+0x32/0xb0 [meson_drm]
  b84_kicker_thread+0x13d/0x1c0 [b84_kick]
  kthread+0x1dc/0x220
  ret_from_fork+0x3ca/0x530
  ret_from_fork_asm+0x1a/0x30
  </TASK>
 BUG: kernel NULL pointer dereference, address: 0000000000000038
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI

No in-tree caller reaches this bridge inside the window: the CVBS
bridge's consumers are created later in the same probe
(drm_bridge_attach() and drm_bridge_connector_init()), and the bridge
becomes reachable through atomic commit paths only after
drm_dev_register().  The window itself is two statements of probe
time; the report above was produced by an out-of-tree, root-loadable
test module that looks the bridge up and calls get_modes(), with a
kretprobe widening the window for testing.

Assign ->priv before drm_bridge_add() so that the bridge is only
published once its private pointer is set.

Fixes: 318ba02cd8a8 ("drm/meson: encoder_cvbs: switch to bridge with ATTACH_NO_CONNECTOR")
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with
the meson modules built from the unmodified v7.3 sources and bound to
stub platform devices (no Meson hardware in the guest): a test module
looked the bridge up with of_drm_find_and_get_bridge() from another CPU
and called .get_modes inside the window held open by a kretprobe for
1000 ms after drm_bridge_add(), producing the report above in 3/3
runs.  With this patch applied, the same flow gave no report in 1/1
run and the callback returned normally.  The probe order is the same
on master b3b75d4f18c4, where this patch applies; checkpatch --strict
is clean once the submitter's Signed-off-by line is added.

A reproducer is available privately on request.

 drivers/gpu/drm/meson/meson_encoder_cvbs.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_encoder_cvbs.c b/drivers/gpu/drm/meson/meson_encoder_cvbs.c
index 22cacb1..8a1e811 100644
--- a/drivers/gpu/drm/meson/meson_encoder_cvbs.c
+++ b/drivers/gpu/drm/meson/meson_encoder_cvbs.c
@@ -254,6 +254,6 @@ int meson_encoder_cvbs_probe(struct meson_drm *priv)
 
-	drm_bridge_add(&meson_encoder_cvbs->bridge);
-
 	meson_encoder_cvbs->priv = priv;
 
+	drm_bridge_add(&meson_encoder_cvbs->bridge);
+
 	/* Encoder */
-- 
2.43.0

