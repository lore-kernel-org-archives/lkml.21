Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.76.78.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922326;
	b=LXr7jfmz1UUfRJtxECOzllBMrdTqto5mIsXvZIF57D8yWjZrRl97xeUJK0FZNIVd3e6q
	 2JiXOs8D6CALVQ4XSygogNzBvqvYz3eJCGLcLGvF5piHTFIpJItQd2wEVfEpjGpwJyGTU
	 Xb0NWEledtUBgQkkIl6QkTpdtxHQW6SVqik1kfDSZpccTX9iUK5XD9y+l3ATFzz30kOaP
	 WZ4X1VMpA3HFskNe/pDZuLYO2eHiuTBivuQFKCCZxnHFNZqEjpk5gYpFbJC0JLgoiyn1P
	 UtR/7MzCsoUdkLb4+B1RH7nQgCMyUMegcMbx3axHk8+oepqiGD/e+aCRzqvprTqUVrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922326;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=t5RBE7jM87/oMA/ut3DkzzP6bl8lD1M1zjH0wNbz//s=;
	b=ATY8XLhJPuVUorgR73HAidULNGMGAehGTq0BxDt5VFVJw7qUNLCpX3rrOzB8tf12modK
	 bs8hXbV+nYKEWQh0zKVfn5SFCeAIzjZKsI5WHPIrJNPLP4v1f8nAuPerOJ6eewHPilkVh
	 3fMyxexJxfuSFJsrfBF27ziHa9AqCfBRk9aLuk34RxoQgscd7OzTqtk+fdW7YJ8Rw0/he
	 PxEvfq5UrvDSOl6NU9yuuXz9pNaSTFWLN5oJuDLBtnY62yAfrYyJ5YP/llyPia4oiDnSd
	 oriTQnD1CVwUcuxtNoPisSmWNGF5kfT32UvZQxdi5pbnHrYYleHBKRG7Q85uWpQq8lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=e6bilp7m;
	arc=none smtp.remote-ip=13.76.78.106
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.76.78.106])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 136E5606A31A;
	Tue, 22 Dec 2026 06:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 136E5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=e6bilp7m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=t5RBE7jM87/oMA/ut3Dkz
	zP6bl8lD1M1zjH0wNbz//s=; b=e6bilp7mxyQ3Nfy3dr4koWDqmCHFMdQJJT5c1
	OwUKH90IwEw4eFm0JiK3+rc/++chV2MyhCTB4R+p6PM7suBprRn9ZhOhEtV7yTq+
	xPogfpCSyUkyFKkKJmORQZfVNDLIMLuvMoN8nwTFuQk/sfm0lEqZlMt1SzPX0w4q
	FonlCY=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgB3rxoRHipre2mMAA--.48976S2;
	Tue, 22 Dec 2026 14:52:01 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wBHTV0PHiprhIwdAQ--.15699S2;
	Tue, 22 Dec 2026 14:52:00 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Jeremy Kerr <jk@codeconstruct.com.au>,
 Matt Johnston <matt@codeconstruct.com.au>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH net v2] net: mctp: i3c: separate per-bus device list lock from
 busdevs_lock
Date: Tue, 22 Dec 2026 14:51:56 +0800
Message-ID: <179792231619.288180.4602136242679614453@whu.edu.cn>
In-Reply-To:
 <9bd2071733d61474a029ac6ce471d6c3aa1a06e6.camel@codeconstruct.com.au>
References: <179787429364.243262.16531032434996920426@whu.edu.cn>
 <9bd2071733d61474a029ac6ce471d6c3aa1a06e6.camel@codeconstruct.com.au>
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
X-CM-TRANSID:Bw4BCgB3rxoRHipre2mMAA--.48976S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW3Gw18tF45trWDAr1DXr4fZrb_yoW7tF15pr
	n0gFWIyry8WrsrWF4kCF17uwn5Gw4j9a1rt3s2gw1akF1qy3W0qFy8AFy5Zry5KrZrAa90
	yF12y34rArWFyF7anT9S1TB71UUUUjDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBSb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	126r1DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_Jw0_GFylc2xS
	Y4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_GF4l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_JF0_Jw1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8Jr0_Cr1UMIIF0xvEx4A2js
	IEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuYvjxUTfHjUUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQUJCGspRmUguQAAs9

mctp_i3c_bus_remove_all() and mctp_i3c_notify_bus_remove() acquire
busdevs_lock and invoke mctp_i3c_bus_remove() -> mctp_unregister_netdev()
-> mctp_i3c_ndo_uninit() -> mctp_i3c_bus_free(), which calls
kthread_stop(mbus->tx_thread) while busdevs_lock is still held.
Meanwhile, mctp_i3c_tx_thread() calls mctp_i3c_xmit() ->
mctp_i3c_lookup(), which also acquires busdevs_lock, causing a deadlock
during bus removal or module unload if a packet is being transmitted.

Introduce a per-bus devs_lock mutex on struct mctp_i3c_bus to protect
mbus->devs so mctp_i3c_lookup() only acquires mbus->devs_lock, which is
not held across kthread_stop(mbus->tx_thread) in mctp_i3c_bus_free().
Document the resulting lock hierarchy alongside busdevs_lock.

Also read i3cdev_get_drvdata() under busdevs_lock in mctp_i3c_remove() so
access to the device drvdata is serialized against concurrent bus removal,
and keep __must_hold(&busdevs_lock) on mctp_i3c_add_device() and
mctp_i3c_remove_device() alongside __must_hold() for devs_lock.

Found by code inspection and compile-tested only (no I3C hardware
available for runtime or CONFIG_PROVE_LOCKING testing).

Fixes: c8755b29b58e ("mctp i3c: MCTP I3C driver")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi Jeremy,

Thank you for the review and helpful feedback!

To answer your questions honestly: I have not hit this in production or
run it under CONFIG_PROVE_LOCKING -- it was found by code inspection on
v7.4-rc4 and compile-tested only, as I do not have I3C hardware
available.

Changes in v2:
- Document the busdevs_lock -> mbus->devs_lock -> mi->lock hierarchy
  alongside busdevs_lock and update the busdevs_lock comment to cover
  i3c_device drvdata (per Jeremy Kerr).
- Reword the commit message to explain that holding busdevs_lock across
  i3cdev_get_drvdata() serializes access to device drvdata.
- Keep __must_hold(&busdevs_lock) on both mctp_i3c_add_device() and
  mctp_i3c_remove_device() alongside __must_hold() for devs_lock.
- Add the net target tree prefix and note compile-testing status.

 drivers/net/mctp/mctp-i3c.c | 37 ++++++++++++++++++++++++++-----------
 1 file changed, 26 insertions(+), 11 deletions(-)

diff --git a/drivers/net/mctp/mctp-i3c.c b/drivers/net/mctp/mctp-i3c.c
index 5f225999d715..6e212c54caab 100644
--- a/drivers/net/mctp/mctp-i3c.c
+++ b/drivers/net/mctp/mctp-i3c.c
@@ -43,7 +43,9 @@ static const char *MCTP_I3C_OF_PROP = "mctp-controller";
 
 /* List of mctp_i3c_busdev */
 static LIST_HEAD(busdevs);
-/* Protects busdevs, as well as mctp_i3c_bus.devs lists */
+/* Protects busdevs list and i3c_device drvdata.
+ * Lock ordering: busdevs_lock -> mctp_i3c_bus.devs_lock -> mctp_i3c_device.lock
+ */
 static DEFINE_MUTEX(busdevs_lock);
 
 struct mctp_i3c_bus {
@@ -65,8 +67,10 @@ struct mctp_i3c_bus {
 	u64 pid;
 
 	struct i3c_bus *bus;
-	/* Head of mctp_i3c_device.list. Protected by busdevs_lock */
+	/* Head of mctp_i3c_device.list. Protected by devs_lock */
 	struct list_head devs;
+	/* Protects devs list */
+	struct mutex devs_lock;
 };
 
 struct mctp_i3c_device {
@@ -254,6 +258,7 @@ static int mctp_i3c_setup(struct mctp_i3c_device *mi)
 static int mctp_i3c_add_device(struct mctp_i3c_bus *mbus,
 			       struct i3c_device *i3c)
 __must_hold(&busdevs_lock)
+__must_hold(&mbus->devs_lock)
 {
 	struct mctp_i3c_device *mi = NULL;
 	int rc;
@@ -301,7 +306,9 @@ static int mctp_i3c_probe(struct i3c_device *i3c)
 		/* probably no "mctp-controller" property on the i3c bus */
 		rc = -ENODEV;
 	} else {
+		mutex_lock(&mbus->devs_lock);
 		rc = mctp_i3c_add_device(mbus, i3c);
+		mutex_unlock(&mbus->devs_lock);
 	}
 	mutex_unlock(&busdevs_lock);
 
@@ -310,6 +317,7 @@ static int mctp_i3c_probe(struct i3c_device *i3c)
 
 static void mctp_i3c_remove_device(struct mctp_i3c_device *mi)
 __must_hold(&busdevs_lock)
+__must_hold(&mi->mbus->devs_lock)
 {
 	/* Ensure the tx thread isn't using the device */
 	mutex_lock(&mi->lock);
@@ -329,16 +337,20 @@ __must_hold(&busdevs_lock)
 
 static void mctp_i3c_remove(struct i3c_device *i3c)
 {
-	struct mctp_i3c_device *mi = i3cdev_get_drvdata(i3c);
+	struct mctp_i3c_device *mi;
+	struct mctp_i3c_bus *mbus;
 
-	/* We my have received a Bus Remove notify prior to device remove,
+	mutex_lock(&busdevs_lock);
+	mi = i3cdev_get_drvdata(i3c);
+	/* We may have received a Bus Remove notify prior to device remove,
 	 * so mi will already be removed.
 	 */
-	if (!mi)
-		return;
-
-	mutex_lock(&busdevs_lock);
-	mctp_i3c_remove_device(mi);
+	if (mi) {
+		mbus = mi->mbus;
+		mutex_lock(&mbus->devs_lock);
+		mctp_i3c_remove_device(mi);
+		mutex_unlock(&mbus->devs_lock);
+	}
 	mutex_unlock(&busdevs_lock);
 }
 
@@ -348,14 +360,14 @@ mctp_i3c_lookup(struct mctp_i3c_bus *mbus, u64 pid)
 {
 	struct mctp_i3c_device *mi = NULL, *ret = NULL;
 
-	mutex_lock(&busdevs_lock);
+	mutex_lock(&mbus->devs_lock);
 	list_for_each_entry(mi, &mbus->devs, list)
 		if (mi->pid == pid) {
 			ret = mi;
 			mutex_lock(&mi->lock);
 			break;
 		}
-	mutex_unlock(&busdevs_lock);
+	mutex_unlock(&mbus->devs_lock);
 	return ret;
 }
 
@@ -487,9 +499,11 @@ __must_hold(&busdevs_lock)
 	}
 
 	/* Remove any child devices */
+	mutex_lock(&mbus->devs_lock);
 	list_for_each_entry_safe(mi, tmp, &mbus->devs, list) {
 		mctp_i3c_remove_device(mi);
 	}
+	mutex_unlock(&mbus->devs_lock);
 
 	kfree_skb(mbus->tx_skb);
 	list_del(&mbus->list);
@@ -598,6 +612,7 @@ __must_hold(&busdevs_lock)
 	mbus = netdev_priv(ndev);
 	mbus->ndev = ndev;
 	mbus->bus = bus;
+	mutex_init(&mbus->devs_lock);
 	INIT_LIST_HEAD(&mbus->devs);
 	list_add(&mbus->list, &busdevs);
 

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

