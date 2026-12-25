Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798179207;
	b=4rn5gJ3NMInMP8qjZwoEMCLL3Sz07T1Jyhv6tAD1w3S33c8+3dXBgUlFL2bo5rdi+n+E
	 8BYw8/uA6B5iY7dmfgtlTN90v5MPVqgydzqgCENNz1DsOtlMYO/UJVzjYv1ece3Ve85CK
	 E5xmrSKYWZTp9lVfKB3ZIDJeZIwdPP6ky5+TT4891P3MDahYIMrVLhGSoJO7KJRa+ssrN
	 pElSFYkjcYbO0XTiHkHaEg2d9aYXqdLQbgxHStPt8bINV8iVnAH38sF8+E50B9FeZ1wgS
	 KpC08Sl/3KWLPJSaryaJxlfEscvbKxHvuMZeqxpoMY8Bi46FwQ46GAOOm6JWSFdnAng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798179207;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=clV5N01qFubAhb4GDXxpLr3A6SLmwKtBp1PHgEZyQuQ=;
	b=KoJQRHBonlVcMSAhmnIuFGXVjM/ZRoLDIA7zHA/wMLa7gdZAli7BTDoj5uMdC2pGZIPR
	 1WlWnd+e5lzzbceSP4WQ9VEAddk3NzW0wKWX66yVh9THlCvPF+FKR8wdX+Qy0WK29O2pU
	 ynzlibV0g4a7kcp5bvddDwYYlWweKFCUR7K8OBLSdXeerIB6oQRbXS6Y33Tv7TKbmgm/M
	 WYgBm+ib7BiXPOlKDczfikZQT56MkVYrBNw08vOrbakAWjvapDdtjteg8uWCtAJdmqWjJ
	 B5LKrxNsI7Tw6vDihBkKGVuuoH+mBZOV1q0QuPp/Ln/EI3XDLFgPEsHAHoMAKGV05yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kaihong.com;
	spf=pass smtp.mailfrom=kaihong.com;
	arc=none smtp.remote-ip=115.124.28.52
Received: from out28-52.mail.aliyun.com (out28-52.mail.aliyun.com [115.124.28.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C478606A31A;
	Fri, 25 Dec 2026 06:13:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C478606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kaihong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaihong.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.06714787|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0727325-0.00817634-0.919091;FP=12462847882783360210|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037032112;MF=wangxiaolei01@kaihong.com;NM=1;PH=DS;RN=9;RT=9;SR=0;TI=SMTPD_---.kVpI56a_1798179196;
Received: from nj-vm-261.pxvirt.local(mailfrom:wangxiaolei01@kaihong.com fp:SMTPD_---.kVpI56a_1798179196 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 25 Dec 2026 14:13:16 +0800
From: Xiaolei Wang <wangxiaolei01@kaihong.com>
To: ericvh@kernel.org,
	lucho@ionkov.net,
	asmadeus@codewreck.org,
	linux_oss@crudebyte.com,
	simon.horman@corigine.com,
	wangxiaolei01@kaihong.com
Cc: v9fs@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] 9p/trans_virtio: refuse hibernation in the virtio transport
Date: Fri, 25 Dec 2026 06:12:36 +0000
Message-Id: <20261225061236.225560-1-wangxiaolei01@kaihong.com>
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

Mounting a 9p filesystem over virtio and then suspending the system leaves
every access to the mount point stuck in uninterruptible sleep.  This
happens with s2idle, S3 and S4 alike on a default QEMU configuration.

For s2idle and S3 the hang comes from the device being reset on resume.
QEMU can advertise No_Soft_Reset in the PCI PM capability, and with
x-pcie-pm-no-soft-reset=on the virtio PCI layer skips the reset, so the
s2idle and S3 paths never call into the driver at all: the filesystem
keeps working across the suspend without any help from 9p.

S4 cannot be covered that way.  It is a real power off, the QEMU process
is destroyed and the V9fsState on the host side - fid table, open file
state, session - goes with it, so the guest inevitably comes back with a
session that no longer exists on the other end.

Since No_Soft_Reset already makes s2idle and S3 work with no driver
involvement, there is no reason to build a second recovery mechanism for
the remaining S4 case alone.

The driver can be present without any 9p filesystem mounted: the virtio
device is probed at boot and the transport channel exists, but no session
has been established on it yet.  Such a channel must not block suspend,
so the rejection only applies when chan->inuse is set, that is after
p9_virtio_create() has bound a client to the channel.

Without a ->freeze callback virtio_device_freeze() succeeds, the system
goes to sleep and the damage only shows up after resume.  Refuse the
transition explicitly instead.

Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>
---
 net/9p/trans_virtio.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/net/9p/trans_virtio.c b/net/9p/trans_virtio.c
index 9fa63e3ebf673..7ba421c89bec8 100644
--- a/net/9p/trans_virtio.c
+++ b/net/9p/trans_virtio.c
@@ -773,8 +773,29 @@ static void p9_virtio_remove(struct virtio_device *vdev)
 	kfree(chan->tag);
 	kfree(chan->vc_wq);
 	kfree(chan);
+}
+
+#ifdef CONFIG_PM_SLEEP
+static int p9_virtio_freeze(struct virtio_device *vdev)
+{
+	struct virtio_chan *chan = vdev->priv;
+	int ret = 0;
+
+	mutex_lock(&virtio_9p_lock);
+	if (chan->inuse) {
+		pr_warn("9pnet-virtio: suspend/resume not yet supported\n");
+		ret = -EOPNOTSUPP;
+	}
+	mutex_unlock(&virtio_9p_lock);
+
+	return ret;
+}
 
+static int p9_virtio_restore(struct virtio_device *vdev)
+{
+	return 0;
 }
+#endif
 
 static struct virtio_device_id id_table[] = {
 	{ VIRTIO_ID_9P, VIRTIO_DEV_ANY_ID },
@@ -793,6 +814,10 @@ static struct virtio_driver p9_virtio_drv = {
 	.id_table	= id_table,
 	.probe		= p9_virtio_probe,
 	.remove		= p9_virtio_remove,
+#ifdef CONFIG_PM_SLEEP
+	.freeze		= p9_virtio_freeze,
+	.restore	= p9_virtio_restore,
+#endif
 };
 
 static struct p9_trans_module p9_virtio_trans = {
-- 
2.34.1

