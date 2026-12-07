Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626898;
	b=ZYZI7Ji7CMGNCI4iklniiO0H5bDNrQ5Kh09BJgKe0H1Q84qIkBg41xpYi98Imo2JnIkp
	 Ec9n3RbeuQrv/YxLZiG9IBE4UhUwwFhp3ZmYR5qQ9c8S4Uv7tuMCjcalLOZOC+qmPxQ07
	 quPWpbqMmGGMqsQiSWnFh0+mhYjC9QHpDcUwCdf4OGCOmBR7nxlPvTvk54psYaTXuZ3BQ
	 tjhz4CMG95CblcXiPyzm5tGj6JkvgmQuKpFNJ3BqcuycL4GrVjmg+Gc9+/cmFtJ6B5+7L
	 iHalktTnmKUNNZ+G0Veglnw0sOIR4I5Y2IcWy/o7euHv/pyLsGu0WDBgepwJZBmvWkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QhT8D+2/E8l2MV32eenTtlbkBdDkofWPuG6FV62giYw=;
	b=IAaJWgjYoGZeYbbYmPgOgUK14Ccc2nBwcJUWlmYcEt/NDoRFdR+nrbGyqTD1mkeGPE5R
	 rsYjUHoEhW5S6N2ocVgq/IWNdzzrkWASU/tT6mzhwP1IIdiaPxyWHroWahlqfcp3SZGjy
	 XuRHDaNYLV+NtJOvCuvk+4DDP34nvEFPdIzzTE4HtAbNM8Vbyf8H9VSr9t83UJsSMk4ig
	 UVMmY1qS1sVifQPXfzLAooOSyd1gNPNg2z6jRE2pvJbf81/DKkkED/fGzv9mvLVRNcFZT
	 ktmG4dyEsujYlI8fTix6PMJwQWAzSoNM9kPIabpl1Q9gxhXMijzeIQg+Ze4c+eK1EOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RptckGhr;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE400606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 07:01:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE400606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RptckGhr
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f04e3bf46dso26893735ad.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 23:01:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796626897; x=1797231697; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QhT8D+2/E8l2MV32eenTtlbkBdDkofWPuG6FV62giYw=;
        b=RptckGhryA/K1baTZF82PpubSJmDUDMOQDiGvQ0q+9ITSr0Jbuscn/hRgjDa1rrRd3
         bSoviQcdo2bWpLKuhGAsiRYs9IuXRLV/V0KL6PDECRFdB/QaVPxIlVsaOAroe17D2/ZT
         wjFg3T0eqNdRT+JMuU66LafvdnYCxj9Z6aaHLEHhVGWKO8WvX04aUDvAX3xWMYF1lM+7
         l7ExWOMEQpOUwuLscjdYE7r3B8oLlXZS+eA9bhJWchUqusZKK+Bwe2/7sU85kUWGfeVC
         TF65icDJOJY4YZIag0iDP2q0B19crwyD/lGye5gXrUR2BxLS6x18ySn7h+P9OdE472Cy
         2MmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796626897; x=1797231697;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QhT8D+2/E8l2MV32eenTtlbkBdDkofWPuG6FV62giYw=;
        b=ZvSTaKlyK8Mk9hGRb2Z6g2Qnzx0cGseodUjz8Nj2rNpBLodMiiwWP/8uFW5h5e+xOs
         sNu/GZp7W0X5/F8TetJ7Bco91cZlapcL9QpaoVtjN7ncMsBZ/oSAZLwfAlZCjwKFz55q
         YF6pC30gTjnvjYoQTAYZKfk3n6Jrz7P1xIhbEJzijvRqF2385OiqVTV2wWJKO9Lmck0f
         Ed2pTK1Lkx4HuNFDwCpYOAblZDU7PlePOXNWwO1deTgdlzfdc+v0a8UWd06zZEEnJsVn
         CYP+drb2XA1eprQF+8RApMPtzt4vJiK+L7QL4w9aNJsrDtvbhAyqXBfeIxhItrWh6edS
         Ru6Q==
X-Forwarded-Encrypted: i=1; AL+hErEW8OlWD/DlJKVfhlTjCJp56ymPuYXy8fLe4ykZ4DqF+Nx96oz1OQuuDbOwgcrIsNu9K7N48YpyyW5i39w=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/bNTGBKIK0jg92tDYKhsOmtnbCiLYg1RuwegKjhdQLeklCZ+L
	fuLCscECuehlytxLtwqjvZNIhpYRM0YmbKOVjf0QcnXI9mgwP7fRciUK
X-Gm-Gg: AZFdTZeWyxwqNtzlf2UcKrsZt3PvouhRdrXFSMRQQ9VnIPFoqqjQUjRAN2emlOKOzMk
	ASQ5wnDHGE9D40n4Irl1U9VuZa15xzHTmp7o/hNFC5bCP+rmqkjkDMHret9FkF7yu6jFWyYRoW2
	6om6au+p8G48wUX9m/2iH5GVOrU5GpeAThN/dON/s0RYMX+pU9nE0qm1a6sp4Yt4LjtCwVbVac+
	RoV+rj6QWeGdl3/0Ss6cDKn/TxYlFEJF0ZntX7y23WkYLEV78WQ7uNKJIJyxgldqS/Rc54VjKlF
	OdzMr0cHo09a0hfU/Yk3WCPPlFicIma+4i87nWmrPngSCh/ybiNIP6r8pm5SBNy4Oew2H8zIbrf
	mJmLlujaggwqiJItsXNRbevp1NczwVgoaOLueVbV2KASoQkW8+ihQEjfe/42FYrto8PnosPgsQ3
	t1sBwEBknvs/4DCgIF/8s8EMbgthwxuba+WHlrXiOQNYcvuD3UAlhelOxkmfTX80Hl2TCHodHm1
	Sbxll6hQvbNM1WnF3L4Zr+KXO97TnZXGm9YhW3hjVJq4bhCU2vpEWAdD0ro0QaDyenw+19akzFE
	Mpvwe0sMS+fe7ArngJGOq59CeXlKz5agK9IEqAiscifisFf446GEa9n5/MfuBQt4CHcmuJTpXYv
	Ph5FhI6GOjgMs+6Gk/rd4wyoiqulru4XDNgmaBePnBS08NvM=
X-Received: by 2002:a17:903:40d1:b0:2ea:e084:332a with SMTP id d9443c01a7336-2f1ba22990amr97650925ad.56.1796626896939;
        Sun, 06 Dec 2026 23:01:36 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791b095sm44264925ad.29.2026.12.06.23.01.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:01:36 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Aaro Koskinen <aaro.koskinen@iki.fi>,
	Andreas Kemnade <andreas@kemnade.info>,
	Kevin Hilman <khilman@baylibre.com>,
	Roger Quadros <rogerq@kernel.org>,
	Tony Lindgren <tony@atomide.com>
Cc: linux-omap@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] bus: ti-sysc: remove device from restored_modules on remove
Date: Mon,  7 Dec 2026 15:01:30 +0800
Message-Id: <20261207070130.2593802-1-shunsheng1218@gmail.com>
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

For devices with SYSC_QUIRK_REINIT_ON_CTX_LOST, sysc_probe() allocates a
struct sysc_module pointing to the devm-allocated ddata and adds it to
sysc_soc->restored_modules, which sysc_reinit_modules() walks on
CPU_CLUSTER_PM_EXIT.  sysc_remove() never unlinks or frees this entry,
leaking the node and leaving a dangling ddata pointer once the device is
unbound.

Since sysc_context_notifier() runs under cpu_pm_notify() RCU read lock,
convert sysc_soc->restored_modules to RCU list helpers and call a new
sysc_del_restored() at the start of sysc_remove(), waiting for
synchronize_rcu() before freeing the entry and tearing down the device.

Fixes: 9d881361206e ("bus: ti-sysc: Add quirk handling for reinit on context lost")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Compile-tested with W=1 on arm64 (ARCH_K3=y, TI_SYSC=y).  No physical TI
OMAP/K3 hardware is available; tested in arm64 QEMU (CONFIG_CPU_PM=y +
KASAN + PROVE_RCU + lockdep) by compiling ti-sysc.c directly against the
in-kernel cpu_pm notifier chain: unpatched hits KASAN UAF in
sysc_context_notifier() via cpu_cluster_pm_exit(), while patched runs 60
remove cycles and live cpu_pm_unregister_notifier() cleanup with zero
warnings.  Note for older stable backports: sysc_cleanup_static_data()
relies on cpu_pm_unregister_notifier() calling synchronize_rcu() (commit
61f7eee7d466).
Assisted by AI (Claude/Gemini); all code and testing reviewed by the author.

 drivers/bus/ti-sysc.c | 34 ++++++++++++++++++++++++++++++----
 1 file changed, 30 insertions(+), 4 deletions(-)

diff --git a/drivers/bus/ti-sysc.c b/drivers/bus/ti-sysc.c
index 12285ad9ef51f..c48e4189790e8 100644
--- a/drivers/bus/ti-sysc.c
+++ b/drivers/bus/ti-sysc.c
@@ -20,6 +20,8 @@
 #include <linux/cpu_pm.h>
 #include <linux/delay.h>
 #include <linux/list.h>
+#include <linux/rculist.h>
+#include <linux/rcupdate.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/pm_domain.h>
@@ -2421,16 +2423,17 @@ static int __maybe_unused sysc_child_runtime_resume(struct device *dev)
 	return pm_generic_runtime_resume(dev);
 }
 
-/* Caller needs to take list_lock if ever used outside of cpu_pm */
 static void sysc_reinit_modules(struct sysc_soc_info *soc)
 {
 	struct sysc_module *module;
 	struct sysc *ddata;
 
-	list_for_each_entry(module, &sysc_soc->restored_modules, node) {
+	rcu_read_lock();
+	list_for_each_entry_rcu(module, &sysc_soc->restored_modules, node) {
 		ddata = module->ddata;
 		sysc_reinit_module(ddata, ddata->enabled);
 	}
+	rcu_read_unlock();
 }
 
 /**
@@ -2479,7 +2482,7 @@ static void sysc_add_restored(struct sysc *ddata)
 
 	mutex_lock(&sysc_soc->list_lock);
 
-	list_add(&restored_module->node, &sysc_soc->restored_modules);
+	list_add_rcu(&restored_module->node, &sysc_soc->restored_modules);
 
 	if (sysc_soc->nb.notifier_call)
 		goto out_unlock;
@@ -2491,6 +2494,26 @@ static void sysc_add_restored(struct sysc *ddata)
 	mutex_unlock(&sysc_soc->list_lock);
 }
 
+static void sysc_del_restored(struct sysc *ddata)
+{
+	struct sysc_module *restored_module = NULL, *pos;
+
+	mutex_lock(&sysc_soc->list_lock);
+	list_for_each_entry(pos, &sysc_soc->restored_modules, node) {
+		if (pos->ddata == ddata) {
+			list_del_rcu(&pos->node);
+			restored_module = pos;
+			break;
+		}
+	}
+	mutex_unlock(&sysc_soc->list_lock);
+
+	if (restored_module) {
+		synchronize_rcu();
+		kfree(restored_module);
+	}
+}
+
 static int sysc_notifier_call(struct notifier_block *nb,
 			      unsigned long event, void *device)
 {
@@ -3071,7 +3094,7 @@ static void sysc_cleanup_static_data(void)
 	mutex_lock(&sysc_soc->list_lock);
 	list_for_each_safe(pos, tmp, &sysc_soc->restored_modules) {
 		restored_module = list_entry(pos, struct sysc_module, node);
-		list_del(pos);
+		list_del_rcu(pos);
 		kfree(restored_module);
 	}
 	list_for_each_safe(pos, tmp, &sysc_soc->disabled_modules) {
@@ -3275,6 +3298,9 @@ static void sysc_remove(struct platform_device *pdev)
 	struct sysc *ddata = platform_get_drvdata(pdev);
 	int error;
 
+	if (ddata->cfg.quirks & SYSC_QUIRK_REINIT_ON_CTX_LOST)
+		sysc_del_restored(ddata);
+
 	/* Device can still be enabled, see deferred idle quirk in probe */
 	if (cancel_delayed_work_sync(&ddata->idle_work))
 		ti_sysc_idle(&ddata->idle_work.work);
-- 
2.34.1

