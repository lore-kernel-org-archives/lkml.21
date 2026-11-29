Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795932089;
	b=EWNIfu4IscZGTdHxY/vQUD1GKjpF8444YU0vX/Jha8S5WJ007AcWxYn+524368AKyOR2
	 Kkdts5Lt6FgVZ7MmGwwsxpZgXCAC/k/rfMbDwg1vfeQV2WBK8KQF7+19yqIz+nBr5WSDJ
	 Br6a0LYzwDYGEvyQ6C34ptMF0uqslN2HUxBsE1ZgK80dov2GW5tq8dR5Oi2XuR+tWVHdb
	 z5vqY/3S71f8PojftAXK5hmHhkb+UrHjOrKCEvXb8naEP6o3Uk9s6JFcbeViKbqUUPPrl
	 xZgVMxQk9lk22XYBLi6SCIUF9ffF9O4Kn2L/gb2N0MpoBU+s1nDMjZZDwFHkSDo7PAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795932089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=CWGWSuSW7oq7BZqtFZp3HGLRWhds+6mTxVuT2leQ87k=;
	b=x2Rxt5PCjeIOiRQ7vVtsHdozR6/8qJij5Yj5SiWPOgnSVKQUE4zA5X2vaYW4JD9eE1WB
	 jAKiEoRF1B3hXuECLj/kvDve9BvHuBjkCD/5EKsow0czSMEHzbf1xZNdersD9sTqZkfXh
	 X4s55Nm/1hyCwHzPaJTMyxqn/pWZ4c9iZlDOf7bRxiKwTYaCiJABtOlvQ1ncoWH39KFr+
	 dZ1R85vpsdmFb4K/ouuHGduKFnkG90OIQoEAOFN8/INGrAL8S7YXk+Smd+NRVtbDUyVDn
	 jARM/3OI9+uYuhdHipVOVLVLbAEuFNwcL/dcGWk6gagf+xBIjFwmDbVL51BSO8LfQow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FDTQGuQ4;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73868606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 06:01:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73868606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FDTQGuQ4
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso5430636a91.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 22:01:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795932089; x=1796536889; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CWGWSuSW7oq7BZqtFZp3HGLRWhds+6mTxVuT2leQ87k=;
        b=FDTQGuQ481GQJLrWOXXsJaWfSEjcElnmQQHdjnAGbwS/vVK12+9wkGfmNWlUB4VZDD
         I98yMbkaZ34vZBHHDL4A+z+6VubtDlF1KRa/lIcS+0k3mk+soOcGIzK3RkzpHoihmDBt
         wP6edgT1SIL6bLVTgMF1CLw+qgsiqW/FzmtrPvIwB3ZoyOcMD/kA/xKtOA2d4zU1xmCh
         ZkTTj/1CMdk7S255fKJjCxVK+UkgRbHu0FJ88OREnROWRPagDY+xBZvvaNl59oMMiYTo
         xWbXZIhIGVgCRue4837AFGDJwV70ydk2ubtWa2dS8xRlqkphQSzYCciLF91FVRIxUmSe
         /1qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795932089; x=1796536889;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=CWGWSuSW7oq7BZqtFZp3HGLRWhds+6mTxVuT2leQ87k=;
        b=i8k71dxkCWwlJtg8nk8OObvNAyFDv/yqpX8X3LGRq9OAmlV92EKd8dUBX5j5Z18img
         jTebyUzB9Obu92XYl42EL5bhjNf1V+rbZGlsYkXDqVwR6OKm5F4bbre0jPglDac0Yn8W
         W6vR7MInfNb5gGBMOIakbmV/ZQpZgUBIIp7Z7NFziTqh0l1s5iBGH1Hayk2JELm/L/yH
         GEsLKYOpO2erDLGSCmnmum4OA+2m5WlSXXi624L8VdBTuj7WJMpEeo9qKSjpMvXLEP6Y
         Rv7NrWX21+6hZoUfYtvAAUWpgO4PxU6OV7NeR8d9YlvpcJ6yj6pVcgFlW5dSN8f4OHFx
         K5yA==
X-Forwarded-Encrypted: i=1; AL+hErEskQd1sBl2Z7OZDO8aETkRKTsJ+IGQcLXt00BRaFfuuS9yjqawdX4rlVtsrzOWORusDU0GpPLyUBybr/4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9PItp7g61/4ibKuJNWvZasKio8qSbRuz24ty4TcWrd21mnpk5e
	o7QoY9QIoRWsCF0rp9adHPmmmSnZBlTc0C/wiCip6BuDRelo5qV0L0WA
X-Gm-Gg: AZFdTZfFh8rqzL7723ozm9y7RJEPhzdm7+bY2lX0uoi2tXuDZpP5tm3kXNpyiGUrKBG
	yA9UlivRlevpZIm/VfBfsa6hTnJ8DZwh61bQ6fR1fQRH88jDpaHWq6ytbfF1CMrMbLDqD00sDT0
	mbpAoR2qy9WT6vNu7UpTf71tN80HCUy+gUVRfWP3eL/tVgoc581NDFGUOCnVJlFcHLVCqCUCbCd
	5F2X4oUDXI2dngxFcG3fYoxtS3mkp9rX6lBHt6ry5JXPsfk+49nGGVYnJzzejaa85QcYfLv4Ri0
	Kx7UHc9oujnefv7wpYJeeLcuMIHlPxKILpLJRNDhhw1WkJRG9YkIWscgWDjvMXWdx7+uvmqOdY7
	I3ZmRuhlfLkQIpImTFQHwYZkml/dRyA91DgbN2ayy19JaYcyvcoIQhDycYdZ+pwNtceqDAkZRDS
	wBQYVc/d/dd5xqdZoAxR7PVfDWWPYZjOY1oWhPPYP/9DBDkjqEGSPpje0Zn6+LVOtr/cQf4mtE4
	umKrRWDiFTRUvjydE2CWrI8VpzgaZyVB61jOnUA3NcPqeoUmE8brUDz3rUhUPxMWZk7d7H8WHTL
	scRSK+OJZ35zli2KCShmA67Isg==
X-Received: by 2002:a17:90b:554e:b0:3ac:860e:1af9 with SMTP id 98e67ed59e1d1-3b41c981a67mr20137801a91.41.1795932088655;
        Sat, 28 Nov 2026 22:01:28 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405ffa98esm48850181a91.17.2026.11.28.22.01.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 22:01:27 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 29 Nov 2026 15:01:13 +0900
Subject: [PATCH] drm/imagination: Treat firmware as idle until kicked after
 boot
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-pvr-fw-idle-after-boot-v1-1-f56572cc8f4c@gmail.com>
X-B4-Tracking: v=1; b=H4sIAKi/C2sC/yWMWwqDMBQFtyL3uxdMCordSulHEk+a9KFyo7Yg7
 r1J/ZzhnNkoQSISXaqNBGtMcRwyqFNFLpjhDo59ZtK1bpTSHU+rsP9k+wIbP0PYjuPMTdsBvtW
 +1j3l8yTw8fsPX28Hp8U+4OZSKwtrEtiKGVwoqnRleh9hgQtwT17PtO8/PGZh7qQAAAA=
X-Change-ID: 20261129-pvr-fw-idle-after-boot-679eef72f02d
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Baihui Liang <liangbaihui@linux.spacemit.com>, 
 imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Gyeyoung Baek <gye976@gmail.com>
X-Mailer: b4 0.15.1

After the firmware boots during probe, the GPU should autosuspend, but
its power and clocks stay on indefinitely until the first command is
sent:

  pvr_device_init()
    pvr_device_gpu_init()
      pvr_fw_init()              /* firmware boot */
    pm_runtime_put()
      pvr_power_device_idle()    /* .runtime_idle, async */
        pvr_power_is_idle()      /* false */
        return -EBUSY

Since pvr_power_device_idle() returns -EBUSY, the PM core never
attempts to suspend.

The cause:

- pvr_power_is_idle() requires the firmware to report
  ROGUE_FWIF_POW_IDLE.
- The firmware does not report ROGUE_FWIF_POW_IDLE until it has
  processed a command. On J722S it stays in ROGUE_FWIF_POW_ON.

Fix this by treating a firmware that has not been kicked since boot as
idle regardless of pow_state, as it has no work to do. The downstream
driver likewise powers off a freshly booted firmware without waiting
for ROGUE_FWIF_POW_IDLE.

Track this with a flag:

- Clear it once the firmware has booted (pvr_wait_for_fw_boot()).
- Set it when the firmware is kicked (pvr_fw_mts_schedule()).
- Skip the pow_state check in pvr_power_is_idle() while it is clear.

To reproduce, load the driver and check runtime_status after a second
(J722S, FW 36.53.104.796, 10 iterations):

  # modprobe -r powervr; modprobe powervr; sleep 1
  # cat /sys/bus/platform/drivers/powervr/*/power/runtime_status

  without this patch: active    (10/10)
  with this patch:    suspended (10/10)

Fixes: cc1aeedb98ad ("drm/imagination: Implement firmware infrastructure and META FW support")
Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
---
Found while testing [1]. With [1] alone, runtime suspend is retried
forever after probe, so this patch should be applied first.

Tested on J722S with and without [1] (module reload, repeated
vulkaninfo, remove right after probe). The hard reset path is untested.

[1] https://lore.kernel.org/dri-devel/20261127-img-pm-autosuspend-v3-1-3a65ee22d9b2@linux.spacemit.com/
---
 drivers/gpu/drm/imagination/pvr_fw.c    | 6 +++++-
 drivers/gpu/drm/imagination/pvr_fw.h    | 7 +++++++
 drivers/gpu/drm/imagination/pvr_power.c | 8 ++++++++
 3 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/imagination/pvr_fw.c b/drivers/gpu/drm/imagination/pvr_fw.c
index c7988278df3..cf7930617a0 100644
--- a/drivers/gpu/drm/imagination/pvr_fw.c
+++ b/drivers/gpu/drm/imagination/pvr_fw.c
@@ -850,8 +850,10 @@ pvr_wait_for_fw_boot(struct pvr_device *pvr_dev)
 	struct pvr_fw_device *fw_dev = &pvr_dev->fw_dev;
 
 	while (ktime_to_ns(ktime_sub(deadline, ktime_get())) > 0) {
-		if (READ_ONCE(fw_dev->fwif_sysinit->firmware_started))
+		if (READ_ONCE(fw_dev->fwif_sysinit->firmware_started)) {
+			WRITE_ONCE(fw_dev->kicked, false);
 			return 0;
+		}
 	}
 
 	return -ETIMEDOUT;
@@ -1043,6 +1045,8 @@ pvr_fw_mts_schedule(struct pvr_device *pvr_dev, u32 val)
 
 	/* Ensure the MTS kick goes through before continuing. */
 	mb();
+
+	WRITE_ONCE(pvr_dev->fw_dev.kicked, true);
 }
 
 /**
diff --git a/drivers/gpu/drm/imagination/pvr_fw.h b/drivers/gpu/drm/imagination/pvr_fw.h
index 626a1fdb6a4..d32950e35b3 100644
--- a/drivers/gpu/drm/imagination/pvr_fw.h
+++ b/drivers/gpu/drm/imagination/pvr_fw.h
@@ -301,6 +301,13 @@ struct pvr_fw_device {
 	 */
 	bool initialised;
 
+	/**
+	 * @kicked: %true if the firmware has been kicked since it last booted,
+	 *          %false otherwise.
+	 * Must be accessed by READ_ONCE()/WRITE_ONCE().
+	 */
+	bool kicked;
+
 	/**
 	 * @processor_type: FW processor type for this device. Must be one of
 	 *                  %PVR_FW_PROCESSOR_TYPE_*.
diff --git a/drivers/gpu/drm/imagination/pvr_power.c b/drivers/gpu/drm/imagination/pvr_power.c
index c7c160913d7..f1268d91cf0 100644
--- a/drivers/gpu/drm/imagination/pvr_power.c
+++ b/drivers/gpu/drm/imagination/pvr_power.c
@@ -160,6 +160,14 @@ pvr_power_is_idle(struct pvr_device *pvr_dev)
 	enum rogue_fwif_pow_state pow_state = READ_ONCE(pvr_dev->fw_dev.fwif_sysdata->pow_state);
 	bool kccb_idle = pvr_kccb_is_idle(pvr_dev);
 
+	/*
+	 * The FW only reports ROGUE_FWIF_POW_IDLE after processing a command, and stays in
+	 * ROGUE_FWIF_POW_ON after boot until then. A FW that hasn't been kicked since boot has no
+	 * work to do, so treat it as idle.
+	 */
+	if (!READ_ONCE(pvr_dev->fw_dev.kicked))
+		return kccb_idle;
+
 	return (pow_state == ROGUE_FWIF_POW_IDLE) && kccb_idle;
 }
 

---
base-commit: e950f467b8adbfb2f460d9b9454280cdbf597885
change-id: 20261129-pvr-fw-idle-after-boot-679eef72f02d

Best regards,
--  
Gyeyoung Baek <gye976@gmail.com>

