Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287986;
	b=hEEoDu8GDrfMP5sRG3ktPaYuiuN1D/83/7mwkwn6ipJjTp1vucvnZIqdTQStzhB5PVq5
	 znNhmkL7Ew19eWViHQrSRaT4/j5DmB1uQz+XfhDZsTo1wuhcYuLrTYfFU3iIHKYrd5JlU
	 Xgsb+z6pMN9gwfu7i4YK1MgQGkj+5s0aWU7iejcfZYRsFjrnjrFAk7TlhnIV08vaKYTtZ
	 2mIAKanjn9A/pyUXAB0H+tE6mif2sBC52CcKJmFSS7Skdp5Nr4v+WIScbGNjIWal8M8wI
	 6Nz8JRXe+h83j5uWY/3/SwReO0kXZfPymcMViRZBlq3M8bJTikjH7hVgthAPqgmZKiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vKTs5PWfW10Sa6vz6kv3raz1js5ODrnxah8Z/wlmVfg=;
	b=LrwL7fzoTQCWY3yHEtM9BimSPC/OuwEaT+GR0DpL9mfCGHuuGOlLhSWPoTIRrx3F+dat
	 oAVvGXlHKOP5sN8w4QyR4nHcSd4D+7bHBdhqBelmWsBJ+ZOCuum06iMjyqHtTzTZZJCgQ
	 TENzNJ7jbX5i4VRlEfPxN8GPl5pVoIZhVphtqzA3M5vuooRYA3udLSkqgPWuwdvPSz6lv
	 8BeBUUt+FLj/CmZTX09DqlZzyp3+ZULKRKMfuqYO/sYW6t4Gw8D6i01LtvtHocQkcLCn2
	 dh2F8tTdvaDAeoTYs3H2nwilIVknyWa9+M35j+KkgBU7IGoeMZ08FgIqOsYM18s3tug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fwrGOx1m;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9C00606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:53:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9C00606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fwrGOx1m
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f04fab527eso106121055ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 00:53:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796287985; x=1796892785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vKTs5PWfW10Sa6vz6kv3raz1js5ODrnxah8Z/wlmVfg=;
        b=fwrGOx1mSWa9F0jvO0rWJDrFgCSMVJsrb/jVSpR0G0pjrOESvUzjJqAEpXLJxMG1V8
         pK8WRPvrR5trcDNicvqKZn/hgrfR11lPLXnebq5co701B6fx44oo3UA3KFD+XQEYVJuX
         IBL1neqV75dw4JVzyDDDS+gSmYswx9iwM1SAstgigkEwLwxEe07CN6PRF5Ofh0JhoDuV
         Pt5K1EfIXlox48lWZDNlfJczq6xVDGD1/1ylA4IvPvFmhwyHBcqMGXzZZzfFYcWFTIoa
         LvpxH4LXEy34xyF/tWSaWxDi2nc1pyVc7vqQ7Zue7zzJPrl6CcmytxT3QJ41ViiMntMQ
         Xcrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287985; x=1796892785;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vKTs5PWfW10Sa6vz6kv3raz1js5ODrnxah8Z/wlmVfg=;
        b=q4I2U0Vj8zM6FszbgALZT6xu1zbbpipKl90FgrgrHLXcVkYg3i6EcjXc1J8T0X8SUC
         lLnF+mXMyPH+GqeDiPHCnzZoNswocSjR1IB+JEJVjCCFWnZdZIysa3EmSLxYP0F9MHP+
         7rVErbaNzPaF/NHxHn6TnHGEVC2QadWz+8Pvuv5zsMHrc+gCvE3BM42UwDhAIWEoPn2M
         ZCDyZfxsYQxtKPtMhQoAJ/u4Ojb2BbL6+QVdS1e3M9RdIrbiU0Swb9l2RlHH+cWiIMCc
         dbVgDDqdqh/c9RPd6HnG91nv6CXOGkSmklPtEfl1fflfYh8O+uMdcWio+9fE87E3SPAj
         bYxA==
X-Forwarded-Encrypted: i=1; AL+hErH9vkUbDGA4IqmlIjNCwe43wZ257evOxt70kN2XFQlzmcDJ9pVlVgSdLaYtf6JG7ChG/qdbbviQL8PZExs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/TjrMl8S49H5ouklUOi1WIB8P3mTtuQFyCn4eHYlM94+LXHqOj
	T7Q9B/JFGxHXEqmupe/PGWaD/FCS5PwDY0feYJn3ay9t5/cyglXW4e6I
X-Gm-Gg: AZFdTZeoTfHCfJp+tlfRaxhm9YLu7zHmyAezd4e1IoLP2oJ1N2nk88MBpc07PCKfBXv
	1Z/XF/Wy3iDc/0PCDJVixJt/iTH4o8JxFe4ZcfrTPd7DJpXtesFvm4Sh+pr63qFICgubG8kujxC
	zFkyxDhdl3eiIwr99A1Gjm4RrXjSxl3tNcDUzumEXsKD5Vxx417dHhCnV/I1xn6N6bzgLGqiXd1
	Y7Ndyg+gXr0dA1/DYdZSFIhFWXrX2pCoPRhKrD1RV7SZivKglReHfPfu8Z9Ed11Ku1JkPXugsGT
	4+0r6Yi5hGCCuR8Zc3AV/LRJ2oDQ54xLW7ZXZCR+RiBBcbgWBTpWjq30/Nn0qMBXv0F4W5wKcDs
	5i/mltMzZH4PU42lprKh/W/2FuT3Oqm+ya93ZdLCnx7pzXV4n77WHdpb7QsnwQk65q1wZ2CDDqu
	UUudvzCNroq2kAM/VQMuvvoZ0j9F8/OuIybHvRm7AwBR8fwcs+P9eGMDL8N6ctOxqZhXH187/wU
	14sYE6n3seOR/fl1jO2wU/HmIK9Nn7H8aSgg5b3XsMzFv0+hG6Gt6ZL7BVzYWCHgDGk+fMtfLsu
	WK1MRQPV15dwC20U4PPZsGWd+ujKpZrx/uM8Xcwzle+Gn7bKz9cIE0IenuwhHM6QDFewEfdXBB5
	uiRzVe28Hs/Su3UlLxjDP8l4/fYnssXFFRwVgazUqdUZiz/CQFHDqSa3+txAoIGkxES5nJXlsHr
	/AZP6qFB2TIyXz/c8bH0X/BdA=
X-Received: by 2002:a17:902:cecb:b0:2f0:45a7:5d10 with SMTP id d9443c01a7336-2f045a76530mr475260605ad.8.1796287984933;
        Thu, 03 Dec 2026 00:53:04 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net (ec2-52-12-158-62.us-west-2.compute.amazonaws.com. [52.12.158.62])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f191464sm221464395ad.1.2026.12.03.00.53.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:53:03 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: bttv: stop interrupt and timeout timer before freeing RISC memory
Date: Thu,  3 Dec 2026 16:52:57 +0800
Message-Id: <20261203085257.2392387-1-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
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

In bttv_remove(), btcx_riscmem_free() frees the main RISC program buffer
and clears btv->main.cpu before free_irq() and timer teardown run.  If
btv->timeout expires (or a shared PCI interrupt enters bttv_irq()) during
that window, bttv_irq_timeout() calls bttv_buffer_activate_video() and
bttv_set_dma(), dereferencing btv->main.cpu after it has been cleared.

Commit bd5b50b329e8 ("media: bttv: fix use after free error due to
btv->timeout timer") added timer synchronization before the final kfree()
of btv, but left both free_irq() and timer teardown after the main RISC
buffer had already been freed.

Move free_irq() and timer_shutdown_sync(&btv->timeout) right after
bttv_unregister_video() so the interrupt handler and watchdog timer are
stopped and cannot rearm before freeing the control handlers and
btv->main.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Based on v7.4-rc5 (fe6ff8d5d675); applies cleanly on media-committers fixes
and next.

Note on scope: this patch only fixes the IRQ/timer vs btv->main RISC buffer
teardown order inside bttv_remove(); it does not change broader V4L2 open
file-handle lifetime across hot-unplug.

I don't have physical Bt848/Bt878 hardware, so I tested this in QEMU
(x86_64, KASAN + PROVE_LOCKING) with the in-tree bttv.ko bound to QEMU
pci-testdev and a virtual PCI interrupt.  Unbinding while btv->timeout is
armed triggers a NULL pointer dereference in bttv_buffer_activate_video()
from bttv_irq_timeout() on the unmodified driver; with this patch applied,
3 consecutive unbind/rebind cycles and module unload pass with 0 KASAN,
Oops, or lockdep warnings.  Also build-tested on x86_64 and arm64 with W=1
(0 warnings).

AI assistance: Claude and Gemini helped audit the timer/IRQ teardown path,
build the QEMU test harness, and draft the changelog.  I reviewed the driver
code, test logs, and final patch myself.

 drivers/media/pci/bt8xx/bttv-driver.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/media/pci/bt8xx/bttv-driver.c b/drivers/media/pci/bt8xx/bttv-driver.c
index 8b9ca59f9434f..630dec58985c7 100644
--- a/drivers/media/pci/bt8xx/bttv-driver.c
+++ b/drivers/media/pci/bt8xx/bttv-driver.c
@@ -3484,14 +3484,16 @@ static void bttv_remove(struct pci_dev *pci_dev)
 	/* unregister video4linux */
 	bttv_unregister_video(btv);
 
+	/* stop interrupt and timeout timer before freeing RISC memory */
+	free_irq(btv->c.pci->irq, btv);
+	timer_shutdown_sync(&btv->timeout);
+
 	/* free allocated memory */
 	v4l2_ctrl_handler_free(&btv->ctrl_handler);
 	v4l2_ctrl_handler_free(&btv->radio_ctrl_handler);
 	btcx_riscmem_free(btv->c.pci,&btv->main);
 
 	/* free resources */
-	free_irq(btv->c.pci->irq,btv);
-	timer_delete_sync(&btv->timeout);
 	iounmap(btv->bt848_mmio);
 	release_mem_region(pci_resource_start(btv->c.pci,0),
 			   pci_resource_len(btv->c.pci,0));
-- 
2.34.1

