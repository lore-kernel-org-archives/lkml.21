Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577772;
	b=C0LFwEPO5594U+X6YGnYjVHSX1NrgHUdiDYu0GShd1Fz0SEJKM0FjXT+qvvBv5G8Lwop
	 bJms0LxlLkswkH/GHAXGKO/2l60xRNvwEdQscFt0066M8oSEyXWlGzao374jBmbPCOFn7
	 PG4gCjzDCY+fftHhlrMc8Z2w1Fp+f6BoNQCRIlm+ZSCm7YhRJd/FDOxVWL+oyjn4VpOVN
	 6oTZN0stQxAlo0KYlXf9OEfGk4Ccnt5jq9iI6PfTN/73OFiJPnXkNWcMnivlalq1ByHnq
	 rPDjX05rrbycg1PMybflf8l672N0ofA4QwfQnL2OMFF3Y0yJoRcdj+Yyvc/eNJxRNXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=RVArg0H8f9u/jQAH0tO9T74g3rJMh9qGOAHdollx+g4=;
	b=Op7/GLkinaP8IxyjzgyLls2HqgTonUNuHAotczu+fXLYwAQJxGAAriFnIFCSfHLJdkoD
	 RxgJHLKDpJo1mfB4NuSu0fIJ3eIeqsaCEi/kTH+MdxQSzG8oLhAY0kBS2jUT0630MAKYp
	 q+JSjNs76cToJG5H4GBQA9BjAARuYfHFy85edt3uOuAI2izVLKMCI5rC9RmGtwsGYF4EL
	 9w7LiCrWetqrAuk3mBv1PR2Qvjzdbe0VLCLWln9UIAq7PvmW+kMEHN/EX4FdibDlM6IWa
	 FiDRVi+RrLxP6VTVy1VZorIG6H8XuW/8e3FtPyNKVxeQ57FF73APcllq/FW3LmKG4xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J5AUebw0;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E535606A689
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 17:22:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E535606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J5AUebw0
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so5503507eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 09:22:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796577771; x=1797182571; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RVArg0H8f9u/jQAH0tO9T74g3rJMh9qGOAHdollx+g4=;
        b=J5AUebw0W1D5UVr09KrUMTeXR33p9/8dQifQ6Mz+1X8V0o8UgS1pgMoxuY0IPX7SCA
         Nmt50Pee7ttKVmagq2iXyyIt3RnkRhq778gC62VDtZHYzh2F2nLQjpvMYps2bpsU7Vxc
         FVRpbx5DRHwzKSoE6+syRmAXvu0CcXwW6+Y9jsKwqZw0S7Fra77mKh5sCHNy55BinlmF
         i8OdXxCALk2M+kvhfLPgHl2a/Lvwz3dPg+TDK73OmTrsGUrSDEdaIvwDX2KdFdVnsYoe
         /LWsZ2eK4rXGKGP6Ln2MoCDPNmzyY2WKgPSX0v7DshuFfX6cONJcFw+xVMp9jWbgs08j
         cZoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577771; x=1797182571;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RVArg0H8f9u/jQAH0tO9T74g3rJMh9qGOAHdollx+g4=;
        b=KKOujgKQ7sVW1LGT9oYYpWdc9+jRZiaOZPeJlDBxou+qF+M+2d5dWyiBNK9EpVnGEr
         lXEE9mnpryujtcvdFyzZrG3YaAlrxVRRsmI4f+v6fBBlw10hw7akZfY3kNDXlaDhy5T9
         0NwyaETFwASjEWtXwZr004ScZrGRQ4Ytdxf+bTb+gb2YsC2z93eM0GYv81p0ZhDRBjm5
         BkGs4r+IAku+3DzU5/xxBMWD4aDFnkS5KY+xdQgmt3ZW00YXJpFSNAt8JfQJ7zMX0Sim
         cNJD957ElwseSkHVra9+mHz9UUrahTFpRrtt817aYxm94/xUG2wkUdMLtO14iGe8M+9M
         EYUg==
X-Forwarded-Encrypted: i=1; AL+hErEdj1H5evIPPry85xj9PSYBaHkT10p10M/+5hmblq1WJYh9HBsX8fu+dtuK0KHsmVnNi3euOgRrHGSQt6M=@vger.kernel.org
X-Gm-Message-State: APuU4Z8W5bIKlxSgr4tT7Ze91DMeeDlrvzkPggbNeiSrPJ0mJAA5CT0+
	3IqP7l3JsIzZAW2SXx7jx7mH0fjnzsZ1rFcT+PK/Gl+2EuEnF4akQVMjfM9rGiHolMoZFe09Z8M
	vaB9SPoXxEg==
X-Received: from dled5-n1.prod.google.com ([2002:a05:701b:42c5:10b0:1b5:a9b3:6bcc])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:1113:b0:15a:4155:3d9d
 with SMTP id a92af1059eb24-1b5d71202b6mr7828650c88.31.1796577771107; Sun, 06
 Dec 2026 09:22:51 -0800 (PST)
Date: Sun,  6 Dec 2026 09:22:42 -0800
In-Reply-To: <20261206172242.3911853-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206172242.3911853-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206172242.3911853-3-irogers@google.com>
Subject: [PATCH 2/2] drm/amdgpu: Wait for ualink xcp sysfs kobject release on remove
From: Ian Rogers <irogers@google.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
	"=?UTF-8?q?Christian=20K=C3=B6nig?=" <christian.koenig@amd.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>
Cc: Danilo Krummrich <dakr@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

xcp->ualink.kobj is embedded in struct amdgpu_xcp_mgr (adev->xcp_mgr)
and initialized with ualink_xcp_info_ktype, which lacked a .release
callback. During teardown amdgpu_ualink_xcp_sysfs_remove() calls
kobject_put(&xcp->ualink.kobj) and amdgpu_device_fini_sw() later frees
adev->xcp_mgr without waiting for final kobject cleanup (for example
under CONFIG_DEBUG_KOBJECT_RELEASE=y).

Add a completion-based release callback to ualink_xcp_info_ktype and
remove/put/wait for it in amdgpu_ualink_xcp_sysfs_remove() and the error
path of amdgpu_ualink_xcp_sysfs_add().

Fixes: f04ff7571eb2 ("drm/amdgpu: Expose ualink info under each xcp")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Context:
  Following the Linux Plumbers Conference discussion [1], the __must_init
  attribute (wrapping Clang's require_explicit_initialization) was queued
  in driver-core-next for v7.5-rc1 via commit b8a53320a885 ("Compiler
  Attributes: Add __must_init macro"), and commit 45eeed1f8094 ("kobject:
  Require explicit initialization of struct kobj_type::release") annotated
  struct kobj_type::release and marked remaining sites with broken kobject
  lifetime using FIXME comments. This patch resolves one of those FIXME
  sites.

  [1] https://lpc.events/event/20/contributions/2392/

 drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c | 29 ++++++++++++++--------
 drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h    |  1 +
 2 files changed, 19 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
index 5aa90f1271e4..a5a275c8d070 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
@@ -891,15 +891,16 @@ static const struct attribute_group ualink_xcp_info_group = {
 	.is_visible = ualink_xcp_info_is_visible,
 };
 
+static void ualink_xcp_info_release(struct kobject *kobj)
+{
+	struct amdgpu_xcp_ualink *ualink =
+		container_of(kobj, struct amdgpu_xcp_ualink, kobj);
+
+	complete(&ualink->kobj_unregister);
+}
+
 static const struct kobj_type ualink_xcp_info_ktype = {
-	/*
-	 * FIXME: Broken kobject lifetime (needs follow-up fix):
-	 * xcp->ualink.kobj is embedded in adev->xcp_mgr;
-	 * amdgpu_ualink_xcp_sysfs_remove() calls kobject_put() and
-	 * amdgpu_device_fini_sw() later calls kfree(adev->xcp_mgr) without
-	 * waiting for final kobject cleanup.
-	 */
-	.release = NULL,
+	.release = ualink_xcp_info_release,
 	.sysfs_ops = &kobj_sysfs_ops
 };
 
@@ -1682,21 +1683,25 @@ static int amdgpu_ualink_xcp_sysfs_add(struct amdgpu_xcp *xcp)
 	struct amdgpu_device *adev = xcp->xcp_mgr->adev;
 	int r;
 
+	init_completion(&xcp->ualink.kobj_unregister);
 	r = kobject_init_and_add(&xcp->ualink.kobj, &ualink_xcp_info_ktype,
 				 &xcp->ddev->dev->kobj, "ualink");
 	if (r)
-		goto err;
+		goto err_put;
 
 	r = sysfs_create_group(&xcp->ualink.kobj, &ualink_xcp_info_group);
 	if (r)
-		goto err;
+		goto err_del;
 
 	/* pin info so it outlives this node regardless of teardown order */
 	kobject_get(&adev->ualink.info->kobj);
 	xcp->ualink.sysfs = true;
 	return 0;
-err:
+err_del:
+	kobject_del(&xcp->ualink.kobj);
+err_put:
 	kobject_put(&xcp->ualink.kobj);
+	wait_for_completion(&xcp->ualink.kobj_unregister);
 	return r;
 }
 
@@ -1719,7 +1724,9 @@ static void amdgpu_ualink_xcp_sysfs_remove(struct amdgpu_xcp *xcp)
 	if (xcp->valid)
 		sysfs_remove_group(&xcp->ualink.kobj, &ualink_xcp_info_group);
 	kobject_put(&adev->ualink.info->kobj);
+	kobject_del(&xcp->ualink.kobj);
 	kobject_put(&xcp->ualink.kobj);
+	wait_for_completion(&xcp->ualink.kobj_unregister);
 	xcp->ualink.sysfs = false;
 }
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h
index dc6c4a4cc1b2..0c4a79b52120 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h
@@ -104,6 +104,7 @@ struct amdgpu_xcp_ip {
 
 struct amdgpu_xcp_ualink {
 	struct kobject kobj;
+	struct completion kobj_unregister;
 	bool sysfs;
 };
 
-- 
2.56.1.915.g69d5ec7298-goog

