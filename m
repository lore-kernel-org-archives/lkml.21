Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798437443;
	b=H4p3mS/1SWP3NDv5fD31faaHUGsImVuaWbxSj1AF4R3REbydLnm9IZeK2MC9Z+aTkpfQ
	 MVgKI65DNsJRRwTTb0QHO5CPGqgQSYJvnp+1S7occzcpxj58YVunJteDs4/nAVwyrFuD/
	 1vSBD+LAod1OE+qAr20iQqMzmn5akyIVIlmdBr22OGT+omlwLWVvspmLLN5gdJgicRNAt
	 xS02P9MVg87j8eYejbkIxtSaK4AUpSwx77gDfWuKbn4QmY8i0PeKK4gPKHypk8N3CeRDL
	 aERCRvzYcJJ6HXw0waikvSZfuWUG+RJ64RhEbMGourjBmHn8KVKp7rIFVnhU8ZCb9Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798437443;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vxZOThDMaFDTVi3e0FVnqNxVx5K5cXHJBTjCRy7zKnU=;
	b=u0KBYo5bjoYvmq91frRx74AsFDssZ/GqR63nxrNmiQWKvoBPqLxWYSzNaNNRHAybFevM
	 5+GvqMLyxcBGJU3SRN5QtzuGm0WupR82dP5MURlyRQA9IA7mic7ujMrqmORjItkOp1l2G
	 x/K4vYoXIXBzxwT/zDCu7o0r6TVAx3jjRPCxLhnCkq1Mhi3BorgTMvFmA94P8lgqBlkg5
	 8sQ0IPDsoWm6+HqxZzOQNRwkAZAF13bwP2b4sfo28m/CmDVFJiT5tKzXlPbrd9kkB8QpF
	 RRDdMTTGkF3PC6XgMYbKt07mpRkgp/Vu87tX+q0utUaPidZkGTu+wnNSl890oalNtTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50787606A684
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:57:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50787606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bb70e0be6fso3071671a91.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 21:57:23 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798437443; x=1799042243;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vxZOThDMaFDTVi3e0FVnqNxVx5K5cXHJBTjCRy7zKnU=;
        b=oGrCKxLRs59z9DG34t8+7PbQ/S8IjrDOpiWBv74zM7nu4V9VVgvuSiwIwKqQMIPcqi
         Areg0IATz/J+yp9oLLvJziBe/Lxs7GD6D+s3OIivyo9g6O2c5j3QcMASxLol5b16V1OD
         EKaUm5WUkBFNt6ywEMLzmoC46oEHvOqXvMPATRF8BZxjsj3nNIFUu70l+F09sB01xl17
         dRAi950SaIu9svDwCvUEhZ9x7Te5I88InH9XhJQahGg+hjfrH0pP57rHiDXmrwbx+Wj0
         EXYLwWZ1WGpb0sykuWaDwkx06kE1k5OrV/7qvo+9j3M0k1MnwApgqN5rUjVJgGzp8a1+
         0RsA==
X-Forwarded-Encrypted: i=1; AL+hErGSh9w5ABKHh66VvGurXvhmK1ycUdSJY14VhG8zmn08IWbqViFvAOlUbN06XCPr8sQpHtwo6kYOLrT9pYc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSyJFCpZc0EAB73jEwGhJVHw4z8HUsFn8M6ZKbuB8YlT7I9r2Z
	eDd4EzlA/oNoS2YC4WwkNXGaOw3NHAFX0OSO8N859NP51SmVIxgqtqad
X-Gm-Gg: AZFdTZc2vVv+WgR5xCLT8o8bTgbd/LCYvdbmb4FgXvUlMCTCDCOxZSM0Afjtsqv+EkH
	QVIhhirnQUTYDzwqoQ8nhDZx+DCuD4RLPnoIVtSQBqdCu//P73KkuFqdrkKk4pHdAuE9lNXgVSE
	bzpuSMtoIEsGqf3bLe3g2xhWqTIhR4PMvEW0uPXt2Eyvg6DP0V4GqVpr8EIur+jf9kw1t/ZbNxq
	DRsBfFuet+K7BaPTt8gMj51rbzf46in4mLV8K7VzMXJGHiiCyyx08jRR341lzhrDfQ4mjjTookb
	5icS66QwHPkbuacaqvmjVmfPQIB9w5mwmLlu8KX6bFHMDdRTUzRC8CfXezgeSb9nOzLnYkdQa6I
	eYV+NWWdIXHGIwfuWKhzaxbvYsKdk4iQnkuIGEoBst0AwvQHx87AeabcOc+kfylFuppkj9vE7s+
	2wwUWVmnEodTNX0G+3npWTzXPMeRvCeeOcimDDXo01ytm2j89P55wEfI/oSodfDlaPcWn9vIfam
	yiqVhZPxQtddM3vT/z1OyUVXwwt1wY6Ms8TzQs4ReMm/kh71xty2FpezWdcqIJqy3I9ca3VBRvK
	JGzL49hIGAnXwJl2WArquYauTXwf2kKb6szAW2VusFr27lLW3GxAUwf8nSSp66xxJv/RzJurkKt
	r
X-Received: by 2002:a17:90b:4d88:b0:3bb:f584:301e with SMTP id 98e67ed59e1d1-3bbf584309cmr11482361a91.21.1798437442364;
        Sun, 27 Dec 2026 21:57:22 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc0099250bsm22276555a91.2.2026.12.27.21.57.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:57:22 -0800 (PST)
From: Hongyu Xie <xiehongyu1@kylinos.cn>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Kees Cook <kees@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Juergen Gross <jgross@suse.com>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G . Piccoli" <gpiccoli@igalia.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-watchdog@vger.kernel.org,
	kvmarm@lists.linux.dev,
	virtualization@lists.linux.dev,
	linux-perf-users@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hongyu Xie <xiehongyu1@kylinos.cn>
Subject: [PATCH 3/7] watchdog: add WDOG_STOP_ON_PANIC support and wire up sbsa_gwdt
Date: Mon, 28 Dec 2026 13:56:42 +0800
Message-Id: <20261228055646.13626-4-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
References: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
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

During a kernel panic on arm64 servers, an active short-timeout
hardware watchdog such as ARM SBSA GWDT can assert a WS1 reset before
pstore/ramoops flushes, panic console output, panic_timeout delay, or
crash_kexec_post_notifiers kdump transitions complete (Scenario S7).

Introduce a generic WDOG_STOP_ON_PANIC flag, watchdog_stop_on_panic()
helper, and atomic panic_notifier_list hook (plus the global
watchdog.stop_on_panic override parameter) in watchdog_core so opted-in
hardware watchdogs with atomic-safe MMIO stop callbacks are stopped on
panic. Expose sbsa_gwdt.stop_on_panic to opt into stopping SBSA GWDT on
panic, and document both parameters along with the
crash_kexec_post_notifiers requirement for kdump and the atomic-stop
constraint on watchdog.stop_on_panic=1.

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 .../admin-guide/kernel-parameters.txt         | 20 ++++++
 .../watchdog/watchdog-parameters.rst          | 11 ++++
 drivers/watchdog/sbsa_gwdt.c                  | 10 ++-
 drivers/watchdog/watchdog_core.c              | 62 +++++++++++++++++++
 include/linux/watchdog.h                      | 15 +++++
 5 files changed, 117 insertions(+), 1 deletion(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index de5236193de1..4c0307d46942 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -6882,6 +6882,15 @@ Kernel parameters
 			cost of significant additional memory use for tables.
 
 
+	sbsa_gwdt.stop_on_panic=
+			[HW,WDT,ARM64]
+			Format: <bool>
+			Opt in to WDOG_STOP_ON_PANIC so ARM SBSA Generic
+			Watchdog is stopped atomically on kernel panic
+			(default: N). When using kdump, also specify
+			crash_kexec_post_notifiers so panic_notifier_list
+			runs before __crash_kexec().
+
 	sched_proxy_exec= [KNL]
 			Enables or disables "proxy execution" style
 			solution to mutex-based priority inversion.
@@ -8607,6 +8616,17 @@ Kernel parameters
 			or other driver-specific files in the
 			Documentation/watchdog/ directory.
 
+	watchdog.stop_on_panic=
+			[HW,WDT]
+			Format: <-1|0|1>
+			Override WDOG_STOP_ON_PANIC policy across registered
+			watchdog devices (-1 = honour per-driver opt-in
+			[default], 0 = never stop on panic, 1 = force stop
+			on panic). Setting 1 invokes ops->stop in atomic
+			panic context and must only be used when active
+			watchdog drivers use atomic-safe MMIO stop callbacks.
+			Combine with crash_kexec_post_notifiers for kdump.
+
 	watchdog_thresh=
 			[KNL]
 			Set the hard lockup detector stall duration
diff --git a/Documentation/watchdog/watchdog-parameters.rst b/Documentation/watchdog/watchdog-parameters.rst
index f648be2b77e2..52e8825bef57 100644
--- a/Documentation/watchdog/watchdog-parameters.rst
+++ b/Documentation/watchdog/watchdog-parameters.rst
@@ -31,6 +31,14 @@ watchdog core:
     stop_on_reboot:
 	Stops watchdogs on reboot (0 = keep watching, 1 = stop).
 
+    stop_on_panic:
+	Controls stopping running watchdogs via panic_notifier_list
+	(-1 = follow driver WDOG_STOP_ON_PANIC opt-in [default],
+	0 = keep watching, 1 = force stop on panic). Only enable 1
+	when active watchdog drivers implement atomic-safe MMIO stop
+	callbacks; pass crash_kexec_post_notifiers if kdump should run
+	after panic notifiers.
+
 -------------------------------------------------
 
 aaeon_mcu_wdt:
@@ -518,6 +526,9 @@ sbsa_gwdt:
 	(default=kernel config parameter)
     early_enable:
 	Watchdog is started on module insertion (default=0)
+    stop_on_panic:
+	Stop SBSA GWDT on kernel panic via WDOG_STOP_ON_PANIC to
+	preserve crash logs or post-notifier kdump (default=0)
 
 -------------------------------------------------
 
diff --git a/drivers/watchdog/sbsa_gwdt.c b/drivers/watchdog/sbsa_gwdt.c
index b91f4c372783..c0a9ac8c29f2 100644
--- a/drivers/watchdog/sbsa_gwdt.c
+++ b/drivers/watchdog/sbsa_gwdt.c
@@ -132,6 +132,11 @@ module_param(early_enable, bool, 0);
 MODULE_PARM_DESC(early_enable,
 		 "Watchdog is started on module insertion (default=0)");
 
+static bool stop_on_panic;
+module_param(stop_on_panic, bool, 0444);
+MODULE_PARM_DESC(stop_on_panic,
+		 "Stop watchdog on kernel panic to preserve kdump/crash logs");
+
 /*
  * Arm Base System Architecture 1.0 introduces watchdog v1 which
  * increases the length watchdog offset register to 48 bits.
@@ -408,6 +413,8 @@ static int sbsa_gwdt_probe(struct platform_device *pdev)
 	}
 
 	watchdog_stop_on_reboot(wdd);
+	if (stop_on_panic)
+		watchdog_stop_on_panic(wdd);
 	ret = devm_watchdog_register_device(dev, wdd);
 	if (ret) {
 		if (early_action)
@@ -415,8 +422,9 @@ static int sbsa_gwdt_probe(struct platform_device *pdev)
 		return ret;
 	}
 
-	dev_info(dev, "Initialized with %ds timeout @ %u Hz, action=%d.%s\n",
+	dev_info(dev, "Initialized with %ds timeout @ %u Hz, action=%d%s.%s\n",
 		 wdd->timeout, gwdt->clk, action,
+		 stop_on_panic ? ", stop_on_panic=1" : "",
 		 watchdog_hw_running(wdd) ? " [enabled]" : "");
 
 	return 0;
diff --git a/drivers/watchdog/watchdog_core.c b/drivers/watchdog/watchdog_core.c
index 2948fe52e093..26b067e1f7ce 100644
--- a/drivers/watchdog/watchdog_core.c
+++ b/drivers/watchdog/watchdog_core.c
@@ -35,6 +35,8 @@
 #include <linux/err.h>		/* For IS_ERR macros */
 #include <linux/of.h>		/* For of_alias_get_id */
 #include <linux/property.h>	/* For device_property_read_u32 */
+#include <kunit/visibility.h>
+#include <linux/panic_notifier.h>
 #include <linux/suspend.h>
 
 #include "watchdog_core.h"	/* For watchdog_dev_register/... */
@@ -48,6 +50,11 @@ static int stop_on_reboot = -1;
 module_param(stop_on_reboot, int, 0444);
 MODULE_PARM_DESC(stop_on_reboot, "Stop watchdogs on reboot (0=keep watching, 1=stop)");
 
+static int stop_on_panic = -1;
+module_param(stop_on_panic, int, 0444);
+MODULE_PARM_DESC(stop_on_panic,
+		 "Stop watchdogs on panic (-1=driver default, 0=keep watching, 1=stop atomic-safe watchdogs)");
+
 /*
  * Deferred Registration infrastructure.
  *
@@ -176,6 +183,40 @@ static int watchdog_reboot_notifier(struct notifier_block *nb,
 	return NOTIFY_DONE;
 }
 
+VISIBLE_IF_KUNIT void
+watchdog_apply_stop_on_panic_policy(struct watchdog_device *wdd,
+				    int param_override)
+{
+	if (param_override != -1)
+		assign_bit(WDOG_STOP_ON_PANIC, &wdd->status, param_override);
+}
+EXPORT_SYMBOL_IF_KUNIT(watchdog_apply_stop_on_panic_policy);
+
+VISIBLE_IF_KUNIT int watchdog_handle_panic_device(struct watchdog_device *wdd)
+{
+	if (watchdog_hw_running(wdd) && wdd->ops && wdd->ops->stop) {
+		int ret = wdd->ops->stop(wdd);
+
+		if (!ret)
+			clear_bit(WDOG_HW_RUNNING, &wdd->status);
+		trace_watchdog_stop(wdd, ret);
+		return ret;
+	}
+
+	return 0;
+}
+EXPORT_SYMBOL_IF_KUNIT(watchdog_handle_panic_device);
+
+static int watchdog_panic_notifier(struct notifier_block *nb,
+				   unsigned long code, void *data)
+{
+	struct watchdog_device *wdd;
+
+	wdd = container_of(nb, struct watchdog_device, panic_nb);
+	watchdog_handle_panic_device(wdd);
+	return NOTIFY_DONE;
+}
+
 static int watchdog_restart_notifier(struct notifier_block *nb,
 				     unsigned long action, void *data)
 {
@@ -352,6 +393,23 @@ static int ___watchdog_register_device(struct watchdog_device *wdd)
 				wdd->id, ret);
 	}
 
+	/* Module parameter to force watchdog policy on panic. */
+	watchdog_apply_stop_on_panic_policy(wdd, stop_on_panic);
+
+	if (test_bit(WDOG_STOP_ON_PANIC, &wdd->status)) {
+		if (!wdd->ops->stop) {
+			pr_warn("watchdog%d: stop_on_panic not supported\n", wdd->id);
+		} else {
+			wdd->panic_nb.notifier_call = watchdog_panic_notifier;
+
+			ret = atomic_notifier_chain_register(&panic_notifier_list,
+							     &wdd->panic_nb);
+			if (ret)
+				pr_warn("watchdog%d: Cannot register panic notifier (%d)\n",
+					wdd->id, ret);
+		}
+	}
+
 	return 0;
 }
 
@@ -411,6 +469,10 @@ static void __watchdog_unregister_device(struct watchdog_device *wdd)
 	if (test_bit(WDOG_NO_PING_ON_SUSPEND, &wdd->status))
 		unregister_pm_notifier(&wdd->pm_nb);
 
+	if (test_bit(WDOG_STOP_ON_PANIC, &wdd->status) && wdd->ops->stop)
+		atomic_notifier_chain_unregister(&panic_notifier_list,
+						 &wdd->panic_nb);
+
 	watchdog_dev_unregister(wdd);
 	ida_free(&watchdog_ida, wdd->id);
 }
diff --git a/include/linux/watchdog.h b/include/linux/watchdog.h
index 5a3c35968cc8..d5f0247aefb2 100644
--- a/include/linux/watchdog.h
+++ b/include/linux/watchdog.h
@@ -87,6 +87,7 @@ struct watchdog_ops {
  * @restart_nb:	The notifier block to register a restart function.
  * @pm_nb:	The notifier block to stop watchdog on suspend and restart it
  *		on resume.
+ * @panic_nb:	The notifier block to stop watchdog on panic.
  * @driver_data:Pointer to the drivers private data.
  * @wd_data:	Pointer to watchdog core internal data.
  * @status:	Field that contains the devices internal status bits.
@@ -116,6 +117,7 @@ struct watchdog_device {
 	struct notifier_block reboot_nb;
 	struct notifier_block restart_nb;
 	struct notifier_block pm_nb;
+	struct notifier_block panic_nb;
 	void *driver_data;
 	struct watchdog_core_data *wd_data;
 	unsigned long status;
@@ -126,6 +128,7 @@ struct watchdog_device {
 #define WDOG_HW_RUNNING		3	/* True if HW watchdog running */
 #define WDOG_STOP_ON_UNREGISTER	4	/* Should be stopped on unregister */
 #define WDOG_NO_PING_ON_SUSPEND	5	/* Ping worker should be stopped on suspend */
+#define WDOG_STOP_ON_PANIC	6	/* Should be stopped on panic */
 	struct list_head deferred;
 };
 
@@ -172,6 +175,12 @@ static inline void watchdog_stop_ping_on_suspend(struct watchdog_device *wdd)
 	set_bit(WDOG_NO_PING_ON_SUSPEND, &wdd->status);
 }
 
+/* Use the following function to stop the watchdog on kernel panic */
+static inline void watchdog_stop_on_panic(struct watchdog_device *wdd)
+{
+	set_bit(WDOG_STOP_ON_PANIC, &wdd->status);
+}
+
 /* Use the following function to check if a timeout value is invalid */
 static inline bool watchdog_timeout_invalid(const struct watchdog_device *wdd,
 					    unsigned int t)
@@ -235,4 +244,10 @@ int watchdog_set_last_hw_keepalive(struct watchdog_device *, unsigned int);
 /* devres register variant */
 int devm_watchdog_register_device(struct device *dev, struct watchdog_device *);
 
+#if IS_ENABLED(CONFIG_KUNIT)
+void watchdog_apply_stop_on_panic_policy(struct watchdog_device *wdd,
+					 int param_override);
+int watchdog_handle_panic_device(struct watchdog_device *wdd);
+#endif
+
 #endif  /* ifndef _LINUX_WATCHDOG_H */
-- 
2.32.0

