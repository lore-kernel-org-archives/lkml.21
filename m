Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585710;
	b=oBLi3WgATLc9eh/drMUp6byL7I9FUYRqGE8GfN7QM3zRfwGaYQdPaWdFnhz1t/lSZew/
	 HtaPIhxgVd11vTh1Ff9WChRR8sydzthK6iimaK+4578EkQ+/mRwRT1HQuUUQFfoY/lzu4
	 zGBMPpnkVRcVIfta4SR3HvqSrIQYB72BUt3jgmt3qW71JaNfQUpVF3T3JLM2FL9zToDlH
	 lgj/urVRNkvvZIU4fsXymoRBRoKRlOohs7P5eLNE1Sw2uvgp8csH6GEU04I80gI3JY3BL
	 8gMZPrrD3zmN4k3HrfngwiFYGUWu5UJD4mMZhUA/bCiunsfNLPm6oammvlORvIv7OQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-ID:To:Cc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oVUiQ6hvRlKn9pNEHTqfMpQ9SSQuELSCh3CZD/T2HII=;
	b=Syi10I5/7xPG5Z5S1Yotcn1O+orkn/4eNBUJyENjrJTZbwkly11m6dKUxf4WORX7P+zd
	 aZLzmmfPatj5Wxh/w91yzBuxHt4NsRqJ0Kfa6ocqOCnYiqVO+H9y8hveWnl/zkA0OvYlt
	 0S864KSgL9mGfV3hPnUmu4VPfaz+0qzn/1qrJKotqGt1D0rWfHWUrRTX8gp9OQoY3bvQ9
	 8Z3iPbs22DMfi8KkoThpT71FHSyVkiGaEkYItkqD+NsqgD8FXSfqK5PdOcxu3EscC5tpf
	 yXzsMeW9h2w/Bn825CzM/c38owauQfYa1AyfFAZSqDAEWpj1+6Y5GA5A0DujJk109kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YhuSAZ6m;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D527D606A683
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D527D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YhuSAZ6m
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-387486ad5abso2967303eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:21:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797585709; x=1798190509; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oVUiQ6hvRlKn9pNEHTqfMpQ9SSQuELSCh3CZD/T2HII=;
        b=YhuSAZ6mhtPCTGOE2cyUyvS6/knZrolKXTR6IGch2Ipi764uib/cqP+hzq3X6vbaJE
         zZVLFLr4RykbhIL/8Pp2BdV6t7ehFByttGEG0cHTBEbkKVFowfV6il/NdyrF8R4fmUh9
         /0MzGQwf5o1fjn9Fl6DUZJjd5RPakOhSe9YUUfl1gmwGk12SG3H2nTG8+zkiG+KHNAHo
         k2PZCVwqSl6IaPwUBtnVuxWIbpyCnBaYcmhXt5vbsK7J+y+G0kTUURHtM7dQjp6IKHco
         CTUXWlI7Ur54IJwCVHIqdyNg21a/TXHWnVnUai5n1wRWKYyNWVxZyc+dDiM41muDssAr
         cVhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585709; x=1798190509;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oVUiQ6hvRlKn9pNEHTqfMpQ9SSQuELSCh3CZD/T2HII=;
        b=MspI+wzn/1CRWreWJS4EAZNRe/zlnmHzVHI7zYsit6hr17mjcub4+a7G0Zge1lx9/P
         Ek654dZsoHWWbk/USlBrNrovGQNMo4VwVEyT7mt3hWnW5d/4cTYw3qok2p+GlciJ5Cx6
         LQrHUERoNbS/+ubjs2cXh8Q+zPugnMZJ0epI+W5H4+WrO4vFvl+SqWV5URn39YTIpa+8
         +fHYc1e6eggNgKrOTahs75W6UwOFrYeQV8o+C4u9pjI7cGvfgvkesqAdMqWQUYwSq1Jw
         qXoQFli400aEAlbhsTCQ2nnn51gbzia/V119Rpz65pS2FY3+bitrEWIvd/4Fe3l9WZW8
         tZtg==
X-Forwarded-Encrypted: i=1; AL+hErEWwr55QSZPeifkN3BNvn06cO7rHz3DiM0R1ed4s9Td52LPI+YbWL7qQqR5u5dbU9yMC5V4NQ/NJhJQoLw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3tmF9YuT7MrwaYPi5fXh/4iI4XvJkdMozT9677RW6eX/H3nZj
	4ZmkxwpT+CUIL1m99JykK1yuLCgfHXFAgOWWK75uJNYHqBIqbOdPwRmQra0LKkybD/I=
X-Gm-Gg: AZFdTZczPUd/58WGk1VKlS7rt4Ki3oQhm9JncfAs+P1lTRPCX9GF910dDQAPL2zuvPb
	uPlqfXxoQxxVYc5f31lfWmPDEC3QQxZG1olyFkUsTb9iJMJB9i2r/IP0PWnYMLeNw4XcsNae1Jo
	4heymk6wXf3SSL45PiAP/2myG0uiaYVB51HwYYc81ETywsTQ+tCzMDCmc9zXK+XBFiLgFScrnG+
	JthedtqXsX9E0f1nlXH6GVoCoxGUN6ZSk5zGHsy2jaSMCfZZprPfl95etUDQUMAvWuGUf6PidFF
	LxY/8Y6qACPJ7G5aN7Z+ThutIjefFj+seba822V4tc97BYwT4OLluf+M4WnLla060mCaYiqS6QR
	osMxxmD7hX+FOURdpZ/xZIjJaKY2XWb/rhjpjgVeHHmVwCKqYckxudiZmQgovh9N/JC7/odnFsi
	y8Pwa+z5sne4Y3SKmKgHzI1zVVZ8eA4oJEJ8lY7mVbiIcBfg35o4JUnsVqI2o2rlZriYTG65yHc
	er+qblNkOF0AsqrZ97A/qX5oPzEGFZWKU5qg4zuJujjyQo2rrI6T4+IMo4O9uTGCKcC6m0I8bqG
	I6SzPMbBIwjVPcw0eOEWu/8ECkuj7JUN6rb1re/UbX1bXsYpas3zYelSDqdtNiRhiOV5FwQ9+VD
	0EkJtGPMpJ/r2+92VYASXszoWICHW2fJuWzNB31If8H7DrEE4St8aKRiFA57951+UHEiCyxfvDD
	nF9y2nkFQhUjjprcJ26DAnHiugWbWuUFvTsV5oaEo+a3NS++cNTPd/B3QrfNBI82AzThIadhu0b
	nHxrQQLjMwLJVsd6dpW7H4l6DLLmmEm8BZXmDf4spui4rU6
X-Received: by 2002:a05:7300:80c7:b0:36f:551:2bd5 with SMTP id 5a478bee46e88-38a84dd8ce3mr1912375eec.32.1797585708677;
        Fri, 18 Dec 2026 01:21:48 -0800 (PST)
Received: from runnervmee2he.bq5y5o1wsmce3f1q0ufmkssz3d.dx.internal.cloudapp.net ([52.225.35.117])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm29838912eec.27.2026.12.18.01.21.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:21:48 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject:
 [PATCH net] net/ncsi: fix use-after-free in generic netlink query path
Date: Fri, 18 Dec 2026 09:21:47 +0000
Message-ID: <20261218092124.1001-1-ylh440104@gmail.com>
To: netdev@vger.kernel.org
Cc: Samuel Mendoza-Jonas <sam@mendozajonas.com>,
 Paul Fertser <fercerpav@gmail.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

The NCSI generic netlink handlers obtain a struct ncsi_dev_priv pointer
from ndp_from_ifindex(), which drops the net_device reference and returns
the pointer without taking a reference of its own:

	dev = dev_get_by_index(net, ifindex);
	...
	nd = ncsi_find_dev(dev);
	ndp = nd ? TO_NCSI_DEV_PRIV(nd) : NULL;
	dev_put(dev);
	return ndp;

The handlers then use ndp (and the packages/channels behind it) while a
concurrent ncsi_unregister_dev() can remove the object from ncsi_dev_list
and free it with kfree(), which leads to a use-after-free read.

NCSI_CMD_PKG_INFO has .flags = 0, so the query can be issued by any local
user. The teardown comes from a driver removal path (for example
ftgmac100 remove or probe rollback). With KASAN enabled and a test driver
that unregisters the NCSI device concurrently, the following is observed:

  BUG: KASAN: use-after-free in ncsi_write_package_info+0xc62/0xdf0
  Read of size 4 at addr ffff8881037d80a8 by task ncsi_unpriv_pro/457
  CPU: 1 UID: 65534 PID: 457 Comm: ncsi_unpriv_pro ...
  Kernel panic - not syncing: Fatal exception

Fix this by giving struct ncsi_dev_priv a reference count and freeing it
with kfree_rcu() once the last user is gone:

 - ndp_from_ifindex() takes a reference while holding rcu_read_lock() and
   uses kref_get_unless_zero(), bailing out if unregistration already
   removed the object;
 - all netlink handlers release the reference on every exit path;
 - ncsi_unregister_dev() sets NCSI_DEV_UNREGISTERED before list_del_rcu()
   so a handler that still holds a reference cannot re-arm the work or
   the reset path after unregistration has started;
 - the release path cancels pending request timers, disables the work,
   removes the packages and finally kfree_rcu()s the object.

Fixes: 955dc68cb9b2 ("net/ncsi: Add generic netlink family")
Signed-off-by: Yang Luohan <ylh440104@gmail.com>
---
Tested with KASAN=y on commit 09a36f381 (v7.4-rc6 based mainline) in
QEMU/KVM:
 - unpatched: KASAN use-after-free in ncsi_write_package_info from a
   UID 65534 query thread concurrent with device unregistration, then
   panic;
 - patched: the same script completes with no KASAN report.

 net/ncsi/internal.h     |  7 +++++++
 net/ncsi/ncsi-manage.c  | 37 +++++++++++++++++++++++-------
 net/ncsi/ncsi-netlink.c | 29 +++++++++++++++++++-----
 3 files changed, 73 insertions(+), 15 deletions(-)

--- a/net/ncsi/internal.h
+++ b/net/ncsi/internal.h
@@ -6,6 +6,9 @@
 #ifndef __NCSI_INTERNAL_H__
 #define __NCSI_INTERNAL_H__
 
+#include <linux/kref.h>
+#include <linux/rcupdate.h>
+
 enum {
 	NCSI_CAP_BASE		= 0,
 	NCSI_CAP_GENERIC	= 0,
@@ -202,6 +205,7 @@
 };
 
 struct ncsi_dev_priv;
+void ncsi_dev_priv_put(struct ncsi_dev_priv *ndp);
 struct ncsi_package;
 
 #define NCSI_PACKAGE_SHIFT	5
@@ -317,11 +321,14 @@
 
 struct ncsi_dev_priv {
 	struct ncsi_dev     ndev;            /* Associated NCSI device     */
+	struct kref         ref;             /* Reference count            */
+	struct rcu_head     rcu;             /* Deferred free              */
 	unsigned int        flags;           /* NCSI device flags          */
 #define NCSI_DEV_PROBED		1            /* Finalized NCSI topology    */
 #define NCSI_DEV_HWA		2            /* Enabled HW arbitration     */
 #define NCSI_DEV_RESHUFFLE	4
 #define NCSI_DEV_RESET		8            /* Reset state of NC          */
+#define NCSI_DEV_UNREGISTERED	16           /* Device is being unregistered */
 	unsigned int        gma_flag;        /* OEM GMA flag               */
 	struct sockaddr_storage pending_mac; /* MAC address received from GMA */
 	spinlock_t          lock;            /* Protect the NCSI device    */
--- a/net/ncsi/ncsi-manage.c
+++ b/net/ncsi/ncsi-manage.c
@@ -1537,6 +1537,9 @@
 			struct ncsi_dev_priv, work);
 	struct ncsi_dev *nd = &ndp->ndev;
 
+	if (READ_ONCE(ndp->flags) & NCSI_DEV_UNREGISTERED)
+		return;
+
 	switch (nd->state & ncsi_dev_state_major) {
 	case ncsi_dev_state_probe:
 		ncsi_probe_channel(ndp);
@@ -1772,6 +1775,7 @@
 		return NULL;
 
 	nd = &ndp->ndev;
+	kref_init(&ndp->ref);
 	nd->state = ncsi_dev_state_registered;
 	nd->dev = dev;
 	nd->handler = handler;
@@ -1875,6 +1879,10 @@
 
 	spin_lock_irqsave(&ndp->lock, flags);
 
+	if (ndp->flags & NCSI_DEV_UNREGISTERED) {
+		spin_unlock_irqrestore(&ndp->lock, flags);
+		return -ENODEV;
+	}
 	if (!(ndp->flags & NCSI_DEV_RESET)) {
 		/* Haven't been called yet, check states */
 		switch (nd->state & ncsi_dev_state_major) {
@@ -1952,23 +1960,44 @@
 	return 0;
 }
 
-void ncsi_unregister_dev(struct ncsi_dev *nd)
+static void ncsi_dev_priv_release(struct kref *ref)
 {
-	struct ncsi_dev_priv *ndp = TO_NCSI_DEV_PRIV(nd);
+	struct ncsi_dev_priv *ndp = container_of(ref, struct ncsi_dev_priv, ref);
 	struct ncsi_package *np, *tmp;
-	unsigned long flags;
-
-	dev_remove_pack(&ndp->ptype);
+	struct ncsi_request *nr;
+	int i;
 
+	for (i = 0; i < ARRAY_SIZE(ndp->requests); i++) {
+		nr = &ndp->requests[i];
+		if (nr->enabled) {
+			nr->enabled = false;
+			timer_delete_sync(&nr->timer);
+		}
+	}
+	disable_work_sync(&ndp->work);
 	list_for_each_entry_safe(np, tmp, &ndp->packages, node)
 		ncsi_remove_package(np);
+	kfree_rcu(ndp, rcu);
+}
 
+void ncsi_dev_priv_put(struct ncsi_dev_priv *ndp)
+{
+	kref_put(&ndp->ref, ncsi_dev_priv_release);
+}
+
+void ncsi_unregister_dev(struct ncsi_dev *nd)
+{
+	struct ncsi_dev_priv *ndp = TO_NCSI_DEV_PRIV(nd);
+	unsigned long flags;
+
+	dev_remove_pack(&ndp->ptype);
+	spin_lock_irqsave(&ndp->lock, flags);
+	ndp->flags |= NCSI_DEV_UNREGISTERED;
+	spin_unlock_irqrestore(&ndp->lock, flags);
 	spin_lock_irqsave(&ncsi_dev_lock, flags);
 	list_del_rcu(&ndp->node);
 	spin_unlock_irqrestore(&ncsi_dev_lock, flags);
-
 	disable_work_sync(&ndp->work);
-
-	kfree(ndp);
+	ncsi_dev_priv_put(ndp);
 }
 EXPORT_SYMBOL_GPL(ncsi_unregister_dev);
--- a/net/ncsi/ncsi-netlink.c
+++ b/net/ncsi/ncsi-netlink.c
@@ -47,8 +47,12 @@
 		return NULL;
 	}
 
+	rcu_read_lock();
 	nd = ncsi_find_dev(dev);
 	ndp = nd ? TO_NCSI_DEV_PRIV(nd) : NULL;
+	if (ndp && !kref_get_unless_zero(&ndp->ref))
+		ndp = NULL;
+	rcu_read_unlock();
 
 	dev_put(dev);
 	return ndp;
@@ -175,13 +179,15 @@
 		return -ENODEV;
 
 	skb = genlmsg_new(NLMSG_DEFAULT_SIZE, GFP_KERNEL);
-	if (!skb)
+	if (!skb) {
+		ncsi_dev_priv_put(ndp);
 		return -ENOMEM;
-
+	}
 	hdr = genlmsg_put(skb, info->snd_portid, info->snd_seq,
 			  &ncsi_genl_family, 0, NCSI_CMD_PKG_INFO);
 	if (!hdr) {
 		kfree_skb(skb);
+		ncsi_dev_priv_put(ndp);
 		return -EMSGSIZE;
 	}
 
@@ -190,6 +196,7 @@
 	attr = nla_nest_start_noflag(skb, NCSI_ATTR_PACKAGE_LIST);
 	if (!attr) {
 		kfree_skb(skb);
+		ncsi_dev_priv_put(ndp);
 		return -EMSGSIZE;
 	}
 	rc = ncsi_write_package_info(skb, ndp, package_id);
@@ -202,10 +209,13 @@
 	nla_nest_end(skb, attr);
 
 	genlmsg_end(skb, hdr);
-	return genlmsg_reply(skb, info);
+	rc = genlmsg_reply(skb, info);
+	ncsi_dev_priv_put(ndp);
+	return rc;
 
 err:
 	kfree_skb(skb);
+	ncsi_dev_priv_put(ndp);
 	return rc;
 }
 
@@ -240,9 +250,10 @@
 		if (np->id == package_id)
 			package = np;
 
-	if (!package)
+	if (!package) {
+		ncsi_dev_priv_put(ndp);
 		return 0; /* done */
-
+	}
 	hdr = genlmsg_put(skb, NETLINK_CB(cb->skb).portid, cb->nlh->nlmsg_seq,
 			  &ncsi_genl_family, NLM_F_MULTI,  NCSI_CMD_PKG_INFO);
 	if (!hdr) {
@@ -266,9 +277,11 @@
 
 	cb->args[0] = package_id + 1;
 
+	ncsi_dev_priv_put(ndp);
 	return skb->len;
 err:
 	genlmsg_cancel(skb, hdr);
+	ncsi_dev_priv_put(ndp);
 	return rc;
 }
 
@@ -302,6 +315,7 @@
 			package = np;
 	if (!package) {
 		/* The user has set a package that does not exist */
+		ncsi_dev_priv_put(ndp);
 		return -ERANGE;
 	}
 
@@ -317,6 +331,7 @@
 			netdev_info(ndp->ndev.dev,
 				    "NCSI: Channel %u does not exist!\n",
 				    channel_id);
+			ncsi_dev_priv_put(ndp);
 			return -ERANGE;
 		}
 	}
@@ -350,6 +365,7 @@
 	if (!(ndp->flags & NCSI_DEV_RESET))
 		ncsi_reset_dev(&ndp->ndev);
 
+	ncsi_dev_priv_put(ndp);
 	return 0;
 }
 
@@ -389,6 +405,7 @@
 	if (!(ndp->flags & NCSI_DEV_RESET))
 		ncsi_reset_dev(&ndp->ndev);
 
+	ncsi_dev_priv_put(ndp);
 	return 0;
 }
 
@@ -479,6 +496,7 @@
 				      info->nlhdr,
 				      ret);
 	}
+	ncsi_dev_priv_put(ndp);
 out:
 	return ret;
 }
@@ -639,6 +657,7 @@
 			ncsi_reset_dev(&ndp->ndev);
 	}
 
+	ncsi_dev_priv_put(ndp);
 	return rc;
 }
 
@@ -675,9 +694,10 @@
 			package = np;
 			break;
 		}
-	if (!package)
+	if (!package) {
+		ncsi_dev_priv_put(ndp);
 		return -ERANGE;
-
+	}
 	spin_lock_irqsave(&package->lock, flags);
 
 	channel = NULL;
@@ -690,6 +710,7 @@
 			}
 		if (!channel) {
 			spin_unlock_irqrestore(&package->lock, flags);
+			ncsi_dev_priv_put(ndp);
 			return -ERANGE;
 		}
 		netdev_dbg(ndp->ndev.dev,
@@ -721,6 +742,7 @@
 	if (!(ndp->flags & NCSI_DEV_RESET))
 		ncsi_reset_dev(&ndp->ndev);
 
+	ncsi_dev_priv_put(ndp);
 	return 0;
 }
 
