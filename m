Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577750;
	b=V6xUgGtM9g2xuF7J5MwCj/NCp2LXBg+UKLz5CiVtn3EZkeNbdpFUp7ckCfb+pCFEovMc
	 r4351yzFZGCSg6eFCUfl4moT2XaAu6YxwZ8Ua5YBRxh3nJNLJHGXf7N/zgCLB0HvWcIN2
	 rOTBB2U33aswQhKZ1QW9B5lDVw06NYkNOdMiEtOysOk9Yf4coxFcAU5i3gH2tMzBg7nzd
	 UB+uQvNxfyaBlE2Epa2S3hcnC+taITQU6aISHYcdWhF5N0iBjLXSgGK9WEh1bEl46R4MC
	 UblbCIE171pfwDs1lp185EqIQcBNXD00ulT+Z+tk5KHEhs6Z+JdJH4Nbek4S9O9nhMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ltyjJjvBkEvDyNHk/VBSKCrndupAhcFqu+lZjKxBLM8=;
	b=D95zObPECpQmDitf1phpr4y0Bw4N/8BJ8yJA89fQANBbRyshJJa394wx1r8I8QQRrY+M
	 EMz2OA6VyRQIPuv8xjlhRB5+v8lG7nBu6ecSHEPT0CSBM4MSSmmIRx7sy9Dk7+x+Zzm6D
	 9ZgdpG3AC25Uy0ULowdOtc1oyznv4iUbEoq2CIxt7GFsGjObHgheLhGTvgS+FakLN3P+E
	 /FMl384KAG7P8zXVgp5ztlWDsUmDB5zF3lIr6qdG102KtG8d54Rr1YfHuRv8SiNSK3Sqk
	 +UxuetFUL7HsvdKXP5cvK5jAQGKh0BWT2hyfSHuPhJiji1/L3Y0/Lw06oVH1va4RtNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OS7NoIEs;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03B1E606A324
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 17:22:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03B1E606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OS7NoIEs
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so5503228eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 09:22:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796577749; x=1797182549; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ltyjJjvBkEvDyNHk/VBSKCrndupAhcFqu+lZjKxBLM8=;
        b=OS7NoIEsA25IBqxzmX6gCbvqE86OvkQ4J9ZI3b7fKbiN/9vWPrXm7Vj4A2xX9xJWR8
         hcBLMxE8MGjGjgXZkBmK+H+ykJYTJ9PFhX5cMtYD8Xn3cJotBr0MjP0DVeoJmwK7P/Cu
         HScWGtCqlCiY+a29l4+gqZu7nzE7+wqBvzAkdsJ2yMXreC8jjEZwMxXUVBiCSyTyXSR8
         cjElA9P0qd8dHuZohpNo9YXh729SJURQIqVk/G8wbLQP635FCq2AwZoBZbv5FlV4ZXE0
         PaiMA/QfjR1j0NXKd2q4Abxl7zgca8bLZlF4uCt/K6MYBkDaCsYqcmUKQgKIcJ7Sqnvo
         cgag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577749; x=1797182549;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ltyjJjvBkEvDyNHk/VBSKCrndupAhcFqu+lZjKxBLM8=;
        b=UYaFNXwg5zuRwQ8Brg05S98Pcj9K+lkdpfKzoAsQaD7RXvkLckZYVW8uI7akkVh6ZI
         DqKOhkuhlh6EQPv58WK/xPfE31gtNF/57H6AcP8ZuyM0GuPFEKOy5vwpIjk9ZZARGdLZ
         kJQcMCzq4o42LPtU5dkDakzLpK1PjrM8pqDzWsnjSoBvtVaVJWKUahVlsdXh7o9t3DP+
         qDWE2axje1eUTHqKabe2g1hHcPHrSbTr/iGauKEbNpOHBquyR0MKDuGZdfZSPv4aPZde
         rYR22eFEVq9q4DWF12ggsdEIwpQG7rpEPLfHBcagmsG0i2iP+V+RU4HVOGCdDwYs6zTE
         mKkA==
X-Forwarded-Encrypted: i=1; AL+hErG0/vOZe5vf2ox3TXyzxsTFz9qVlo7b7al7aDpI70GfDj+ZFU+TtdFCTISvtFhYoVsrW0LhW0r6QKmlOqg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSr+xVNgycKFRDvXhrQV/LAxHZLg6dxpyAz3ckw0s6+9Nor+j2
	EpeTd62RdY7X4fmVTTrHlzUgMK+hI3xxWVlqgIcZ9RWldkjXFu+wc9IyV7GuX/FgW400PC6FOys
	NZykYh0OAEQ==
X-Received: from dybmf7.prod.google.com ([2002:a05:7301:907:b0:386:d33:70e9])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:4892:b0:386:a8de:2bfc
 with SMTP id 5a478bee46e88-38752139e71mr7201412eec.6.1796577748928; Sun, 06
 Dec 2026 09:22:28 -0800 (PST)
Date: Sun,  6 Dec 2026 09:22:25 -0800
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
Message-ID: <20261206172225.3911047-1-irogers@google.com>
Subject: [PATCH] soc: hisilicon: kunpeng_hccs: Wait for kobject release on unregister
From: Ian Rogers <irogers@google.com>
To: Huisong Li <lihuisong@huawei.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

hccs_port_info, hccs_die_info, and hccs_chip_info embed kobjects in
devm-allocated arrays, and their kobj_types lacked .release callbacks.
On driver unbind or probe failure, devm frees the backing arrays right
after kobject_put() without waiting for final kobject cleanup, causing a
use-after-free if a sysfs reference is held or under
CONFIG_DEBUG_KOBJECT_RELEASE=y.

Add completion-based release callbacks for all three kobj_types. On
teardown and error unwind, run a first pass of kobject_del() and
kobject_put() in strict child-before-parent order (port -> die -> chip,
since kobject_del() drops the parent reference synchronously) followed
by a second pass of wait_for_completion() so delayed releases under
CONFIG_DEBUG_KOBJECT_RELEASE=y overlap instead of stacking across the
topology. hccs_remove() does not hold hdev->lock, so waiting for sysfs
teardown cannot deadlock with attribute show callbacks.

Fixes: 47f7a25533ce ("soc: hisilicon: add sysfs entry to query information of HCCS")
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

 drivers/soc/hisilicon/kunpeng_hccs.c | 102 ++++++++++++++++++++-------
 drivers/soc/hisilicon/kunpeng_hccs.h |   5 ++
 2 files changed, 81 insertions(+), 26 deletions(-)

diff --git a/drivers/soc/hisilicon/kunpeng_hccs.c b/drivers/soc/hisilicon/kunpeng_hccs.c
index bccd0ba95073..a3eaaa09acb1 100644
--- a/drivers/soc/hisilicon/kunpeng_hccs.c
+++ b/drivers/soc/hisilicon/kunpeng_hccs.c
@@ -1037,13 +1037,15 @@ static struct attribute *hccs_port_default_attrs[] = {
 };
 ATTRIBUTE_GROUPS(hccs_port_default);
 
+static void hccs_port_release(struct kobject *kobj)
+{
+	struct hccs_port_info *port = kobj_to_port_info(kobj);
+
+	complete(&port->kobj_unregister);
+}
+
 static const struct kobj_type hccs_port_type = {
-	/*
-	 * FIXME: Broken kobject lifetime (needs follow-up fix): hccs_port_info
-	 * is allocated via devm_kzalloc(), and devm frees it on unbind or probe
-	 * failure without waiting for kobject_put(&port->kobj) final cleanup.
-	 */
-	.release = NULL,
+	.release = hccs_port_release,
 	.sysfs_ops = &hccs_comm_ops,
 	.default_groups = hccs_port_default_groups,
 };
@@ -1115,13 +1117,15 @@ static struct attribute *hccs_die_default_attrs[] = {
 };
 ATTRIBUTE_GROUPS(hccs_die_default);
 
+static void hccs_die_release(struct kobject *kobj)
+{
+	struct hccs_die_info *die = kobj_to_die_info(kobj);
+
+	complete(&die->kobj_unregister);
+}
+
 static const struct kobj_type hccs_die_type = {
-	/*
-	 * FIXME: Broken kobject lifetime (needs follow-up fix): hccs_die_info
-	 * is allocated via devm_kzalloc(), and devm frees it on unbind or probe
-	 * failure without waiting for kobject_put(&die->kobj) final cleanup.
-	 */
-	.release = NULL,
+	.release = hccs_die_release,
 	.sysfs_ops = &hccs_comm_ops,
 	.default_groups = hccs_die_default_groups,
 };
@@ -1224,13 +1228,15 @@ static struct attribute *hccs_chip_default_attrs[] = {
 };
 ATTRIBUTE_GROUPS(hccs_chip_default);
 
+static void hccs_chip_release(struct kobject *kobj)
+{
+	struct hccs_chip_info *chip = kobj_to_chip_info(kobj);
+
+	complete(&chip->kobj_unregister);
+}
+
 static const struct kobj_type hccs_chip_type = {
-	/*
-	 * FIXME: Broken kobject lifetime (needs follow-up fix): hccs_chip_info
-	 * is allocated via devm_kzalloc(), and devm frees it on unbind or probe
-	 * failure without waiting for kobject_put(&chip->kobj) final cleanup.
-	 */
-	.release = NULL,
+	.release = hccs_chip_release,
 	.sysfs_ops = &hccs_comm_ops,
 	.default_groups = hccs_chip_default_groups,
 };
@@ -1601,21 +1607,38 @@ static int hccs_add_misc_sysfs(struct hccs_dev *hdev)
 	return ret;
 }
 
-static void hccs_remove_die_dir(struct hccs_die_info *die)
+static void hccs_put_die_dir(struct hccs_die_info *die)
 {
 	struct hccs_port_info *port;
 	u8 i;
 
 	for (i = 0; i < die->port_num; i++) {
 		port = &die->ports[i];
-		if (port->dir_created)
+		if (port->dir_created) {
+			kobject_del(&port->kobj);
 			kobject_put(&port->kobj);
+		}
 	}
 
+	kobject_del(&die->kobj);
 	kobject_put(&die->kobj);
 }
 
-static void hccs_remove_chip_dir(struct hccs_chip_info *chip)
+static void hccs_wait_die_dir(struct hccs_die_info *die)
+{
+	struct hccs_port_info *port;
+	u8 i;
+
+	for (i = 0; i < die->port_num; i++) {
+		port = &die->ports[i];
+		if (port->dir_created)
+			wait_for_completion(&port->kobj_unregister);
+	}
+
+	wait_for_completion(&die->kobj_unregister);
+}
+
+static void hccs_put_chip_dir(struct hccs_chip_info *chip)
 {
 	struct hccs_die_info *die;
 	u8 i;
@@ -1623,18 +1646,35 @@ static void hccs_remove_chip_dir(struct hccs_chip_info *chip)
 	for (i = 0; i < chip->die_num; i++) {
 		die = &chip->dies[i];
 		if (die->dir_created)
-			hccs_remove_die_dir(die);
+			hccs_put_die_dir(die);
 	}
 
+	kobject_del(&chip->kobj);
 	kobject_put(&chip->kobj);
 }
 
+static void hccs_wait_chip_dir(struct hccs_chip_info *chip)
+{
+	struct hccs_die_info *die;
+	u8 i;
+
+	for (i = 0; i < chip->die_num; i++) {
+		die = &chip->dies[i];
+		if (die->dir_created)
+			hccs_wait_die_dir(die);
+	}
+
+	wait_for_completion(&chip->kobj_unregister);
+}
+
 static void hccs_remove_topo_dirs(struct hccs_dev *hdev)
 {
 	u8 i;
 
 	for (i = 0; i < hdev->chip_num; i++)
-		hccs_remove_chip_dir(&hdev->chips[i]);
+		hccs_put_chip_dir(&hdev->chips[i]);
+	for (i = 0; i < hdev->chip_num; i++)
+		hccs_wait_chip_dir(&hdev->chips[i]);
 
 	hccs_remove_misc_sysfs(hdev);
 }
@@ -1644,10 +1684,12 @@ static int hccs_create_hccs_dir(struct hccs_die_info *die,
 {
 	int ret;
 
+	init_completion(&port->kobj_unregister);
 	ret = kobject_init_and_add(&port->kobj, &hccs_port_type,
 				   &die->kobj, "hccs%u", port->port_id);
 	if (ret) {
 		kobject_put(&port->kobj);
+		wait_for_completion(&port->kobj_unregister);
 		return ret;
 	}
 
@@ -1662,10 +1704,12 @@ static int hccs_create_die_dir(struct hccs_dev *hdev,
 	int ret;
 	u16 i;
 
+	init_completion(&die->kobj_unregister);
 	ret = kobject_init_and_add(&die->kobj, &hccs_die_type,
 				   &chip->kobj, "die%u", die->die_id);
 	if (ret) {
 		kobject_put(&die->kobj);
+		wait_for_completion(&die->kobj_unregister);
 		return ret;
 	}
 
@@ -1682,7 +1726,8 @@ static int hccs_create_die_dir(struct hccs_dev *hdev,
 
 	return 0;
 err:
-	hccs_remove_die_dir(die);
+	hccs_put_die_dir(die);
+	hccs_wait_die_dir(die);
 
 	return ret;
 }
@@ -1694,10 +1739,12 @@ static int hccs_create_chip_dir(struct hccs_dev *hdev,
 	int ret;
 	u16 id;
 
+	init_completion(&chip->kobj_unregister);
 	ret = kobject_init_and_add(&chip->kobj, &hccs_chip_type,
 				   &hdev->dev->kobj, "chip%u", chip->chip_id);
 	if (ret) {
 		kobject_put(&chip->kobj);
+		wait_for_completion(&chip->kobj_unregister);
 		return ret;
 	}
 
@@ -1711,7 +1758,8 @@ static int hccs_create_chip_dir(struct hccs_dev *hdev,
 
 	return 0;
 err:
-	hccs_remove_chip_dir(chip);
+	hccs_put_chip_dir(chip);
+	hccs_wait_chip_dir(chip);
 
 	return ret;
 }
@@ -1740,7 +1788,9 @@ static int hccs_create_topo_dirs(struct hccs_dev *hdev)
 	return 0;
 err:
 	for (k = 0; k < id; k++)
-		hccs_remove_chip_dir(&hdev->chips[k]);
+		hccs_put_chip_dir(&hdev->chips[k]);
+	for (k = 0; k < id; k++)
+		hccs_wait_chip_dir(&hdev->chips[k]);
 
 	return ret;
 }
diff --git a/drivers/soc/hisilicon/kunpeng_hccs.h b/drivers/soc/hisilicon/kunpeng_hccs.h
index f0a9a5618d97..ecaadd1ba5ba 100644
--- a/drivers/soc/hisilicon/kunpeng_hccs.h
+++ b/drivers/soc/hisilicon/kunpeng_hccs.h
@@ -4,6 +4,8 @@
 #ifndef __KUNPENG_HCCS_H__
 #define __KUNPENG_HCCS_H__
 
+#include <linux/completion.h>
+
 /*
  * |---------------  Chip0  ---------------|----------------  ChipN  -------------|
  * |--------Die0-------|--------DieN-------|--------Die0-------|-------DieN-------|
@@ -35,6 +37,7 @@ struct hccs_port_info {
 	u8 max_lane_num;
 	bool enable; /* if the port is enabled */
 	struct kobject kobj;
+	struct completion kobj_unregister;
 	bool dir_created;
 	struct hccs_die_info *die; /* point to the die the port is located */
 };
@@ -46,6 +49,7 @@ struct hccs_die_info {
 	u8 max_port_id;
 	struct hccs_port_info *ports;
 	struct kobject kobj;
+	struct completion kobj_unregister;
 	bool dir_created;
 	struct hccs_chip_info *chip; /* point to the chip the die is located */
 };
@@ -55,6 +59,7 @@ struct hccs_chip_info {
 	u8 die_num;
 	struct hccs_die_info *dies;
 	struct kobject kobj;
+	struct completion kobj_unregister;
 	struct hccs_dev *hdev;
 };
 

base-commit: f62fba71a846ebe59423bfd057af023b418935a0
prerequisite-patch-id: 0c92fd08a2376cb98bfbdcef5ba7bcb32075d477
prerequisite-patch-id: 1e2cd2b77bef1c236921c67ffb4806ee7cded3b1
prerequisite-patch-id: 88457d4b66de450f7202f3723fd8a53cf0b82f4e
prerequisite-patch-id: dd14276baa6d3a7d32438adbcf5c4e4b750911c6
prerequisite-patch-id: a49888d5ad816edb2081746af3e4fdaa642f819f
-- 
2.56.1.915.g69d5ec7298-goog

