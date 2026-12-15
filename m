Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377986;
	b=ivihhnh5PU543T5PAojZLIp7jkGVYUHx7ReQZ0Kb7V+KctZRJzJTY7XYvoI2GV5bKF9E
	 zytTnH11KCTmq+D4hz60Qj2ln/S4gaiX0fNkUk6KbLmqDM3rhb25VHQhFY8I4Q+swlZFP
	 XOCaBzA4Tbq2oJsZyjLz6ZtTEh5ivXEiBIW8UcaKeLfL6BNUR6Z5o9XAkr93G7H99l5hU
	 xWm1wq9iPBEy9LI0bAYEf450Hsm3iUuaexaNlFgm9lEyMLXGupMpTfHge/HlgPDpe5ltQ
	 8UHwKKz4QYJUVs3XS4O54LoEcSow8FM6vKZgYmtxndiGNGeEvgj2yoveH9Ya76zOJFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PTxjV+Wnyc0ld7SjG1cevgSClD52eRLerByCh70u7/0=;
	b=aTyhXWVPtbizqRla7qe8P/msbsRVV7TuNhtMxpWlT18ibMIi8WZF/cHeRbH+OOtVCYTd
	 WtSGSqCCz9fAUxM/8Teca5T2mzMtrBbCY5bAVQVzWqtZh2cACsolL7ToGFCup5AEkrC/e
	 4EnlIYu3iHmRJCdJ6Cr5e751dkfiR5WC4dtkeVfxmF93q3oTIT4OxoPlyi+60lYqDfGjj
	 5/XxpkyK5s7fklba1LJ6x0etJnOPYtw7Ou1flqTyAm7WTO9U/uN83EdCsmh9tixm/gtW1
	 SGlZFuw3eMxtaoRxPeS22mU19kdT3YNdN6WKGXJxTxrq0CgzPLIaqUq5jBpVh7F6YjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b="e/aIv3u3";
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1640E606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:39:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1640E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=e/aIv3u3
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso812678b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:39:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797377985; x=1797982785; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PTxjV+Wnyc0ld7SjG1cevgSClD52eRLerByCh70u7/0=;
        b=e/aIv3u3zZXJ3y95XYJUvqUN2XvioET9R//rovBfg2Cpxab5+pnBP6HFFRnF2/Bjar
         eHVUMpng67ZSno+oU8jvzEMYVtUBVUcTf0gOmZ3Yd+ELNZ/6WpO05bTFToUxtDXp+Ft0
         ncApplMhu1GSfLfUunlHYXO70RwMI0xM2L73S6kO/DUHKkdanERQPIKHrwfVoUYo8gVb
         cIxyWtkIoqEb7QoF55ZTOgw/iRhBNTYjzECFHfRZ2dG7AHL8GiNNnHTAOiGQstywb+9M
         fqtEsOna3FJCqpdUJdX8ss5PNet32qJ2eUS6YhVXTLQ8UrI7jPdDUgXCqKCiTsmi1/QL
         ZakA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377985; x=1797982785;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PTxjV+Wnyc0ld7SjG1cevgSClD52eRLerByCh70u7/0=;
        b=00mLDquPuDCktORdldsvhWO1MHkKrTXcjpLGHsz9jrTfL0kBwAKiDRqpvaAiwvRQsn
         q9H4FHd5gtAY4B/d12qTwKmQctmthV2gklr5QOSsxXd65Iiw4IXuy3Mqb3xdlhT1sHq/
         cTq30BBQ/Ys3YrFzCKGHrWsGmcdBZEn+ph40yOcGW74LcbEGwriGbjOQKaznWaJAJSO9
         dD6HpJyGvlbvX06vDr6cO4NydNaEu6rMJyJ6Pbm4PFWizD8x74FAv9WilybxX9d9LSvO
         /Yg34FtViZ+VQklkvZMS+5h289AS9hL+iP8dQTfK/g/PSwQc1reJ2FdNx6HJQu9EVvXy
         YAvQ==
X-Forwarded-Encrypted: i=1; AL+hErE6rPcOV6o43Sro4hLgg1dSUxnvA2KShlXNxq/NEMuby92qhd8DH18TWvPX/InpMPt8HCWfZFFcQ7FZIDg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2R76Jo0qRQhqvQPPDRWTIzs01/kgnY+WyKFbfnTv0LYaiGR4w
	whVw1Yr8tzMO62zM8kjcOoaN4TmJe79use1XtpHgcum3DJ/MbwBEH7ypk2Dqdmaf7yY=
X-Gm-Gg: AZFdTZfcX9x4DaLlVmk19ieY0D4w8l4tR/FP0aMkBvvGsiwBb9iDOkcs8Ms5A/+UUjW
	3DowY41PC29qpIpzhipfHKyLVd6CTux15rn7CMB5Tyyq3a52VPfxuxaUcT8BeILMTx6yV7GI1ka
	YyihgYGLfR+0ROqt2ITsZp7yZWkONLCZH4HxWZ7GpBVIpHHGhWJZLR9HZhqti4Ov8ojTvrWvy1c
	4feEadpEQALya3+1Dz81OZdmCvkpbHA9fN7YQUecnUG+mZbP7v9sNMUkEm6hU7uOOKg9EoaZVBK
	IYlbVAC3KihF1B5Derok88U3L9PrgvaP4Ud2H5ULw6phMhGuO+nN1cWbucii9UJFFS2A6ZqBXkJ
	VuOZybhJ4WhpIj5ZYt8uyYIhxLFBjp+iDc1EXfBNyIGmd0po/TAuZb7Va1rap7DU9xIE4HFtNRi
	DUhDOB4IXegQpQigp36QJv1EjsfzrWE2UPQGBuoqHN4GnufqFGV9wFsSIPZUhsorytMZXA5zvAN
	AqhYMQ+5B4qjvmNmzGKnZUiigee73tda0hoD5DjfOrDdErOSb+FD23JOpM0AJD1RB9n3aRVKLa+
	T7YybO3QK2ryPa8WlDgPgL7ZwKmmJN1IIFXCrnjUaJbwyXrae/njFKqVzjUS7h00zTog21BWsl1
	vwGgvhP7jcUqhbXh5YJAJ7CqNCwqqtHhRSA8iJeVXfIdLa7TXQXuiznaSf9CXQjcDkNn5AA4+fo
	kfjtkkS7guoSZ+LLk=
X-Received: by 2002:a05:6a00:23d2:b0:8e3:962f:8a51 with SMTP id d2e1a72fcca58-8f0a360e74amr235213b3a.49.1797377985344;
        Tue, 15 Dec 2026 15:39:45 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-90fa-ce94-a96a-7eec.sta.dodo.net.au. [2403:4800:34cf:9200:90fa:ce94:a96a:7eec])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm3423526b3a.13.2026.12.15.15.39.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 15:39:45 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: amd-gfx@lists.freedesktop.org
Cc: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>,
	Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	dri-devel@lists.freedesktop.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] drm/amdgpu: don't unload MP1 at shutdown on PowerNV before SMU 13
Date: Wed, 16 Dec 2026 10:39:33 +1100
Message-ID: <20261215233933.51378-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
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

Background, for those who have not met these machines: OpenPOWER systems
(IBM POWER8 and POWER9 servers, and the Raptor Talos II and Blackbird
desktop boards) run Linux on bare metal as the "powernv" platform. Their
firmware is OPAL, not a BIOS or UEFI. Two things about it matter here:

 - It does not run a video option ROM. The GPU is posted by amdgpu.
 - When the machine is restarted, a card in a PCIe slot is neither power
   cycled nor reset. It reaches the next kernel in the state the previous
   one left it in.

The result is that on these machines a Radeon card works after a cold
boot, but gives no picture after any restart ("reboot"), until power has
been removed. The machine itself boots normally. amdgpu fails to probe:
on a Navi 23 (RX 6600 XT), the MODE1 reset it does on init is refused by
the SMU.

  amdgpu 0000:03:00.0: enabling device (0544 -> 0546)
  amdgpu 0000:03:00.0: MODE1 reset
  amdgpu 0000:03:00.0: GPU mode1 reset
  amdgpu 0000:03:00.0: SMU: valid command, bad prerequisites msg_reg: 2 resp_reg: fd
  amdgpu 0000:03:00.0: GPU psp mode1 reset
  amdgpu 0000:03:00.0: psp reg (0x16080) wait timed out, mask: 8000ffff, read: 70000 exp: 80000000
  amdgpu 0000:03:00.0: PSP firmware loading failed
  amdgpu 0000:03:00.0: hw_init of IP block <psp> failed -22
  amdgpu 0000:03:00.0: Fatal error during GPU init

The first line shows that the card was not reset: its PCI command
register still has bus mastering enabled (0544). After a cold boot it
reads 0140.

The cause is in the shutdown path. amdgpu_pci_shutdown() sets mp1_state
to PP_MP1_STATE_UNLOAD, so the SMU is sent PrepareMp1ForUnload on every
shutdown and restart. That leaves the SMU waiting for the platform to
reset the GPU. PC firmware does that on a restart, so the next kernel
finds a fresh card. OPAL does not, so the next kernel finds the SMU still
unloaded, and the SMU refuses the reset.

If the driver is unbound before the restart instead, which does not send
PrepareMp1ForUnload, the same reset on the next boot succeeds:

  amdgpu 0000:03:00.0: enabling device (0140 -> 0142)
  amdgpu 0000:03:00.0: MODE1 reset
  amdgpu 0000:03:00.0: GPU mode1 reset
  amdgpu 0000:03:00.0: GPU smu mode1 reset
  amdgpu 0000:03:00.0: GPU posting now...
  amdgpu 0000:03:00.0: SMU is initialized successfully!

The unload is already skipped for a GPU that is passed through to a
virtual machine, where restarting the guest does not reset the GPU
either. A restart under OPAL is the same situation on bare metal, so skip
the unload there as well, for SMU versions before 13.

SMU 13 and 14 are left as they are. They rely on PrepareMp1ForUnload to
disable their DPM features, as smu_disable_dpms() returns early for them,
and they request the MODE1 reset through the debug mailbox, which does
not depend on the unload state. The driver already sends them the unload
when it is unbound, too. I have no such card to test on this platform.

Resetting the slot afterwards is not an alternative. With the GPU in the
failed state, an EEH recovery of its slot completes, but the reset on
init then fails with the SMU not responding at all.

Tested on a Raptor Blackbird (POWER9, OPAL) with a PowerColor RX 6600 XT,
on 7.3.8: with this change, the GPU probes after a plain reboot, with the
command register still reading 0544.

Fixes: a3a09142f43c ("drm/amdgpu: put the SMC into the proper state on reset/unload")
Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/5056
Signed-off-by: Trung Lê <8@tle.id.au>
---
Changes in v2:
 - Only skip the unload for MP1 versions before 13.0.0. SMU 13 and 14
   depend on it and can be reset regardless (Sashiko review).
 - Add a Fixes tag (Sashiko review).
 - Re-tested on the same machine and card (7.3.8): the GPU still probes
   after a plain reboot.

Notes for reviewers (not for the commit message):

 - kexec looks like the same situation on any platform: the next kernel
   takes over without a platform reset. I have not tested it, so this patch
   leaves it alone.

 - I have only tested a card with SMU v11 (Navi 23). I would appreciate
   advice on whether a firmware property would be a better test than
   FW_FEATURE_OPAL.

 - On warm boots there is also a delay of about 40 seconds between "register
   mmio size" and "detected ip block". It is not affected by this patch.

 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c | 25 ++++++++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index d671471..d29e0e5 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -40,6 +40,10 @@
 #include <linux/suspend.h>
 #include <linux/vga_switcheroo.h>
 
+#ifdef CONFIG_PPC_POWERNV
+#include <asm/firmware.h>
+#endif
+
 #include "amdgpu.h"
 #include "amdgpu_amdkfd.h"
 #include "amdgpu_dma_buf.h"
@@ -2603,6 +2607,25 @@ amdgpu_pci_remove(struct pci_dev *pdev)
 	pci_wait_for_pending_transaction(pdev);
 }
 
+/*
+ * PrepareMp1ForUnload leaves the SMU waiting for the platform to reset the
+ * GPU. Where the firmware does not reset PCI devices when the machine is
+ * restarted, the SMU is still in that state when the next kernel probes the
+ * GPU, and before SMU 13 it then refuses the reset that the driver needs.
+ *
+ * SMU 13 and later are left alone: they rely on the unload to disable their
+ * DPM features, and they request the reset through the debug mailbox.
+ */
+static bool amdgpu_skip_mp1_unload_on_shutdown(struct amdgpu_device *adev)
+{
+#ifdef CONFIG_PPC_POWERNV
+	return firmware_has_feature(FW_FEATURE_OPAL) &&
+	       amdgpu_ip_version(adev, MP1_HWIP, 0) < IP_VERSION(13, 0, 0);
+#else
+	return false;
+#endif
+}
+
 static void
 amdgpu_pci_shutdown(struct pci_dev *pdev)
 {
@@ -2621,7 +2644,7 @@ amdgpu_pci_shutdown(struct pci_dev *pdev)
 	 * unfortunately we can't detect certain
 	 * hypervisors so just do this all the time.
 	 */
-	if (!amdgpu_passthrough(adev))
+	if (!amdgpu_passthrough(adev) && !amdgpu_skip_mp1_unload_on_shutdown(adev))
 		adev->mp1_state = PP_MP1_STATE_UNLOAD;
 	amdgpu_device_prepare(dev);
 	amdgpu_device_suspend(dev, true);
