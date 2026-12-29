Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563679;
	b=M9B0rt80siUJ+FIH6bMa3NdftaV8Ao/qmW87Da5mrUA30NqfY6GCZRjsgTxrFjfOBdcK
	 AMpBXaFd5q13oHG/UP52VgInwyUIWhO6pHIVbB2oGlhm5XWZIoKhgk/22E6HJJY4pFu9K
	 nS6X7EG0lRIZnedd0o4MNtTtda2RGh2X84y7WzzGEFOcA67hum4eJcmdRz5cV1fN6fmoD
	 VeWvMU3VCKdD8vIAgwabUVuTCfhiKJOv8Hpx8vLC+N/rpf++Nxcy9X/jnmZkeggE+/eX1
	 TRAy+K3TX1BvZOCaWvDF/mLBCULokHQEY5v39BKYDrqoX4K4IPbXGbu8rv3Yx0lx0Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3MV6B5KKjdySpdcEu/7mUcGpGbtifaHWg4nL/nn10UM=;
	b=c0H5vTPs0KiRN0C5bA1FlXklvm1dYvI8IIcQdPaGmY3JN5yBcWdjGfx/y19chd3zn8kE
	 VnC2mzPIPeg38c892PjY8n+jYRmjvjZQBW84o3sPISQfxnesxKTik6S1d6j+ugkwYSA3i
	 r5hTnXqGKTapLwKvUyDOXBQTU9WqJRSI3S+HGiCmONXRbSBqUCKZUYFfe+FVKHrpp2zLY
	 f+PZpbZPyyXyFvdFvAyypMPB68mS2G2pFR+ctkOGEB/yiUhCBSElD8h4TPR5nW4vGxg/+
	 XDkr8CYRuV9DLFjH1prgm82Y2G7+6d08fAkH0K0xveUcCJwhI9M2EGCYyta0xTOjXyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K3fNiKWl;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF5A4606A683
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 17:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF5A4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K3fNiKWl
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso2227010a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:01:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798563678; x=1799168478; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3MV6B5KKjdySpdcEu/7mUcGpGbtifaHWg4nL/nn10UM=;
        b=K3fNiKWltoRLjNOw3jqs+7rNrAsJHOo9skTOKJxfvTi9WkGoXBbncnSZXcTyt8nvhW
         L+ZZFWOxcKXr23u45LLfPHWR1xwjw+cBkuUBVocDLGvqFXAGzAOpwQ5Lrs25pNFlicQh
         5w92KXEnoENZOisM6Ucd9z9KQYGRM/AOti/Rs3PFieN3rkjCHPC8U2N64UwCN1/MYiUK
         d/UgHnX7EZGa4DpVRoyDQwCD26FFjsX3y6Ct6+qHWK+cNLrRikpoRa04a1IEcy8yYpOC
         UYpK9CC6AlIdsHIRwcq/sE7s1ywqfLpWlVKxxouZYzdefwIvnEt7VFzvnJXzL/LwZJUd
         FnyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798563678; x=1799168478;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3MV6B5KKjdySpdcEu/7mUcGpGbtifaHWg4nL/nn10UM=;
        b=S/ktnVlB1dbeDIhEzyH+OSr8riU+0KrrEDuiTFwzFnfKHDnVF5U5HjMxdPopaxZKd1
         qFHhQcVS0/isV8vlhc72ZZ1LKiiC/qSr79j75ATfb7s+P7wwv2txVFyS8kvC0tQIZmry
         fEP8sJk6bZ2rEw25NusvcrAzNxW0zBw571eZNqjQw6iBFP/1J3pRAu7fTk48zmfWjxLb
         /acUPGghMif9IJuQA9B1/Z2t14GcySdXr3Kjk97DMDrvROjfCKAJWSUn98OBmcpv0/pk
         nRCJwqWxIWhagfaSMLw1x7/LOjz4IAMSwvNgsiiDOtPmrS0x1E0JPUxQ5hRoUMwGY16H
         +csQ==
X-Forwarded-Encrypted: i=1; AL+hErFELGXB3pe/V97AmnCxWj3Mgpm2J5lWOzOBtCKJWXCFl2Ux6cXP/Ai/0z+Uaz0CWP9MiX8oQfnKeSQsqXE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyqpj+kF8WPdG7xO3D7eBl5YBzekGm+5ybw1dOgNbVH/PnGpto
	ZLGkaBV+q3N9M0uqmhAQbEWC4mBgDilcb7IBGfdUNOfK79cr0gAuTJ8P
X-Gm-Gg: AZFdTZdtU53kZY7vci+KpG8u3EDhkSr45wmAC6SdCchY/9me9sfLTWOPDYDkaOFqrsW
	cMVrbnDG1EB0yvkgBz7UX55YrVK8b0cD7rV+yYNjSFpwBUImoqKGoX+fQAubEPxDphGp69O+/+T
	77SUzsAAcAB6N7UES2P+UPGqb7DIzLN7bJbS/zEjol8K96lEIGf2BMrwA9JhoAIj6zHwHDc841U
	Ujb+x1YBtsKPbQfe5lJgPiXV8MLJfw+TYd42xqD1VC6wsM64FsqNxxuMLMahi9b6g3kEsgB496B
	nNrC6bQD0m//nIYlwD1xYzulldNQeIGGwI6IeG3ntPjz45sdYM+1ZvPbqBs6YgukWManKgWonqB
	rWdfIrGi5rdp/MtAptIqMdHm8MG3ZPA89SXvLeFS8d3i86GO1AtjPfmqB88n26L7kMZNUsASebS
	1CYRSxSfZY5Cl/ygdWdZJwsl4+IbowfkRJUNvSKswp/HiZ3yEsXSvZk9HvC4q1lZ7YxF+EULed2
	nAW+OoNJymBqT5AUSGGI2MpwKBCSMj+2no+C+FiTT0psPQE7B7OpeJB8raeVWZJjrjSD/qPmcxq
	MLUeZUfZfKJqqo8WtcYRb4lmNCVDwOUN0MXPL61xZsEIKuBYAcESlBSBlh2cA6lM8bRaOQ0rwuz
	maFlrRkOkjtXW
X-Received: by 2002:a05:6a20:10d1:b0:3e2:86b6:9bf4 with SMTP id adf61e73a8af0-430dd31dd1emr24371587637.14.1798563677878;
        Tue, 29 Dec 2026 09:01:17 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc6csm22173201a12.23.2026.12.29.09.01.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:01:17 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com
Cc: gurchetansingh@chromium.org,
	olvaffe@gmail.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	simona@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wahid Khan <wahidzk0091@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 3/4] drm/virtio: release the suspended state on unbind
Date: Tue, 29 Dec 2026 22:30:48 +0530
Message-ID: <20261229170049.3268035-4-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229170049.3268035-1-wahidzk0091@gmail.com>
References: <20261229170049.3268035-1-wahidzk0091@gmail.com>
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

drm_mode_config_helper_suspend() keeps a duplicate of the modeset state in
dev->mode_config.suspend_state until drm_mode_config_helper_resume() uses
it. The state holds a reference on the drm_device. If the resume fails
before that, unbinding the driver leaves the reference in place and the
drm_device is never released.

Drop the state in virtio_gpu_remove().

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/virtio/virtgpu_drv.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virtio/virtgpu_drv.c
index 1b5ca5e3ce1..b16020cd252 100644
--- a/drivers/gpu/drm/virtio/virtgpu_drv.c
+++ b/drivers/gpu/drm/virtio/virtgpu_drv.c
@@ -142,6 +142,15 @@ static void virtio_gpu_remove(struct virtio_device *vdev)
 	if (drm_core_check_feature(dev, DRIVER_ATOMIC))
 		drm_atomic_helper_shutdown(dev);
 
+	/*
+	 * A failed resume leaves the state saved by suspend behind, which
+	 * holds a reference on the device.
+	 */
+	if (dev->mode_config.suspend_state) {
+		drm_atomic_commit_put(dev->mode_config.suspend_state);
+		dev->mode_config.suspend_state = NULL;
+	}
+
 	virtio_gpu_deinit(dev);
 	drm_dev_put(dev);
 }
-- 
2.56.1

