Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.46.229.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798580015;
	b=cFy5/T7gd/izs9Zgo0F/imTgR+PK6dqK1ILAv68MNJmUGCx9uwB3rLiuHtfJZVsWzy7B
	 W/wcG60yJE0111hs9XvBtEEkmjLfPdhl20b28t/uq0q7C07N5eitB1mC6lDGzKzT+LgC4
	 dFF+0J1KCUqDT8bAGr0HxJ89wHec2+nmyi3XQnayCREhkuaOIqJPxprevRWAIvbaIVq4y
	 tspn2hx5bfzvbdEmXhTPEt0cdVp52sdAoZPI2ohGEgKFm34u3w/FQtlHyOgvrdTBa50LG
	 7mK2x40By8Pzv2s3dg7xkF3U46NwTVv9rSuGhSE5XCOkjlWVhxfQ7kO7DTkDX/iT+DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798580015;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=+2dJL1apIPDre37XErEZmnllmS8xsiDZMUGhxHld6JQ=;
	b=K7NXRC7waawwBfymOhBLVfwaeZBn2HYrjd1ck/aPo09MGWy9E0RK64CU7WIX/doYiqs4
	 kc54WSoTBjEQlUZ5zsCtf6U+3bb6zM/gW3IDXHbJtZd7WxVOexVIKblTLUrlQL3Mf1OpX
	 lbRFUpOkuy5BOB032Am64lpWyCtVKhiYMy5xnHW963vogi3m53aZPFWfGzliaqoHyX1vx
	 C4sw74E/bzgGOhPRUHVXonP6oaeKeZ8amCoSFNfC+yhoEstVPpzVJojwXEfx2JfAiEypn
	 8PslbM1b54rfbkXhkKBawoBrOYaSxelhjWor8pvLHZZa/BS09/bzYX/N5PY+jJBhfsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=FdJ7TOm7;
	arc=none smtp.remote-ip=207.46.229.174
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [207.46.229.174])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DC29E606A31F;
	Tue, 29 Dec 2026 21:33:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC29E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=FdJ7TOm7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=+2dJL
	1apIPDre37XErEZmnllmS8xsiDZMUGhxHld6JQ=; b=FdJ7TOm7fKw2A4VR9vMfk
	b1hiSfGq2W3qZHTS8XMscB+0hGtXC4/6dsGvgvCmP8QLTcFDQI92fhbw+g7DpKYQ
	oEM2oWMXkEdl1oAD238aBRtjzZa/+3ls6xJJEJ/tBtDtFAcx+v4iS5JFu1wia8LK
	m1ax62BM7YXXQKHjpM7Lfk=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web1 (Coremail) with UTF8SMTPA id yAQGZQBH0bwjJzRrbmhYAA--.5625S2;
	Wed, 30 Dec 2026 05:33:23 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Sunil Goutham <sgoutham@marvell.com>,
	Geetha sowjanya <gakula@marvell.com>,
	Ratheesh Kannoth <rkannoth@marvell.com>,
	Subbaraya Sundeep <sbhatta@marvell.com>,
	Bharat Bhushan <bbhushan2@marvell.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] octeontx2-pf: fix devl_lock self-deadlock on representor port unregister
Date: Wed, 30 Dec 2026 05:33:21 +0800
Message-ID: <20261229213321.9950-1-wang-p23@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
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
X-CM-TRANSID:yAQGZQBH0bwjJzRrbmhYAA--.5625S2
X-Coremail-Antispam: 1UD129KBjvJXoW3Gry8Jr1fWF45KFy5GrykKrg_yoW7uw4Upw
	4j9a4rJr1Ivr4Iqw4UXa18AFyag3ZrK3yUC3WIywnaqan5Jrykt3WvkFyavr15CrZ7WFsx
	t3y5Aws3ua1qyaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBKb7Iv0xC_KF4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4
	vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE
	52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXV
	WUAwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAK
	I48JM4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0En4kS14v26r1q6r43MxkIecxEwVAFwV
	WxMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_
	Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x
	0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8
	JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIx
	AIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU0zHq5UUUUU=
	=
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAQAQCWszurdM0AAAsR

DEVLINK_CMD_ESWITCH_SET holds devlink->lock across
otx2_devlink_eswitch_mode_set(). While rvu_rep_devlink_port_register()
uses the locked devl_port_register_with_ops() helper,
rvu_rep_devlink_port_unregister() calls devlink_port_unregister(), which
acquires devl_lock(dl) again and self-deadlocks when switching eswitch
mode from switchdev to legacy (rvu_rep_destroy()) or rolling back
representor creation failures in rvu_rep_create().

Additionally, rvu_rep_remove() previously called otx2_unregister_dl(),
freeing the devlink instance before rvu_rep_destroy() unregistered
active representor ports during device removal in switchdev mode.

Switch rvu_rep_devlink_port_unregister() to devl_port_unregister(),
factor out otx2_unregister_dl_locked(), and hold devl_lock(dl) in
rvu_rep_remove() across rvu_rep_destroy() and
otx2_unregister_dl_locked() before unlocking and freeing dl.

A static concurrency/deadlock analysis tool flagged the devl_lock
self-deadlock in otx2_devlink_eswitch_mode_set() -> rvu_rep_destroy(),
and we manually reviewed
drivers/net/ethernet/marvell/octeontx2/nic/rep.c and
drivers/net/ethernet/marvell/octeontx2/nic/otx2_devlink.c. This issue
has not been observed organically on physical OcteonTX2 hardware or
production workloads; it was reproduced in a 5-vCPU SMP QEMU VM
(CONFIG_PROVE_LOCKING=y) using an out-of-tree kernel test module
invoking otx2_devlink_eswitch_mode_set() under devl_lock(), triggering a
lockdep recursive locking warning on &devlink->lock_key and hanging the
caller permanently:

  Call Trace:
   __mutex_lock+0xb8/0xd10
   mutex_lock_nested+0x16/0x20
   devl_lock+0x12/0x20
   devlink_port_unregister+0x16/0x30
   rvu_rep_destroy+0x106/0x1a0
   otx2_devlink_eswitch_mode_set+0x55/0x80

Not tested on real Marvell OcteonTX2 hardware (and hardware kselftests
were not run without OcteonTX2 RVU hardware); tested with W=1 and sparse
(C=1) builds, checkpatch.pl --strict, and 5-vCPU SMP QEMU
(CONFIG_PROVE_LOCKING=y) regression runs with lockdep active throughout
verifying successful eswitch mode transition, simulated
registration-failure representor port cleanup via devl_port_unregister()
and rvu_rep_destroy() under devl_lock(), and rvu_rep_remove() teardown
without deadlock or lockdep warnings.

Fixes: 9ed0343f561e ("octeontx2-pf: Add devlink port support")
Signed-off-by: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
---
 .../marvell/octeontx2/nic/otx2_devlink.c       | 18 +++++++++++++++---
 .../marvell/octeontx2/nic/otx2_devlink.h       |  1 +
 .../net/ethernet/marvell/octeontx2/nic/rep.c   |  8 ++++++--
 3 files changed, 22 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_devlink.c b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_devlink.c
index 4a5ce0e67dda..8d654c1f43fe 100644
--- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_devlink.c
+++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_devlink.c
@@ -231,14 +231,26 @@ int otx2_register_dl(struct otx2_nic *pfvf)
 }
 EXPORT_SYMBOL(otx2_register_dl);
 
+void otx2_unregister_dl_locked(struct otx2_nic *pfvf)
+{
+	struct otx2_devlink *otx2_dl = pfvf->dl;
+	struct devlink *dl = otx2_dl->dl;
+
+	devl_assert_locked(dl);
+	devl_unregister(dl);
+	devl_params_unregister(dl, otx2_dl_params,
+			       ARRAY_SIZE(otx2_dl_params));
+}
+EXPORT_SYMBOL(otx2_unregister_dl_locked);
+
 void otx2_unregister_dl(struct otx2_nic *pfvf)
 {
 	struct otx2_devlink *otx2_dl = pfvf->dl;
 	struct devlink *dl = otx2_dl->dl;
 
-	devlink_unregister(dl);
-	devlink_params_unregister(dl, otx2_dl_params,
-				  ARRAY_SIZE(otx2_dl_params));
+	devl_lock(dl);
+	otx2_unregister_dl_locked(pfvf);
+	devl_unlock(dl);
 	devlink_free(dl);
 }
 EXPORT_SYMBOL(otx2_unregister_dl);
diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_devlink.h b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_devlink.h
index 069e39b48847..3bfd1a68353a 100644
--- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_devlink.h
+++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_devlink.h
@@ -15,6 +15,7 @@ struct otx2_devlink {
 
 /* Devlink APIs */
 int otx2_register_dl(struct otx2_nic *pfvf);
+void otx2_unregister_dl_locked(struct otx2_nic *pfvf);
 void otx2_unregister_dl(struct otx2_nic *pfvf);
 
 #endif /* OTX2_DEVLINK_H */
diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/rep.c b/drivers/net/ethernet/marvell/octeontx2/nic/rep.c
index d4d22569b690..63b9c2929d29 100644
--- a/drivers/net/ethernet/marvell/octeontx2/nic/rep.c
+++ b/drivers/net/ethernet/marvell/octeontx2/nic/rep.c
@@ -232,7 +232,7 @@ rvu_rep_devlink_set_switch_id(struct otx2_nic *priv,
 
 static void rvu_rep_devlink_port_unregister(struct rep_dev *rep)
 {
-	devlink_port_unregister(&rep->dl_port);
+	devl_port_unregister(&rep->dl_port);
 }
 
 static int rvu_rep_devlink_port_register(struct rep_dev *rep)
@@ -843,10 +843,14 @@ static int rvu_rep_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 static void rvu_rep_remove(struct pci_dev *pdev)
 {
 	struct otx2_nic *priv = pci_get_drvdata(pdev);
+	struct devlink *dl = priv->dl->dl;
 
-	otx2_unregister_dl(priv);
+	devl_lock(dl);
 	if (!(priv->flags & OTX2_FLAG_INTF_DOWN))
 		rvu_rep_destroy(priv);
+	otx2_unregister_dl_locked(priv);
+	devl_unlock(dl);
+	devlink_free(dl);
 	otx2_detach_resources(&priv->mbox);
 	if (priv->hw.lmt_info)
 		free_percpu(priv->hw.lmt_info);
-- 
2.25.1

