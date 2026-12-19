Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797652950;
	b=tqVqbci9XaSG9pj50YNMdn4U1s6P3RpNMuNvumMgESgTimLwiGsdiLVjeS0q4jct1cO9
	 Bfx7Q0jmfCGFjuquDjMhAsh2JmgPznMDLplDzQjTZqKGJUu88bVNlFtpk686GpjkbwTt2
	 GzzqCnpORn3V4hO98SdChhJcYYnZ9dYGGbcK5FHdoNZ6aOWB8w+1F4PtErhIPSx7choBi
	 mD47QNjj9UgEWn8YpljVG7mksWRY5F7NARwO5e8EFiH3EY/sdvLoSicNp9OsfAmyFza6+
	 EflDY3O1mu4JWsQ1AJ8eoI1cr9CAUZ8EGDnbUpz2p7BH/FvdBIs1BK2CHCQqS9ogCqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797652950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-ID:To:Cc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=IaARq20XKIzSUlYd+cdX0EbHQwYA7ZUuA0BU5KhRrz0=;
	b=mEgJLV+JpKSKZELpOuB27A2kPTfXd/awpBezJfZtsZvmIzVIbkXJ8EGuE7v2CFsqSjEf
	 S53ds3bY51KrqUR0OCfxX+blPrENSDhnPj21Xpq9E0MnyKu+jvvy8I0+vQmHZJ9c5YS+C
	 hZkfTQbCUEySlej+LcPkqDHQXSrfKcjBqkHRDfmhFnFranyvvhdg5qZMGElpBywQnXrlG
	 l7p5pJeVgd3WLCk4SGCFz6zvKjYWWc4itFSU9HBr2AjDvkZ6Zh3GG7xLRiXkDYvqUubHS
	 60LbXG4OlUViOeSwfyHTPlyocowP/ep6SG7ltF5GwRyk0F0Cm70BdOkLFjapzxQHpgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fhkqN8VA;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4463606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:02:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4463606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fhkqN8VA
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso3849028eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:02:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797652949; x=1798257749; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IaARq20XKIzSUlYd+cdX0EbHQwYA7ZUuA0BU5KhRrz0=;
        b=fhkqN8VAetPMzC9k5aAijvnKK4zh8PCcEpD7Cyrw7dV5uK8jTddM0/lJPVekfcxTa7
         AzZaTcQt3ZhCmVpWVBL3jP9F/F9hJZioAcqIB9tC5YfIS2psxytkkr9VgBh5FtneTlsp
         d+0h41zeFfIKvDBHgyhptejUp/UpUh2QsyBjWejo8Dof/uAMjOqeyUfpveKjkeJoTOnv
         dYlx7Ea8I7NiV8CIW+UHTNqyhwVhU6VfjkZBsI+GtlyCOjKrGAILpolKKcfY6qEh7l2x
         HOUWjpfiPtwz/VaC3UsrTVKdj4LHKKStkO3kdv/JHcyFCzm7vjjCB5Z5WLnHjYljJO7J
         9QSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797652949; x=1798257749;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IaARq20XKIzSUlYd+cdX0EbHQwYA7ZUuA0BU5KhRrz0=;
        b=XhlUQX/E489Tp+qK12NXgHiTn2+urM5Iz/BUFkBZAAQYm2Va2emZyjrbZZA5JLz9ML
         iaczQXwBq3RjX9OE/wdMGx93h2aD3PPnuJCs1BF1qLPw+J9dNP82Pw05EAOAC1MXMrYt
         knOmDoJwBYbEpAFshdOTIZWHKx2MJXg0RtUv/yeqUpJGpf95ecawCTPNzSh07Y0WExSB
         YzEM2K89p2fG82My68ikBrxjb0uiXPhSUKTEA+aq+WtjF4k8Wn28Qhhrx853jwmOH5D9
         JxjzAgWDXMt3wMUqKpm+RUsHdB/fHgadgAP26wnyiCKyqQlKv2rwH7vmrJcmbqzb9wob
         buWg==
X-Forwarded-Encrypted: i=1; AL+hErH8/MdWUBoJrnLQbOHUZmmtMTn+CUCxwbkzTgUe11mkD/xZfotJivKrhldtX5GgzydRjPwhUX3RPZFSIkY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHX0VIQyOpxVpdC7mZtA8dexEnxg7uNbaob3bjbLJDEXqoBkfcN
	vA2Hqi/cUTFuggio+FL0tRDLCIaNnnpidHnZyceYq3w70W9WgkY4IEnR
X-Gm-Gg: AZFdTZepPiOQ5gQFH66IwUWhbsGLIHK1nN65VyYt+5QHnGq5RPHJgKnloYvZpH864qH
	xrVX+4GsQ+37Nu0Ja4AC10WVkqSPNgqfXliZCy3YJ7mqfZzzLls9yNXbZ+iFn26jtywkmUkO6Ev
	6AgO5dIUqhYB1GSbrcXsDy2picdZ9Z3cTA8AM62xvLk30srz8U+/p1dcCJgw1G9D6Qve6OkEPVI
	4WgDl2wPtquo0jRBC332fyDicGKFTaeh/QCU+ODo51Vf6FOt9Of/wHymwf9iuILYMif6OA5HuLX
	EwdYKXCnmrBk/yjJ+2gzl7rsk3bWjMtF9zeM8sdLWGqp0cuu6A7VHQT8Ik2Px90oLT5Ev/yLu51
	wCqtxxOY4MaL3jEvbPlKekZmmmISDhOypE3tcvZeo7lYNO99lHPm/kLuH+JwfKExaY+e3Qu7jRs
	fkWNyawwbOO1NNk6f8Yv3/e1Rjxbnvk0UQ1764dn4L6XO1SRtTZJO3PPE6/0pbcot75+BiukxK9
	v0U1w9hlXUIn2DcDEjnQ7wrsKKMJXw/qOZVyUOiX9/CGWmOUR9GmWm/COrl36nxYIoHMzAkyo3s
	EJiTG5v/Up8cVpouUfUHGU0TB3rEV+R88fn3RV/SSIn8a31vqqb8BMCme75JhbLapz71HrOFqCK
	8tIk1FnpV+UIn4EmWbydzIRxqmo6YOzFnD8eqPaf7ah4HUU14Ki4FgVVwTuI2MiI2uGqX533K5o
	4KCRrENssxuRVqaBpds6Rq+A0eqgXsUYiUUlv7/pYp1JCwVNf3GuQt56e8TnsunLVy1NWg5TeSV
	hB3x8RfOpFHrag29f9y5wrnVolqIQ==
X-Received: by 2002:a05:693c:890d:20b0:389:aca9:1cb8 with SMTP id 5a478bee46e88-38a9d091e05mr350224eec.28.1797652948666;
        Fri, 18 Dec 2026 20:02:28 -0800 (PST)
Received: from runnervmee2he.wsxdnmahn4neld2rttikjxsqcc.phxx.internal.cloudapp.net ([20.169.99.134])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm1851417eec.1.2026.12.18.20.02.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:02:28 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject:
 [PATCH v2 net] net/ncsi: fix use-after-free in generic netlink query path
Date: Sat, 19 Dec 2026 04:02:27 +0000
Message-ID: <20261219040205.3001-1-ylh440104@gmail.com>
To: netdev@vger.kernel.org
Cc: Samuel Mendoza-Jonas <sam@mendozajonas.com>,
 Paul Fertser <fercerpav@gmail.com>, Markus Elfring <Markus.Elfring@web.de>,
 linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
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

	dev =3D dev_get_by_index(net, ifindex);
	...
	nd =3D ncsi_find_dev(dev);
	ndp =3D nd ? TO_NCSI_DEV_PRIV(nd) : NULL;
	dev_put(dev);
	return ndp;

The handlers then use ndp (and the packages/channels behind it) while a
concurrent ncsi_unregister_dev() can remove the object from ncsi_dev_list
and free it with kfree(), which leads to a use-after-free read.

NCSI_CMD_PKG_INFO has .flags =3D 0, so the query can be issued by any local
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
Changes in v2:
 - use goto chains for the reference cleanup in the error paths of
   ncsi_pkg_info_nl(), ncsi_pkg_info_all_nl(), ncsi_set_interface_nl()
   and ncsi_set_channel_mask_nl() (suggested by Markus Elfring)

 net/ncsi/internal.h      |  7 +++++++
 net/ncsi/ncsi-manage.c   | 37 +++++++++++++++++++++++-------
 net/ncsi/ncsi-netlink.c  | 51 ++++++++++++++++++++++++++-----------
 3 files changed, 95 insertions(+), 34 deletions(-)

--- a/net/ncsi/internal.h
+++ b/net/ncsi/internal.h
@@ -6,6 +6,9 @@
 #ifndef __NCSI_INTERNAL_H__
 #define __NCSI_INTERNAL_H__
=20
+#include <linux/kref.h>
+#include <linux/rcupdate.h>
+
 enum {
 	NCSI_CAP_BASE		=3D 0,
 	NCSI_CAP_GENERIC	=3D 0,
@@ -202,6 +205,7 @@
 };
=20
 struct ncsi_dev_priv;
+void ncsi_dev_priv_put(struct ncsi_dev_priv *ndp);
 struct ncsi_package;
=20
 #define NCSI_PACKAGE_SHIFT	5
@@ -317,11 +321,14 @@
=20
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
 	struct ncsi_dev *nd =3D &ndp->ndev;
=20
+	if (READ_ONCE(ndp->flags) & NCSI_DEV_UNREGISTERED)
+		return;
+
 	switch (nd->state & ncsi_dev_state_major) {
 	case ncsi_dev_state_probe:
 		ncsi_probe_channel(ndp);
@@ -1772,6 +1775,7 @@
 		return NULL;
=20
 	nd =3D &ndp->ndev;
+	kref_init(&ndp->ref);
 	nd->state =3D ncsi_dev_state_registered;
 	nd->dev =3D dev;
 	nd->handler =3D handler;
@@ -1875,6 +1879,10 @@
=20
 	spin_lock_irqsave(&ndp->lock, flags);
=20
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
=20
-void ncsi_unregister_dev(struct ncsi_dev *nd)
+static void ncsi_dev_priv_release(struct kref *ref)
 {
-	struct ncsi_dev_priv *ndp =3D TO_NCSI_DEV_PRIV(nd);
+	struct ncsi_dev_priv *ndp =3D container_of(ref, struct ncsi_dev_priv, ref);
 	struct ncsi_package *np, *tmp;
-	unsigned long flags;
-
-	dev_remove_pack(&ndp->ptype);
+	struct ncsi_request *nr;
+	int i;
=20
+	for (i =3D 0; i < ARRAY_SIZE(ndp->requests); i++) {
+		nr =3D &ndp->requests[i];
+		if (nr->enabled) {
+			nr->enabled =3D false;
+			timer_delete_sync(&nr->timer);
+		}
+	}
+	disable_work_sync(&ndp->work);
 	list_for_each_entry_safe(np, tmp, &ndp->packages, node)
 		ncsi_remove_package(np);
+	kfree_rcu(ndp, rcu);
+}
=20
+void ncsi_dev_priv_put(struct ncsi_dev_priv *ndp)
+{
+	kref_put(&ndp->ref, ncsi_dev_priv_release);
+}
+
+void ncsi_unregister_dev(struct ncsi_dev *nd)
+{
+	struct ncsi_dev_priv *ndp =3D TO_NCSI_DEV_PRIV(nd);
+	unsigned long flags;
+
+	dev_remove_pack(&ndp->ptype);
+	spin_lock_irqsave(&ndp->lock, flags);
+	ndp->flags |=3D NCSI_DEV_UNREGISTERED;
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
=20
+	rcu_read_lock();
 	nd =3D ncsi_find_dev(dev);
 	ndp =3D nd ? TO_NCSI_DEV_PRIV(nd) : NULL;
+	if (ndp && !kref_get_unless_zero(&ndp->ref))
+		ndp =3D NULL;
+	rcu_read_unlock();
=20
 	dev_put(dev);
 	return ndp;
@@ -174,39 +178,41 @@
 	if (!ndp)
 		return -ENODEV;
=20
+	rc =3D -ENOMEM;
 	skb =3D genlmsg_new(NLMSG_DEFAULT_SIZE, GFP_KERNEL);
 	if (!skb)
-		return -ENOMEM;
+		goto out;
=20
+	rc =3D -EMSGSIZE;
 	hdr =3D genlmsg_put(skb, info->snd_portid, info->snd_seq,
 			  &ncsi_genl_family, 0, NCSI_CMD_PKG_INFO);
-	if (!hdr) {
-		kfree_skb(skb);
-		return -EMSGSIZE;
-	}
+	if (!hdr)
+		goto out_free;
=20
 	package_id =3D nla_get_u32(info->attrs[NCSI_ATTR_PACKAGE_ID]);
=20
 	attr =3D nla_nest_start_noflag(skb, NCSI_ATTR_PACKAGE_LIST);
-	if (!attr) {
-		kfree_skb(skb);
-		return -EMSGSIZE;
-	}
-	rc =3D ncsi_write_package_info(skb, ndp, package_id);
+	if (!attr)
+		goto out_free;
=20
+	rc =3D ncsi_write_package_info(skb, ndp, package_id);
 	if (rc) {
 		nla_nest_cancel(skb, attr);
-		goto err;
+		goto out_free;
 	}
=20
 	nla_nest_end(skb, attr);
=20
 	genlmsg_end(skb, hdr);
-	return genlmsg_reply(skb, info);
+	rc =3D genlmsg_reply(skb, info);
=20
-err:
-	kfree_skb(skb);
+out:
+	ncsi_dev_priv_put(ndp);
 	return rc;
+
+out_free:
+	kfree_skb(skb);
+	goto out;
 }
=20
 static int ncsi_pkg_info_all_nl(struct sk_buff *skb,
@@ -240,9 +246,10 @@
 		if (np->id =3D=3D package_id)
 			package =3D np;
=20
-	if (!package)
-		return 0; /* done */
-
+	if (!package) {
+		rc =3D 0;
+		goto out;
+	}
 	hdr =3D genlmsg_put(skb, NETLINK_CB(cb->skb).portid, cb->nlh->nlmsg_seq,
 			  &ncsi_genl_family, NLM_F_MULTI,  NCSI_CMD_PKG_INFO);
 	if (!hdr) {
@@ -265,10 +272,13 @@
 	genlmsg_end(skb, hdr);
=20
 	cb->args[0] =3D package_id + 1;
+	rc =3D skb->len;
+	goto out;
=20
-	return skb->len;
 err:
 	genlmsg_cancel(skb, hdr);
+out:
+	ncsi_dev_priv_put(ndp);
 	return rc;
 }
=20
@@ -279,6 +289,7 @@
 	u32 package_id, channel_id;
 	struct ncsi_dev_priv *ndp;
 	unsigned long flags;
+	int rc;
=20
 	if (!info || !info->attrs)
 		return -EINVAL;
@@ -302,7 +313,8 @@
 			package =3D np;
 	if (!package) {
 		/* The user has set a package that does not exist */
-		return -ERANGE;
+		rc =3D -ERANGE;
+		goto out;
 	}
=20
 	channel =3D NULL;
@@ -317,7 +329,8 @@
 			netdev_info(ndp->ndev.dev,
 				    "NCSI: Channel %u does not exist!\n",
 				    channel_id);
-			return -ERANGE;
+			rc =3D -ERANGE;
+			goto out;
 		}
 	}
=20
@@ -350,7 +363,10 @@
 	if (!(ndp->flags & NCSI_DEV_RESET))
 		ncsi_reset_dev(&ndp->ndev);
=20
-	return 0;
+	rc =3D 0;
+out:
+	ncsi_dev_priv_put(ndp);
+	return rc;
 }
=20
 static int ncsi_clear_interface_nl(struct sk_buff *msg, struct genl_info *in=
fo)
@@ -389,6 +405,7 @@
 	if (!(ndp->flags & NCSI_DEV_RESET))
 		ncsi_reset_dev(&ndp->ndev);
=20
+	ncsi_dev_priv_put(ndp);
 	return 0;
 }
=20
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
=20
+	ncsi_dev_priv_put(ndp);
 	return rc;
 }
=20
@@ -650,6 +669,7 @@
 	u32 package_id, channel_id;
 	struct ncsi_dev_priv *ndp;
 	unsigned long flags;
+	int rc;
=20
 	if (!info || !info->attrs)
 		return -EINVAL;
@@ -675,9 +695,10 @@
 			package =3D np;
 			break;
 		}
-	if (!package)
-		return -ERANGE;
-
+	if (!package) {
+		rc =3D -ERANGE;
+		goto out;
+	}
 	spin_lock_irqsave(&package->lock, flags);
=20
 	channel =3D NULL;
@@ -690,7 +711,8 @@
 			}
 		if (!channel) {
 			spin_unlock_irqrestore(&package->lock, flags);
-			return -ERANGE;
+			rc =3D -ERANGE;
+			goto out;
 		}
 		netdev_dbg(ndp->ndev.dev,
 			   "NCSI: Channel %u set as preferred channel\n",
@@ -721,7 +743,10 @@
 	if (!(ndp->flags & NCSI_DEV_RESET))
 		ncsi_reset_dev(&ndp->ndev);
=20
-	return 0;
+	rc =3D 0;
+out:
+	ncsi_dev_priv_put(ndp);
+	return rc;
 }
=20
 static const struct genl_small_ops ncsi_ops[] =3D {
