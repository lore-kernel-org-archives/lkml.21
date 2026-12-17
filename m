Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526835;
	b=5PiB5h827b+D2Vs9+48WtyAbQQ31x2+jTWgMjyveU9A0yVb4G6UeDoHscqm7/hp7/+Ls
	 RPtW1j2kN8vsudpzcSug+Q8EhZt/REjSnvlhVcq5EhAeS6Zo0n5dwz0Wdwnfe7CHe4RKB
	 VSLGJ/LjGPbut3J5fulQVbaCwIKTJaJeOgfLjSYPcjGygAlnOt0eakwRhn61oP/i0R+Ti
	 fpKjnIY59ALkfIuxfPBwQB4CiMdsEE5YU3Ss6dpXTe5cRuB122KOAo5Tc5+dW+G9W0RVN
	 lSRf+k3plYw3MSFrDrJd0egUgswUxwUMAn9t4+HlvP6nZwNaoN+NvALLsewDYlIpQqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=neiqgqOvLVElQfjRrwTPkVsq06pc3AuLQvL79d6FLRI=;
	b=MoWWZQg2/A821QJNUEn95Xe5oeH24SZVUQtlJw9QnG8L9xdzISyriJ1xeU6EhX6sjy2R
	 B4RBgGP2cXWRJc6tb19+Og9Wa5ws1AG2YhVzHxSpr+hORvS1iyGRPQO28itRCICmj0BhP
	 vG7vaksa1HMK1GB4SyHx4sPPwicAY36jxe63FBTPX8tZ2/4CUAbDx6Q286fB6CacjY6yU
	 /RK3RCEShehEONK4wu0LmKZqd5SZLLJgzqdIz3UqEtXTgFzGaYNPe924lI4TgLbGv5WI7
	 PIzV/Q+jLPvMp0NB/gyaT9qf4Ac+cudVnocFUDYK9YWfTpdqWNnBe5Bcu3C+hCfuehA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="Tr5G/+xv";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27A6E606A862
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27A6E606A862
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Tr5G/+xv
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c84abcb549so754717f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526833; x=1798131633; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=neiqgqOvLVElQfjRrwTPkVsq06pc3AuLQvL79d6FLRI=;
        b=Tr5G/+xvKD8ZPUeLc1dGBt5W0GyZOqTEyJSgigYnXdbAy/1UtmnN0nlhKnbla0uLy/
         5MS4e6m8mBskZU/Wt0wG7NoUcMhnm7J9G0QoR0Zry/ftBkDXLLdLtZqXs1g9jbk2cLuP
         pp+gqk8dmJ+iQtIgUWOO1I62CwNeTI2N0xZKjNvZHupfEEEMSN3LZ1yFinvoTtDFenRw
         pxoDFyeT+Vdg+r1+0UQNWYMjWeCQGr3sloG7OW7c+SsHj5tgzow6cViGK5KQv0yAnOM5
         Fcze47Pa//bdrvPrlQJ36Mt4utWzNe3jv//UCFMObNIkRnDc+bdX7JmbGlujow3CWWhO
         B+dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526834; x=1798131634;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=neiqgqOvLVElQfjRrwTPkVsq06pc3AuLQvL79d6FLRI=;
        b=Xfy4eBmQxdZ+vpFcLeLCTxduFlBb5vhpXy0lUfiTodFaD3Z9NGJJPSuvNM1HOiY1zq
         k82LKS0FU7nCcSMM3JL2b3ipaTBBnPMvZoc+c++ZU4Y3gXghTNIZsj2WvEe9enoFH8qy
         XekfklQO6vDZg+BxO2UovVNVX+DMJz4zU4b4X8gKhgf1/KTs4W5jfJXpb4imYnICs7Ld
         wm2munaMgqWx86abrDpX49el1D41LKc4cauceYEWnC8dFflIbc+91daT5D6LjJso1s1L
         brYVsl8SBX20DKP8JDH1Mu5VwSApZBs+CV+X075NyEkrWwupEHE2FNMYqkmk+40Ald7v
         zM3g==
X-Forwarded-Encrypted: i=1; AL+hErGEBirDcyp3Nrlegvu5iZXV4Gxl8UPBvSv3Uo5jDpY5pNG7RJZOoXVUV0iFfjNKup1H3n/LryppQW6L/PU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWWziJYfp/jLKkklMvUG+gZLcBNbr5bj5rmxqdIKpZentXJKLO
	4frL6hD/K8K89gG9MbB13ixjchsNbH2WFevWm1oQy/Ktx1WAA75pZJ5+/urwQP5kz+E=
X-Gm-Gg: AZFdTZdQNFM1wAoP2YawWriOZGdT2bvdpGe6IgYTyIndzXm1vtBiMzmEiqgUWtihV3m
	/dZx9pV46NhVQGwzimn3FmGK248j0iHFpgVX5Ny8tTvLBBuBUscCF1WqqkPEjCU3RRzBFZ2N5KI
	BpHweSoh0fbeti71BgGCR/NKtdLzBv9vFXssXy9HX2+tCmDxmW7yziepuH4oCo1eXWI9O9lZbFn
	iewhOv628xuBTEhlaMlLD/uoW80T2IE6dSt+Mkt1AK5TcuADXzDbVIjNZIiqREkPBNtWRa3s6z3
	WWuQQIUDgvg5bcPP4eQudd6mdXSu+AH9rJWdQhyPMy628qzXtfPcUIfbbT7KREK4leqgGWtLUbl
	rybzD1wxofaoaa4m7SMPp3Xs1dqCBuhLKD7Jsc7MrK9wmUPEC6tl1tg2BANl4Rk1JorH7WBZCWJ
	z37ndDA5t2gDNws21lmInrqtYriATy+pp4OdTYzyY86SDLMrx1VuDstz6Y8SSK43ReB/4pgT4Qj
	y9zTK6uCFEkQI6qXkRirH21/sIDDR2i2nS8k0t5+A7qiP0ZCkUg5bGfxirM0qn5GgKCnmzusEZV
	eXrr9VmzYICj9LQji2I2sPjBtgi2AyosLTMW+70xqzQ8AFcRvqNb3QjIu6ifJfZ1h1qheAhEQO/
	Rtel1rJqCJzTx/QwAoBdHTB7VXdBUORjaVRDFCtAi5Edhsnxts8YO9skuKwPkSBkRavWbOhrF
X-Received: by 2002:a05:6000:178b:b0:48f:bcdf:6f7d with SMTP id ffacd0b85a97d-4ec1e238511mr4710001f8f.34.1797526833521;
        Thu, 17 Dec 2026 09:00:33 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:33 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 37/43] ceph: move the snap client fencing into a helper
Date: Thu, 17 Dec 2026 17:59:49 +0100
Message-ID: <20261217165956.2732454-38-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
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
index f11f7443d25a..6821f7983013 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -784,6 +784,33 @@ static void queue_realm_cap_snaps(struct ceph_mds_client *mdsc,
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
@@ -802,11 +829,9 @@ int ceph_update_snap_trace(struct ceph_mds_client *mdsc,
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
@@ -925,28 +950,7 @@ int ceph_update_snap_trace(struct ceph_mds_client *mdsc,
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

