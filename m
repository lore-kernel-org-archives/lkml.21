Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798196967;
	b=qF6OMjY7KIkHJi0XKORw6bvr9v+SwdxxR4I/0zmefWdaTBs9tDtjMgxaCpBdro2ITVsF
	 Lg3F8Z0JMxOMRFKIjKFc+oHnaiMrKmxq7n70hBjMcrPeJVg5Hv9JVPMrFfYHc6TkIc5Jv
	 v4+RR6+LhjWZCGz/yJD+PSZ6Wy2fzbGm+epvVkmMFoK2SRWYk/3GVBHyE4l9sMz4xkrx7
	 3HaIyBtAFa/9NFHUUaN4o0I7qMv70xTPyMW344lGxoo0PT/IPrgrTPB+MfQydvYEp4v//
	 ka9EE45nEk+cIwqAZcRH0mHiQ5sz1ST64kNRkkGZutpd1Xu3UWBbByA1agh2wsu1rTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798196967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=MOV0jjnp8UGDdjJwhWY1EMa+OlC2ApeVC9OoCmhiLoQ=;
	b=rbiVikHXBNPh7Ird0V/IEfDI5KdRjmL5PeQW34VU4Yuv4LQDJyzk4uKCWWfsqsAmgTQl
	 RgXVwdDiEgWYJ+8mNLqIaDk6Pj5J3QeKbuucCYbTyNzIx2Oapjlmm89zHpv7vSmht78a3
	 nrdUjvcfbNXFHkxhlnn2pDQhuoyBnKN3VtwQ/SMuqJ4JX5jYC52CJl0Iu/Ama16FBpltU
	 Lo7yqNhAR4olyXTkZ7mK3qcn3qKqJtR6HQsRgFQvtiJr9C3ICuh/4CQgezXjvqTSXVP2s
	 jg53AzB84m3Hbrr8LK0gLfeIn9ZSUms7rj95cmzTSbEB/Rd04WraOsm/h5woknYcutg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b="Z9/URRtm";
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FCDE606A33C
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 11:09:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FCDE606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=Z9/URRtm
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cc758830601so2535078a12.2
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 03:09:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1798196966; x=1798801766; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MOV0jjnp8UGDdjJwhWY1EMa+OlC2ApeVC9OoCmhiLoQ=;
        b=Z9/URRtmdJpK4x5M0DlwrIBPVmA1SFmbH+Mzr2DL6WMhsfFlyM5MI01hw1lG4DjNZ6
         pAOpRZ/jUOO3MmoEaVOdD5ARFfZJk78b5m439fsP64D5j4oHsOyirijt7HRlj7I6FRku
         ADwb5pU4Kna0FuNrUUtErf6rBBdJRbRKlh6dZme8ZGS5+b7Fjkvns/05NZx4cc/3uGbt
         shHc6nVxUwanaml+asGrnTIjTd0MmcWj0QrL6odwdog3gk2VCMsZXczSK8J2yrT1GwQj
         xVw0amll1n23pawigPcce/KbxgBEzNEfrkSgO2H7hhc+n+yvfSGtAfGp/2YVQJ8x4e3X
         6txg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798196966; x=1798801766;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MOV0jjnp8UGDdjJwhWY1EMa+OlC2ApeVC9OoCmhiLoQ=;
        b=v8QsdRPKxMKRPK3x3IgUn9cSLc6ipPIiMqokNMtk5DFJr0xTqcnBDb5gxg1KNMqKuW
         2Haa6/z8yFTN4XJ9se31PJSpjAQsrY6YUvm8zefp7cEoWlG3KTViEqoyj3I3H0zrmE4z
         TKrpqhA3X0XV0FIwnnZbgGZVoHQ9ARUtsq1NB7pphS8ox/KS9w2dpkFZgo5dSYH/PMnG
         gfYlHkh6DT3BFCuLy2tPX0GCtH4L7RqkYfLAOgo9gvwCXJ9mbXRw6Ar3SeTZiFcT1Okd
         T8SIibmblywzMU7cpdul7YIjIdc+pMj6BlOeZ79SUSSnys9KorZbc7rbzdXSIMrKFmrv
         UeYg==
X-Forwarded-Encrypted: i=1; AL+hErE8E++FB1ENZrW0LCuD/BJRxhCRZ4ypMK6oZ62l+E7ta8UHUO8J06T1Iyfl+Ey6X1nMO5h/VQ75nYBRY1E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFA5PrOWjCTvGFjSDanKuGvzPfFwwXpiU76K/q8wlBQAWfnPjs
	nmRpUJXkSdgA3So2cMVeQol0GmYa9/6DdC1zjk7Hw151y4Uh7RY8lqPraCRaZhXgL0c=
X-Gm-Gg: AZFdTZeb4FGi2rXHHsgPQ4EBPss9U/H38MI65YRJdSWoapuP+8JSLqCf3ubWcOJM0FJ
	CNIO9CrY0sn7xFdwZdjr321JTrnSK2nkrywGYBenAMQKcaRD59Hyxzp+kZ5xKp3PPyXxrrc/wZw
	Eb1EY33sAtoyHZQl+VqmF0puYuO8RulJ0GV7icdKMgEJAD7WG5t0EHz+zNtlfvBD7QsXelD8nm4
	uXWO4/yVT0YD31fqK22lEheaxUEUwJ/xN/PFAsA7NvPKGybELyy1Pn0xwcg0HvE7laQH1H8kiVv
	k/4YzmgRYs+pyvdFHEXhk+AHhy/ZrXS16UnJzvY5+/CgYxilXR2H1/x/QCOJzKqzPOd74QQV2t4
	6pYRcLZw5nnVtkzqUPY4uKWdC1d62FD/t77zjf8RDtHhIne6Vd0GtXw0iDENSw9GIyWbiMYAwbe
	kVIYbCDBhR/c+c4F7V5R5Kcdbow9uWX+182Ln9GQ/aERjmCCGyPOLDrK0EzdUd6Z/4ZdZheObPe
	mcAJbEdHPtSeL6LlwN9tYSpOwGzY4jooP4SHWDHzj0u1b7z8V52oDxoM5mPahkM6ZnTy6yKvwDR
	tpzAuYn6UD1FwyJutt94y2xCdW6AmoB2AsP6oMhqOOCQhWL26BjBWvP34SPkvPVTuf+8CsY1w6+
	nIlmcrgBkn5QHP+ouWeHBjDW62n08HxL50LjywEzZICqPaw6kcA==
X-Received: by 2002:a17:90b:442c:b0:3bb:96e5:4cc5 with SMTP id 98e67ed59e1d1-3bbbb7d8c67mr9527435a91.45.1798196965911;
        Fri, 25 Dec 2026 03:09:25 -0800 (PST)
Received: from MacBookPro.lan (112-213-188-224.dyn.ip.vocus.au. [112.213.188.224])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb75416c47sm28122617a91.13.2026.12.25.03.09.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 03:09:25 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	amd-gfx@lists.freedesktop.org
Cc: Mario Limonciello <mario.limonciello@amd.com>,
	Lijo Lazar <lijo.lazar@amd.com>,
	Tim Huang <tim.huang@amd.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH 2/2] drm/amdgpu: Make the freeze-time reset decision independent of ACPI
Date: Fri, 25 Dec 2026 22:08:47 +1100
Message-ID: <20261225110847.37243-3-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225110847.37243-1-8@tle.id.au>
References: <20261225110847.37243-1-8@tle.id.au>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

amdgpu_pmops_freeze() suspends the device and then resets it if
amdgpu_acpi_should_gpu_reset() returns true. Without CONFIG_ACPI that
function is a stub returning false, so the device is never reset there,
although nothing in the function uses ACPI: the one ACPI helper it
calls, amdgpu_acpi_is_s3_active(), has a stub of its own.

On a POWER9 PowerNV machine (no ACPI) with a Radeon RX 6600 XT (Navi 23)
the restore of a pm_test "devices" hibernation cycle then fails:

  amdgpu 0000:03:00.0: SMU is resuming...
  [...]
  amdgpu 0000:03:00.0: SMU: No response msg_reg: 36 resp_reg: 0
  in params:00000000
  amdgpu 0000:03:00.0: RunDcBtc failed!
  amdgpu 0000:03:00.0: Failed to setup smc hw!
  amdgpu 0000:03:00.0: resume of IP block <smu> failed -62
  amdgpu 0000:03:00.0: amdgpu_device_ip_resume failed (-62).
  amdgpu 0000:03:00.0: PM: dpm_run_callback(): pci_pm_restore returns -62

After that EEH freezes the PHB, the driver reports "device lost from
bus!" and GPU recovery fails with -19.

Move the function next to its two callers in amdgpu_drv.c, name it
amdgpu_should_gpu_reset() and drop the stub. With CONFIG_ACPI the code
is the same as before.

Without CONFIG_ACPI:

 - Everything that uses the freeze callback (hibernation, including the
   kernel that loads the image, kexec jump and Xen suspend) now resets
   the device after suspending it, except for APUs with IMU and SR-IOV
   VFs, as with ACPI. This applies to every discrete GPU the driver
   supports, and a reset that fails makes the freeze fail.
 - System suspend: no change, given the previous patch. in_s0ix and
   in_s3 are never set, so amdgpu_pmops_suspend_noirq() returns before
   the reset decision.

The freeze callback reset the device unconditionally until commit
b589626674de ("drm/amdgpu: skip ASIC reset for APUs when go to S4"),
which introduced the helper and its stub, so for discrete GPUs this
restores what kernels without CONFIG_ACPI did before that commit. The
ASIC reset code itself (si.c, cik.c, vi.c, soc15.c, nv.c, soc21.c,
soc24.c, amdgpu_reset.c) makes no ACPI calls.

This patch must not be applied without the previous one. On its own it
would make system suspend on a kernel without CONFIG_ACPI reset a
device that was not suspended and will not be resumed. For that reason
it carries no Fixes: tag.

Since commit 530694f54dd5 ("drm/amdgpu: do not resume device in thaw
for normal hibernation") the device is not resumed in ->thaw() once a
hibernation image has been created, and if the image then cannot be
saved nothing resumes it. That problem exists on these systems already;
after this patch the device has additionally been reset. It is being
discussed separately:
https://lore.kernel.org/r/20261225001229.42119-1-8@tle.id.au

Tested on one machine, a Raptor Blackbird (POWER9, PowerNV) with v7.4.
Hibernation on PowerNV is not in mainline; the test kernel carries
work-in-progress patches for it.

With both patches applied, five of five pm_test "devices" cycles and one
hibernate, power off and resume cycle passed, with a working display
afterwards. Without them, on the same kernel and machine, the first
pm_test "devices" cycle failed as shown above.

Not tested: any machine with ACPI, system suspend, APUs, kexec jump,
Xen, or any GPU other than Navi 23.

Signed-off-by: Trung Lê <8@tle.id.au>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_acpi.c | 27 ---------------------
 drivers/gpu/drm/amd/amdgpu/amdgpu_acpi.h |  2 --
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c  | 30 ++++++++++++++++++++++--
 3 files changed, 28 insertions(+), 31 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_acpi.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_acpi.c
index 4874ee864b80..97ab53e8c4a5 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_acpi.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_acpi.c
@@ -1425,33 +1425,6 @@ static bool amdgpu_atcs_pci_probe_handle(struct pci_dev *pdev)
 }
 
 
-/**
- * amdgpu_acpi_should_gpu_reset
- *
- * @adev: amdgpu_device_pointer
- *
- * returns true if should reset GPU, false if not
- */
-bool amdgpu_acpi_should_gpu_reset(struct amdgpu_device *adev)
-{
-	if ((adev->flags & AMD_IS_APU) &&
-	    adev->gfx.imu.funcs) /* Not need to do mode2 reset for IMU enabled APUs */
-		return false;
-
-	if ((adev->flags & AMD_IS_APU) &&
-	    amdgpu_acpi_is_s3_active(adev))
-		return false;
-
-	if (amdgpu_sriov_vf(adev))
-		return false;
-
-#if IS_ENABLED(CONFIG_SUSPEND)
-	return pm_suspend_target_state != PM_SUSPEND_TO_IDLE;
-#else
-	return true;
-#endif
-}
-
 #ifdef HAVE_ACPI_SRAT_GENERIC_AFFINITY
 static bool amdgpu_acpi_srat_pci_handle_match(struct pci_dev *pdev,
 					      struct acpi_srat_generic_affinity *gi)
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_acpi.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_acpi.h
index 624faf738963..bf89f630eccd 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_acpi.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_acpi.h
@@ -101,7 +101,6 @@ int amdgpu_acpi_get_mem_info(struct amdgpu_device *adev, int xcc_id,
 			     struct amdgpu_numa_info *numa_info);
 
 void amdgpu_acpi_get_backlight_caps(struct amdgpu_dm_backlight_caps *caps);
-bool amdgpu_acpi_should_gpu_reset(struct amdgpu_device *adev);
 int amdgpu_acpi_find_gpu_memory_in_srat(struct amdgpu_device *adev,
 					uint64_t *base_addr, uint64_t *length);
 void amdgpu_acpi_detect(void);
@@ -125,7 +124,6 @@ static inline int amdgpu_acpi_find_gpu_memory_in_srat(struct amdgpu_device *adev
 	return -EINVAL;
 }
 static inline void amdgpu_acpi_fini(struct amdgpu_device *adev) { }
-static inline bool amdgpu_acpi_should_gpu_reset(struct amdgpu_device *adev) { return false; }
 static inline void amdgpu_acpi_detect(void) { }
 static inline void amdgpu_acpi_release(void) { }
 static inline bool amdgpu_acpi_is_power_shift_control_supported(void) { return false; }
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index 5e64119ac739..ebe0de403af5 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -2709,6 +2709,32 @@ static int amdgpu_pmops_suspend(struct device *dev)
 	return amdgpu_device_suspend(drm_dev, true);
 }
 
+/**
+ * amdgpu_should_gpu_reset - decide whether to reset the GPU after suspending it
+ * @adev: amdgpu_device pointer
+ *
+ * Return: true if the GPU should be reset, false if not.
+ */
+static bool amdgpu_should_gpu_reset(struct amdgpu_device *adev)
+{
+	if ((adev->flags & AMD_IS_APU) &&
+	    adev->gfx.imu.funcs) /* Not need to do mode2 reset for IMU enabled APUs */
+		return false;
+
+	if ((adev->flags & AMD_IS_APU) &&
+	    amdgpu_acpi_is_s3_active(adev))
+		return false;
+
+	if (amdgpu_sriov_vf(adev))
+		return false;
+
+#if IS_ENABLED(CONFIG_SUSPEND)
+	return pm_suspend_target_state != PM_SUSPEND_TO_IDLE;
+#else
+	return true;
+#endif
+}
+
 static int amdgpu_pmops_suspend_noirq(struct device *dev)
 {
 	struct drm_device *drm_dev = dev_get_drvdata(dev);
@@ -2730,7 +2756,7 @@ static int amdgpu_pmops_suspend_noirq(struct device *dev)
 	if (!adev->in_s0ix && !adev->in_s3)
 		return 0;
 
-	if (amdgpu_acpi_should_gpu_reset(adev)) {
+	if (amdgpu_should_gpu_reset(adev)) {
 		amdgpu_device_lock_reset_domain(adev->reset_domain);
 		r = amdgpu_asic_reset(adev);
 		amdgpu_device_unlock_reset_domain(adev->reset_domain);
@@ -2771,7 +2797,7 @@ static int amdgpu_pmops_freeze(struct device *dev)
 	if (r)
 		return r;
 
-	if (amdgpu_acpi_should_gpu_reset(adev)) {
+	if (amdgpu_should_gpu_reset(adev)) {
 		amdgpu_device_lock_reset_domain(adev->reset_domain);
 		r = amdgpu_asic_reset(adev);
 		amdgpu_device_unlock_reset_domain(adev->reset_domain);
-- 
2.98.0

