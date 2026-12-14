Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246369;
	b=5PSvku2LXLYyw5SKOxDwkqK2GjaIvD+De/ryUWNxVigpNZpWMwBuHCCQy2tvIo7ZjgR7
	 XSAd7z0mlxseNzhaoSToDm62u75HUO7EpTy4KaWUgl/WLqT/yaNZ3sITwkV1wwINIlf/8
	 B4oclQQubrCPoC4oLE5JFFMzeBDE/jeO1r8HT8TyROQnO7D7ZvWZTmyI0bXgkSQIURwFj
	 x1uUDziYuNiYpvUsoLaYn+jxcynjCy24Y5ymBfty7xrIEvFvLwu8qiftHLkDd/DAG/qog
	 da6GAUKlGaban+hcwthRC+FREkeYuLdUfgrVjG5KMGbzsUSAxOCCdsD3bHkVe59syEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QR+6DR56WXE16o5yPI5yxVJ7bTTRoVn8Q39Mv0Vh6UA=;
	b=CUQHwUrneEQEjzKQsrEKeHGPYMx90idyprdEaEDuutdPHjl9kEwij8ecXOsAZj6jBJbm
	 fD0MkJ/KtQsz14+OD5zIS8CnQevIZIn9DR0dRp0ru9F9Gl/mecyjQuZp3QakAN69pMXJK
	 zMySU7jFgejo6HIj/VWouoXx6FwCzKKVqF3ffMQJ8Phk/BesLUUNPcx5dZwXpKv+Vl4Ay
	 aZE1/hK3NJtro6lk4fVAmmZUsiSp1d7jSbzUgK/12xHRIToK0MxHbvC2EZNl8duy1peDI
	 6o6tu4rWUHyLu2yhoR/JpxViOoE0166xno2gYp2Pc/WYXY39sOyogzp6snNTMqXhuzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=dugyDiBC;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88308606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:06:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88308606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=dugyDiBC
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so2716295f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:06:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797246367; x=1797851167; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QR+6DR56WXE16o5yPI5yxVJ7bTTRoVn8Q39Mv0Vh6UA=;
        b=dugyDiBCdeHnBIV7gAjJQtHUtnDd1/zj0dAp7nNLJBEmvWnEWyLilwlP8teYGuUSTF
         7aW9eLkZVTrbS7SJOtsPwyb3vl+uYuvQPGBfSwx/1ye+XBE/f6syd+W40zCFB2ybz1/G
         69md5MwTrSBWYIGxye/xbgJpfpW4RJGrnFirpXKCC2lVOpYrlUP7T47VGPASuDyWIk1E
         JrQO6Rc1QKMIpKisct+dlOur5cwrCBSxFGbcl3kOnV+vtJHLkOwRXkOAPlvsbR4Ob6Q8
         UdfMHbzxbX6ZR6z/AxgTCikSctwZwTZwwe7FLKvnSoDk3JDPCcUcoHYhXsUXeh8Djvpr
         Eqvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246367; x=1797851167;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QR+6DR56WXE16o5yPI5yxVJ7bTTRoVn8Q39Mv0Vh6UA=;
        b=Yv5Yv1H6yMu0MJjuVjO6W3WPwblbTRfyZlr0iLXbOI4OumybF9FxPTnvB/BQpk6xNy
         UFdCxtmgK9xVYSmHGV9hE1ZgQNQquqHKSFgJJEfBdSHXu2f9vJuzVHpXgZBZcyBAiKHM
         dTFyfP4BwKq6lxKskE/DivVkMlgewX7/GRxRIG0t5P7vD8p5dWTyUimUOKZepSehKDxX
         fODBD0wstSiFeENUHkbgXETmiqjsn1ccO5HDDZjfjWFXAAZsrfaRQ3KwGREoay9eVGDv
         rGn/ZHDMCqNCzc87vZ4DHxX2pOSxrYawvzlZIlwnb1jeMGSXXe/L59xLdu+SqRdenjo7
         lc7g==
X-Forwarded-Encrypted: i=1; AL+hErGoRsda3pBQjgGIqP6Xqo3hEoNJmFE8MFzrjZ7tXt10YiMsSdaenHGBTIKKkzpmpwCrsZ3sC9mQLz3Y7xQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z82Q9+GKqO4ruETcxBUf7/IlFIUculC4cb7sd0GHfcf3YB9Nfh6
	7l6GtmvRDKAFJxFbF/10T6fU9vrvg5Op6X5F36/wXPPJtCT6ToSR34uz2ErweERadXU=
X-Gm-Gg: AZFdTZf+7Ze9xDNqUKHcDcriZw1/hk9KNCuz2b4mcbRxSfG4I4vtdmUWXR4feg22m0W
	uuILWFcRo62R0EO/5VoTfZOjDjC5uKmbv4NBsZfGrIOSzQW0ERDrCzHHj2CrZasymKeVE9Y412k
	jZuIR3nMkWHB4vhQMQJxxpyK1560EvqgfhHVuk+gwfBWTvrWMqybM2o1zhr6JCgPDoTJSDClmpt
	fiTrNxL6jS5zDPhcqgZvSAYpqOFMpbqiOr5X4a6UxYeueFq4eShGncPSBPbSc6FdtnuAZDVC0rI
	htsf4dzmJaCcKrNkvrXdobDLn0nGR5cUGidgfi5HTnSdu/A6ZVGckkHKfqX82QfyveqDyI89LCj
	iIAjr9e7Vm7ZtY+kSaj1dcaM6jX8ycu88XELJLYOL9WUYX6K5jC1GR9ZpClNuSxKTWXEghgKoTR
	pQNEx68//raDd5NqftA8fMN1lN16WnSEQ8LWOZ40BnEmtSOHiYXHuaz3trQMG6I5HwvonJ6sfzk
	kiTSiG7pZ7+9W117oTHd2Jozj8v51nM5T7YsjX/sDbFyAhbbhM0oJzMEEQ1CYpzlQzjaQwED940
	EPYOEQGMw8GYv+XJwIl2ma9XkrTXk2hvchwx66+KklhtORshcljpwiGrIFXiz7ts1B64F9B3RPF
	IfzDJ6IAa6GC4E24TFbfbjl7EFS9uVQ==
X-Received: by 2002:a05:600c:4f83:b0:4bc:1bc5:6d72 with SMTP id 5b1f17b1804b1-4bc3686d25emr96723795e9.11.1797246366738;
        Mon, 14 Dec 2026 03:06:06 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4d8dacsm231559385e9.15.2026.12.14.03.06.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:06:06 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/3] ceph: move the snap client fencing into a helper
Date: Mon, 14 Dec 2026 12:05:58 +0100
Message-ID: <20261214110600.3744103-1-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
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
index 895968ab6a1f..0f905331dd16 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -769,6 +769,33 @@ static void queue_realm_cap_snaps(struct ceph_mds_client *mdsc,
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
+	WARN(1, "[client.%lld] %s %s%sdo remount to continue%s",
+	     client->monc.auth->global_id, __func__,
+	     ret ? "" : ceph_pr_addr(&client->msgr.inst.addr),
+	     ret ? "" : " was blocklisted, ",
+	     err == -EIO ? " after corrupted snaptrace is fixed" : "");
+}
+
 /*
  * Parse and apply a snapblob "snap trace" from the MDS.  This specifies
  * the snap realm parameters from a given realm and all of its ancestors,
@@ -787,11 +814,9 @@ int ceph_update_snap_trace(struct ceph_mds_client *mdsc,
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
@@ -910,28 +935,7 @@ int ceph_update_snap_trace(struct ceph_mds_client *mdsc,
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
-	WARN(1, "[client.%lld] %s %s%sdo remount to continue%s",
-	     client->monc.auth->global_id, __func__,
-	     ret ? "" : ceph_pr_addr(&client->msgr.inst.addr),
-	     ret ? "" : " was blocklisted, ",
-	     err == -EIO ? " after corrupted snaptrace is fixed" : "");
-
+	fence_client(mdsc, err);
 	return err;
 }
 
-- 
2.53.0

