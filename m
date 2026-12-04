Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796423068;
	b=UG3s1vzYN11WAmucMqk2N/vWFjrBA2yheJ+3GeEP55b9IfoVFByf3S3GQfIax1DLVTL5
	 JPsVAkSN+d/WV7mLEIsdzcnnzMGxBil16K40nbg0p99A8YfrwoPq1AcQTSukpyNA5YvfC
	 TQTh7EfE45elEHy7ITSX3rGv6pDd6LF8HhJ0PHS0aooy3OsV+SlEIrX7YHvGEapriQ0n9
	 lmGgn/l+p3JdJhW0J7zp/BhG7fCoxY203shSrUpCt2ICsTuqDO7d3L5Eu/9uIeerVEr0a
	 3FI/QV4JafxyTR4SkX1plJvJdEUaf1cZhnJOPeii27XY8hOJg/fitxSVtZSG8DabdZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=O1XmvJBNMIbqiag5EsA8gFwOuOPBzZhBQa5/wbpmtVc=;
	b=2war35P5Z89j/uGRK8nzDMTG1AhzC+PXtIBZMjaG+c0Q/8gfvWl8jjriZljj62MGf50T
	 1OJ4gg29F5fQ67HBswzoKPn3rfROevyyDxwYCoPRZnJ8pgntB7XNTZMUkRjFf5mSMvs8K
	 iF/axpL6xFX/0DldaW/RRcOAiSh4+flH1L5FBLbJc6bayz0OfMwtpI4tix0PQnBpmtsJw
	 sw/atA003wWtyBirsxzLojBA4aBoeHflHgmx26O6iXUTI+ZH5wlcqtr3Qdm3bPBY4KaI6
	 t9hoBt9nvSUNk4DMU+gABYT23b7z8cM3mVQu3a67ns9CkXNjmeZX2YfriUmJ0dFFgwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aAXRiOa+;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA4B2606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 22:24:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA4B2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aAXRiOa+
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-170135e43c7so3175616c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 14:24:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796423067; x=1797027867; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O1XmvJBNMIbqiag5EsA8gFwOuOPBzZhBQa5/wbpmtVc=;
        b=aAXRiOa+Nc/QTgolw9KHwOXUlKMa5AKcopnHDbsc8+WowbKgS63SqVgLlHs0vgknts
         3OMXanFUU4mkWJKrKa+4xX4zgBYICw7qJpbzzh4jHGH6lhr8Fogm9ce7sT+Zu7guY3LV
         hsGrlhqSE7I/rStMTPGDfYODeqK0XGR/QwvzB8xgSGP/bHvrdHRGi/pMKhzAi0jzG+W1
         pSTnC1GcqtEK1bF2H+2XUxAZZMK4pZMuwrEwXi1otpdBTibSUCkQJsikcpy+nay5S71z
         Ne2UWf6tAEkPU3sthHhlL7zKC4S6MzNSxrJZE1aNWY8PhM3EbcpV2R5M73h3mdBEx/lZ
         T3Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423067; x=1797027867;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O1XmvJBNMIbqiag5EsA8gFwOuOPBzZhBQa5/wbpmtVc=;
        b=wZuR6YDILPV4yl8PrWMKFcaQd2M0epqG8fSBdrM1dyoOgzCrzJgvi5fi9nGTjejN5+
         GCK9aF4/LuUl2+b68mA0EWPImXvmPngM0g+0fxzIjbvskNWuBa0shx2tdbzyYLUORoz9
         r62ivhoom2A8nbXOP1oJ5uq4XgfF6Mf/QMkXUp36TaXEInVE6aB1Lg9owk8oyvp1qRJ/
         m/DYZkd5caSOgqS4jR9U7Q2XDM/AKJps1uAewr8w8PnDSQYFLgFFHDLKhnKGLRde36z5
         2tDM+XgvY3ShpV9JZzkIJ5p8WA55o1FiJcuK8w2AKpGBKoJhdfFNUM7u+51SbNUHU05k
         WgLA==
X-Forwarded-Encrypted: i=1; AL+hErEA97Gw4f5W+vvtwFYbT94Kr1lUGxN8FHpLBsldmWWEZZqLW0wa3smC/zFaPe3Y3sEb+ESgAM3iowY9p6w=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0i7/rHI6DHWmQjsT1t2wynpyCHeQeIjEOjO0KKTIWHaTHi9mx
	tp3vbDzbC842OnO70DaKZDO3L33px7FYZan1rMALxDqFZIt3KYa+7YQ1
X-Gm-Gg: AZFdTZebz6ou9uROZ3XUiNgEWKDkdyApDTk9hRreve9WRKkh5TtVq84jsE9jIa4xWCC
	nYr8cDK/ZwItfA7S3IAjOQoW/6+AiN4HQ3uY2Q7JuwtjcpPctH5C0X2dFCaD/LTLLskri1H6tZs
	6PQ9ypNFUCW0mGrmTu7pUXiJZVn8H4uU2LpIV8eGLV9IR7Yuk49E1kOZo4Caz/Ez/Cobn5Cf/7v
	isWMm3TKCLBqAXXOcn8LN7iap/gfUZqXiacMo05fIRuu5njaKQqkjIklvLSk+68iGF3XR0MPywz
	0FXObnrIZC2JMbADEPzz985/SFnM8HvZjT646R6YlaCxtvFUPNcpeqV4K4btzyYpk30Ug7jIFaX
	+Sb1jRbR+q2XWYMVOBSs5+9DYm+bzX68LY4c3HGXc3yT0R2Sc6tgoGJDrCzQxSfCEUiCaWHirlE
	OkAVopxaLqSZXhHRqPtWmIW69NOvtrRQrCQ1hPRHK5RXk3G2fVrkzRIST+DLLpQ1xVWFSb0L1HB
	LlSXa5BaBQb9ae+OBnYtBOwE5UNgNuvKx0gvJ3o22bw8zd7cUtmAA7XwNSe5PCue9mEXsMIl4mU
	1SUQgae+L2SjZ82xKk2KUNJMDLxSdjngL7gv0PFxo7ZrLQUU3uKd3vI3bfrROB3D9l0SgoKl3jY
	H/ifYusBO+IpF
X-Received: by 2002:a05:7300:cf0f:b0:386:abe8:32b0 with SMTP id 5a478bee46e88-387520d05d0mr3301737eec.8.1796423066642;
        Fri, 04 Dec 2026 14:24:26 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm17016640eec.18.2026.12.04.14.24.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:24:26 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: =?UTF-8?q?Bj=C3=B8rn=20Mork?= <bjorn@mork.no>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Praneeth Balasubramanian <praneethb2002@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] net: usb: qmi_wwan: unlink mux devices outside the RCU read-side section
Date: Fri,  4 Dec 2026 14:24:19 -0800
Message-Id: <20261204222419.1869694-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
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

qmi_wwan_disconnect() walks the upper devices of the QMAP parent under
rcu_read_lock() and calls qmimux_unregister_device() for each of them.
That calls netdev_upper_dev_unlink(), which can sleep. It removes the
adjacency sysfs links and runs the NETDEV_CHANGEUPPER notifiers, and
some of them take rwsems. With CONFIG_DEBUG_ATOMIC_SLEEP, disconnecting
a modem that has a mux device gives:

  BUG: sleeping function called from invalid context at kernel/locking/rwsem.c:1573
  ...
  RCU nest depth: 1, expected: 0
  ...
  Call Trace:
   __might_resched
   down_read
   kernfs_remove_by_name_ns
   __netdev_adjacent_dev_remove
   __netdev_upper_dev_unlink
   netdev_upper_dev_unlink
   qmi_wwan_disconnect
   usb_unbind_interface

Lockdep also reports "Invalid wait context" for the same path.

The unlink first frees, with kfree_rcu(), the adjacency entry that the
iterator is standing on. Then it sleeps again, to remove the reverse link
and to run the notifiers. Without preemptible RCU, a sleep there ends the
read-side critical section. The entry can then be freed before the
iterator reads its next pointer.

Commit a8fdde1cb830 ("qmi_wwan: avoid RCU stalls on device disconnect
when in QMAP mode") moved the unregistration out of the RCU section,
but the unlink stayed inside.

Only queue the mux devices for unregistration during the walk, which
does not sleep. Unlink them after rcu_read_unlock(), still under RTNL,
and then unregister them as before. del_mux_store() still unlinks and
unregisters a single device.

This was found while reviewing the callers of
netdev_for_each_upper_dev_rcu(), as part of a study of the locking
rules in kernel comments. It was triggered with a QMI device emulated
through dummy_hcd and raw-gadget. With this patch the same test
disconnects without a warning.

Fixes: c6adf77953bc ("net: usb: qmi_wwan: add qmap mux protocol support")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    This was found as part of research at UCSB SecLab on locking rules in
    kernel comments. A runtime check of the kernel-doc rule of
    netdev_upper_get_next_dev_rcu() led to a review of the callers of
    netdev_for_each_upper_dev_rcu(), and this one sleeps inside the walk. An
    LLM was used to turn the comment into the check. The patch and
    changelog were drafted with Claude Opus 5.5. I reviewed the patch and
    take responsibility for it.
    
    Testing on next-20261204, x86_64, in QEMU with PROVE_LOCKING and
    DEBUG_ATOMIC_SLEEP (PREEMPT_RCU=y). I do not have a QMI modem. The
    device was emulated with dummy_hcd and raw-gadget (a syzkaller program).
    The test runs twice per boot. Each run adds mux ids 1, 2 and 3, deletes 2
    through del_mux, and then disconnects the device.
    - Without the patch, every disconnect gives the warning above, and
      lockdep reports "Invalid wait context".
    - With the patch there is no warning. del_mux removes qmimux1, and the
      disconnect removes qmimux0, qmimux2 and wwan0.
    - Builds without warnings with W=1 (x86_64 allmodconfig, clang 23).
    
    The use-after-free in the walk, without preemptible RCU, follows from
    the code. I did not trigger it.
    
    One small change in del_mux_store(): it now drops the real_dev
    reference just before unregistering the mux device instead of just
    after. RTNL is held across both.

 drivers/net/usb/qmi_wwan.c | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/drivers/net/usb/qmi_wwan.c b/drivers/net/usb/qmi_wwan.c
index e9873dc1d531..3ca908885c9a 100644
--- a/drivers/net/usb/qmi_wwan.c
+++ b/drivers/net/usb/qmi_wwan.c
@@ -290,19 +290,23 @@ static int qmimux_register_device(struct net_device *real_dev, u8 mux_id)
 	return err;
 }
 
-static void qmimux_unregister_device(struct net_device *dev,
-				     struct list_head *head)
+static void qmimux_unlink_device(struct net_device *dev)
 {
 	struct qmimux_priv *priv = netdev_priv(dev);
 	struct net_device *real_dev = priv->real_dev;
 
 	netdev_upper_dev_unlink(real_dev, dev);
-	unregister_netdevice_queue(dev, head);
 
 	/* Get rid of the reference to real_dev */
 	dev_put(real_dev);
 }
 
+static void qmimux_unregister_device(struct net_device *dev)
+{
+	qmimux_unlink_device(dev);
+	unregister_netdevice(dev);
+}
+
 static void qmi_wwan_netdev_setup(struct net_device *net)
 {
 	struct usbnet *dev = netdev_priv(net);
@@ -464,7 +468,7 @@ static ssize_t del_mux_store(struct device *d,  struct device_attribute *attr, c
 		ret = -EINVAL;
 		goto err;
 	}
-	qmimux_unregister_device(del_dev, NULL);
+	qmimux_unregister_device(del_dev);
 
 	if (!qmimux_has_slaves(dev))
 		info->flags &= ~QMI_WWAN_FLAG_MUX;
@@ -1598,10 +1602,13 @@ static void qmi_wwan_disconnect(struct usb_interface *intf)
 			restart_syscall();
 			return;
 		}
+		/* Unlinking can sleep, so only collect the devices under RCU */
 		rcu_read_lock();
 		netdev_for_each_upper_dev_rcu(dev->net, ldev, iter)
-			qmimux_unregister_device(ldev, &list);
+			unregister_netdevice_queue(ldev, &list);
 		rcu_read_unlock();
+		list_for_each_entry(ldev, &list, unreg_list)
+			qmimux_unlink_device(ldev);
 		unregister_netdevice_many(&list);
 		rtnl_unlock();
 		info->flags &= ~QMI_WWAN_FLAG_MUX;
-- 
2.25.1

