Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441164;
	b=RBnjJLjifFYnfsHuv8Ev/XAjeriBDvO4O+A6Rjs23yp1CKXedB+1GNidME1Q4si/RGhL
	 LP4x24nzye8IOh6EL3W2+kSxd609G1GucHB1uXop1/tWVFpMsNZruUWM3snI5SlwesyRk
	 gVvNKtJekbjl400+Z4qUQpGVOsIhmMaNrFm0Xh6U2zr4IuXHh4z/okj/ygiqmLEozHsrN
	 B0CDjjrhcRu9dbm5JbPLctCzhCNHofSWGvb6hgBmbt1AiFC6NfVAGCur6VtPpe1HjOMtF
	 GDibjCcwmuWr2pEfRpJ8Zad6624n/+eBA4xHU9uJdPyqB2R7BwyghZNHOv+E5ATGbdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AQ38LVTzQSJMKId6DsgTdFns6kUTfn0oLtq63qYculc=;
	b=rJxEQ1ZV4mhl0hhURw7f7aeGNqisCuDT8ZnUfalkLKBbanewJhHtRSx6ETeyZbfyD4XT
	 f49QSciFW9nN3KiLe4oduzDX08MT+X+ifU5VC7JB9ArAZHnUBeKhN7kHwIVSezbQgTYwA
	 71ikM5/XnXgv4TzuOJTqISirMIH3eszxAaQWV14ezE5n8Bn+8QFrSDIf3UIvKX313z1jM
	 zs3FjDVbyTf9iji7LdOKFb1K9XGU2zuRnG2sE301sJOo/yhGTYxmsQ9sm/2gSE9TUE1eB
	 UF3bxyrt3xYuqt8V5LtdtDEu/bjOBrgeCBADbh9YrOcCK8C+uHGqC0CNPpbPFWHLmtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=NyY0Xwef;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B77E60A5BD2
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:12:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B77E60A5BD2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=NyY0Xwef
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd84544573so17107425e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:12:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441162; x=1798045962; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AQ38LVTzQSJMKId6DsgTdFns6kUTfn0oLtq63qYculc=;
        b=NyY0XwefBJOPAO4BdKObTsKLe/3oNCfv3D1ATRXU7SsLBV+E7mHvRQkX/Pdeo3h4vS
         dF2xK2MgMjRtO4yypmJO03zrfnntdez8mXVH8DKQqZSuKm3poUSa61H3h2QgSmn8NrwG
         JaUy4co0Mv0A+hzfsaF6AqP/+cnqnrW3Pv51SC17moSlgij6DDbfeMhGwzTv5XgGaKZC
         8/oMVUK8mlBkkaQU0cnnOuujEiCVdM4225bSjel4HtX2fP/yrGXm3L8MjRs3DpwplRSy
         GdQpCXPYWo5w7FesYU6qbY10f5JGTE9yfoaHxYmVlUl3vyPOAdikysI/THZxozQSsJ71
         QqoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441162; x=1798045962;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AQ38LVTzQSJMKId6DsgTdFns6kUTfn0oLtq63qYculc=;
        b=HiWySkLUySOmj7s6tHhcZw6DhLj97YBVHpt20kZ0lp6NTKIdd0Oby84U0Xh8Ax7iEX
         40nL0Y/PATAbHQ/Aiu2qAnmpyWiGwMwjHD947vPcVToJ1646BLDf/cWj3uhKJO9WdsHR
         SzvjzHCLBk7q3YPdJ8vZqoLmXTjydHfaQBgmJb5Pe697MvmUv0sKGNdDlyd20DgwCgUL
         w4UFWwJynNya67r465kCk6mwT3xV39kb+G/2elNdSukehy6P+QCHZZjsO50U1MUGQJrf
         nVyBb0ly/4w7Qb6Fo8beLlqCZ0EFFl84oq08zlqqIEw/FXVDshRW3TGGndp6PjnOWH6h
         woVg==
X-Forwarded-Encrypted: i=1; AL+hErESiCTwtzTiujTggdTe5hwgyPI5FhWRj/ibgVM58i74w8HKIE96/wS5xvNlhsEWdoTitV+a+R22zKDsMSs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEb0ZbXsltdEiLiWLlPcmgS0bpdebywgBdKxMqAwTHjL/SBGF4H
	DzBc2lLSUmKoLL805BFzX/eedLDR9DuNBR0Y7vsPTif7wTljYcPkyWPWqYuS7l+FZlk=
X-Gm-Gg: AZFdTZfjOOBnpsc8IbUDUNwlvmO3QUrRxLY3PY1wpMBgef4FWdcOKppm/Tt6IuVJFU0
	5twwsoi1na1NI1P9GTXoKxEVirlndTrABZplLTl1LbP/mxGXb9KqicMiEbzMBIoT3j8MTiIjuQq
	rGxydi/lMCYfWP4OopnKRwhoZ7PrXBwxkcTsYHq5/1tISvNj5MoBQtm5uXrfiLzX3kwhSrj+KK7
	KzRcSUavYBvF3MyDxzQROZqToVZ3tstl0A/AhEBaR3FCzQTzJms5zHc89v3LgZqR1jZcXDi8Wqy
	4OoMD/m/HZZ8Cj949mhZyeGFK+8Ul+3D5KVtQ9JqVf6qhuUYEBNq+kWsQRejZE35Sy/KkkhkpW4
	H1jlPqzoXfNQ2RPR1kTgor4GsVOLsV/LHUzBKcCd6nZG0qXbEWk15PnMUerCQiHcshVSblFGfsX
	d7U0+Jo+522vUQLErUEBBIyo8843TIgxxloCwwpxTrCzCH/2ZDsm8xXQ/JqRpFNz9EBj3c1S63t
	CwmqXJnnjOwwxk/VRltWgSp4tS2zUazhcmQAXpTwG9sGoRAPax66OBalp6vB5Nw+QR6ByMc3exJ
	Dg4yAtPmQRCuDCo5CxLo2QlSIc1YDXRpD0P+m8uf9iRQuMpzAlah1WeuBUM9gZP5ojmhdPbR4m0
	4FQzalPtDrtCZuD+0dlrv2vksogkJ4LEGz/9v7r2NeHvTJai0bQ==
X-Received: by 2002:a05:600c:c171:b0:4bc:19d3:778a with SMTP id 5b1f17b1804b1-4bd92bfb86cmr54951705e9.0.1797441162332;
        Wed, 16 Dec 2026 09:12:42 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:42 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 10/16] ceph: move the snap client fencing into a helper
Date: Wed, 16 Dec 2026 18:12:18 +0100
Message-ID: <20261216171224.1546604-11-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216171224.1546604-1-max.kellermann@ionos.com>
References: <20261216171224.1546604-1-max.kellermann@ionos.com>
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

ceph_handle_snap() needs to fence the client on corrupt split lists
the same way ceph_update_snap_trace() does on a corrupt snap trace.
Move the code into fence_client().  No functional change, except for
the function name in the warning.

Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 52 +++++++++++++++++++++++++++-----------------------
 1 file changed, 28 insertions(+), 24 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index d87b3539c342..26b3634c2cfc 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -778,6 +778,33 @@ static void queue_realm_cap_snaps(struct ceph_mds_client *mdsc,
 	doutc(cl, "%p %llx done\n", realm, realm->ino);
 }
 
+/*
+ * When receiving a corrupted snap trace we don't know what
+ * exactly has happened in MDS side. And we shouldn't continue
+ * writing to OSD, which may corrupt the snapshot contents.
+ *
+ * Just try to blocklist this kclient and then this kclient
+ * must be remounted to continue after the corrupted metadata
+ * fixed in the MDS side.
+ */
+static void fence_client(struct ceph_mds_client *mdsc, int err)
+{
+	struct ceph_client *client = mdsc->fsc->client;
+	int ret;
+
+	WRITE_ONCE(mdsc->fsc->mount_state, CEPH_MOUNT_FENCE_IO);
+	ret = ceph_monc_blocklist_add(&client->monc, &client->msgr.inst.addr);
+	if (ret)
+		pr_err_client(client, "failed to blocklist %s: %d\n",
+			      ceph_pr_addr(&client->msgr.inst.addr), ret);
+
+	pr_warn_ratelimited_client(client, "%s %s%sdo remount to continue%s",
+				   __func__,
+				   ret ? "" : ceph_pr_addr(&client->msgr.inst.addr),
+				   ret ? "" : " was blocklisted, ",
+				   err == -EIO ? " after corrupted snaptrace is fixed" : "");
+}
+
 /*
  * Parse and apply a snapblob "snap trace" from the MDS.  This specifies
  * the snap realm parameters from a given realm and all of its ancestors,
@@ -796,11 +823,9 @@ int ceph_update_snap_trace(struct ceph_mds_client *mdsc,
 	struct ceph_snap_realm *realm;
 	struct ceph_snap_realm *first_realm = NULL;
 	struct ceph_snap_realm *realm_to_rebuild = NULL;
-	struct ceph_client *client = mdsc->fsc->client;
 	size_t snaps_len;
 	int rebuild_snapcs;
 	int err = -ENOMEM;
-	int ret;
 	LIST_HEAD(dirty_realms);
 
 	lockdep_assert_held_write(&mdsc->snap_rwsem);
@@ -919,28 +944,7 @@ int ceph_update_snap_trace(struct ceph_mds_client *mdsc,
 	if (first_realm)
 		ceph_put_snap_realm(mdsc, first_realm);
 	pr_err_client(cl, "error %d\n", err);
-
-	/*
-	 * When receiving a corrupted snap trace we don't know what
-	 * exactly has happened in MDS side. And we shouldn't continue
-	 * writing to OSD, which may corrupt the snapshot contents.
-	 *
-	 * Just try to blocklist this kclient and then this kclient
-	 * must be remounted to continue after the corrupted metadata
-	 * fixed in the MDS side.
-	 */
-	WRITE_ONCE(mdsc->fsc->mount_state, CEPH_MOUNT_FENCE_IO);
-	ret = ceph_monc_blocklist_add(&client->monc, &client->msgr.inst.addr);
-	if (ret)
-		pr_err_client(cl, "failed to blocklist %s: %d\n",
-			      ceph_pr_addr(&client->msgr.inst.addr), ret);
-
-	pr_warn_ratelimited_client(cl, "%s %s%sdo remount to continue%s",
-			    __func__,
-			    ret ? "" : ceph_pr_addr(&client->msgr.inst.addr),
-			    ret ? "" : " was blocklisted, ",
-			    err == -EIO ? " after corrupted snaptrace is fixed" : "");
-
+	fence_client(mdsc, err);
 	return err;
 }
 
-- 
2.53.0

