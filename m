Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577742;
	b=s31xkqlBMGKoY/UQ5b+eMwU6yrsi3QNbpVsdFDUIlVjxcEpwTGBD8PT5MHhCTiOmCU6o
	 /JrWWdalp5sz9cftsGLE55hBxV7UvQYmu4i8aNNz83NKZVLThQ24EEPRCkAmcvSB4IsK8
	 5eJDJsEwqST5TM/SJ1BEANIzNMVSgi22AYiXz/7+Xb3tJ/Wr68ArlYkdUHyuUYUoJG02W
	 vtq/Gyw1eA3DGyUGfoAXVzVi15+LgGARRWPpErrlZkINpHIBHZnAeySmxawNRt5bnk5Sv
	 Jw6QOcTQz4acgDNhdqa3fiLUfy65GKJVKsUtr61pn83zzEQNBFPtpzzMisOZCxJTyGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=hZh04KKHsimWh9KJeu76+BuFQRCo4s7DmysGPn0RXg4=;
	b=2v3ry/cSiocs5ffnBgmDD5dr8Ir/Gdt2vNMxztGin6fWV+IIInn6CRgP82wbDvHFQO9R
	 GXxj1kTQumkHWNtoyTRTNnw4Wgj0MXi+np27ruw6Vx0TlCLu70Ucfsay2CsimaGOyRJ33
	 QwnUzGurVEgkas+zk8Q+ZhI69jFpZQ9T4ZGcpYJtWA777sVExmsIMao7XKIU8gAEilo4p
	 QbQlWU6mUEk9dCj23BleManz6gJvaMpFAL5azActnBAawUAvOgoTDaIJ7Ud8n7Y5H3290
	 k0oKGhr0Ejph80w+vuAemUGRCwxZpc1RZMIsWFSQfZ/l3ssdi9p2tuv/3lGe+ld7C/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jI2sq582;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E22606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 17:22:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44E22606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jI2sq582
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5b37993ecso9778846c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 09:22:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796577741; x=1797182541; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hZh04KKHsimWh9KJeu76+BuFQRCo4s7DmysGPn0RXg4=;
        b=jI2sq582eXpQsMwMK3H4e8Etnc9n2Knzxc74wRhBN6oV5qoX2WSo3NDyalu2iqDQow
         /TBKYcdoMpRphqX0lHzKmmm+1aNT+SWmc0hfgAUfs0WilSVozFfsS7UlzCT1A8Fx4/dH
         i4K+4p3nQAV9LCn6iZfE37CNeL6i7rQ2vaKI9eI8VZeFW4HFG/ch390EbAymUrtt4Uzi
         DAu7Ygz57waXx+6ztMiyKbm/4offPXqN5c9PpWgXU5Vplrs4SwCZbrnoBTjl0vIOR7lb
         UmpYRf6OVCcQN8uQ0wFhq8UitWJyKOsovJwWGNqer2YzRKCwgxNsO0D2pnemofXPkxXA
         XSCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577741; x=1797182541;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hZh04KKHsimWh9KJeu76+BuFQRCo4s7DmysGPn0RXg4=;
        b=uLgFPflO2vb+LiZGIqMwTQOUTGJdv+WiFaDriJf9W13ciSui6xjyVTzr4Tq0hTkV61
         437HHpQY7vOoighOtmX6Vc0bGnQt6LWqHiAJJElzWNsKzDkidBgb3RZp2x16t/WMS0Xr
         RBCmipJ1OQwnQHlinAjk+jr18CuwfMjgDEwWNT2nSL1TH737VnZW9o2FihA9I/yhJChh
         R+aKFJTbkfRBJy089n1FILFt7x7vT+UTdKpATTKbWandGp05Y4tnskT3PBYRlrAIBwRG
         FEy9aTsI31IHcZ0PERb53puI+npOHlysQuBPAdAh6etTqybR16SE8ZAkX6drBgUdLCvm
         Mv6Q==
X-Forwarded-Encrypted: i=1; AL+hErHyEr5+bdHLZeL45vFFUzIe6htJ5o0dLl3q7MykCZf06pXzzZFdTqDdvb3hQQoH7flZU2yHPHZYGlb3p2c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBi3lwCarp9bOLujEOZFlnyj90SWnzfuXaQR4l0K5DEc0n//TE
	QnvvxnqnoKpGKrECeyAAG2itUyaAqWGbVWtZ3+rDJTpIDi7yo/eiGBgQl7QW3x94CfQ2FxyXV0w
	3lRuZmUn87w==
X-Received: from dybho21.prod.google.com ([2002:a05:7300:c695:b0:384:e0d0:f88e])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:1:b0:386:a554:1074
 with SMTP id 5a478bee46e88-387521cecc3mr7762224eec.25.1796577741127; Sun, 06
 Dec 2026 09:22:21 -0800 (PST)
Date: Sun,  6 Dec 2026 09:21:57 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206172157.3910122-1-irogers@google.com>
Subject: [PATCH] dmaengine: ioatdma: Wait for kobject release in ioat_ktype
From: Ian Rogers <irogers@google.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Frank Li <Frank.Li@kernel.org>, dmaengine@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

struct ioatdma_chan embeds a struct kobject whose ioat_ktype lacked a
.release callback. During teardown ioat_kobject_del() calls
kobject_put(&ioat_chan->kobj) and release_ioatdma() frees ioat_chan via
kfree() without waiting for final kobject cleanup, causing a
use-after-free if a sysfs reference is held or under
CONFIG_DEBUG_KOBJECT_RELEASE=y.

Add a completion-based release callback to ioat_ktype (the sole ktype
passed to ioat_kobject_add()) and wait for it after kobject_put() in
both ioat_kobject_add()'s error path and a second pass in
ioat_kobject_del().

Fixes: 5669e31c5a48 ("ioat: add 'ioat' sysfs attributes")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Context:
  Following the Linux Plumbers Conference discussion [1], the __must_init
  attribute (wrapping Clang's require_explicit_initialization) was queued
  in driver-core-next for v7.5-rc1 via commit b8a53320a885 ("Compiler
  Attributes: Add __must_init macro"), and commit 45eeed1f8094 ("kobject:
  Require explicit initialization of struct kobj_type::release") annotated
  struct kobj_type::release and marked remaining sites with broken kobject
  lifetime using FIXME comments. This patch resolves one of those FIXME
  sites.

  [1] https://lpc.events/event/20/contributions/2392/

Notes:
  Based on driver-core-next (commit 45eeed1f8094, queued for v7.5-rc1).
  If this looks good, please let us know whether you prefer to Ack it for
  driver-core-next ahead of v7.5-rc1 or pick it up via the subsystem tree
  after v7.5-rc1.

  An AI coding assistant helped audit teardown/error paths and locking,
  verify Fixes commits, and draft the changelog. Build-tested with
  LLVM=1 (x86_64 allmodconfig) and checked with scripts/checkpatch.pl --strict;
  not runtime-tested on hardware.

 drivers/dma/ioat/dma.h   |  2 ++
 drivers/dma/ioat/sysfs.c | 24 ++++++++++++++++--------
 2 files changed, 18 insertions(+), 8 deletions(-)

diff --git a/drivers/dma/ioat/dma.h b/drivers/dma/ioat/dma.h
index e8a880f338c6..1ca44d931e2f 100644
--- a/drivers/dma/ioat/dma.h
+++ b/drivers/dma/ioat/dma.h
@@ -6,6 +6,7 @@
 #define IOATDMA_H
 
 #include <linux/dmaengine.h>
+#include <linux/completion.h>
 #include <linux/init.h>
 #include <linux/dmapool.h>
 #include <linux/cache.h>
@@ -113,6 +114,7 @@ struct ioatdma_chan {
 	u64 *completion;
 	struct tasklet_struct cleanup_task;
 	struct kobject kobj;
+	struct completion kobj_unregister;
 
 /* ioat v2 / v3 channel attributes
  * @xfercap_log; log2 of channel max transfer length (for fast division)
diff --git a/drivers/dma/ioat/sysfs.c b/drivers/dma/ioat/sysfs.c
index ec5a90c7aded..5d648028a65d 100644
--- a/drivers/dma/ioat/sysfs.c
+++ b/drivers/dma/ioat/sysfs.c
@@ -88,12 +88,14 @@ void ioat_kobject_add(struct ioatdma_device *ioat_dma, const struct kobj_type *t
 		struct kobject *parent = &c->dev->device.kobj;
 		int err;
 
+		init_completion(&ioat_chan->kobj_unregister);
 		err = kobject_init_and_add(&ioat_chan->kobj, type,
 					   parent, "quickdata");
 		if (err) {
 			dev_warn(to_dev(ioat_chan),
 				 "sysfs init error (%d), continuing...\n", err);
 			kobject_put(&ioat_chan->kobj);
+			wait_for_completion(&ioat_chan->kobj_unregister);
 			set_bit(IOAT_KOBJ_INIT_FAIL, &ioat_chan->state);
 		}
 	}
@@ -112,6 +114,12 @@ void ioat_kobject_del(struct ioatdma_device *ioat_dma)
 			kobject_put(&ioat_chan->kobj);
 		}
 	}
+	list_for_each_entry(c, &dma->channels, device_node) {
+		struct ioatdma_chan *ioat_chan = to_ioat_chan(c);
+
+		if (!test_bit(IOAT_KOBJ_INIT_FAIL, &ioat_chan->state))
+			wait_for_completion(&ioat_chan->kobj_unregister);
+	}
 }
 
 static ssize_t ring_size_show(struct dma_chan *c, char *page)
@@ -166,15 +174,15 @@ static const struct attribute *const ioat_attrs[] = {
 };
 ATTRIBUTE_GROUPS(ioat);
 
+static void ioat_kobj_release(struct kobject *kobj)
+{
+	struct ioatdma_chan *ioat_chan = container_of(kobj, struct ioatdma_chan, kobj);
+
+	complete(&ioat_chan->kobj_unregister);
+}
+
 const struct kobj_type ioat_ktype = {
-	/*
-	 * FIXME: Broken kobject lifetime (needs follow-up fix):
-	 * ioat_kobject_del() calls kobject_put(&ioat_chan->kobj) and
-	 * release_ioatdma() frees ioat_chan via kfree() without waiting for
-	 * final kobject cleanup (use-after-free if a sysfs reference is held
-	 * or under CONFIG_DEBUG_KOBJECT_RELEASE).
-	 */
-	.release = NULL,
+	.release = ioat_kobj_release,
 	.sysfs_ops = &ioat_sysfs_ops,
 	.default_groups = ioat_groups,
 };

base-commit: f62fba71a846ebe59423bfd057af023b418935a0
prerequisite-patch-id: 0c92fd08a2376cb98bfbdcef5ba7bcb32075d477
prerequisite-patch-id: 1e2cd2b77bef1c236921c67ffb4806ee7cded3b1
prerequisite-patch-id: 88457d4b66de450f7202f3723fd8a53cf0b82f4e
-- 
2.56.1.915.g69d5ec7298-goog

