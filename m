Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526834;
	b=Z6tvFTPzHwNKgDoUCWwynZkfxxjLPMXyV9jfz88NCMQs/yoHAQBMJigDAwU0FDkaaEM6
	 f2QzlyqhqtagGPYMzDr6xkl7Fxg3nYKdUrwgsDD6ne7Fg3YzNNfHHxlGxcJMvYEZtcyKs
	 r/VyAELUPXtEwpA/zlN6dTEv9WakhhhWYk8Fun39SXWh89UcFJH2uI6jfXGX9039ePoAp
	 rEAIyHMfkCxDEj+LNn7jtBXmEcGL35fyjyWnKYw8zfvYcGXIdNwZAGxBudJ67TKJKWeIJ
	 mM7BcZrPGD0id17fPeFsfq3edBcBdC7DCRuVwpGsnIiOrveSpmpx0zpkirApO0MN40g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pJzyIOU8rtsv+pTzDHFvXRQ8a4/e2aCz10d7WqAMqfU=;
	b=MEq6iBcQUEl3z6Lg5GHHQaTvb55fOEIR8L0EGbFAtiuZrOPNcNecOZlRsSSRR6WVav+3
	 mAjIrSy4Ld2rGHSTkJvHkrZtgLgPtzaL8QB4NL5pay2J3+0UEhaHEAYMIOdf3lvW/kTQG
	 yrIaoV07nKFgfvV0RO3BLBcm+AJTRpz3GtvRClYZWUff78yBTrfOqPZqEwEN/qmSyfO/Z
	 uIoLVncq2QTJVJAKgPNt2h64Vd6vE7p8L8e/otMSLNFinxtJ2McnHmKBEpqs8wbo49O5J
	 mWEvJK9ZSCEBmus2eRjym7yR6nvrLIupQVzyEKWnMdRYUHmIt/cVUV+GbxoWZnsL2ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=QmB6nMdy;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9430E6070559
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9430E6070559
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=QmB6nMdy
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ec69f21c42so563179f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526832; x=1798131632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pJzyIOU8rtsv+pTzDHFvXRQ8a4/e2aCz10d7WqAMqfU=;
        b=QmB6nMdyqvfafhe0z4FQAk3j2FQ8ji8/zZGOP1gE4vahRT1sXX9Ymlwvx6UaARhzC8
         2JM48fB+8h4A/glRd0XzTqF5+12EJk5qX1rGmZKYX70NyFNwNqtLkBrnqv8jdpOqwE0p
         428A2xs3+WzM1vCQ8FVZKyvuQPsSr4+F+C7QHXbPOQpuu+6oXaktSl7nw6xcimuXnYvZ
         VX0wLBxDS6VXHuN/6wJfoZQ9/m78fnkFS9LU4pLrPSE8j05jEGUsF38QzHClc8i/QwC5
         krkclOhJPd/bQXAv7QmHuL1o3f6avxw1KpatNBSoAqW0YwtGVj1j5QuKmEnmWcNZuJV2
         iu4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526832; x=1798131632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pJzyIOU8rtsv+pTzDHFvXRQ8a4/e2aCz10d7WqAMqfU=;
        b=0etjR7gtT4pBbRhOe57i9QIFte/M5mLDOWXrh+sHW3P/8+l8O1cBNTymAxLSxpxIsN
         zvFHnL99wTkt0uxTtG/Qr0FzN/ow0nDmm3KwgGRL1RrAd8hnGJK4gTim8bP/KSB7Mk1W
         dcCNaEdmAhm8oHp1J17BXL7qPr5xqLYAr66DLuu0rsoC+o7JNR1syEa41pztT4zo9RYX
         xlzD4/ms4uIbVhhpt4eHZlxswiFaizAPAL6sbZwXn932V2dDW9JmiwG/cmVzbVyfxJ1v
         yZ8ZEl4b8mWe2u6PV346IJo7onn2eZYs5Uol1A5ke1mhRFyzEEcvLxBiOvk4zOR6jsTu
         DiXQ==
X-Forwarded-Encrypted: i=1; AL+hErGFjNdX3JGVm/2x4NdXyVtF6xUn4s1QKT+zd5s6JDfaBoJt48XIQ9celRcHFIGiGUH+3MbRNBpqVth5VL0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqJRTRiwK6s6gT8HlG9HxAL57nrX5CIVw2Q7xsALL3xi7ilBMU
	VqyeJCasA5BYYnDA3vY0TIS32dASzb5NJAenDmrOyxged6IOVRMaWQgjQWJJA8M3d4w=
X-Gm-Gg: AZFdTZenRqBijxBEd+wo45TjxpsPWsARZj6UUgoBRvBZJk+dwEWqNYaUEhrbd/A92Ea
	iXaLrnZVxjpbU2xQjSo0HaVIifmpn+VxLtYmWzuL/ylNoilWandUfNM7hED6JfSUGAqdRbJWKI4
	JbJtvO56276oE77uFnpD0AiyIa9Al632t2Nn9G2gz5j52qoPw4y+DWGYpzE36fO4qE5LQ/280kh
	igcZOevBt791/Gd2BCzGLBWd3DKFbD52hgl1zypTU/nBw0DWi8Caa5J9yt3Qc4akv1HSpZel+9l
	ROFIRQ145/MmZwFj2ZUJLbucB+d9W+Ps9Zf36i29mddP3pp1DTLGp+IeUN4yGFCDf1IKC39awyt
	HfUkgE6cYJjHpliyLKGR+JBfj6Kghxyf4lPHCwJtPJYNUn1dPWykb6187uXOXKgq+ojNu8ef7vM
	pcr3eeG5n+4pkPzlcLjDB77tgwEAXSGf23qPluE6wiziYplRA3ucZ47ECHQjMvdY8UGJ6JOVvyw
	VdqbV7U4idZ2u15HrR9iKvKiKuceIJelNewLDq+yazzhQ+LVGQwTrEFeclRmykC+esJKbbptBQ2
	kpRg76K5hmA5p8TOKkvZPnQb/14hpeagL3sjJhQv97/cs/+7kZdHf2vOXPbW2Vs5n+VJN3F+Rgj
	+NzUqPECwRzOZnYNEy8E8EfvdDG8mB1wSyoRlctotTYXlp6D4Z00=
X-Received: by 2002:a05:6000:2dc9:b0:48e:6419:ddf2 with SMTP id ffacd0b85a97d-4ec1e61230fmr4942645f8f.17.1797526832230;
        Thu, 17 Dec 2026 09:00:32 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:32 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 35/43] ceph: release the global snap realm pin only once
Date: Thu, 17 Dec 2026 17:59:47 +0100
Message-ID: <20261217165956.2732454-36-max.kellermann@ionos.com>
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

The global snap realm is created with an extra reference that pins it
until unmount, which ceph_cleanup_global_and_empty_realms() drops.  It
is called from ceph_mdsc_close_sessions(), which no longer runs only
at unmount: every fencing of the client runs it, and so does the
unmount afterwards.  Each run drops another reference, freeing the
realm while inodes and child realms still point to it.

Remember whether the pin is held, under snap_rwsem.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.h |  2 ++
 fs/ceph/snap.c       | 14 ++++++++++----
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index 301ffb1e9cdc..d68d3f7ef84d 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -537,6 +537,8 @@ struct ceph_mds_client {
 	struct rb_root          snap_realms;
 	struct list_head        snap_empty;
 	int			num_snap_realms;
+	/* the global snap realm holds its extra reference, under snap_rwsem */
+	bool			global_realm_pinned;
 	spinlock_t              snap_empty_lock;  /* protect snap_empty */
 
 	u64                    last_tid;      /* most recent mds request */
diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index e42ae922f4c2..101d02ae77b2 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -123,10 +123,12 @@ static struct ceph_snap_realm *ceph_create_snap_realm(
 		return ERR_PTR(-ENOMEM);
 
 	/* Do not release the global dummy snaprealm until unmouting */
-	if (ino == CEPH_INO_GLOBAL_SNAPREALM)
+	if (ino == CEPH_INO_GLOBAL_SNAPREALM) {
 		atomic_set(&realm->nref, 2);
-	else
+		mdsc->global_realm_pinned = true;
+	} else {
 		atomic_set(&realm->nref, 1);
+	}
 	realm->ino = ino;
 	INIT_LIST_HEAD(&realm->children);
 	INIT_LIST_HEAD(&realm->child_item);
@@ -273,9 +275,13 @@ void ceph_cleanup_global_and_empty_realms(struct ceph_mds_client *mdsc)
 	struct ceph_snap_realm *global_realm;
 
 	down_write(&mdsc->snap_rwsem);
-	global_realm = __lookup_snap_realm(mdsc, CEPH_INO_GLOBAL_SNAPREALM);
-	if (global_realm)
+	/* ceph_mdsc_close_sessions() may run more than once */
+	if (mdsc->global_realm_pinned) {
+		mdsc->global_realm_pinned = false;
+		global_realm = __lookup_snap_realm(mdsc,
+						   CEPH_INO_GLOBAL_SNAPREALM);
 		ceph_put_snap_realm(mdsc, global_realm);
+	}
 	__cleanup_empty_realms(mdsc);
 	up_write(&mdsc->snap_rwsem);
 }
-- 
2.53.0

