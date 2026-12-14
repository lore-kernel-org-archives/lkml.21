Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260888;
	b=e2272otCsxLkYg0D8ta9ixn6/msflkBWeORgQpChST5R0BqTLxG9zbqWj/pp9DXs4ix0
	 8m1X7YUS1ytD0M+9u34HZhHGY94EmcwPOvWWH1nV4GG00T66gVqc/rTw4VeoG8bgMgesN
	 eMZCfy2s8KhiM/otbck5fGN3y/3Mk1PLLpyV4l4NtI3EdiXZao7MpVdId0qs2oVHdYshh
	 t4hmkTudhbhmIFWBaFIo9Z2vV4V1WGsCYHrexPPQBFMNEvWZMnnnnWYsbzFveUJSf65uo
	 MOnDIlP0JlAxr/11CP/MiWMdsdNXG3TcwrijMCVVu5ygWs38CHqqgCLVZYXyF+Lvxrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260888;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=k3kCalC5/mTRLxuuo+EV/kr63VyJ+T30edytJmo+A2M=;
	b=ify6X+xn8xT+nYhgVwWomBBfBUOFBy0TdDKgK4rXFRUYffLsJ1AACOG6Sfr4kTGCOg6k
	 izi88FnYE9B4Xh8W7oYHq9xuxhxXtNYuILMxp6G8l/R+rM6Q/lvZlCrtQM2DlXIT/Zayr
	 4ZT/cqGGneSy+6iugVv0bgwX0itiZd5ltslzeXCRZpApF1qituV79YqL000p/HZWMNJtG
	 To5xMMNDR/ZPxyGGk29YzyiWzIV1POTcJ3lav8V5ETSb1B8NXIDnKIyh991bXqrBMMf7H
	 IbyeSgZzY2WyFBkKcWLQSbCjaOjgZDmkWZXKsQvFO21gY0AKEwZ0kvp8EDV3jQq5a/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=bqulhagq;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 46096606A31D;
	Mon, 14 Dec 2026 15:08:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46096606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=bqulhagq
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E2D90143D;
	Mon, 14 Dec 2026 07:08:04 -0800 (PST)
Received: from e142021.fritz.box (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 09EC73F632;
	Mon, 14 Dec 2026 07:08:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797260887; bh=+mY3b2bhJc7Wt6GheJ+F/8yKgJTgFImvY3o3V7m0rS4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=bqulhagq+V0yAZL/VjzZHxtbJ9HJvSf4hXWtszRVzki0bHj0+Nb+ZrsUT0B7nIYDG
	 ZHACQI7zARO4EWZsKnV/0DxiPL+DpKkCf8/7BgLS9vWya1YpoB57gvN2HfoDKFMy/l
	 NXNY2C91GpSzhCDlRSW4w78uPMiLGAWXwZ8qUUwc=
From: Andre Przywara <andre.przywara@arm.com>
To: Mark Rutland <mark.rutland@arm.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Sudeep Holla <sudeep.holla@kernel.org>
Cc: Salman Nabi <salman.nabi@arm.com>,
	Vedashree Vidwans <vvidwans@nvidia.com>,
	Trilok Soni <trilokkumar.soni@oss.qualcomm.com>,
	Nirmoy Das <nirmoyd@nvidia.com>,
	vsethi@nvidia.com,
	Varun Wadekar <vwadekar@nvidia.com>,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org
Subject: [PATCH v6 5/6] firmware: smccc: lfa: Register DT interrupt
Date: Mon, 14 Dec 2026 16:07:32 +0100
Message-ID: <20261214150734.984329-6-andre.przywara@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214150734.984329-1-andre.przywara@arm.com>
References: <20261214150734.984329-1-andre.przywara@arm.com>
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

The Arm Live Firmware Activation spec describes an asynchronous
notification mechanism, where the platform can notify the host OS about
newly pending image updates.
In the absence of the ACPI notification mechanism also a simple
devicetree node can describe an interrupt.

Add code to find the respective DT node and register the specified
interrupt, to trigger the activation if needed.

Signed-off-by: Andre Przywara <andre.przywara@arm.com>
---
 drivers/firmware/smccc/lfa_fw.c | 43 +++++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)

diff --git a/drivers/firmware/smccc/lfa_fw.c b/drivers/firmware/smccc/lfa_fw.c
index 067747c3a320c..4951e28bfd4fd 100644
--- a/drivers/firmware/smccc/lfa_fw.c
+++ b/drivers/firmware/smccc/lfa_fw.c
@@ -42,12 +42,15 @@
 #include <linux/delay.h>
 #include <linux/fs.h>
 #include <linux/init.h>
+#include <linux/interrupt.h>
 #include <linux/kernel.h>
 #include <linux/kobject.h>
 #include <linux/ktime.h>
 #include <linux/list.h>
 #include <linux/module.h>
 #include <linux/nmi.h>
+#include <linux/of.h>
+#include <linux/of_irq.h>
 #include <linux/psci.h>
 #include <linux/rwsem.h>
 #include <linux/stop_machine.h>
@@ -183,6 +186,7 @@ static struct kset *lfa_kset;
 static struct workqueue_struct *fw_comps_update_wq;
 static struct work_struct fw_comps_update_work;
 static struct attribute *component_default_attrs[LFA_ATTR_NR_ATTRS + 1];
+static unsigned int lfa_irq;
 
 /*
  * A successful component activation might change the number of available
@@ -1074,6 +1078,37 @@ static void lfa_remove_acpi(struct device *dev)
 }
 #endif
 
+static irqreturn_t lfa_irq_handler_thread(int irq, void *dev_id)
+{
+	activate_pending_components();
+
+	return IRQ_HANDLED;
+}
+
+static int lfa_register_dt(struct device *dev)
+{
+	struct device_node *np;
+	int ret;
+
+	np = of_find_compatible_node(NULL, NULL, "arm,lfa");
+	if (!np)
+		return -ENODEV;
+
+	lfa_irq = irq_of_parse_and_map(np, 0);
+	of_node_put(np);
+	if (!lfa_irq)
+		return -ENODEV;
+
+	ret = request_threaded_irq(lfa_irq, NULL, lfa_irq_handler_thread,
+				   IRQF_ONESHOT, NULL, NULL);
+	if (ret) {
+		irq_dispose_mapping(lfa_irq);
+		lfa_irq = 0;
+	}
+
+	return ret;
+}
+
 static bool lfa_smccc_has_all_functions(void)
 {
 	struct arm_smccc_1_2_regs regs = { 0 }, res;
@@ -1150,6 +1185,10 @@ static int lfa_smccc_probe(struct arm_smccc_device *sdev)
 		err = lfa_register_acpi(&sdev->dev);
 		if (!err)
 			pr_info("registered LFA ACPI notification\n");
+	} else {
+		err = lfa_register_dt(&sdev->dev);
+		if (!err)
+			pr_info("registered LFA DT notification interrupt\n");
 	}
 
 	/*
@@ -1171,6 +1210,10 @@ static void lfa_smccc_remove(struct arm_smccc_device *sdev)
 {
 	if (!acpi_disabled)
 		lfa_remove_acpi(&sdev->dev);
+	if (lfa_irq) {
+		free_irq(lfa_irq, NULL);
+		irq_dispose_mapping(lfa_irq);
+	}
 	clean_fw_components_tree();
 	flush_workqueue(fw_comps_update_wq);
 	destroy_workqueue(fw_comps_update_wq);
-- 
2.43.0

