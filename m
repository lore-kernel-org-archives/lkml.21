Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.161.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874302;
	b=pwjNY3Erc7VyKffG+YJVawunjoM3qK1SEXXpwpT89AcO2F5J/xEPWShZSrwqkG46lONV
	 YrNCG9TEItAwjWM5+rYJcl2CXic2H5RGiJTVCdjDMv8UI9YiVqo962fos79zyf3PXgAjl
	 cLnqvu4P/UC30443vbNQ1qCoqThuLnl49HSYc4BYeIAaxnx1FRYmxOwPwlHEz/qH2+Int
	 jcnyFg6Yzv9dFukmw1WGWlhw2rls7ZEUOoeNlW92Zzy2Qkjpvns1Bf8e8W9dBP35vXDAg
	 7WF/5+MGvatV2RgVeelChpVnSiSfRyBEwJpPgxyYFd2JfOI/4ycIlOTnOwxZwEZD02w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874302;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=9R6rILeuazSQ5QDMhdL7mzHMfOqLjXC8TEGVvH3pXI0=;
	b=DiAJFHZ7BUl+RjX5B2yn283IUXK2UPIqMgZ3HK7veVavW3uSxZzJfXs6SgbZ5X8HWAsS
	 TnlVvgwF+zTt1AkDLIwP15xgBJBdQaRGLGmxrc+HuHd5hS00CAgmM9cn7fpMCeXiCzpt4
	 f9nuzw0vKPx9rcnbCG+jYkMk+EG8yU1bQsa1tlCLbYpnXI1wEGqi/h3aXzyOzjyPB0y1o
	 2xeQVa0l8XFvH5AmmpiYUgUuGQQa6/yznYbKeJWC/3UMyUnqiQnJPbvUEM+/3exaWgBtm
	 1CiJLVzgqpTsT+4Ivs2X61k9Gj6NV4kWth61Zagmkfq0CeMHuQmfOibeBTgbBoaq5Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Z0POZr5x;
	arc=none smtp.remote-ip=162.243.161.220
Received: from zg8tmtyylji0my4xnjeumjiw.icoremail.net (zg8tmtyylji0my4xnjeumjiw.icoremail.net [162.243.161.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CC52B61051C3;
	Mon, 21 Dec 2026 17:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC52B61051C3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Z0POZr5x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=9R6rILeuazSQ5QDMhdL7mzHMfOqLjXC8TEGVvH3pXI0=;
	b=Z0POZr5x+e1GyK9ttMTZULltE99S3I7eJmycVJEfvCRKAMzzkicCY9WLaFj9dz
	2J0/bYUvGuf8BhUdFXA//yczOfiAOXZ5VLRxxg2EDoUL+O99Mix1YbdV4Gv3HpJ6
	5Ejox3TikXtwwrrGAmpD7mzfh+Lf3HXfzDVuEuskoRszQ=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgB3aCB4Yilr3Qi_AA--.62690S2;
	Tue, 22 Dec 2026 01:31:36 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.96.153])
	by mtasvr (Coremail) with SMTP id _____wAX8rJ1YilrbmQyAQ--.17201S2;
	Tue, 22 Dec 2026 01:31:34 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Jeremy Kerr <jk@codeconstruct.com.au>,
 Matt Johnston <matt@codeconstruct.com.au>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 [PATCH] net: mctp: i3c: separate per-bus device list lock from busdevs_lock
Date: Tue, 22 Dec 2026 01:31:33 +0800
Message-ID: <179787429364.243262.16531032434996920426@whu.edu.cn>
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
X-CM-TRANSID:Bg4BCgB3aCB4Yilr3Qi_AA--.62690S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxCFy8WF1fGFy8XryxGr1Utrb_yoWrtFWfpr
	1YgFWIyry8XrsrWa1kCF429ws5Gw1j9a18t3sagw1akF1qy3WIqFy8AFy5ZFy5KrZrJFZ8
	tr1jyw1rArWrAF7anT9S1TB71UUUUjDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPGb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26r4j6ryUM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2
	z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAaw2AFwI
	0_JF0_Jw1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCE
	c2xF0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26r
	4xMcIj6xkF7I0En7xvr7AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vI
	r41lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcV
	Cjz48v1sIEY20_GF4l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_JF0_Jw1l
	x2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14
	v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IY
	x2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87
	Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIF
	yTuYvjxUfGQDUUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgcICGspRzUDIgAAsU

mctp_i3c_bus_remove_all() and mctp_i3c_notify_bus_remove() acquire
busdevs_lock and invoke mctp_i3c_bus_remove() -> mctp_unregister_netdev()
-> mctp_i3c_ndo_uninit() -> mctp_i3c_bus_free(), which calls
kthread_stop(mbus->tx_thread) while busdevs_lock is still held.
Meanwhile, mctp_i3c_tx_thread() calls mctp_i3c_xmit() ->
mctp_i3c_lookup(), which also acquires busdevs_lock, causing a deadlock
during bus removal or module unload if a packet is being transmitted.

Introduce a per-bus devs_lock mutex on struct mctp_i3c_bus to protect
mbus->devs (ordered busdevs_lock -> mbus->devs_lock -> mi->lock).
mctp_i3c_lookup() then only acquires mbus->devs_lock, which is not held
across kthread_stop(mbus->tx_thread) in mctp_i3c_bus_free(). Also read
i3cdev_get_drvdata() under busdevs_lock in mctp_i3c_remove() to keep
device lookup and removal serialized.

Fixes: c8755b29b58e ("mctp i3c: MCTP I3C driver")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and would appreciate your review on this minimal fix.  Please
let me know if you prefer a different locking order or any adjustments
to the commit message or Fixes tag.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

 drivers/net/mctp/mctp-i3c.c | 35 +++++++++++++++++++++++------------
 1 file changed, 23 insertions(+), 12 deletions(-)

diff --git a/drivers/net/mctp/mctp-i3c.c b/drivers/net/mctp/mctp-i3c.c
index 5f225999d715..2eb49980a89e 100644
--- a/drivers/net/mctp/mctp-i3c.c
+++ b/drivers/net/mctp/mctp-i3c.c
@@ -65,8 +65,10 @@ struct mctp_i3c_bus {
 	u64 pid;
 
 	struct i3c_bus *bus;
-	/* Head of mctp_i3c_device.list. Protected by busdevs_lock */
+	/* Head of mctp_i3c_device.list. Protected by devs_lock */
 	struct list_head devs;
+	/* Protects devs list */
+	struct mutex devs_lock;
 };
 
 struct mctp_i3c_device {
@@ -253,7 +255,7 @@ static int mctp_i3c_setup(struct mctp_i3c_device *mi)
 /* Adds a new MCTP i3c_device to a bus */
 static int mctp_i3c_add_device(struct mctp_i3c_bus *mbus,
 			       struct i3c_device *i3c)
-__must_hold(&busdevs_lock)
+__must_hold(&mbus->devs_lock)
 {
 	struct mctp_i3c_device *mi = NULL;
 	int rc;
@@ -301,7 +303,9 @@ static int mctp_i3c_probe(struct i3c_device *i3c)
 		/* probably no "mctp-controller" property on the i3c bus */
 		rc = -ENODEV;
 	} else {
+		mutex_lock(&mbus->devs_lock);
 		rc = mctp_i3c_add_device(mbus, i3c);
+		mutex_unlock(&mbus->devs_lock);
 	}
 	mutex_unlock(&busdevs_lock);
 
@@ -309,7 +313,7 @@ static int mctp_i3c_probe(struct i3c_device *i3c)
 }
 
 static void mctp_i3c_remove_device(struct mctp_i3c_device *mi)
-__must_hold(&busdevs_lock)
+__must_hold(&mi->mbus->devs_lock)
 {
 	/* Ensure the tx thread isn't using the device */
 	mutex_lock(&mi->lock);
@@ -329,16 +333,20 @@ __must_hold(&busdevs_lock)
 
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
 
@@ -348,14 +356,14 @@ mctp_i3c_lookup(struct mctp_i3c_bus *mbus, u64 pid)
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
 
@@ -487,9 +495,11 @@ __must_hold(&busdevs_lock)
 	}
 
 	/* Remove any child devices */
+	mutex_lock(&mbus->devs_lock);
 	list_for_each_entry_safe(mi, tmp, &mbus->devs, list) {
 		mctp_i3c_remove_device(mi);
 	}
+	mutex_unlock(&mbus->devs_lock);
 
 	kfree_skb(mbus->tx_skb);
 	list_del(&mbus->list);
@@ -598,6 +608,7 @@ __must_hold(&busdevs_lock)
 	mbus = netdev_priv(ndev);
 	mbus->ndev = ndev;
 	mbus->bus = bus;
+	mutex_init(&mbus->devs_lock);
 	INIT_LIST_HEAD(&mbus->devs);
 	list_add(&mbus->list, &busdevs);
 

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

