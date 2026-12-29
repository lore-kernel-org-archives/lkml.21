Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547736;
	b=Y+opnXvod49Mq7HJnw30iX34bOe5UukAluix59MvN2mtDsWBcSugYYWUlDfPIXLsvB+a
	 Y9k0i+bSM+PIYxIr+Y4cMU4dhvxOVnCQzA3Q3EF3QU7ZlldBqW+eL0JXH4CpL76b5LY+1
	 xmV0p1yJRFsRp5taXFZKZT+WxqPiz9RfBsVZ3hbUq+OHlMdfdMEU5r/5GDsVCsj7cpuQX
	 EkPnCQsABDlXSEcEdhhkrNF9Vy81K+kAdW0zKrVu1xGiuMAOsRJ9WNFlNc+dThYlgWo0c
	 imno+O+chgSqYcRyEi17SWKlG4cDR6ZnSfNF8rBbS6T/eUehN2Hz+NlPOxFOnd21eIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fgPkDrtvDuuTg4SGfp6Awveh8FpxanS6GEPriNDcDhI=;
	b=N5VrBGm3vKZT4huwQUbXjTG0K7B9Jofi51lh+Mx8EE3n8FFGgD3Vy4CqXQavam+g/n6+
	 z9OrqgssXQzAqZoXaWd4Pf7VRCGGu5exeFdMMhJLk/OfHPGnSKZ8L50niapdXbYtVqEKI
	 wV/EMvZrBsH4ncoruv5VA1Emh9pjZTsAzKV1XaDh7N03v4AKWLe7bA3qGm7JFdZxVzT5a
	 FfmhMPvbwZNhXKUy5/o4JuqEKhtFkCjgc+5RhGviTsReBME59Alo7jQXY6R9IXaHMeCnG
	 W8orAZP7ZJdslPmEqU5dK6Pmy0bne3C3YBMgcAQW7ATXxNL+G7gJ0xcyMOluk+60wxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0xgw74SR;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD964606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:35:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD964606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0xgw74SR
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8f22d28f1e2so611641b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:35:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798547735; x=1799152535; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fgPkDrtvDuuTg4SGfp6Awveh8FpxanS6GEPriNDcDhI=;
        b=0xgw74SRVD2Tq8ZibEqkKRtaXwaVYq3Acdt/brUcfxbrOFI16xyXTtYwBdbwuzjOkN
         1SARgOWgUY6cPyelV3VeRksOvkwH8pANy0T0lGI+elfm0FFA50w+/6tFOD5zBr5ZwsKo
         DpTcSyOzCU+SpjHMboF8eDiSKhwrSqA/mTNBetuxDm7onuwTlLP7vSsBR8HoRX4z/gu8
         H8Hp//0mLGckPq062gzybQBY5u9aH5A7KdZzWuoyDgIrDCEBsEScWPLTKH0YXn3TTVH/
         Xm6J96Tycg4NNLKoY8CgIx++JdUt/Z9oBKm7NRmgltmrma2ERn4XYUpLH3BdvFM5M3UR
         wJWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798547735; x=1799152535;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fgPkDrtvDuuTg4SGfp6Awveh8FpxanS6GEPriNDcDhI=;
        b=bbDibSMX/3p0l4fdlaPUXII+CKI5c5IE8Z1tmKiuiIdCFqvB7ajpQ7ymoFE2cwd9Nr
         ibwmPVFM3Dyhyc8C69HPMofTkD+9gV3ETf41Dfv2g+MMfSMHjHh071t+oHr54XZnep3M
         1tmwlZo91W+1TITTix2SO9G5GE6saqkAI8Fn3vQm+f2sSY+ht44OEGUEc272bDA2kcwx
         855KUzpH0VGLajVw4sdEJnJVVgGC3JVe2nTtuZpYFreRhLMKos9v+DXP86Oi41iTb7cZ
         T1BggKOAlpnnEUsJqOAm7IrMPhGxDLh+s6SCSAmw8ADPQyQWBqThNobfimFsN9uNmiUj
         1q9A==
X-Forwarded-Encrypted: i=1; AL+hErGAzv27Fc8YSYHm8SdYC8KKq72dFe3OHoPlImVESh9bkPp3RV9DxEiLS8gvRzWxyTrn5P4KcDtTh6HtiV4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTMnbycw7wUV84/Ssedn4mByq97xcB2SKUssaloMdfHP8g6qLS
	fFyfZxSP86nmadvE0cwSH3cYWWdBCN469xiGw9pyyhy/yK++FLKavgkV
X-Gm-Gg: AZFdTZc2rO2xCcAPIfV62q/842YAKe2vy6aiqtxYb8Zn1xUjzeFW/po/KX3QVizwgkL
	/UWbVShtjixL98klRsub3A+/xENzSU4sWZB0ZzTURZuA7Wpt55PF7YrtMZV7NfqxNAdo8SrEdoV
	+6Xv0Grb4EugDGSXDtj+CaDhe3aSihk8Um7eUtLFxLq4p3N8OhtLBQMlTidHyYsy9B89uAUzPaY
	5lVNOoXTApp4lGZScMA3Q/qLxbM6TzPybGpeeG5WFtZ1cb5cQ2GaUjBn9i4vMYB6VLxrlMoUnGg
	Dd372FKAYqmXWouWdM/NbWmu6TiAQfTyS80iRqfiNto0T+KDQFl0fD4YBAATFJZV+Ou6VKE4/mX
	bGridnUivgVbMK4tMrQiPLo2pK5QUROZyI+StaoNPccJhwJItgslBs9FLH6SHtNCSU5CfMShyiC
	T7MQQAd1LOvei/9XJACEcdUT9nv+AweBNp+xLgW0sz6pOIVEzVMjDQEgEZYgZBHB8SnNtwk7783
	K4j1dnx/FzjmYiOI1k/VRbPI+0etV7GkitvBRSDy7r5rdag+DPiUR60xScCYu7ShIE6lgqHhITy
	o/wgXl4Wv1TfxpWk5lq2qHl2eMY+QFmultuNnGY6qCkYy3DbN4Su8DGw33j0TrPTjKYZXzs=
X-Received: by 2002:a05:6300:2757:20b0:432:1542:b517 with SMTP id adf61e73a8af0-4321542be15mr18791871637.1.1798547735092;
        Tue, 29 Dec 2026 04:35:35 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143adcsm21169002a12.14.2026.12.29.04.35.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:35:34 -0800 (PST)
From: Junzhe Yu <junzheyu1@gmail.com>
To: Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [BUG] nvme-loop: a discovery controller keeps a raw ctrl->port pointer past the port's removal (use-after-free)
Date: Tue, 29 Dec 2026 12:35:31 +0000
Message-ID: <20261229203530.88881734-1-junzheyu1@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Hello,

removing an nvmet loop port from configfs while a loop discovery
controller is connected leaves that controller with a dangling
ctrl->port, and the next admin command on it reads freed memory.

Since fe4a97918de0 ("nvme-loop: add support for multiple ports") every
loop host controller stores a raw pointer to the nvmet_port it
connected through (nvme_loop_create_ctrl():

	ctrl->port = nvme_loop_find_port(&ctrl->ctrl);

). The pointer is never invalidated: nvme_loop_remove_port() only takes
the port off the nvme_loop_ports list and flushes nvme_delete_wq, which
only waits for controllers that are already queued for deletion.

nvmet_port_subsys_drop_link() deletes only the controllers of the
subsystem being unlinked (nvmet_port_del_ctrls(port, subsys)). A
discovery controller created via the well-known discovery NQN lives on
nvmet_disc_subsys instead, so it survives both the unlink and the
subsequent rmdir of the port. nvmet_port_release() then kfree()s the
struct nvmet_port while the discovery controller is still connected.

The next admin command on that controller copies the stale pointer into
iod->req.port (nvme_loop_queue_rq(): iod->req.port = queue->ctrl->port)
and the discovery handlers dereference the freed object: the discovery
log page walk reads req->port->subsystems in
discovery_log_entries()/nvmet_execute_disc_get_log_page(), the
identify-discovery reply reads req->port->inline_data_size, and a
reconnect would touch ctrl->port->max_queue_size in nvmet_init_cap().

Reproducer (root in a VM, CONFIG_NVME_TARGET_LOOP=y + CONFIG_KASAN=y):

  mkdir /sys/kernel/config/nvmet/subsystems/kvt0090
  mkdir /sys/kernel/config/nvmet/ports/1
  echo loop > /sys/kernel/config/nvmet/ports/1/addr_trtype
  echo loop0 > /sys/kernel/config/nvmet/ports/1/addr_traddr
  ln -s /sys/kernel/config/nvmet/subsystems/kvt0090 \
        /sys/kernel/config/nvmet/ports/1/subsystems/kvt0090
  echo "transport=loop traddr=loop0 nqn=nqn.2014-08.org.nvmexpress.discovery" \
      > /dev/nvme-fabrics
  rm /sys/kernel/config/nvmet/ports/1/subsystems/kvt0090
  rmdir /sys/kernel/config/nvmet/ports/1
  # then issue a Get Log Page (LID 0x70) on the controller, e.g. via
  # NVME_IOCTL_ADMIN_CMD on /dev/nvme0

Result on c44104f3642d (v7.4-rc3-803), KASAN + lockdep: the report
fires in the target's nvmet_wq worker while processing the discovery log
page:

  BUG: KASAN: slab-use-after-free in nvmet_execute_disc_get_log_page+0xb15/0xc10
  Read of size 8 at addr ff110001052e2520 by task kworker/u8:0/13
  CPU: 1 UID: 0 PID: 13 Comm: kworker/u8:0 Not tainted 7.4.0-rc3 #1 PREEMPT(lazy)
  Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
  Workqueue: nvmet-wq nvme_loop_execute_work
  Call Trace:
   <TASK>
   dump_stack_lvl+0x66/0xa0
   print_report+0xd0/0x630
   kasan_report+0xe4/0x120
   nvmet_execute_disc_get_log_page+0xb15/0xc10
   process_one_work+0x8ac/0x1940
   worker_thread+0x4ee/0xe70
   kthread+0x2ce/0x3b0
   ret_from_fork+0x52e/0x780
   ret_from_fork_asm+0x1a/0x30
   </TASK>
  Allocated by task 253:
   __kmalloc_cache_noprof+0x21b/0x560
   nvmet_ports_make+0xed/0x9d0
   configfs_mkdir+0x485/0xf20
   vfs_mkdir+0x2b2/0x710
   filename_mkdirat+0x10d/0x460
   __x64_sys_mkdir+0x66/0x90
   do_syscall_64+0x10b/0x5f0
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
  Freed by task 253:
   kfree+0x2e7/0x510
   config_item_cleanup+0x115/0x190
   configfs_rmdir+0x7e5/0xa10
   vfs_rmdir+0x291/0x7b0
   filename_rmdir+0x395/0x560
   __x64_sys_rmdir+0x41/0x60
   do_syscall_64+0x10b/0x5f0
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

The allocation and the free are the configfs mkdir and rmdir of the
port. The read is the req->port->subsystems walk of the freed port.

Fix: delete the port's discovery controllers in nvme_loop_remove_port(),
before the flush of nvme_delete_wq (which then waits for those
deletions to finish), so no controller outlives the port. The diff is
below.

With the patch, removing the port also removes the discovery
controllers connected through it (the /dev/nvme node disappears) and
the same sequence completes without a KASAN report. The deletion does
not need nvmet_config_sem, so calling it while nvmet_disable_port()
holds the semaphore for write is safe; the unlink path already runs
nvmet_port_del_ctrls() under the same semaphore.

nvme_loop_remove_port() is the same on master ec4bfec84a86 (2026-12-29);
the only change to the file since the tested commit is in the queue
teardown (7fbfa0feb7bf).

I can send the reproducer and the full log if you want them.

Thanks,
Junzhe Yu
junzheyu1@gmail.com

Fixes: fe4a97918de0 ("nvme-loop: add support for multiple ports")
---
 drivers/nvme/target/loop.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/nvme/target/loop.c b/drivers/nvme/target/loop.c
index d04be1f..76c5a18 100644
--- a/drivers/nvme/target/loop.c
+++ b/drivers/nvme/target/loop.c
@@ -656,6 +656,15 @@ static int nvme_loop_add_port(struct nvmet_port *port)
 
 static void nvme_loop_remove_port(struct nvmet_port *port)
 {
+	/*
+	 * Discovery controllers reached through this port live on
+	 * nvmet_disc_subsys, which nvmet_port_subsys_drop_link() never
+	 * deletes.  They keep a raw ctrl->port pointer, so they must be
+	 * gone before the configfs release frees the port.  The flush of
+	 * nvme_delete_wq below waits for the queued deletions to finish.
+	 */
+	nvmet_port_del_ctrls(port, nvmet_disc_subsys);
+
 	mutex_lock(&nvme_loop_ports_mutex);
 	list_del_init(&port->entry);
 	mutex_unlock(&nvme_loop_ports_mutex);
