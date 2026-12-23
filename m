Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.161.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994560;
	b=t64CbZVjJ1jp/kj9LmRv2KyGnGb7Y411KL5DgasuWek4aN4HqUTDpFrvM6wTQhzJKMKu
	 EaxClZvfmHRi3Z+eNwOnpC2+eXO+By0f8uhmWqO8/v6UjLtF2R3OwF+qymZnCPAorsprP
	 aaIvlWKcvdx3CmDhvPk6WqsKWSGErDxJOJ0vGr2iPKqfk0M6XwRGRKzzponWSoJxGGDuJ
	 QIKKbLVpQk+T57nBwuomzr7Jmip79tzusT5dVm3Qi9PrOhpkE7Io1a5a5bIJq8SYJASLY
	 WZkBhg22JEesZNWbEM6hTbt+REnLmYgljh2J+LC4FXSIOio8/fvHA38jUg0cSh2o/hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994560;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=HtkzNRT+uSmGhS5hNd03nq5auH2trle9IZaHOJbcU9s=;
	b=x0zEBmZP7EcyNUkT5crIrNf827WExhJ7kMxha/rMrI+GdJGlE2x01nmK02Tj6ccGayB+
	 hJp4RZmwLAijJ+7MNkdHMAArWsFIt16feSkgkdX4yvIAUOXaqZO9Fvl8/M5xyxObRFr6/
	 frkalpr6z5S596O9YqtKYe3GepNyTdph8w+amQBTQrM6VW76drA1e7zi80EpTWYaUP8U6
	 nTlbvg8a4p2AuN8p/Kju2zM8ScZd0el3SzfE20vXCag35VROhIaB2cSpHJXso+GTMFjLj
	 MRD8Xvl5SDLHjIOXzeXqA4lwCWDRwZfRFy0VyKmaT1E2AmIydFInymaioND+BFigopQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=UdLLI+WM;
	arc=none smtp.remote-ip=162.243.161.220
Received: from zg8tmtyylji0my4xnjeumjiw.icoremail.net (zg8tmtyylji0my4xnjeumjiw.icoremail.net [162.243.161.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8DE7D606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 02:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DE7D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=UdLLI+WM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=HtkzNRT+uSmGhS5hNd03n
	q5auH2trle9IZaHOJbcU9s=; b=UdLLI+WMPr0+jUk585GgM6iqpBR8BXSmLisxV
	CiiWRddZ1pxQ50gaoEDeBU9q8/38E4oRjY8Cn/6sCTfJi6MqOWpoFFemJ4AVYq+R
	6OntfEsYP4iVzL+SQR3BOPO7G/SJSbFonrWI2qpndkog5sO6Y7pnObBM5ilw0dce
	gxsshI=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgAnGCA0OCtrWNTBAA--.3181S2;
	Wed, 23 Dec 2026 10:55:48 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.96.95])
	by mtasvr (Coremail) with SMTP id _____wB3f18yOCtrTcIfAQ--.3910S2;
	Wed, 23 Dec 2026 10:55:47 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To:
 Stefano Stabellini <sstabellini@kernel.org>, Juergen Gross <jgross@suse.com>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
 xen-devel@lists.xenproject.org, linux-kernel@vger.kernel.org
Subject:
 [PATCH] xen/pvcalls: avoid holding socket_lock across passive socket teardown
Date: Wed, 23 Dec 2026 10:55:41 +0800
Message-ID: <179799454115.30141.12757142602307221546@whu.edu.cn>
In-Reply-To: <2a985161-27c3-0a71-7baf-a304cfe6f596@kernel.org>
References: <179792717634.243262.9598188321358830915@whu.edu.cn>
 <2a985161-27c3-0a71-7baf-a304cfe6f596@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bg4BCgAnGCA0OCtrWNTBAA--.3181S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxGF43Wr4UJFyxtF45Kr4xXrb_yoWrGFW3pF
	WfCF45tr4kArnavFsrAanrWFWFvw13t343G347G3sIyr4DKr48K3yjy3W0vryjyFWkXw47
	Jan8Kryakr4qya7anT9S1TB71UUUUj7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPvb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	126r1DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Av7VCY1x0262k0Y48FwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48J
	MxkF7I0En4kS14v26r126r1DMxkIecxEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE74
	AGY7Cv6cx26r4xMxC20s026xCaFVCjc4AY6r1j6r4UMxCIbckI1I0E14v26r1Y6r17MI8I
	3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxV
	WUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8I
	cVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aV
	AFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVWUJVW8JbIYCTnIWIevJa73UjIFyTuY
	vjxUS-eoUUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQYKCGsql+UVtgAAsV

backend_disconnect() acquires fedata->socket_lock and invokes
pvcalls_back_release_passive() -> destroy_workqueue(mappass->wq) while
still holding it.  Meanwhile, an in-flight __pvcalls_back_accept() work
item on mappass->wq calls pvcalls_new_active_socket(), which blocks on
down(&fedata->socket_lock), deadlocking against destroy_workqueue().

In addition, draining active sockets before passive sockets allows an
in-flight __pvcalls_back_accept() to add a new active socket to
fedata->socket_mappings after active teardown has already finished.

Fix both by reordering backend_disconnect() as follows:
1. Call disable_irq(fedata->irq) first to stop new ring requests while
   keeping the IRQ bound so in-flight work items can still call
   notify_remote_via_irq(fedata->irq).
2. Detach all passive sockets from fedata->socketpass_mappings under
   fedata->socket_lock, drop fedata->socket_lock, and release them via
   pvcalls_back_release_passive() (matching pvcalls_back_release()).
3. Release all active sockets from fedata->socket_mappings (including
   any newly accepted ones) after all passive workqueues have drained.
4. Unbind the IRQ, unmap the shared ring, and free fedata.

Compile-tested only (no Xen PVCalls environment available for runtime
testing).

Fixes: 0a85d23b8164 ("xen/pvcalls: disconnect and module_exit")
Suggested-by: Stefano Stabellini <sstabellini@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi Stefano,

Thank you for confirming the deadlock and suggesting this clean teardown
order!  Here is the patch implementing all four steps (collecting passive
sockets onto a local list under socket_lock and releasing them after
dropping socket_lock, then draining active sockets).  Please let me know
if you would like any adjustments.

 drivers/xen/pvcalls-back.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/drivers/xen/pvcalls-back.c b/drivers/xen/pvcalls-back.c
index d97c5eca5..33d7a2a0e 100644
--- a/drivers/xen/pvcalls-back.c
+++ b/drivers/xen/pvcalls-back.c
@@ -1004,19 +1004,16 @@ static int backend_disconnect(struct xenbus_device *dev)
 {
 	struct pvcalls_fedata *fedata;
 	struct sock_mapping *map, *n;
-	struct sockpass_mapping *mappass;
+	struct sockpass_mapping *mappass, *npass;
 	struct radix_tree_iter iter;
+	LIST_HEAD(pass_list);
 	void **slot;
 
-
 	fedata = dev_get_drvdata(&dev->dev);
 
-	down(&fedata->socket_lock);
-	list_for_each_entry_safe(map, n, &fedata->socket_mappings, list) {
-		list_del(&map->list);
-		pvcalls_back_release_active(dev, fedata, map);
-	}
+	disable_irq(fedata->irq);
 
+	down(&fedata->socket_lock);
 	radix_tree_for_each_slot(slot, &fedata->socketpass_mappings, &iter, 0) {
 		mappass = radix_tree_deref_slot(slot);
 		if (!mappass)
@@ -1027,11 +1024,23 @@ static int backend_disconnect(struct xenbus_device *dev)
 		} else {
 			radix_tree_delete(&fedata->socketpass_mappings,
 					  mappass->id);
-			pvcalls_back_release_passive(dev, fedata, mappass);
+			list_add(&mappass->list, &pass_list);
 		}
 	}
 	up(&fedata->socket_lock);
 
+	list_for_each_entry_safe(mappass, npass, &pass_list, list) {
+		list_del(&mappass->list);
+		pvcalls_back_release_passive(dev, fedata, mappass);
+	}
+
+	down(&fedata->socket_lock);
+	list_for_each_entry_safe(map, n, &fedata->socket_mappings, list) {
+		list_del(&map->list);
+		pvcalls_back_release_active(dev, fedata, map);
+	}
+	up(&fedata->socket_lock);
+
 	unbind_from_irqhandler(fedata->irq, dev);
 	xenbus_unmap_ring_vfree(dev, fedata->sring);
 

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

