Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797978317;
	b=iVU7KkYtQppCDjeWbj7GGultbBEgSTr0nJvU0zoP44VDO5Zi2fgV88TjTwrHt0hkA3Xk
	 fvAJaMPXLfmicl1zYXu1+DO69frqB9hrcYAYq/b0jwxRxx0A/ukkTbj8QwY4GkCujCpEe
	 do6HOs4rBQCsRIG+kNQ7sBkNurD1K1yHgidUNjZZrRGSRQs8TrA8ARBKVFe5nHHOUlyRO
	 WnSOUy1QaZg0G+JWr0dNTPTD6Glky7CicB3cS7Q9497isYAMPqITsWt9vAWkb7R//zGk0
	 w+4ia83Kh9bNkR/e6kZ2ySkIegKWlAmTd5dj9E0TerBjJ2kWh/5JaMPXMhaJgaLcAzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797978317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9L0DsU3h8AfPA2eRPwvMgdg8IsryjJ74XC4ePXWK16w=;
	b=qIvayc+d1IptP9aqQsfWJXdHuywPl2zdRrqUwVOeF/fLT1DWI0vwylTyNjiKkipWAhs3
	 LNndexGg2v4JUxZC5zCoW8nVfh7Q5vubKEEWTlCGTvYcrLemCepISHp2FRcw7lVsPqdA5
	 yhaFeB97xNLhbZp4jUm0J5x+tzAL7HDTTymOjqse8VBzY05y4eUuqvf3p7QArx+8yZCYE
	 8LBPMMAH926Qg8TDXkSljP4RPbLeg3TPlyOWcBqGt2sT4jf1lh1NXcF9pMAkMslFG5CmY
	 S5tHa7f/tSC59rihJbFzt6AcDeEWnAQrxew9h9m8wNGHdOqVw9S/hFh4IcpZeSSQxQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rzMSO14v;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33D89606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 22:25:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33D89606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rzMSO14v
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a3a7cb097so2457565eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:25:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797978316; x=1798583116; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9L0DsU3h8AfPA2eRPwvMgdg8IsryjJ74XC4ePXWK16w=;
        b=rzMSO14vayzk1o+DY2ndMPvMp+6oZTlmWc3WKnyD3SxFRQo+ucX3YV+KEadcdlePYs
         iB44vaCf9XT1Y76uXDZ1EX+xrStJf5sTVg3QoN3oz1uRNMYO8cDeTPWLCKzQ6GRXsgj4
         PVtINtpmZ3uFojGNACz7mKbIRnAsvXpnxLDyVaOikE/UwJs6SF86YMrMMzfxsWC/iHrx
         EzXfe18j6/G9cqoJiRNs3waPyFgyuY978r4pNTE+pMcFlcRNwQ366az1V5qMt7uVBWt2
         3vC8Cbg2J8lt0oUSWc6UrwiJLd6YOM76yHytLwQlHcmVPVM2pw9H7HsgVtLiEvbOSPMb
         D0Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797978316; x=1798583116;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9L0DsU3h8AfPA2eRPwvMgdg8IsryjJ74XC4ePXWK16w=;
        b=MlPpD9VABwuiGhVpcGbS3pwNIBNqheOAypYtzOFr5qjhqiemvnxDO1QDF8x33ZansB
         gXkQO2d+rg1wQA6eNGAd8josRUqXSpNvNk2ZmaOPh9K1LLfxmT+/Id8ZKSP6byvmxEdr
         6LWDXiNqrtGJE0I7RZqZXEDi9/f4YnF4Nnra/25iM2Tp5meQxRRs26im0XLojrch4zvp
         GDSLTCP3raNQ64L8rM4FEGEbQLhab5RFRnbv71RryGcI5ZbFFLVdrS8JOtdE08jhYnzQ
         g1N+ggnIzDxbyigk6pZ8Vk62pNTjmy7i09EiNp9MbQaqIxjd4t0P9PhEm2UWLqhi6c1G
         lwnA==
X-Forwarded-Encrypted: i=1; AL+hErF38dgX0niDYN9qcVpvGKx2ktZR+2LV5GjSdl5nMnFuJTorQIA6KSE24mUpoY40EnMHXv9eHFrm/2a6Fdg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZXbabqZbENTMrHM0m6KywEbav5zm+H+01cBiBCRfSSV/DTxB8
	FwvV7LW4i+YSJERAryekE26//SnCJ6fwS0XVQ0vdaKl9QhtOX4/9VAei
X-Gm-Gg: AZFdTZdRQP0KAfSUT4plQ4j+8lSJHdSFV48zuDzR19yA5CvZ1gREITTEiEwDXEjX8fK
	Bks8JmC210/8SPVXptjnACcumGoa1NEgfQTIZu+L6Xl/MAkCfcMClUIfGhtFQKGncs+A66pmfu6
	BkefPW357kMrVD2qySKyTKrmObf5F2t9nTg6WeELJMgep0mPyiubudGv83j7/9HVmazFeY0/A1s
	Crkwt4IjJybC5BZ8HyJq8BJGnn3K6/h7XKzfTj/dhzhWi0Jig2fYw3tKRTmyK8dhxWPsIZWUF6G
	N8tBRNrP8lt6eHAj+fv6mN4OR07g3NjajkjSdBkO7CbMKHhUfkxZwcexv05ulg7/EgcDAFsybU4
	7y5uJi8AneObDHwzpTs07PyRLHbLc0HRVFaHRP/mRRnebMnn+wHxfsBE9dNccvuelhx4qgOGBTD
	5r7xADnnzdq7lAQY5+J++yEpV8Lc7F0/tSxYZVw0AjQrwQFlbn4xrHLCxorb/+Y1Ogohg3lr8xa
	gLLQ00z37Qvoc0wvZYZ+8x0dfJ2SPmUFK2V4B/skr2LEJIGgUThTkU8eh4pFwbG3LY0FeFTS0cM
	5pR3hp4gFZ2dV2aMAOmHCHSEEcO6uqC6GUgBoOFxT0hPEhfxoSITNbXzwLnn/zxfjJubNGj01ef
	EFOyknoCPpKvmfmFa1wKwcuF4zhBgEN6BLo0lWSqsJLzkltGN
X-Received: by 2002:a05:7301:1691:b0:38a:a854:b6fb with SMTP id 5a478bee46e88-38b2787ec1bmr4580682eec.10.1797978315995;
        Tue, 22 Dec 2026 14:25:15 -0800 (PST)
Received: from martinminkus-2604.batfish-tailor.ts.net ([2001:5a8:601::167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm36333401eec.20.2026.12.22.14.25.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:25:15 -0800 (PST)
From: Martin Minkus <martin.minkus@gmail.com>
To: Zack Rusin <zack.rusin@broadcom.com>
Cc: bcm-kernel-feedback-list@broadcom.com,
	dri-devel@lists.freedesktop.org,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-kernel@vger.kernel.org,
	Martin Minkus <martin.minkus@sonic.com>
Subject: [RFC PATCH] drm/vmwgfx: Add a shutdown hook to stop memory corruption after kexec
Date: Tue, 22 Dec 2026 14:25:11 -0800
Message-ID: <20261222222511.3490860-1-martin.minkus@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: Martin Minkus <martin.minkus@sonic.com>

vmwgfx has no .shutdown callback, and kexec does not reset the virtual
machine. The SVGA device therefore keeps the guest-backed objects of the
old kernel across a kexec. It addresses them by guest page number: the
object tables registered with SVGA_3D_CMD_SET_OTABLE_BASE64, and the
MOBs listed in them.

When vmwgfx probes in the next kernel, the device destroys the screen
target the old kernel left behind and writes the screen target object
table to the page the old kernel registered for it. That page now
belongs to the new kernel. One 4 KiB page is overwritten with 64 empty
SVGAOTableScreenTargetEntry records (ff ff ff ff followed by 60 zero
bytes each). We have seen it land in page cache pages of executables
and shared libraries, in kernel data (oops in the memcg stats flush),
and in the .orc_unwind section of the running kernel image.

Guests whose initramfs does not contain vmwgfx are the most exposed:
the driver then probes after the root filesystem is mounted, when the
old table page is likely to be in use again.

Reproduced on ESXi 9.1.2 build 25946735, virtual hardware version 19,
kernel 6.12.0-264.28.1.el10_3 (RHEL 10.3), vmwgfx 2.21.0:

 1. Note the page frame of the live screen target object table.
 2. kexec the same kernel with memmap=4K$<address of that page> and
    modprobe.blacklist=vmwgfx. The reserved page still holds the old
    table.
 3. Fill the page with a marker through /dev/mem, then modprobe vmwgfx.
 4. The page now holds 64 empty entries. vmware.log has "SWBScreen:
    Screen 1 Destroyed: xywh(0, 0, 1280, 800)" at that moment, seven
    seconds after "CPU reset: soft".

Call vmw_pm_freeze() from a new .shutdown callback. It withdraws the
object tables and evicts all resources, as hibernation already does.
kexec_in_progress is not exported to modules, so this runs on every
shutdown and reboot, not only on kexec.

With the change, on the same guest and kernel:

 - the marker in step 3 survives the modprobe (3 of 3 runs);
 - vmware.log shows the 1280x800 screen target destroyed about 0.57 s
   before "CPU reset: soft" on every kexec (6 of 6), and no screen
   target left when vmwgfx initializes in the next kernel;
 - three kexec reboots with nothing reserved and the driver loaded by
   udev, and two cold reboots, came up without errors.

This was found, reproduced and fixed with the help of an AI coding
assistant (Claude Code).

Fixes: 3530bdc35e99 ("drm/vmwgfx: Add MOB management")
Signed-off-by: Martin Minkus <martin.minkus@sonic.com>

---

Notes:
    RFC, because I am not sure vmw_pm_freeze() is the teardown you want
    here, and because of what is and is not tested:
    
    - Run-time tested only on the RHEL 10.3 kernel named above, where
      vmw_pm_freeze() and vmw_pci_driver are the same as in mainline. On
      mainline (204d9a62039b, 7.4.0) it is build tested only: x86_64
      defconfig plus DRM_VMWGFX=m, W=1, no warnings.
    - vmw_pm_freeze() returns -EBUSY when 3D resources are still active.
      That can happen when user space is still running (kexec -e,
      reboot -f), and suspend_locked is not set on this path. The test
      guest is a headless server with no 3D clients, so this is untested.
    - fbcon stays bound after the hook. I saw no problem from that. In some
      runs vmware.log shows the device back in register mode at 800x480
      between the hook and the CPU reset.
    - A crash kexec runs no shutdown callbacks. A kdump kernel that loads
      vmwgfx would still trigger the write, into the memory of the crashed
      kernel. Not tested.
    - Only the screen target table write was demonstrated. In the one run
      where I checked, the 512 pages of the old surface object table were
      not rewritten. I did not look at MOBs, contexts or shaders.
    - Should the device write to a guest-backed object table at all when
      the driver re-initializes? That half is not mine to answer. Broadcom
      support case 60138208 has the logs and memory images.
    - Probably wants Cc: stable once the approach is agreed.
    
    Separate bug found on the way, 6.12 only: unbinding the driver through
    sysfs oopses in hrtimer_active(), called by hrtimer_cancel() in
    vmw_vkms_crtc_cleanup(). The timer is only set up in
    vmw_vkms_enable_vblank(). Mainline guards this with vkms_enabled.

 drivers/gpu/drm/vmwgfx/vmwgfx_drv.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c b/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
index 0f101aedb..c419668bf 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
@@ -1607,11 +1607,23 @@ static const struct drm_driver driver = {
 	.patchlevel = VMWGFX_DRIVER_PATCHLEVEL
 };
 
+static void vmw_shutdown(struct pci_dev *pdev)
+{
+	/*
+	 * kexec does not reset the device, and the device addresses its
+	 * guest-backed objects (object tables, MOBs) by guest page number.
+	 * Withdraw them as hibernation does, or the device writes to those
+	 * pages after the next kernel has reused them.
+	 */
+	vmw_pm_freeze(&pdev->dev);
+}
+
 static struct pci_driver vmw_pci_driver = {
 	.name = VMWGFX_DRIVER_NAME,
 	.id_table = vmw_pci_id_list,
 	.probe = vmw_probe,
 	.remove = vmw_remove,
+	.shutdown = vmw_shutdown,
 	.driver = {
 		.pm = &vmw_pm_ops
 	}

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.52.1

