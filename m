Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797961937;
	b=RBvrWwITg53gtIVl2RdoMVUZHCMrucxsECenrD4/TN6zW3mjcvs7FhF/R8HhAgUQTWjV
	 vAV5Q9T3RIVWc6onL6zK6qp56ebzi46/Lwf2g/1oUdkZklpFaqBXFjfB45xa3us21LibU
	 r48/4igPqHOMjjzACtdZcb/JXxQgLH8zVqrFpcHNY8n3Y5hXNz/wp+NIjxEQiCCIDmrbC
	 rypwNEF8fhToVbNqczj2HAyuMFXVjBF3sSNQZrmwFW36u2rNFlOEdMeUZK9InDzxhJGX3
	 Q2WQ8Ay6RPyEb3gGRcmZxIPZcvugob+Hn74Lg+IpUuh1WoYemOO1/h9c67uU/T1M50w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797961937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S0NM71CWXIs7ZpXzwXZziBn4deBtlmL+S0fJONgHPI0=;
	b=TO5IE64R6Xvm3bUnIY6OP3J7d1nNGPNyvymTYpZ6FBMvKyqeXxkhvYT7tOr7TjvpsRlp
	 hz/P4eJ1oy8rTbV4R0b2iDUGLSuENyAcDSaMMwlU0YFCN8zYQL8/HMOqPpGRZ5SBTq5FZ
	 6+Q66ryeXttKkrNatsTIITbECk2eb121j2QmrFuyxFdyDgcUAebrnLHXYev8yZO9AzBeo
	 gAm0/H7ko9oCUPnydZGJyg8CaG8gHdd9ErAWlG2CRhaDu+wJzyjZOF7/ihDdzaZq296eN
	 QsSiGrOAmVE/6MVall8wZ2tKocLnB/8Qu6iBUr1cvq91g1Bw6TcpPYb4U0gbvA1Oa9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VaHo+BQt;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60634606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60634606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VaHo+BQt
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-38d053e19edso21370eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:52:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797961936; x=1798566736; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S0NM71CWXIs7ZpXzwXZziBn4deBtlmL+S0fJONgHPI0=;
        b=VaHo+BQtQ4UPkZbSpEpZ1iLzvY9OTqcZzMAnAn1gZ7cp/SLqZy5H5f3kCHkJVYxjih
         YzFEKdbTG0BBpKDKH0hcq2nNYvIRQGisIfsnihlkMsYINJYBJuGDd8g4UHni5U8wCLDi
         wyzIL1036V54qC2gO8dfKk0FXgb54Ou4xYrfHpRdJMajSgNiNcwS+agaYGcQiHlTzB1z
         jI1iogF5Nqre+wbqeSxDjSfaIrJk2yZF79Blal+ADOIlGPdNLDfSs/bOILUlPM3wR8H9
         wC1+HECFotrtnyT6aZ+988LOkuH/B371nNlyH2bx05aFp6D2rfEMz56kUFgI3hE54pg6
         nm6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797961936; x=1798566736;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S0NM71CWXIs7ZpXzwXZziBn4deBtlmL+S0fJONgHPI0=;
        b=BoAiKSMAZb9J+se6IT1BLbwjwHuKTyHnzOp9VWidoMSCbWzYv79ED2X35baKx48XL3
         HsGa4QRI1lbOC04mR22LUDij8M9AuoDC25V+hckVWpjOIbhyzJYnx2qtypGVEY4ENREs
         +qKScmRUM6PN5KzqGdaDL3VRX2NjiWqzSiwsxFU7PA9jlJOTcxupc7IZF31IEvdYv3an
         EKnEnR+2U94vLUZCU84W9sIAke2bcQ+CwxR41GQiFbVrkc82pxV52dK3/ZS1mXIqcKko
         71tJKz2tDR4W0OD3+gJQuOB8vyt1yr4JiFa4T9+h4CWZ4Lw3yfbyIRm+iS3ERHE761Ga
         x2sQ==
X-Forwarded-Encrypted: i=1; AL+hErEdzZP5IpZoxQ8eHc+lWsaTqYNbeHR39Nz4kP4hJca0J5RrROCgDK/JbIwnuSs0ucYuCQG5+AWU/r/tUxo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/IIuRglCpXp3ceuZ48YF9rJsyWC/fAyuSt1C/VEqOf+Ua+myo
	5yQJzxLgk65/Od77vYrVF4LpPrpNKuZ2TBJ0OU6e99KBR0eWS3QZTtA=
X-Gm-Gg: AZFdTZfIoUP7RfMLSphbGWv+hpN4QknWPEK+qk9CSsgYTKr1ZFjD3S+6AR58cARoqP0
	A0Mw4bdKXQZmOjaxGVdKTB4YUCsfxp8OmfdFG7a2Z8wV+jxz//9IlHL5gxRHZLr3dYMKyBhaz6W
	BSo63kd0ATWFN1b4isaulPc+T8qoyuVjJRRF8n49MzT8TrMp2gFGTWoS5VH7N6oxd06yxO5g3Ac
	mUNMsanyxCINSax16hO0q4UpUl+lcU8FnpoVGYMOVTSUci26u5bvOLmFUA936As2qZjOy2PcI7F
	wJltv8BzcslKK0H5bh649pQBbknJrS3rsEckoE5Czj5xC6b8YA74EwW6miE+JWQPvThWdzoUIqN
	3MiTRy2N3FYQ1SxnCeQYirKKNbMmhmLg6GLsHWT/GkzDTq59aYQk3eXh/Dk8iOKJZj3pX80JrOy
	UQbGY16rKVq9LgZTzCrYPcGIGQPv2a0P3VqbMyM/R66HmFxzo5xeHAcKP0J9iGDUCQ6sVM5TOwW
	x9gWFd+Z3BNUi2ILbBU/VMkR645l1q5dToX85Zj5F9EVwxVKQV+DQ6FL2j+x2Yp/T9V0EvzESZu
	wrrMM+RZyBJSMM2sEFqgouy4G/T4n+3mfQfA99ATwGU3AhMDmAg12YYo/S40O9o=
X-Received: by 2002:a05:7301:22a8:b0:381:761b:f335 with SMTP id 5a478bee46e88-38b278dc188mr4136217eec.6.1797961936271;
        Tue, 22 Dec 2026 09:52:16 -0800 (PST)
Received: from localhost ([2a09:bac1:36a0:40::2a5:84])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm9441980eec.15.2026.12.22.09.52.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:52:15 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: Harry Wentland <harry.wentland@amd.com>,
	Leo Li <sunpeng.li@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Rodrigo Siqueira <siqueira@igalia.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Alex Hung <alex.hung@amd.com>,
	Takashi Iwai <tiwai@suse.de>,
	Fangzhi Zuo <Jerry.Zuo@amd.com>,
	Simon Ser <contact@emersion.fr>,
	Daniel Stone <daniels@collabora.com>,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/4] drm/amd/display: Test plane, EDID and FRL bandwidth error paths
Date: Tue, 22 Dec 2026 23:19:27 +0530
Message-ID: <20261222175049.1212607-5-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222175049.1212607-1-muralikrishna2444b@gmail.com>
References: <20261222175049.1212607-1-muralikrishna2444b@gmail.com>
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

Add KUnit tests for the paths fixed in this series:

- dm_helpers_read_local_edid() rejects an EDID that is larger than the
  raw_edid buffer. The leak itself only shows up with kmemleak.
- amdgpu_dm_plane_init() removes the plane from the device when the
  color pipeline cannot be created. This fails without the fix.
- get_conv_frl_bw() does not report values left over from a previous
  stream. This fails without the fix.

Signed-off-by: Murali Krishna <muralikrishna2444b@gmail.com>
---
 .../amdgpu_dm/tests/amdgpu_dm_helpers_test.c  | 47 +++++++++++++++++++
 .../tests/amdgpu_dm_mst_types_test.c          | 22 +++++++++
 .../amdgpu_dm/tests/amdgpu_dm_plane_test.c    | 39 +++++++++++++++
 3 files changed, 108 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_helpers_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_helpers_test.c
index d45397b5b2483..bd32a8e9d244f 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_helpers_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_helpers_test.c
@@ -4888,6 +4888,52 @@ static void dm_test_read_local_edid_corrupt_checksum(struct kunit *test)
 	KUNIT_EXPECT_FALSE(test, fixture.aconnector->base.edid_corrupt);
 }
 
+/**
+ * dm_test_read_local_edid_too_long - Test rejecting an EDID that does not fit
+ * @test: The KUnit test context
+ *
+ * An EDID with more blocks than the sink's raw_edid buffer can hold is rejected
+ * and not copied. The test passes even if the EDID is leaked on that path; use
+ * kmemleak to check for that.
+ */
+static void dm_test_read_local_edid_too_long(struct kunit *test)
+{
+	struct dm_test_local_edid fixture = dm_test_setup_local_edid(test);
+	size_t size = sizeof(fixture.sink->dc_edid.raw_edid) + EDID_LENGTH;
+	u8 extensions = size / EDID_LENGTH - 1;
+	struct dm_test_vbios_edid *vbios;
+	u8 *raw;
+
+	vbios = kunit_kzalloc(test, sizeof(*vbios), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, vbios);
+	raw = kunit_kzalloc(test, size, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, raw);
+
+	/* All-zero extension blocks have a valid checksum. */
+	memcpy(raw, fixture.aux->edid, EDID_LENGTH);
+	raw[126] = extensions;
+	raw[127] -= extensions;
+
+	vbios->bios.funcs = &dm_test_vbios_edid_funcs;
+	vbios->result = BP_RESULT_OK;
+	vbios->fake_edid = raw;
+	vbios->fake_edid_size = size;
+
+	fixture.ctx->dc_bios = &vbios->bios;
+	fixture.link->ctx = fixture.ctx;
+	fixture.link->aux_mode = false;
+	fixture.link->ddc_hw_inst = GPIO_DDC_LINE_UNKNOWN;
+	fixture.link->connector_signal = SIGNAL_TYPE_EDP;
+
+	KUNIT_EXPECT_EQ(test,
+			dm_helpers_read_local_edid(fixture.ctx, fixture.link, fixture.sink),
+			EDID_BAD_INPUT);
+	/* Make sure it was the size check, not the missing blob check. */
+	KUNIT_ASSERT_NOT_NULL(test, fixture.aconnector->base.edid_blob_ptr);
+	KUNIT_EXPECT_EQ(test, fixture.aconnector->base.edid_blob_ptr->length, size);
+	KUNIT_EXPECT_EQ(test, fixture.sink->dc_edid.length, 0U);
+}
+
 static struct kunit_case amdgpu_dm_helpers_test_cases[] = {
 	/* edid_extract_panel_id */
 	KUNIT_CASE(dm_test_edid_extract_panel_id_basic),
@@ -5104,6 +5150,7 @@ static struct kunit_case amdgpu_dm_helpers_test_cases[] = {
 	KUNIT_CASE(dm_test_read_local_edid_i2c_no_response),
 	KUNIT_CASE(dm_test_read_local_edid_vbios_embedded),
 	KUNIT_CASE(dm_test_read_local_edid_corrupt_checksum),
+	KUNIT_CASE(dm_test_read_local_edid_too_long),
 	{}
 };
 
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_mst_types_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_mst_types_test.c
index 60647d0224539..5f68f19e2a6d1 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_mst_types_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_mst_types_test.c
@@ -3122,6 +3122,27 @@ static void dm_mst_test_conv_frl_bw_bottleneck(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, dsc_bw_in_kbps, 6000U);
 }
 
+/**
+ * dm_mst_test_conv_frl_bw_stale_output - leftover output values are not reported
+ * @test: KUnit test context
+ *
+ * The caller reuses the same output variables for every stream on the link, so
+ * the values from an FRL sink must not leak into the next, non-FRL one.
+ */
+static void dm_mst_test_conv_frl_bw_stale_output(struct kunit *test)
+{
+	struct amdgpu_dm_connector *aconnector;
+	uint32_t bw_in_kbps = 9000;
+	uint32_t dsc_bw_in_kbps = 6000;
+
+	aconnector = dm_mst_test_alloc_frl_connector(test, true, DOWN_STREAM_DETAILED_HDMI,
+						     3, 0, 2);
+
+	KUNIT_EXPECT_FALSE(test, get_conv_frl_bw(aconnector, &bw_in_kbps, &dsc_bw_in_kbps));
+	KUNIT_EXPECT_EQ(test, bw_in_kbps, 0U);
+	KUNIT_EXPECT_EQ(test, dsc_bw_in_kbps, 0U);
+}
+
 /* Tests for log_dsc_params */
 
 /**
@@ -4210,6 +4231,7 @@ static struct kunit_case dm_mst_types_test_cases[] = {
 	KUNIT_CASE(dm_mst_test_conv_frl_bw_not_hdmi_port),
 	KUNIT_CASE(dm_mst_test_conv_frl_bw_sink_without_frl),
 	KUNIT_CASE(dm_mst_test_conv_frl_bw_bottleneck),
+	KUNIT_CASE(dm_mst_test_conv_frl_bw_stale_output),
 	/* log_dsc_params tests */
 	KUNIT_CASE(dm_mst_test_log_dsc_params),
 	/* find_crtc_index_in_state_by_stream tests */
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_plane_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_plane_test.c
index 0a8bebed0c665..58b9308c73a3a 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_plane_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_plane_test.c
@@ -10,6 +10,7 @@
 #include <drm/drm_blend.h>
 #include "link_enc_cfg.h"
 #include "amdgpu_dm_plane.h"
+#include "amdgpu_dm_colorop.h"
 #include "amdgpu_dm_kunit_test_helpers.h"
 #include "amdgpu_rlc.h"
 #include "gc/gc_11_0_0_offset.h"
@@ -3246,6 +3247,43 @@ static void dm_test_plane_init_creates_color_pipeline(struct kunit *test)
 	KUNIT_EXPECT_NOT_NULL(test, plane->color_pipeline_property);
 }
 
+static struct drm_colorop *dm_test_colorop_alloc_fail(void)
+{
+	return NULL;
+}
+
+/* The first allocation fails, so none of the init hooks are reached. */
+static const struct amdgpu_dm_colorop_kunit_ops dm_test_colorop_alloc_fail_ops = {
+	.colorop_kzalloc_obj = dm_test_colorop_alloc_fail,
+};
+
+/**
+ * dm_test_plane_init_color_pipeline_fail() - Verify cleanup on pipeline failure.
+ * @test: KUnit test context.
+ *
+ * Verify if a plane whose color pipeline cannot be created is removed from the
+ * device again, because the caller frees it.
+ */
+static void dm_test_plane_init_color_pipeline_fail(struct kunit *test)
+{
+	struct amdgpu_device *adev;
+	struct drm_plane *plane;
+	int ret;
+
+	plane = dm_test_alloc_init_plane(test, &adev);
+	adev->dm.dc->ctx->dce_version = DCN_VERSION_3_0;
+
+	amdgpu_dm_colorop_kunit_set_ops(&dm_test_colorop_alloc_fail_ops);
+	ret = amdgpu_dm_plane_init(&adev->dm, plane, 1, NULL);
+	amdgpu_dm_colorop_kunit_set_ops(NULL);
+
+	KUNIT_EXPECT_EQ(test, ret, -ENOMEM);
+	/* If this fails, DRM still owns the plane and frees it on teardown. */
+	KUNIT_ASSERT_TRUE(test, list_empty(&adev->ddev.mode_config.plane_list));
+
+	kfree(plane);
+}
+
 static struct kunit_case amdgpu_dm_plane_test_cases[] = {
 	/* amdgpu_dm_plane_is_video_format() */
 	KUNIT_CASE(dm_test_plane_is_video_format_known_video),
@@ -3351,6 +3389,7 @@ static struct kunit_case amdgpu_dm_plane_test_cases[] = {
 	/* amdgpu_dm_plane_init() */
 	KUNIT_CASE(dm_test_plane_init_creates_optional_properties),
 	KUNIT_CASE(dm_test_plane_init_creates_color_pipeline),
+	KUNIT_CASE(dm_test_plane_init_color_pipeline_fail),
 	{}
 };
 
-- 
2.43.0

