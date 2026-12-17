Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797493523;
	b=YwuRsneCgr1ee78fcOcEM8f7tT7TMAkfsnqfCSGO2Ufrl5PFrvsr9R3ykaJq14DlLJB6
	 DylGnLhtn2Vrz8kfFKOpglS9u7qyELjt80UFP8IqU9ToR+YRvuYV66z40MPv3XrjhUB5A
	 L/OUK0y3aqxilx6JYw5v8yj8MKl7KaaM7od8kWCztL24TB3VX9o48AitVSbVHahpueipq
	 6FTxyDgRYWwIa2eN+wxp/aBdNHxYn3s6NW8vNQMCH3GrlmVvbDzHE5ct4E3H/snrunxGr
	 yFGoawi5hX36uVxurpQ6z6WHeVzgbuuCD2Z3sxkSypdS/pN7+SxhbK06A5KST+0IxjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493523;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 Content-Type:MIME-Version:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=dP1p+ALrG/gnTGAh6cOKK0/OpZ4B6BV1sWWYP+LYaAw=;
	b=urGrL4dR0dA+gzgnR2T+J+CVLTWSlZWKBV2/hIJ8QDOLa9LVulKMRx+x0T5MZ1emMjII
	 9I30JTmqRzTOHHrKjaEnTNSaakq8TWEkrflHKpbbrxWWEcjNh6XM/6LQcnrC856w52sCq
	 dqc8LDsIG4afbUaiORyXyZ1tuE8EAI4GpnqeW/R2VVzN99KLg+V1GJ0FQoIOmnQ9M78bh
	 W8wSkbnvS0iBjSshVEOr6fatvf9mz4WjKvxeJ+YXFs7cRqOJ5MMtXLNpVYZlvmFuxDQHF
	 rvaDvbr9CJ08fBYgvAXu+VLU54K6XuFQ7peGVWnGfjeXDHCzxdHq1V/626J9wZ6ckJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bg3nzTiL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB450606A332
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:45:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bg3nzTiL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797493523;
	b=RWM+DsaeEpEap57A4BEsdMUFBKLWEaKeU9kMJN9HCjM3FemzDWmX44rbRjUnqSfh/Kg7
	 yJ+HnuwYMmOhPXCF6nj3CKS5hWI0Gcd9gJT90i7vLOhTpZhbQqGubxwNCs8+hMHkgJgYO
	 a1RQdHWmcTVTAAsRl0ATD4KU/5qhXDxw/dmRVXr06obaJL+Yp9XdHrt/oBTqMKyqR8V5o
	 CsJDJ5pI0fcE6MGLKdvDxe2CoKAiLDdLMw/+FmEIym1fDVLllT98xBOqDeAZxcpdF8clB
	 J+M7eekL4OkZDpFT/hQZ+YBIyWWbEFprCuLbeh3TK/oSzyCoDSXaFHm8WaCIxPv1vpQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797493523;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 Content-Type:MIME-Version:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=dP1p+ALrG/gnTGAh6cOKK0/OpZ4B6BV1sWWYP+LYaAw=;
	b=acEnQODnltwmUPH9EhXLK+fnYsRbcU9oe/mxk8mZ8fWrurEsCMyHLroUyG/sPFDWPdXR
	 Tj5Y93xDEZJrcLX+qJNBOD6qQIAd/MR5QH73Fu5ynZpd8neuwMXv8ia/qIT8sn56NX4MX
	 /8Ir6ULTl6Ec5FJ+calOcIugIAzhN+2RSf2pVz6/Oq6DbqHXque68QEpMIpa45QSFzkaB
	 QW2g6YvZQpqV0/BNwuhjCodMY4SHlS4dbS0LYs4hyEDqohzwRQVuwAiyklqvHmKSHjq1U
	 gdRJYWYC6plMEEtqH6i5uH83rD6jmcxog7NAgFEdxYLY1w96MXyuVIg6O3YybKaFeDg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EFC611F00936;
	Thu, 17 Dec 2026 07:45:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493523;
	bh=dP1p+ALrG/gnTGAh6cOKK0/OpZ4B6BV1sWWYP+LYaAw=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=bg3nzTiL6rE4W+XyZar5/IOTOKaBPasOWAh/Dh5+Gdanq4Wtu6b0FWCeEuhwOyhNK
	 7EFyyYwS6Gjwa+MIFL0jbmf3JPF3g09UeJ5osLawCGSeFSSHbS9U8limc30+szihpQ
	 zCn8ukhdwPpMIKYdr6DFlUTqo7b8H6cgtGfBTREDGDFE45RctxtxPNcqp1o6S3mw/c
	 f27f9kic4dCe3n1om2h62c5P2ECQ6uVkGkLH3kcJR66bHr9HOxAAHEFcxrI+aoe6qn
	 y9rqWDeZjCgIuES3aye+npwFRbD2YpuUd+SxwLRIhpZJcO5DJZLg2uzw+5+bzZjKnf
	 H0C+urwZxc5hg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 80F7E54AE0;
	Thu, 17 Dec 2026 07:45:22 +0000 (UTC)
From: Qianyou Wu via B4 Relay <devnull+qianywu.gmail.com@kernel.org>
To: Alexander Usyskin <alexander.usyskin@intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Arnd Bergmann <arnd@arndb.de>, linux-kernel@vger.kernel.org, 
 Qianyou Wu <qianywu@gmail.com>
Subject: [PATCH] misc: issei: Enable PCI runtime PM autosuspend
Date: Thu, 17 Dec 2026 15:45:27 +0800
Message-Id: <20261217-misc-issei-rpm-1-1797493497@gmail.com>
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797493522; l=4986;
 i=qianywu@gmail.com; s=20261217; h=from:subject:message-id;
 bh=uoS03SjI5NldamOCp9t4lZqvuCi/3yBNX/1Jj3ooQ3Y=;
 b=DbyUWj3Qc2ynBH3xLLDR72GE536VXyTUzFk+XmF0+Ii10n41U6Jk3qNQBkvJH6HC5C5s5Z3r9
 kjYZTOcDdUwCZeFPazSTY/2tfA8diR3988EhPlE7t3k5I98IQyG1CFh
X-Developer-Key: i=qianywu@gmail.com; a=ed25519;
 pk=Nthg+JDZMJ66YGVlWLzIr5xCrxmmrALxLFo1e+2MFcg=
X-Endpoint-Received: by B4 Relay for qianywu@gmail.com/20261217 with
 auth_id=1905
X-Original-From: Qianyou Wu <qianywu@gmail.com>
Reply-To: qianywu@gmail.com
Content-Transfer-Encoding: 7bit

From: Qianyou Wu <qianywu@gmail.com>

The Intel Silicon Security Engine Interface (ISSEI) HECI PCI driver
already implements system sleep callbacks (issei_heci_pm_suspend() and
issei_heci_pm_resume()) to tear down and restart the hardware cleanly,
but does not wire up RUNTIME_PM_OPS or allow runtime PM.  As a result, the
PCI function stays permanently in D0 even when no character device
client is open.

Wire RUNTIME_PM_OPS via pm_ptr() and enable 5-second runtime PM
autosuspend in issei_heci_probe() once issei_start() completes.  Balance
runtime PM references during driver unbind and system shutdown in
issei_heci_remove() and issei_heci_shutdown(), and take a parent runtime
PM reference across issei_open() / issei_release() so the hardware
resumes before creating a host client and autosuspends again once the
last file descriptor is closed.  Note that issei_dmam_setup() reuses the
existing dmam_alloc_coherent() buffer when dma->vaddr is non-NULL across
suspend/resume cycles.

Tested on an Intel Panther Lake platform (PCI ID 8086:e45d, Xiaomi
Book Pro 14 2026): 0000:00:18.0 enters D3hot after 5 s idle, wakes to
D0 when /dev/issei0 is opened, returns to D3hot after close, and
survives repeated unbind/rebind cycles without warnings or refcount
imbalance.

Signed-off-by: Qianyou Wu <qianywu@gmail.com>
---
 drivers/misc/issei/cdev.c     | 12 ++++++++++++
 drivers/misc/issei/pci_heci.c | 17 ++++++++++++++++-
 2 files changed, 28 insertions(+), 1 deletion(-)

diff --git a/drivers/misc/issei/cdev.c b/drivers/misc/issei/cdev.c
index b7d65e2..f97e1a9 100644
--- a/drivers/misc/issei/cdev.c
+++ b/drivers/misc/issei/cdev.c
@@ -12,6 +12,7 @@
 #include <linux/list.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
+#include <linux/pm_runtime.h>
 #include <linux/poll.h>
 #include <linux/sched/signal.h>
 #include <linux/slab.h>
@@ -34,6 +35,7 @@ static int issei_open(struct inode *inode, struct file *fp)
 {
 	struct issei_host_client *cl;
 	struct issei_device *idev;
+	int ret;
 
 	xa_lock(&issei_minor_xa);
 	idev = xa_load(&issei_minor_xa, iminor(inode));
@@ -43,8 +45,16 @@ static int issei_open(struct inode *inode, struct file *fp)
 	if (!idev)
 		return -ENODEV;
 
+	ret = pm_runtime_resume_and_get(idev->parent);
+	if (ret < 0) {
+		put_device(&idev->dev);
+		return ret;
+	}
+
 	cl = issei_cl_create(idev, fp);
 	if (IS_ERR(cl)) {
+		pm_runtime_mark_last_busy(idev->parent);
+		pm_runtime_put_autosuspend(idev->parent);
 		put_device(&idev->dev);
 		return PTR_ERR(cl);
 	}
@@ -59,6 +69,8 @@ static int issei_release(struct inode *inode, struct file *fp)
 	struct issei_device *idev = cl->idev;
 
 	issei_cl_remove(cl);
+	pm_runtime_mark_last_busy(idev->parent);
+	pm_runtime_put_autosuspend(idev->parent);
 	put_device(&idev->dev);
 
 	return 0;
diff --git a/drivers/misc/issei/pci_heci.c b/drivers/misc/issei/pci_heci.c
index 86c567a..5150732 100644
--- a/drivers/misc/issei/pci_heci.c
+++ b/drivers/misc/issei/pci_heci.c
@@ -8,11 +8,14 @@
 #include <linux/module.h>
 #include <linux/pci.h>
 #include <linux/pm.h>
+#include <linux/pm_runtime.h>
 
 #include "cdev.h"
 #include "hw_heci.h"
 #include "hw_heci_regs.h"
 
+#define ISSEI_HECI_RPM_TIMEOUT_MS 5000
+
 static int issei_heci_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 {
 	struct device *dev = &pdev->dev;
@@ -70,6 +73,12 @@ static int issei_heci_probe(struct pci_dev *pdev, const struct pci_device_id *en
 		goto free_irq;
 	}
 
+	pm_runtime_set_autosuspend_delay(dev, ISSEI_HECI_RPM_TIMEOUT_MS);
+	pm_runtime_use_autosuspend(dev);
+	pm_runtime_mark_last_busy(dev);
+	pm_runtime_allow(dev);
+	pm_runtime_put_autosuspend(dev);
+
 	return 0;
 
 free_irq:
@@ -87,15 +96,20 @@ static void issei_heci_shutdown(struct pci_dev *pdev)
 	struct issei_device *idev = pci_get_drvdata(pdev);
 	struct issei_heci_hw *hw = to_heci_hw(idev);
 
+	pm_runtime_get_sync(&pdev->dev);
 	issei_stop(idev);
 
 	idev->ops->irq_disable(idev);
 	free_irq(hw->irq, idev);
 	pci_free_irq_vectors(pdev);
+	pm_runtime_put_noidle(&pdev->dev);
 }
 
 static void issei_heci_remove(struct pci_dev *pdev)
 {
+	pm_runtime_get_noresume(&pdev->dev);
+	pm_runtime_forbid(&pdev->dev);
+	pm_runtime_dont_use_autosuspend(&pdev->dev);
 	issei_heci_shutdown(pdev);
 
 	issei_deregister(pci_get_drvdata(pdev));
@@ -120,6 +134,7 @@ static int issei_heci_pm_resume(struct device *device)
 
 static const struct dev_pm_ops issei_heci_pm_ops = {
 	SYSTEM_SLEEP_PM_OPS(issei_heci_pm_suspend, issei_heci_pm_resume)
+	RUNTIME_PM_OPS(issei_heci_pm_suspend, issei_heci_pm_resume, NULL)
 };
 
 static const struct pci_device_id heci_pci_tbl[] = {
@@ -140,7 +155,7 @@ static struct pci_driver issei_heci_driver = {
 	.remove = issei_heci_remove,
 	.shutdown = issei_heci_shutdown,
 	.driver = {
-		.pm = &issei_heci_pm_ops,
+		.pm = pm_ptr(&issei_heci_pm_ops),
 		.probe_type = PROBE_PREFER_ASYNCHRONOUS,
 	},
 };
-- 
2.56.1



