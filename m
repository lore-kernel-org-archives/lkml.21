Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255268;
	b=szH1hHiwSm4nUQPUbliUM2thY5q2qvgINb42OPSq/dSOtf2XeAzSIAWJPlJUojD0dJ3o
	 +eWXHYfa9YoDNfpUoWmcFi5vAfeDmatpsGEdgv7uso9fVI+QoL6yMAnnKPSJxmMNUJio6
	 tk+xN98ZZDLrYkLvXORpVJnTviZyXP/jSJtSi6iXy4B6u+aLEuvjZcJxUHFeZ+yglQTX4
	 NkssrZG/n12qo0z7BYklJ+1CrQwYYwTosPoSod499DtnXDS6ug+NInzLgGK6+NOjxhqBc
	 C+ocT5qXqZXDn0CWeByUzDleff4I/08TM0u5LMLFeK0zojOYaPezsEEoKuKEuL+q+Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-ID:To:Cc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oVUiQ6hvRlKn9pNEHTqfMpQ9SSQuELSCh3CZD/T2HII=;
	b=jAqZEs494chnGRc6nrGzpnnpe/SuaB4PGHUuk6sfkSD8kcRhoTTTRShkOg18h6Oj899x
	 d6GMQyX1f0Dmq177DFjjFJXKdOqDYh5dm0eVeQs0Qhzmm4yeEfUKIvZSSJPvo/HJ1XjuP
	 jshNemUWfekHJgam3T9kmtzZJTfyPmbvtSXCBcBTEGWzjxTGM3c4JOuBahL+F3QdZbO2a
	 McALQIJhllhJZZyNAY/52q33sJ5oEsNQnWjU9feAg74bwiHjIzm4KsFnHOrhwa+matRWU
	 W149WOkks9DwTHkgtaDUcjulzU8ur0GaSLUlhtAmIgoSPASrcPUpf8jFjH1euPkKyBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZTGiaxM;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB322606A336
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:34:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB322606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZTGiaxM
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55ade1de0b4so39680601cf.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:34:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797255267; x=1797860067; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oVUiQ6hvRlKn9pNEHTqfMpQ9SSQuELSCh3CZD/T2HII=;
        b=sZTGiaxMJb/WgALbnFklLuwxvf/GRvPgeAfsGhxxMnjtLbG3Dnspfr0R+Nt3wZ2/qD
         MKQbPdOTJDpJjNkd5Tmpj8dWogDeQOpPLOgSfuKoYjWrGIldSpc1uJ6BkhkQPyotmA04
         vBwBxrjqLGZW96qiZgyEmzzg6kDmyhgwHXpV6EN4WhWMrQIvAi/aF1xZpTEviKRAkGti
         eEq7i6hLkQbG+9OvK0NODBYOIjYm4z8mJFXX1smSfm0i9l12uELHoKURAe4woce7ndyy
         +XG2KSblfE9sBo9X3rPzXxtb2AbmR2OTmo0zqvB1d4kyTC8PK7OdUS6+kDmriZ8BfRIc
         DC5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797255267; x=1797860067;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oVUiQ6hvRlKn9pNEHTqfMpQ9SSQuELSCh3CZD/T2HII=;
        b=LKVNF58Qq7hrFvcB6/Z2Y1cl9rf7r2G97IuZzfj0UaWkq+SxylGE4Qq/TvPQMyaH0I
         Y+YU6GEnM8lqutdl4U5UEWksmNiQfPC0O/VkGkor69MbuR+ps2pzZs/x/12RtdcxcleU
         F8NX8Yb8IOvwvEYzzOOCsdr+CVqU/o9RxUaaTuz4IrSZX88uOOeNoTGAbTgNkVqdvwBB
         AdGLG5nVcMcIXZOzY63/ifuA/oGQ2eYoODRnjCFtV5RCDvlFvo39FlBsMCtSQb0tSoM4
         nucnvzlWrr87HUw/UwTL/B1BKy/HKP5+4lNB7LRpYKfeg1ElFIjcuby3Db5j7hmTavgA
         F4cg==
X-Forwarded-Encrypted: i=1; AL+hErGF+L5rLr0mW81mAoYrYmXdw/HbQQAa26gZ8Es0pbePTsZTHslVsTQd7vQysKEbjmiQiJxRm9daecMUQGU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/QGxycRS9CwKR5YF6pOiuH+xxskLtdt+MUIl0iXyzMw5HIAnSz
	b88BXaUSoegEID8kz+71LJL/noRiESzsLX8y/pyhOKMtx7Lx4rdGntEP
X-Gm-Gg: AZFdTZcIDHeofh+9C0xzJpsLUDk6vg06SH53kZX5vk9ns0iZ+PTx0Y3zkXRogtqXVD5
	2j0VcdMEOLarh4LBIsnEL0DXUZTBGbrN6BSG+aSNRSP7lx8kPX07tKj8qESAF2U7xMWuc4W4Egt
	fQGUj4YKUfbiqPDwE6A5jMthdeXUaat/zamyfeqgT0k/Y2t5nE33GBhIFvM4BfRnrB3Q6/rix27
	zVNgeL14B0akVzAsHoRDBaJPPJ7dx7CUokvF8EqpzEjSBDi6XKXwBPFbhSveCx8uNIzoO7EmmIU
	Lqusf5cjOW1qeN1qj2kMMrVdy6/0+jjSxLCcazxZoApGmDeRmbCzLSji+shd4sp5YoVGp+ifHCD
	wKAulLRFIAbf2ZPL6RgvJkIHWyUt4PuR50BUDMi/Fwov770dlr5eQktTrL3ewqZO2RXE+AXH/3M
	YVTzBPhz/SOVtAj1uIOSnMCDrqky4FCB/l/F/ivhjcPJjd9CmJs4Hz9QHfH3Hcw6/pXvgYRGy1m
	8f6yJEQCDxm/Bqoo5lm+y1qCDXz0LbYitHN+uJMQ0KS2QOrhKz6dTUzmy4sl4Sf5rjSaM04W30Y
	cqzrW3aS2MiiHi9+xZyERGNGYtDlh2vEAip6FUkXs78ziiO/VpjiggFHIPeybC57epA/jYMYYSY
	rYXVwXCX26WDgChMKYeThH/BknIXhw8zxiPK3hyEDIG1L8XGo4INzTs4NT5veIaT/ZW0chGHVl1
	jvK7hOmdh9W0afmmcf5pb8okWb/0mUTv89wA+2sUKQwbndOtbJcAaPRrDKG3D2zQNitIF8M0kgv
	bzH
X-Received: by 2002:a05:622a:a883:b0:55e:afcc:1385 with SMTP id d75a77b69052e-55eafcc1589mr112532951cf.68.1797255266564;
        Mon, 14 Dec 2026 05:34:26 -0800 (PST)
Received: from ip-10-0-138-243.ec2.internal (ec2-100-62-132-232.compute-1.amazonaws.com. [100.62.132.232])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd49a91sm41040611cf.13.2026.12.14.05.34.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:34:26 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject:
 [PATCH net] net/ncsi: fix use-after-free in generic netlink query path
Date: Mon, 14 Dec 2026 13:34:25 +0000
Message-ID: <20261214133406.1001-1-ylh440104@gmail.com>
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
 
