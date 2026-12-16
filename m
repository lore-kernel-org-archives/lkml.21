Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797406061;
	b=GHvzupI/F+YO2BpHyBl7HH9f+sYsXy+iQi8WfhmNNNZi0+XfnG0kzb+u6oNW64N60VQ8
	 cCX4HSvZDkPTkG4oMlz3CthYhstIhin2MgnCQOkXf7UYmqvgkrko72nwxcT9/l6RPGe+3
	 SFaeT/ZJqdyPzzBWqg5+hRQka2UeHxLc/i7MM2bc48+FnvqSNKx2xvl8315LmhIIwsWKA
	 4oUPPbyIWjcwbQ9o5plLXHo4yd+KPFUg3NFktoE7M6f3zQ9i41QLhW0RZPAGepS8j2FSk
	 b6l3txKZyTjL+XOdb01ZcXObvkUkCCgVsTdjeWGo5dqlaMuM9ZTJr53eaaC4TAq6/8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406061;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0TLRSpnotRlfayi/3zNiAuU6mBXVtMmKx+GkHrpuzkc=;
	b=jqOoYsqfe0u4ei22Io5qIoOrlLu2/yR+8DpKuwcEIPGK1k6jFlqWh0QgnFyx6KtSabkk
	 pap4ERw/8MrboGfHv9LZUdbHUEIAIq2otPh0XbZI3aMgKgEvaoSwanppP6+L7h9o4AsLt
	 K3Iy5QuhuaZvGxJkyaogYwrRciU9ErhJcsZR12X89Doui/rkYEVkH6SD6gfmIDShf4/Gb
	 djlOUkzcS0x/3tUJOpuxiVUeU/tyWWUvu2M2l5QZ5g/4L0Ls2jCaiDW3W0eYN6P5TtmZm
	 nNhvTf5vfIjuuG9xY/FZq9kGV+O9PdrP3uQ/qzXbtkf6foinZnBZ7ztY7ibZ4c0xzkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k3gQJ71D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39D7C606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:27:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k3gQJ71D
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797406060;
	b=FX02me6WqL+UyBIr1pWXgoKmSXha89+VaJFAeKptW40P/vV7zJCYcjVYOQ9K93g+quzo
	 Sn6Rm4iMXbsWrcxqiLBiMSdAz0ies/lQD3ejQx4T55zSjX3Fs8XuvJxfVlan1ZQE6Md4I
	 V9PARRHxqTtflzG6yskDxd7Abse+K0ziZ5kXUlDg7M4yysXIXzLT1OsKv4Kv0/cpUb4kS
	 JFtf/i2rrQBDp5qzwxFGGtgtn0IMXOV1VA6IWBOv/lb1fJSfsczYNwX39dT4hznd2HMTL
	 slAV/bVIuXBBrUX/ry4b2PMR//QnXztqLlcjCsioFIdj7pKdPG26nUg8H4XR302d11Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797406060;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0TLRSpnotRlfayi/3zNiAuU6mBXVtMmKx+GkHrpuzkc=;
	b=151VYFTyQBu8Mf37+ukv5R5vChFJi/2PJltAwPElrjwsFRhkgSiN4HoGvV62hPq6/W5m
	 s+21oA6qqZ1Fdux3hd4P8gcUlV82EQkxX02XyMb7EQIPuxJmoBxhZICWP7m/LeUaYI90Z
	 B8URasNo3QH1Axra55zTqQ0d9CXm4gc0jaiy2p0Iwc3Js6o+6MwaUy9rWTv5P3BxwHz06
	 KuJaqyr7KKCDt6JtfEoJI/uEFdUXQ7G+vdK6d9Bml23GvqE4La1Yh3wqFovGxOpNXUsqb
	 IziESxDGzeuhWzdT9AThvWfRC1vRXaNYz6mMmQhCXWHfEwbpNKZprcPcb0Rh/R9VJcg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 30D521F01565;
	Wed, 16 Dec 2026 07:27:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797406060;
	bh=0TLRSpnotRlfayi/3zNiAuU6mBXVtMmKx+GkHrpuzkc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=k3gQJ71DsgclN6YCTyAqQYDASDzDryZsmb4/HZu/ufkAgqgpbmSbb18H1C/Q/nO1A
	 rZ+lQyPUetXiPJvRRdG4GEXT/gBOtFuxep7TeW+r+NNtgOdUcht5NiAloS0rtBdOu8
	 7A8WgxJ5x/H5MkY8aDxqlBScC/a07xw63TvQ4R3EnVCOCk6iMNnT5tmwNm1ltbneGd
	 MYy+KlFHBXFcR4L5uu2yWS+bnvDUMCORYxoZk0PUM/Kl5U9qLfleOD77/X/I/EmBfg
	 VMiKz7/C+Em1m0HWwhFozuHlb1VYHh85roy3cbsFOe5eWD3LInK4jVp1/ljH7FgcRN
	 U5PG5YLPxxL2A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B644054542;
	Wed, 16 Dec 2026 07:27:39 +0000 (UTC)
From: =?utf-8?q?Eren_=C3=96zen_via_B4_Relay?= <devnull+erenozen.protonmail.com@kernel.org>
Date: Wed, 16 Dec 2026 10:26:52 +0300
Subject: [PATCH v3 1/3] drm/amd/display: Initialize FRL status polling work
 once at DM init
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
Message-Id: <20261216-frl-polling-wq-teardown-v3-1-b874cd1bc668@protonmail.com>
References: <20261216-frl-polling-wq-teardown-v3-0-b874cd1bc668@protonmail.com>
In-Reply-To: <20261216-frl-polling-wq-teardown-v3-0-b874cd1bc668@protonmail.com>
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, 
 Rodrigo Siqueira <siqueira@igalia.com>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Fangzhi Zuo <Jerry.Zuo@amd.com>, Chenyu Chen <chen-yu.chen@amd.com>, 
 Bhawanpreet Lakha <bhawanpreet.lakha@amd.com>, 
 Alex Hung <alex.hung@amd.com>
Cc: Wayne Lin <Wayne.Lin@amd.com>, 
 =?utf-8?q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797406057; l=3221;
 i=erenozen@protonmail.com; s=20261110; h=from:subject:message-id;
 bh=ZDuJDCaaiYanGH5EbO8K8dMIErBpmVHk331FUERieRs=;
 b=GlVtKlEevsh8KsaO61uQGVtIJCqccfw2jGttm2d113GdvlPirflQmCVVNkgXvmxyofK43wwvw
 AQvZ7zNsyrbBEJ7YKb2lgT8G+OBdifPLj0bkQktTO2ppq9DQKMIWlpa
X-Developer-Key: i=erenozen@protonmail.com; a=ed25519;
 pk=tPAwfVmIbYF3QziJ3LcoTIZDU12BsjVK+EkAB9nN1gA=
X-Endpoint-Received: by B4 Relay for erenozen@protonmail.com/20261110 with
 auth_id=1479
X-Original-From: =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Reply-To: erenozen@protonmail.com
Content-Transfer-Encoding: 8bit

From: Eren Özen <erenozen@protonmail.com>

hdmi_frl_status_polling_work is a single delayed work item shared by the
whole display manager, but it is initialized from
amdgpu_dm_connector_init_helper(), which runs once for every connector.
That helper is also called at runtime from dm_dp_add_mst_connector()
when a DisplayPort MST branch device is plugged in. If an HDMI FRL
stream is active at that moment, the polling work is queued and
re-arming itself every 200ms, and INIT_DELAYED_WORK() on it
reinitializes the timer and work entry of a pending item, which can
corrupt the timer and workqueue state.

The work item belongs to the display manager, not to a connector, so
initialize it, along with its polling delay, once in amdgpu_dm_init()
next to the workqueue it runs on.

This also keeps the work valid on the amdgpu_dm_init() error path.
Commit 8bcad6d7acbb ("drm/amd/display: Stop HDMI FRL status polling on
fini") cancels the work in amdgpu_dm_fini() whenever the workqueue
exists. The workqueue is created before
amdgpu_dm_initialize_drm_device(), but the work was only initialized
when the first connector was set up. If amdgpu_dm_init() failed in
between, for example when amdgpu_dm_initialize_drm_device() failed to
allocate the first connector, the cancel ran on a work item that was
never initialized and hit WARN_ON(!work->func) in __flush_work(). With
the work initialized first, it is valid whenever the workqueue exists.

Fixes: 0e967e086e75 ("drm/amd/display: Extract connector and encoder code to amdgpu_dm_connector")
Signed-off-by: Eren Özen <erenozen@protonmail.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c           | 4 ++++
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c | 2 --
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
index 83eb5a7a15c6..0d74bcc32029 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@ -870,6 +870,10 @@ static int amdgpu_dm_init(struct amdgpu_device *adev)
 
 		dc_init_callbacks(adev->dm.dc, &init_params);
 	}
+
+	adev->dm.hdmi_frl_status_polling_delay_ms = 200;
+	INIT_DELAYED_WORK(&adev->dm.hdmi_frl_status_polling_work,
+			  hdmi_frl_status_polling_work);
 	if (adev->dm.dc->caps.max_links > 0) {
 		adev->dm.hdmi_frl_status_polling_wq =
 			create_singlethread_workqueue("hdmi_frl_status_polling_wq");
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
index 362a3c6ce7e3..d69fcc684094 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
@@ -3404,8 +3404,6 @@ void amdgpu_dm_connector_init_helper(struct amdgpu_display_manager *dm,
 		aconnector->hdmi_hpd_debounce_delay_ms = 0;
 	}
 
-	dm->hdmi_frl_status_polling_delay_ms = 200;
-	INIT_DELAYED_WORK(&dm->hdmi_frl_status_polling_work, hdmi_frl_status_polling_work);
 	/*
 	 * configure support HPD hot plug connector_>polled default value is 0
 	 * which means HPD hot plug not supported

-- 
2.56.1


