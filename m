Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797485173;
	b=G/CQ7utub0tk+Z1j1dTuY4knya119N1EjxYarTQsvQS6oZ32tFj76+MmELLj7wA2SlRM
	 G9MR7rrFr1rEGu2iSkt31UutBh5UBUy5D2wc/29JuJxQk8kmoOSXpKSefmgX1YaHeEpzT
	 e9/NTkG3u+pBIm2N7zMaJrkrR3vLsleObMwh8F1r1j2xI0hGDwyEQpBA03qNHCOyQZnCn
	 8wAgNqb9xgUzfNQgtAH2qPimP0RCmh20oE4PetUjOtebrbpTVxmHGPcRrhZtlu6CFRol1
	 +CFLu3QMDv1UMukm+Px2hy8UJvfnet8an3oIbpE8wovLkNeXdO2/M9gbh73femtdZMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=TvkzPrbDZCwpAQibTjUQqfJyqYui5SZZ9eUXEK/1+/4=;
	b=0V0dFb2ltdxhsNUFc2ekdyRAaAddO6A3tm3/RcF/YryUu+gFr6JtMGvp4Mhk3j+9cyA+
	 md7wUz6G3K2GED5O09tn8q5BR1GwkvAecct9gV4Uj7PsExzq9NcpfsDD9gB2fkXxtyMFp
	 Vd5agyxVXZdKROZbwTBYcGX1oMdu5+EXlwYCQ2mLKFPWpaIFAEss5w/hJ+Hw6LiBVvhFq
	 eS0f7tFHR6V9MVbSJwxzLYRupfd0Sx6d+KZ/4ZrZ9JSmoZcVF+ptxzgiiuyNz4zVB0J6V
	 i2vE2d40nKh4BUvZWlTokYmfNpTqcIvecl4awN1ONdPHAFnEzv0SEVgQ5wJUPvDeJrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=fK7KCb5o;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1180606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:26:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1180606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=fK7KCb5o
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b95681ea37so197350a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:26:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797485172; x=1798089972; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TvkzPrbDZCwpAQibTjUQqfJyqYui5SZZ9eUXEK/1+/4=;
        b=fK7KCb5okCHEHokEhsS7PmJXtwlx4urT0vR3jl0G/oNZtp1b+J1IhfU+ZrSRbSqQG0
         uUCl1sbcdmOKnBqO7y4GZoPG//CcGV2Z0PgrBgHIBZ8SDKQe6bbJ5PxeDrjye3DwqRHq
         FScim/hdgYtlu7QThQpKC8qrNzYICxBXiCK6GK9LA0gjB+vigsKBo2sFPNcxZlo8ymAW
         jm2B4MIiXO8cI8XWLLKdFZn8tFTzZMGaR1JLPdfsXvAdAqBbsAnTp45aiZXhKdbVKoVq
         8lWniaTN26NNxBd8TenM5ZSavh1X7aD7znWmQ8qwvXKL/IkR7q+Dq1Oi52hXBmdQZUcy
         PXgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797485172; x=1798089972;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TvkzPrbDZCwpAQibTjUQqfJyqYui5SZZ9eUXEK/1+/4=;
        b=taKeTJGuVzt0Uy0EixUJInArtVS0d+A0+BZCsrGG1597V3/XePsahZSkzBxbIf89eV
         sCR/rUueahO6AnnswatOfUpD1LvDL2QkjKtcbexKOCjM4DkBFu2kONo9IkHx8S9xAocf
         oI/rtPB1UKnEM/kn8aF34kKawwu19RHRvUMthR5Z0617UOi9cHLr0wFMc9O2JhZ/yfRu
         FF5Nmx2tswNzFQBvITPCmnSb6a64fzz4yVvSPtJlvRgXcOGnYlXukO/1euad9LAtY3mG
         LZgUSFZEnH+T6H0ulWP1SfSje2iZacX4IilALptyAKwXWZhQZpbVlQBbjTrVML2tQquH
         h6hQ==
X-Forwarded-Encrypted: i=1; AL+hErG5gh9ha9gySnbeGUV0HqlBsld2F++mkGpIZq7CluJhsMG92VTe98q1QQE5MhZgFImlspo9evoPVvEsDTY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6xm3Rdo2OUO7AGRpTtapXDKtL3AwrmSmK3akbUXkzxKHrOLKc
	XF+98ZYkcRDZqdxz/bo31Js37lzP+VeVzrsD6E4aBalQLrZP66NLkd/xdi5K/F0Z/gOun8obqTe
	yi/TIIwX4AA==
X-Gm-Gg: AZFdTZdx1cww6AxKBfUZe/FrYoyh5nNMsgVk+L49jPL1LbiwraO0MazoBv5vvR2xxtn
	KuKvE9JvT920g394uR6MBpyh5xtTUzOSebyXdU3TO4WBuJCzWs9ZkTchxwqTVXSqzhdPcnvLYoP
	j3ae0LEpAJD4MMKnOFYRMhyCtNQbzAhLAQgCYjuyyEvoRozKokP/3JzWiUKWLfY+HR8R6NhpO0D
	YYFDlh65ORESPXsCiNDpr4rSPeHKjZsxGx4gQXplRlab8IwPg4+/3PDLzome4Rf/1p4FxuQhxJU
	0dwbnyUKWyPD4XJirdc7GxCX9vo2pqhr2qJ4LctDYFOWg/iZ2aK/lYavf43e5HxS/xnRg04UEmz
	7fESiw0UGIPbXvNAcdxipKO9KcpWfcPo2ebew6lWBS9j6/+6ED4KomLqERNagVDA3Jdw5W40BHT
	Ok6N6NKodzTKk0mWwxTLu16F1e5QFZakqmVr5cAGgmlOVBTF49Yg9SXdDIx2SYwQQMOCDaXPnHs
	4L1WcWvvPCsSd3PfqNXWsFHMIA1uOe7KMkexX4upX7hV1qAbGDwaeDpsv6qrd/mV5zmazxgf3Hi
	EFsQEke0+DgQk+/zk/tN+EdBs6FqNpRgsk0CxPVX7uLen9SZO16IpnPNvsYbcDw3uyHX8hS5ma1
	QWDrv36d55eRFFTQyVIvy+gQrCj5asFSMeLdKhVBLEJPEjdXFaho7fYQnw+7S7MK8/VC66tzA8h
	y/Z2Yn8FlUl5GlypU=
X-Received: by 2002:a17:90a:d2c8:b0:3b9:4632:acb4 with SMTP id 98e67ed59e1d1-3b970174349mr491444a91.27.1797485171497;
        Wed, 16 Dec 2026 21:26:11 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-4424-8dd8-b447-91c9.sta.dodo.net.au. [2403:4800:34cf:9200:4424:8dd8:b447:91c9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4c75sm16512699a91.9.2026.12.16.21.26.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 21:26:11 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>,
	amd-gfx@lists.freedesktop.org,
	Alex Deucher <alexander.deucher@amd.com>,
	dri-devel@lists.freedesktop.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] drm/amdgpu: don't unload MP1 at shutdown on PowerNV before SMU 13
Date: Thu, 17 Dec 2026 16:26:02 +1100
Message-ID: <20261217052602.85177-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <3cd7bef0-4ad2-4283-b4fa-a5277e476511@amd.com>
References: <3cd7bef0-4ad2-4283-b4fa-a5277e476511@amd.com>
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

On 12/16/26 23:25, Christian König wrote:
> What the driver should do on re-load is to cleanly reset the ASIC before
> doing anything else.
>
> If that doesn't work we can look into it, but not apply a hack like not
> telling the HW to stop processing things.

Hi Christian,

Thanks for the review. Fair enough, please drop this patch.

I went and looked at the reset on re-load. The driver already does one
on my machine, and that is the part that fails. After a warm reboot
nv_need_reset_on_init() returns true, so amdgpu_device_init() calls
amdgpu_asic_reset(), and I get this:

  amdgpu 0000:03:00.0: MODE1 reset
  amdgpu 0000:03:00.0: GPU mode1 reset
  amdgpu 0000:03:00.0: SMU: No response msg_reg: 2 resp_reg: 0
  amdgpu 0000:03:00.0: GPU psp mode1 reset
  amdgpu 0000:03:00.0: psp reg (0x16080) wait timed out, mask: 8000ffff, read: 30000 exp: 80000000
  amdgpu 0000:03:00.0: [drm] psp is not working correctly before mode1 reset!
  amdgpu 0000:03:00.0: GPU mode1 reset failed
  amdgpu 0000:03:00.0: asic reset on init failed

MODE1 needs either the SMU or the PSP to answer, and neither does once
the previous kernel has sent PrepareMp1ForUnload at shutdown.

So I tried a reset that does not need anything from the GPU: a secondary
bus reset from the bridge above it, done before amdgpu_asic_reset(). If
the GPU no longer says it needs a reset afterwards, I just let it post
like on a cold boot. Otherwise the existing reset runs as before.

That works here. Same machine as before (Raptor Blackbird, POWER9,
OPAL/skiboot, RX 6600 XT, Fedora kernel 7.3.9-300.fc45), driver bound at
shutdown every time:

  amdgpu 0000:03:00.0: resetting the GPU through bridge 0000:02:00.0
  amdgpu 0000:03:00.0: GPU posting now...
  amdgpu 0000:03:00.0: SMU is initialized successfully!
  [drm] Initialized amdgpu 3.64.0 for 0000:03:00.0 on minor 1

  - warm reboot, driver loaded from the initramfs as normal:  5 out of 5
  - warm reboot, module loaded by hand after boot:            5 out of 5
  - unbind then bind again, no reboot, HDA bound:             1 out of 1
  - cold boot: no reset happens, nothing changes

The diff is at the bottom, against 7.3.9. It is a prototype to show the
idea, not something I am asking you to merge.

A few things I ran into, which explain why it looks the way it does:

1. I could not use pci_reset_bus(). From probe it returns -EAGAIN,
   because it wants the device lock and probe already has it. And
   pci_reset_function() will not do a bus reset, since the GPU shares
   the bus with its HDMI audio function. So I call
   pci_bridge_secondary_bus_reset() on the upstream bridge directly and
   save/restore the config space of both functions myself.

2. The audio function has to be kept quiet during the reset. My first
   attempt did not do that and failed one time out of two:
   snd_hda_intel runtime-resumed 03:00.1 in the middle of the reset,
   found the device inaccessible, and EEH froze the slot. Holding a
   runtime PM reference and the config access lock fixed it.

3. The bus reset has to go first. I also tried it as a fallback only
   (amdgpu_asic_reset() first, bus reset if that fails). That time
   amdgpu_asic_reset() returned 0, so the fallback never ran, and init
   died a bit later:

     amdgpu 0000:03:00.0: MODE1 reset
     amdgpu 0000:03:00.0: GPU mode1 reset
     amdgpu 0000:03:00.0: GPU psp mode1 reset
     amdgpu 0000:03:00.0: psp reg (0x16080) wait timed out, mask: 8000ffff, read: 70000 exp: 80000000
     amdgpu 0000:03:00.0: PSP create ring failed!
     amdgpu 0000:03:00.0: hw_init of IP block <psp> failed -22

   After that, a bus reset does not bring the GPU back any more. The
   link stays down ("Data Link Layer Link Active not set in 100 msec")
   and I have to power cycle the machine. So on a GPU in this state the
   MODE1 attempt makes things worse, whether it reports an error or not.

Two questions before I clean this up into a real patch:

- Is it OK for the driver to call pci_bridge_secondary_bus_reset()
  itself, or is there a helper you would rather I use?

- Right now it tries the bus reset whenever a reset on init is needed,
  on any platform. I only have this one machine to test on. Would you
  want it limited, e.g. only when the SMU does not respond, or only
  where the firmware does not reset the slot on reboot?

Thanks,
Trung

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -1177,6 +1177,67 @@
  * GPU helpers function.
  */
 /**
+ * amdgpu_device_bus_reset_on_init - reset the GPU through its upstream bridge
+ *
+ * @adev: amdgpu_device pointer
+ *
+ * A GPU that an earlier driver instance has left initialised has to be reset
+ * before it can be brought up again. The ASIC's own reset methods go through
+ * the SMU or the PSP. After the previous instance has told the SMU that the
+ * driver is unloading (amdgpu_pci_shutdown()), neither responds, and those
+ * resets fail. Platform firmware normally hides this by resetting the slot
+ * on a reboot; firmware that hands the device over untouched does not.
+ *
+ * A secondary bus reset from the bridge above the GPU needs nothing from
+ * the device. The GPU shares its bus with its audio function, so
+ * pci_reset_function() cannot do this.
+ *
+ * Returns 0 on success, negative error code on failure.
+ */
+static int amdgpu_device_bus_reset_on_init(struct amdgpu_device *adev)
+{
+	struct pci_dev *pdev = adev->pdev;
+	struct pci_dev *bridge = pci_upstream_bridge(pdev);
+	struct pci_dev *dev;
+	int r;
+
+	if (!bridge)
+		return -ENOTTY;
+
+	dev_info(adev->dev, "resetting the GPU through bridge %s\n",
+		 pci_name(bridge));
+
+	/*
+	 * Keep the other functions on the bus (the HDMI audio controller)
+	 * awake and quiet while the bus is in reset: a runtime resume that
+	 * lands in the reset finds the device inaccessible, which EEH on
+	 * powerpc takes for a failed slot.
+	 */
+	list_for_each_entry(dev, &pdev->bus->devices, bus_list) {
+		if (dev != pdev)
+			pm_runtime_get_sync(&dev->dev);
+		pci_cfg_access_lock(dev);
+		pci_save_state(dev);
+	}
+	pci_cfg_access_lock(bridge);
+
+	r = pci_bridge_secondary_bus_reset(bridge);
+
+	pci_cfg_access_unlock(bridge);
+	list_for_each_entry(dev, &pdev->bus->devices, bus_list) {
+		pci_restore_state(dev);
+		pci_cfg_access_unlock(dev);
+		if (dev != pdev)
+			pm_runtime_put(&dev->dev);
+	}
+
+	if (r)
+		dev_err(adev->dev, "bus reset failed (%d)\n", r);
+
+	return r;
+}
+
+/**
  * amdgpu_device_need_post - check if the hw need post or not
  *
  * @adev: amdgpu_device pointer
@@ -4053,6 +4114,15 @@
 			amdgpu_set_init_level(adev,
 					      AMDGPU_INIT_LEVEL_MINIMAL_XGMI);
 		} else {
+			/*
+			 * Try a reset that does not depend on the SMU or the
+			 * PSP first. If the GPU no longer reports itself as
+			 * initialised afterwards, it only needs posting.
+			 */
+			r = amdgpu_device_bus_reset_on_init(adev);
+			if (!r && !amdgpu_asic_need_reset_on_init(adev)) {
+				adev->has_hw_reset = true;
+			} else {
 				tmp = amdgpu_reset_method;
 				/* It should do a default reset when loading or reloading the driver,
 				 * regardless of the module parameter reset_method.
@@ -4060,6 +4130,7 @@
 				amdgpu_reset_method = AMD_RESET_METHOD_NONE;
 				r = amdgpu_asic_reset(adev);
 				amdgpu_reset_method = tmp;
+			}
 		}
 
 		if (r) {
