Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.181.183.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798102960;
	b=qBGjAQzI0vYo7UJ229bbHiT15yWxViwaintgOnPeSimpkFHI5NK6+zRjUXwm5uMBSJj6
	 +7tSJ+JSYYBxG3YLsRfZ5NfeHZ667c2L3e7nikfk/BM23ntiw2/iBpRG0Cy528GFHZ/Kf
	 aYuhCeQVbMBwEEcyT8M/lNtwvaLbTxGT4QUMmPNEnjrbGN5B/JHkoCMDbBrNVIVFIosgW
	 YofwIXBvH/QtLgK6GYuBV9idRZlZNK0W0SAH/3cARh3nXuANE5fnrrKDVNZ6WekdZ1K0W
	 e/+h5bLL06IkMKcRonS5hMSfSYKeqyCTGgtN1C6qCOqY1q03QWG6cwevUkUWVa5plPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102960;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:X-Originating-IP:
	 X-ClientProxiedBy:X-KSMG-AntiPhishing:X-KSMG-AntiSpam-Auth:
	 X-KSMG-AntiSpam-Envelope-From:X-KSMG-AntiSpam-Info:
	 X-KSMG-AntiSpam-Interceptor-Info:X-KSMG-AntiSpam-Lua-Profiles:
	 X-KSMG-AntiSpam-Method:X-KSMG-AntiSpam-Rate:X-KSMG-AntiSpam-Status:
	 X-KSMG-AntiSpam-Version:X-KSMG-AntiVirus:X-KSMG-AntiVirus-Status:
	 X-KSMG-KATA-Status:X-KSMG-LinksScanning:X-KSMG-Message-Action:
	 X-KSMG-Rule-ID;
	bh=cISKLUHBGrRE1yWfjgV+MVcIgXX7QPxVqCaP15Y/alg=;
	b=C0hvobEucsU6NpFbfKaNqIjofcRBBavHhB8bWtOXuTsXIjsvBbI2N4P8itMYSzk+WCgV
	 RCuH9iPJsXlgHya5qJjLCwkdXk0u4yCodQusS9nIrOiNPaqlWR3Fmb/0XyNNNHyQgGhW1
	 4jAtL7VvWBGvkFuVALry6aTCcNooXLIvF1wiCjzKH1UoXytgrrYkbm3YggDfY9KKMjbhP
	 wBHuVyQHvCoKqNeOr956BqGwq+Z+iVd8xZfUN/8UaHPhV5sFdKyeCTN86l8ERgLL1fM6U
	 OOHXCj0SB+7cGFt0KVALGkFb3OhpyK2OrjyhqTeTbnqZ8oHcQxQIPJDXIXtuSdGuuwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=salutedevices.com;
	spf=pass smtp.mailfrom=salutedevices.com;
	dkim=pass header.d=salutedevices.com header.i=@salutedevices.com header.a=rsa-sha256 header.s=post header.b=lB4zTpt6;
	arc=none smtp.remote-ip=95.181.183.35
Received: from mx5.sberdevices.ru (mx5.sberdevices.ru [95.181.183.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3474606A33A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:02:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3474606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=salutedevices.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=salutedevices.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=salutedevices.com header.i=@salutedevices.com header.a=rsa-sha256 header.s=post header.b=lB4zTpt6
Received: by mx5.sberdevices.ru (Postfix, from userid 993)
	id E6E23240059; Thu, 24 Dec 2026 12:02:34 +0300 (MSK)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx5.sberdevices.ru E6E23240059
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=salutedevices.com;
	s=post; t=1798102954;
	bh=cISKLUHBGrRE1yWfjgV+MVcIgXX7QPxVqCaP15Y/alg=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-ID:To:From;
	b=lB4zTpt6s0DXwMJ+9JmRScrpUNSx2g4EFCDJNLTuVMy0ARM7EjaXq3R/o0GFZS0w6
	 Sl5VSHb1hsV7GZDmEmgz4t6Tllr+2n3fvTNnI6KrtQY3uwwCw5+bZr6Y1QLztilRL+
	 o8dpkVOSD3eAwC72k1CDG6dKH8e3yUFbXr6en8etJX9mC2B2M7u55rTIvmooF+ZuXt
	 I5gb0nQdbJWgvVDP6b2YY7s87bQ+3kIavU97XL9dWvY0HURUH8Uvusr+5rquhM73zf
	 wInRnQFZg03toIIWdNeU2nWj/Z95ClTQLE/wk5iOlTQbb20yw8E+PiOnNwAJ8lYTkW
	 AitVi0dAvaFbA==
Received: from smtp.sberdevices.ru (p-exch-cas-s-m2.sberdevices.ru [172.16.210.3])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(Client CN "*.sberdevices.ru", Issuer "Russian Trusted Sub CA" (not verified))
	by mx5.sberdevices.ru (Postfix) with ESMTPS;
	Thu, 24 Dec 2026 12:02:28 +0300 (MSK)
From: Evgeny Bachinin <eabachinin@salutedevices.com>
Date: Thu, 24 Dec 2026 11:53:08 +0300
Subject: [PATCH 3/6] tee: optee: force complete requests to avoid hangs
 during shutdown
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
Message-ID: <20261224-optee_fix_reboot_hangs-v1-3-f6445b1e28bb@salutedevices.com>
References: <20261224-optee_fix_reboot_hangs-v1-0-f6445b1e28bb@salutedevices.com>
In-Reply-To: <20261224-optee_fix_reboot_hangs-v1-0-f6445b1e28bb@salutedevices.com>
To: Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>
CC: <kernel@salutedevices.com>, <evgen89bachinin@gmail.com>,
	<op-tee@lists.trustedfirmware.org>, <linux-kernel@vger.kernel.org>,
	<rulkc@linuxtesting.org>, Evgeny Bachinin <eabachinin@salutedevices.com>,
	Pavel Shpakovskiy <pashpakovskii@salutedevices.com>
X-Mailer: b4 0.14.2
X-ClientProxiedBy: p-exch-cas-s-m2.sberdevices.ru (172.16.210.3) To
 p-exch-cas-s-m2.sberdevices.ru (172.16.210.3)
X-KSMG-AntiPhishing: NotDetected
X-KSMG-AntiSpam-Auth: dkim=none
X-KSMG-AntiSpam-Envelope-From: eabachinin@salutedevices.com
X-KSMG-AntiSpam-Info: LuaCore: 139 0.3.139 774ac3deb691ec43dc651ed21a61d7679e3f8555, {Tracking_from_domain_doesnt_match_to}, d41d8cd98f00b204e9800998ecf8427e.com:7.1.1;smtp.sberdevices.ru:5.0.1,7.1.1;salutedevices.com:7.1.1;127.0.0.199:7.1.2, {Tracking_test_seen_ips_negative}, {Tracking_test_seen_urls_domains_negative}, FromAlignment: s
X-KSMG-AntiSpam-Interceptor-Info: scan successful
X-KSMG-AntiSpam-Lua-Profiles: 208754 [Dec 24 2026]
X-KSMG-AntiSpam-Method: none
X-KSMG-AntiSpam-Rate: 0
X-KSMG-AntiSpam-Status: not_detected
X-KSMG-AntiSpam-Version: 6.1.1.29
X-KSMG-AntiVirus: Kaspersky Secure Mail Gateway, version 2.1.1.8310, bases: 2026/12/24 08:02:00 #29043616
X-KSMG-AntiVirus-Status: NotDetected, skipped
X-KSMG-KATA-Status: Not Detected
X-KSMG-LinksScanning: NotDetected
X-KSMG-Message-Action: skipped
X-KSMG-Rule-ID: 5

From: Pavel Shpakovskiy <pashpakovskii@salutedevices.com>

After introduction of optee_shutdown() and optee_disable_shm_cache()
deadlocks appeared during shutdown, preventing device from rebooting in
different cases (when clients requests are in progress)

=== Example of one of the problems

Invoking optee_disable_shm_cache() requires all secure threads to be
idle (THREAD_STATE_FREE). If at least one secure thread is suspended in
RPC that requires interaction with tee-supplicant, which suddenly stuck
in userspace and unresponsive, the OPTEE_SMC_DISABLE_SHM_CACHE returns
EBUSY and the shutting down the device (reboot) can wait indefinitely
for a TEE call to complete - see Reproducer.

.shutdown() can be called when supplicant is still alive and at worst
is hung in userspace ("reboot -f" case).

Solution:
hence we need to forcibly call optee_supp_release() to wake up
sleepers. The Client Applications then resume their secure threads and
allow the cache to be cleaned by means of optee_disable_shm_cache()
preventing shutdown hangs.

optee_supp_release call allows:
1) complete queued and in-flight requests with TEEC_ERROR_COMMUNICATION
2) due to (1) unblock the secure threads, stuck in RPC. They become
THREAD_STATE_FREE, so optee_disable_shm_cache() starts succeeding
3) safe to call when no supplicant is registered (e.g. exited): it also
aborts requests of clients (with supp_nowait = false) that were queued
with no supplicant available, hence hanging forever

Signed-off-by: Pavel Shpakovskiy <pashpakovskii@salutedevices.com>
---

=== Reproducer

NOTE:
below the one of client_application's thread is never shown in logs
because it stuck in optee_supp_thrd_req::wait_for_completion_killable
and hung-task detector skips TASK_KILLABLE tasks.

$ # Reduce timeout of hung detector from 120 sec to 30 sec
$ adb shell sysctl -w kernel.hung_task_timeout_secs=30
$ # Emulate unresponsive/stuck tee-supplicant
$ adb shell pkill -STOP tee-supplicant
$ adb shell client_application
< ... hang ... >
$ adb shell client_application
< ... hang ... >

(console)> busybox reboot -f

[T28] INFO: task client_application:339 blocked for more than 30seconds
[T28]     Tainted: G O 6.16.12-gbb7d6d130d52-sdkernel #1
[T28] task:client_application state:D stack:0
[T28] Call trace:
[T28]  __switch_to+0xe4/0x1a0 (T)
[T28]  __schedule+0x35c/0x7f0
[T28]  schedule+0x34/0xf0
[T28]  schedule_timeout+0xd4/0x110
[T28]  wait_for_completion+0x78/0x190
[T28]  optee_notif_wait+0x28c/0x2c0
[T28]  optee_rpc_cmd+0x40c/0x4c0
[T28]  optee_smc_do_call_with_arg+0x34c/0x680
[T28]  optee_open_session+0x180/0x270
[T28]  tee_ioctl_open_session+0x3d8/0x470
[T28]  tee_ioctl+0x508/0xf30
[T28]  compat_ptr_ioctl+0x20/0x40
[T28]  __arm64_compat_sys_ioctl+0x124/0x1e0
[T28]  invoke_syscall+0x64/0xf0
[T28]  el0_svc_common.constprop.0+0x40/0xe0
[T28]  do_el0_svc_compat+0x1c/0x40
[T28]  el0_svc_compat+0x2c/0x80
[T28]  el0t_32_sync_handler+0xb0/0x140
[T28]  el0t_32_sync+0x1a0/0x1a4

[T28] INFO: task busybox:341 blocked for more than 30 seconds
[T28]      Tainted: G O 6.16.12-gbb7d6d130d52-sdkernel #1
[T28] task:busybox         state:D stack:0
[T28] Call trace:
[T28]  __switch_to+0xe4/0x1a0 (T)
[T28]  __schedule+0x35c/0x7f0
[T28]  schedule+0x34/0xf0
[T28]  schedule_timeout+0xd4/0x110
[T28]  wait_for_completion+0x78/0x190
[T28]  optee_cq_wait_for_completion+0x54/0x100
[T28]  __optee_disable_shm_cache+0xc8/0x10c
[T28]  optee_shutdown+0x44/0x54
[T28]  platform_shutdown+0x24/0x40
[T28]  device_shutdown+0x124/0x230
[T28]  kernel_restart+0x44/0xb0
[T28]  __do_sys_reboot+0x114/0x240
[T28]  __arm64_sys_reboot+0x24/0x30
[T28]  invoke_syscall+0x64/0xf0
[T28]  el0_svc_common.constprop.0+0x40/0xe0
[T28]  do_el0_svc_compat+0x1c/0x40
[T28]  el0_svc_compat+0x2c/0x80
[T28]  el0t_32_sync_handler+0xb0/0x140
[T28]  el0t_32_sync+0x1a0/0x1a4
---
 drivers/tee/optee/smc_abi.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/tee/optee/smc_abi.c b/drivers/tee/optee/smc_abi.c
index 51624443359bfb481af6db64cb0f50c2d5d3d284..282faad21eba83ae28986aacf01bcf73adb2d545 100644
--- a/drivers/tee/optee/smc_abi.c
+++ b/drivers/tee/optee/smc_abi.c
@@ -1542,6 +1542,13 @@ static void optee_shutdown(struct platform_device *pdev)
 {
 	struct optee *optee = platform_get_drvdata(pdev);
 
+	/*
+	 * Force complete all pending, every already queued and in-flight
+	 * requests with TEEC_ERROR_COMMUNICATION. Secure threads stuck in RPC
+	 * return and become idle. Safe to call even w/o supplicant registered
+	 */
+	optee_supp_release(&optee->supp);
+
 	if (!optee->rpc_param_count)
 		optee_disable_shm_cache(optee);
 }

-- 
2.34.1

