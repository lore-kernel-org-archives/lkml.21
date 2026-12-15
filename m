Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797372791;
	b=MWMq/B1MaILMaQt3hrHuuZCvdPG7/93QFHgHxCSQ9RQJmNkRXal1Ju7rsJMY/8DKM8YH
	 gbEA7rqshtpyuPR6eBBag3QmMHbo6t6uQrLj32hbLN0FPPvtpfWS6n1JxSGcfXnxnTQHj
	 iwyd1/us4WqyyNsistmMN99q7dvHrPPCfztFK8ZJ9EkUNq6uITQ80pl/qbn6z4SEYMEEb
	 YXdTo2lpcST4jMwcwjvlqSR/B01Fg4zcUdSDpedS3kEvEnoAwB1/Ug1uqe3xRPLt2DhYK
	 SPYvIhghbJ3297SKAufCtJGUtIIZlFigOfGp+K2t7+duOjH2UIVvKbO9Gg7NR/9rLSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797372791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5KBESQZbE5lOxbPxJVzYK5OKGEaS4+Srnnl6BUMeRHI=;
	b=oZhcdVU4zbFjLSNgfJHS3NNmv4rXpn9lgi9C5KSst9mmgIqSS3C82A1w4BAXVeLRQyrJ
	 HAs24u8OjBHzb7dz2Ws4XuqhaQkwxiaeSfxjrlndvgN1NfJ4Pcg8TVZW76FvBMOfpJVSd
	 h88iA2Hxw7cNY9kwuhx80vVlK2fqVWkd5Q1g8KubLlAc/+mVNNzP2eNEQ5gqm1TQyQZSd
	 EQKNPWM5YYf7EU6toYkK+nj2m+ULVef9nslyzrssK4r5lSY6doqHxR6amZgMXTuVhq8jv
	 9REShotxgcn2Dn98Ubx+oYnDfMpXX5nIsEKZ7gn8mM2mc4OAXKlK3w4jnpse7IQ1uHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=Y5PyRiM0;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF0C606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:13:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FF0C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=Y5PyRiM0
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso825868a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:13:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797372790; x=1797977590; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5KBESQZbE5lOxbPxJVzYK5OKGEaS4+Srnnl6BUMeRHI=;
        b=Y5PyRiM0FBfuGMJ5MNrfKSN1PwtweJRl784TgYIw3xJA44GEWUWqgHAAtp1K33sNcZ
         ITrhl3eUfnri9gO4k12xmAq7EAx8R1pdPfe8fAUX2t/bqWZyznBOCr01HZYhyzxScqgd
         UdHaPprBUR+LjrThz7cNMRHJ1tIN4L2EqbOWZylC0Y9CZ9XeyoUZrhmuFlLl0n5NOp2K
         32C5osfnQFL0mHbD7HNZIAPodxAmHNIcKgDum+5ULliWp85PAf9deLVt3VCKK/nGkZ2g
         nTvH7CKCdchkBvko7Azy/hh1lx5JAp10vcGUGRfGviqSras6QdhNpw57lrH7yS3Jc0wl
         MkwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797372790; x=1797977590;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5KBESQZbE5lOxbPxJVzYK5OKGEaS4+Srnnl6BUMeRHI=;
        b=e7tNcvl2m7iqJDgyzWt7k39H5wnsgD/JHBoUrBcLsV2iaBk+ZSp7DQZmOIxjfom4Ql
         vH63BfrUfsJSmzlXvmOIfGBvpIA0uTaU4UGmq9kiho45A12TF2Uci1ZmcecWr9v4RLU/
         5htp9G4yyfdPvZWEaVanNrcqCbpwizi1Lv58rOokJEMngLV5hys8JQCKyhFBUbZoTJQO
         aKeaBHNrv6iMjfXhoKg9r/qzrY2gVClFhsWXUr7neOoBb6PypWrLsMZqlaSKroEx91WP
         3ssuW1CRPQYCIOpryKu8K6lIqyvgLaNAw3BzpEEJiFTOM/LoHd1KhkdqLKgIxVNu4sxq
         DrIA==
X-Forwarded-Encrypted: i=1; AL+hErEz4ZnWM3KOR2vdXCIR3IGd//jnrM0aNnENX4zLpj6spwNrO4dzNsRXe//z5bbfKaCKNl/tkYgk/DYj9+g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRnYgqq4XJcCJEe4CjmP3hU/HAddI9TR9HX/reFclKN/uE8SHO
	pmiYu18I8u0wv2GTm7U47N/smx/EdtZs0ZfdgbaopESwMo6yWHPbzbS9wJ/qNwt1fdA=
X-Gm-Gg: AZFdTZfJRdlkdXIVMvsbX8Pz8dFhGjCjrbWoO7bBIfrpXOTFjVQR2w60zXgC+Cm9E2t
	rPauJ/OqUYcpuA+H+TdmvrGCJZQPc8XDUOXl1jO6Z559jOnOWfxDIGRcIWq0xML9KMVASB+Udfp
	r98bua5gBV+SQ5vrAm/2IEz8kXBDQQh7YrjEA2z+KRZz92YENzu+tYkVsF0SXil8ztNIXQSEZxE
	6ZJ1hVzIxQ3cUxYfTzAgIyJacWNJ+n4IaEB5etL9mHapKYgSAHuJR3EViQYfOS5o6WBdDqeQuvM
	KLE/lFMVw/PP1HZhniMWvfSz6hPu3Irc6dIpN4qAC76A9LkQAT9njffIF8tEJ7j6+4HslpvherX
	SALbsdXgO/W82/B4cxE+bbgEpNU7ldBhXkyL6jv4ISN/CpZ7tQA4F7vsj5O17jJJLWDadEiI1tI
	66pzPKCTG12dqI3EJKOWCfkzbu59jxYsEDdTm1TG1obuCw6ZKnei/y2HwJHem6jILXNbUyMgJCs
	qXELMU6S6fyq9rY6DhGcqhsuNfwLNB3vtgtifQfUsHhgVkyzKT+AfvcgQaBNA1wByx3rd2uqxim
	FHzKPP5mdtrLrVFI+zFHa9kF2zr1Nm3xptArb4LQ6bT6pP/bVI2eja5Onh4ViqmpEXt9cs5/ahC
	cfhV5p2i1NXCmIhDgg4HsBv0FilcWUFI9UG1cxaN1Z3Wv3NTz3VzMzeNm9cpKXsE3yHgNrOLC1s
	xLtQL5XmD9YbgefKxD
X-Received: by 2002:a17:90b:1d51:b0:3b4:d22:8600 with SMTP id 98e67ed59e1d1-3b94c902f00mr37680a91.18.1797372789568;
        Tue, 15 Dec 2026 14:13:09 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-90fa-ce94-a96a-7eec.sta.dodo.net.au. [2403:4800:34cf:9200:90fa:ce94:a96a:7eec])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b94aefd74asm276465a91.4.2026.12.15.14.13.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 14:13:09 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: amd-gfx@lists.freedesktop.org
Cc: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>,
	Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	dri-devel@lists.freedesktop.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/amdgpu: don't unload MP1 at shutdown on PowerNV (OPAL)
Date: Wed, 16 Dec 2026 09:13:00 +1100
Message-ID: <20261215221300.49296-1-8@tle.id.au>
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
the unload there as well.

Resetting the slot afterwards is not an alternative. With the GPU in the
failed state, an EEH recovery of its slot completes, but the reset on
init then fails with the SMU not responding at all.

Tested on a Raptor Blackbird (POWER9, OPAL) with a PowerColor RX 6600 XT,
on 7.3.8: with this change, the GPU probes after a plain reboot, with the
command register still reading 0544.

Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/5056
Signed-off-by: Trung Lê <8@tle.id.au>
---
Notes for reviewers (not for the commit message):

 - kexec looks like the same situation on any platform: the next kernel
   takes over without a platform reset. I have not tested it, so this patch
   leaves it alone. If it is wanted, the helper could also return
   kexec_in_progress.

 - I have only tested a card with SMU v11. I would appreciate advice on
   whether skipping the unload is right for other generations, and whether
   a firmware property would be a better test than FW_FEATURE_OPAL.

 - On warm boots there is also a delay of about 40 seconds between "register
   mmio size" and "detected ip block". It is not affected by this patch.

 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index d671471..c20b094 100644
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
@@ -2603,6 +2607,21 @@ amdgpu_pci_remove(struct pci_dev *pdev)
 	pci_wait_for_pending_transaction(pdev);
 }
 
+/*
+ * PrepareMp1ForUnload leaves the SMU waiting for the platform to reset the
+ * GPU. Where the firmware does not reset PCI devices when the machine is
+ * restarted, the SMU is still in that state when the next kernel probes the
+ * GPU, and it refuses the reset that the driver then needs.
+ */
+static bool amdgpu_no_platform_reset_on_restart(void)
+{
+#ifdef CONFIG_PPC_POWERNV
+	return firmware_has_feature(FW_FEATURE_OPAL);
+#else
+	return false;
+#endif
+}
+
 static void
 amdgpu_pci_shutdown(struct pci_dev *pdev)
 {
@@ -2621,7 +2640,7 @@ amdgpu_pci_shutdown(struct pci_dev *pdev)
 	 * unfortunately we can't detect certain
 	 * hypervisors so just do this all the time.
 	 */
-	if (!amdgpu_passthrough(adev))
+	if (!amdgpu_passthrough(adev) && !amdgpu_no_platform_reset_on_restart())
 		adev->mp1_state = PP_MP1_STATE_UNLOAD;
 	amdgpu_device_prepare(dev);
 	amdgpu_device_suspend(dev, true);
