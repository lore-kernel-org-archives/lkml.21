Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600651;
	b=tBe2FRoA8Atu/306V9Y43GJVl37NZEoOhgefeXM8qus3ZCkz5s4QzMX0SsKIyVkPd9Ih
	 YEv9PnJxapL5yVavD7k0uCgmCJNapYdzbzYNRhzc0gSix2GTMFgD/6ac/8nyx8NYLLr9m
	 M3vA9yJIBLGViBNrcWIq3nin+noyAgFeRYZxhRBtBF+uhsZH8KEoZF9ayw8+pdA76/5/r
	 BoH0djW6E7f9nlPvDsDHawgiJ6zLcsavQwxiQmeSMC8zZOX9GqraQX6MCbPdbo7TNGGi/
	 zDdEWO26KoqE1LNdx0P5sLSno1bfxnwd+AFTeysbCetGx0LqoutpRlgNAbObvLvzNog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IkDI7iKDh9jfrSVxRD4zu9L9t3UoRWp/2zV2IIhqJYQ=;
	b=zXzKbZIBR5VjCvEQR4hP5me7x0jym9hnB3MZ0gH+Wg2QiQcashqI4PdiYEUl8HV6MdFF
	 GCWmGvy2VH1WOnXjDM8Py2ATrLSmZriy1frxzu/WhxsTbyZ/P8wdY6xNJ3JfwX0Z/6m2Z
	 xQjOQSOH7a1qgRD7oRWpMT57OgB/zlIj867bVuEHYsVwMaNoK2+r/lg8+ANdsFkn5cqim
	 UIz4/S+CULvhVxHoiPDwOkHYbfDbJ3+C7AtINSpou1AftcU2R3cocBPTg4tCVUfKmJSyP
	 /IsG0vTqJD8AL89LPPiuJM74v6QTUAhEkba3ptNAbd2L4Zv9oS9Iux6j3YCorzHDhow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nl89wnqd;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 372CA606A331
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:30:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 372CA606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nl89wnqd
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so17501815e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:30:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797600650; x=1798205450; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IkDI7iKDh9jfrSVxRD4zu9L9t3UoRWp/2zV2IIhqJYQ=;
        b=Nl89wnqdKcTOfyVNlhtiipIIwSUCYR2xAuTk66eRWcAlifS6BnYVXmec0EKhj4Qztt
         FfEMFCLGR87lEf3WpwHwe+FC2nbialKT6ewxHoOOgbC1wgI6izyKlvpNt/6rIYUFF//+
         MjY0NWh5ZVRbVLJr0+o7dMHQZUaKTuYvJLLKlETsADAxb4bb3zO/NCXzm7lI/1HV94QF
         yuUbhE7/GVUUQ10eKuWJoosxKzVCJz4kI1K9gBeRvKx2jLPNFxiXoGxol+i3HIp3+C21
         pg0i/UuSJoLIx1ZeWtewqFkJ9XAkIvIXVHywAv7RUGL49h+eyha74fZoQK+GlV9Z2WmR
         5IAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600650; x=1798205450;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IkDI7iKDh9jfrSVxRD4zu9L9t3UoRWp/2zV2IIhqJYQ=;
        b=RGuUpQ66O2o+h2WDiZ4xvrTvq988LMoyShYklKfnhFxdMiMaiqu2mO8fNVEqh7s26H
         xzUsbcUvx1eEHELl81iLD31YWbS02yWQNmlLYfGG+kwXavXq47sFnGqH56emZB3M5cxq
         jt/f42nrLAgE1Xglwpgly89RbErlaukhKa7M1kBPrBsqFerIwI6WDtGjQZg/7GvWyIJl
         ERACZs8L7sIeqv8vvMwDxZMMDDe9wbe9xNKD/pBoIubruduP9I/u1ofLqSk0NSEhTraK
         UiR3fGSWEz8Vvqjgh7+ZEGkY70JJoWldPTp+TdYIkXP9fgpyE+6lxheTRGzmAcNWoeD0
         miGg==
X-Forwarded-Encrypted: i=1; AL+hErE4D4g8z04fIB+oywUzQu6ksgc+YJ5Qv78z9snVUn27saf4Eoh1wNoqFTaIKsv1qLAPHCJeIID0j7hXm84=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwXkdcrwDxOZVMoHL9KF3d2hCl+UZKdpEt9uZcjHSExupz1DB5
	AOO/vB0Y2cOzaPg5ZSabbc6wzf+d9+O4gGQi55JiPv/P6kKmb5mU8XIvDmxsptvO3znysw==
X-Gm-Gg: AZFdTZfyRrosyFk3Se4iDgn9nZliC5L2ha5R6MRKx3zLP7Xu3TGTFV2ZDnLCRkxu0Fy
	eiuIag5j/Zf2TRj45YnUa2CYc2gOkEGirg/bZL9mQwd7jsXCH9VSrO1ZL4tJT4E4GRcTZWO6iq4
	Umw4p8s6/02X+APSbl7ZU11mQOoxnVbKqXQNUjTLvFmod8ysj8Ogogdm1UZQzvah3RqOxcrM15l
	2Bj3Juq2AEsMpT0v9pbHcbc3W3JYRuhGhM4p4AtQU0BXa+RE6aNxQIFaiQNGDMDY3B/xfb+t5qb
	gfuE6RymeyqyHibn05KWvyZAm0R6riQToJvyKC7eFOgW5yumCltM/Q7i5nxATI94jLWnXoWIKkD
	LMG2tdei3mGInmifAI77IRUC1u08s5274bgvhAzcG3sm+rUFC54FCIoTuKd2kf4E1gFZKbb6Q3f
	DLrnHqDpN3xcW1OR903oRiVqDyuFreGovtt553N+UCGqyvwcci16B83GKTQq0acjCyG8AEoEzLZ
	FsapKUMUcdinu9Hlakzh4Eyyoj9cWtzRepPShdM+UaE11mYRwGd3S9T38YZ5eea7tEONxQZm6dE
	wCLfPNfP8qCq46AXIiN6+jzU35t8Ot9lYRwDpVq7ERMFqw==
X-Received: by 2002:a05:600c:37c8:b0:4a2:133:45e1 with SMTP id 5b1f17b1804b1-4bd9e0cee8dmr108302795e9.24.1797600649464;
        Fri, 18 Dec 2026 05:30:49 -0800 (PST)
Received: from dev1.kernelcare.com ([2a01:4f8:172:1c85::2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm321708455e9.8.2026.12.18.05.30.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:30:49 -0800 (PST)
From: Andrey Misiurov <andrey.misyrov@gmail.com>
To: Abylay Ospan <aospan@amazon.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Andrey Misiurov <andrey.misyrov@gmail.com>
Subject: [PATCH 1/2] media: netup_unidvb: stop the DVB feed before deleting the DMA timer
Date: Fri, 18 Dec 2026 14:30:23 +0100
Message-ID: <20261218133024.1839475-2-andrey.misyrov@gmail.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261218133024.1839475-1-andrey.misyrov@gmail.com>
References: <20261218133024.1839475-1-andrey.misyrov@gmail.com>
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

netup_unidvb_finidev() stops DMA and runs the sync timer delete on
dma->timeout in netup_unidvb_dma_fini(), but the vb2 streaming thread is
torn down only later, in netup_unidvb_dvb_fini()
(vb2_dvb_unregister_bus()). Until then the thread keeps cycling buffers:
with no data arriving, netup_unidvb_dma_timeout() errors every queued
buffer, the thread re-queues them, and netup_unidvb_buf_queue() calls
mod_timer(&dma->timeout, ...). That mod_timer() can run after the sync
delete in netup_unidvb_dma_fini(), re-arming the timer. The timer is
embedded in struct netup_unidvb_dev, which is then freed while the timer
is still pending - a use-after-free that fires from the timer softirq.

Reproduced on a software model of the driver (netup_sim, kernel 6.12.88)
built from the driver's DMA/vb2/timer code. With DEBUG_OBJECTS_TIMERS the
sync timer delete in dma_fini() returns while the timer has already been
re-armed ("after dma_fini: dma0 timer pending=1"), and freeing the device
a few lines later trips debugobjects:

  ODEBUG: free active (active state 0) object: timer_list hint:
          netup_unidvb_dma_timeout+0x0/0xd0 [netup_sim]
  WARNING: CPU: 1 PID: 8244 at lib/debugobjects.c:514
           debug_print_object+0x1b9/0x300
  CPU: 1 PID: 8244 Comm: python3 Tainted: G    OE  6.12.88+deb13-amd64 #1
  Call Trace:
   <TASK>
   ? __pfx_netup_unidvb_dma_timeout+0x10/0x10 [netup_sim]
   debug_check_no_obj_freed+0x534/0x690
   kfree+0x4a2/0x8e0
   sim_finidev+0x293/0x2d1 [netup_sim]
   sim_remove_write.cold+0xba/0x12f [netup_sim]
   full_proxy_write+0x10f/0x1b0
   vfs_write+0x265/0x890
   ksys_write+0x10b/0x280
   do_syscall_64+0x102/0x2d0
   entry_SYSCALL_64_after_hwframe+0x76/0x7e
   </TASK>

(The model drives removal through a debugfs file, so the teardown shows
as sim_finidev()/sim_remove_write(); in the real driver this is
netup_unidvb_finidev() on PCI unbind.)

Commit 0f5bb36bf9b3 ("media: netup_unidvb: fix use-after-free at
del_timer()") changed del_timer() to del_timer_sync() (now spelled
timer_delete_sync() in mainline), but that does not help here: the timer
is re-armed after the sync delete because the feed that re-arms it is
still running. Stop the DVB side first, so the vb2 thread is gone before
the timer is deleted; nothing can re-arm it afterwards.

Fixes: 52b1eaf4c59a ("[media] netup_unidvb: NetUP Universal DVB-S/S2/T/T2/C PCI-E card driver")
Signed-off-by: Andrey Misiurov <andrey.misyrov@gmail.com>

diff --git a/drivers/media/pci/netup_unidvb/netup_unidvb_core.c b/drivers/media/pci/netup_unidvb/netup_unidvb_core.c
index 557985b..882f5f2 100644
--- a/drivers/media/pci/netup_unidvb/netup_unidvb_core.c
+++ b/drivers/media/pci/netup_unidvb/netup_unidvb_core.c
@@ -982,12 +982,12 @@ static void netup_unidvb_finidev(struct pci_dev *pci_dev)
 
 	dev_info(&pci_dev->dev, "%s(): trying to stop device\n", __func__);
 	if (!ndev->old_fw) {
-		netup_unidvb_dma_fini(ndev, 0);
-		netup_unidvb_dma_fini(ndev, 1);
 		netup_unidvb_ci_unregister(ndev, 0);
 		netup_unidvb_ci_unregister(ndev, 1);
 		netup_unidvb_dvb_fini(ndev, 0);
 		netup_unidvb_dvb_fini(ndev, 1);
+		netup_unidvb_dma_fini(ndev, 0);
+		netup_unidvb_dma_fini(ndev, 1);
 		netup_i2c_unregister(ndev);
 	}
 	if (ndev->spi)
-- 
2.43.7

