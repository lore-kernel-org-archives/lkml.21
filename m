Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596766;
	b=Zg4yEf2M5vWeWSmZCvMOK8X1gwRQudMKYxtjpDSgHRA6O0ooIPkRjc33uDcc7CCRyH45
	 kq0LBXCX/oLXQkEnqzXp9LajTeCu5w9z6wH5w70dfQsxJ3Oc/cIU5bktuKGBDl5/83eIP
	 vZuHIfkEI4WR/8o22VDoHnRWNzu7COAy50FvAhhFIyG+t3kDstDbCh4UFRv00iBROBZM8
	 VVr+5f3B+hq2TrL3eVnwHk1YyUhqHg5m3M0wIilbv7QN/AO/Agijy6uTBWgH6TDVy5YXV
	 yQRLf1oFiMX4Kwbo7NmrygrIU71aVGJM83mRvrSZ6pmVWJF3nXdgZ//AkRlv+2MZ9mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4M98kJsyMhzRxuJOsHdplRd+rrlP1SkkiZeQqJT3Nl0=;
	b=eaRYGdCJS+UasDB9lUk6eijw80v8K5FXLPilzf3FH9Ds/euIztAQ25P4diRJmwwLB7SV
	 HeK+f9TBu++qPwfIdj4ykoF7JQwiDdr+i4FxJEUOX2Kil7DIF1wi1IVT1WLagZi2kovCs
	 aBoHiISm4dZR/90CV1V9j1WgBJ1f59oXqobOYpzdZIdsld6OvY3nuyoAQtr8FZpB6wpFa
	 kspbPZLBCRo1IPsStdDjEZArcPg3PvsXzJd9xD7K0jHAKBVCbTMgrJSSJhuYRyKfXvb4V
	 MizzwVHHdCW6ZSHhywTvbc3dctwKjBQ4bTVfBpn4XF2OMnnicglxOUNPDduZ6GK/61A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MR0pEeV6;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47CB9606AF6D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47CB9606AF6D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MR0pEeV6
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so17896505e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:26:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596764; x=1798201564; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4M98kJsyMhzRxuJOsHdplRd+rrlP1SkkiZeQqJT3Nl0=;
        b=MR0pEeV6LnWvOwQKhoqX/+nCgrS5oPUxFzjUhTHTKYZ5CMyvGYxT2qOLnwDvwbSbZa
         OpF8bsmpsD/NcQuN2LEw9xaWBAWoC+0d7MFRpiNDsTJS1E8vx75oyM6D7R0QE3UI2X1h
         rYyEJzra5FZ35N4UEBGv252phtZ3KiFN8JvfIOyxxJUXTtj60+NBZ+LECEbBCHAZDBlQ
         h7XCO2oXSSsHBa0KSonfYebJ9m7FKvsnHK3qB4e8vsWFOzcZjD4pmJf/c/jBkZOioZMS
         /GGQkQ8+UeL+aFzuD7nXbBsDM8HaQoZrnZ+RUUqGyRYczSxR2MwShMqytOtxEzR8XzRF
         p+KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596764; x=1798201564;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4M98kJsyMhzRxuJOsHdplRd+rrlP1SkkiZeQqJT3Nl0=;
        b=zZ4mDM55tmK/zVCHiVO8dvWfQUZpXSUZDwOtd0o0Nfyq9lhC4UdopZK3NB6iRr8wvp
         2/ErQBsE+QZCGNbwBXW0pkt9n5MeO2ikzSh0986voZEVKO6TOQU9KhHU7jgv6hZBW/2N
         iN9TxNtCWSVvMvxPm+DxjbVnyrzzm3CIgcEsRNnVLyZ8+AVMd2z6bsXn1RBE6yy/+Tjc
         oYyW6175NbXwd4dX45I9nUJd6wnQwxr32BYocQVyWcJaJF3ZCbLGO+1dyecTTIxi3Ifq
         JRh/0wU7dCaMPv464PIaDHY9tf9G1bdszc3xv6178EPZe2jR6Zc0yqg1pnjVaiJmY2nL
         jxbA==
X-Forwarded-Encrypted: i=1; AL+hErEcBvQQqAxhbQ8uct4H5WAMIQO1drR4d2Wiao/8ImGj5ffaT2P9yYj6130wNt/ww0C0H7w2KhJjTCFgkPk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3p6Z1Ok8Qh+xAYj3Nvn+CbRySNpcQPpk9U4HOv2dHWUeYWiVf
	5oW6TJNgPkyBzjOK+A9a8fRgWh+WtRdN71hJGT9WFcBqdPuzr8AiaZIwL5DzB09Umbs=
X-Gm-Gg: AZFdTZery3E5tt6tE4efM86v+C2NjX6wD++OE1sprc2JBFd3fYf9lbP8/cT6ZMT+20F
	oFNnzjvkpRyEgC6BZkFQ+TUYGSMYmy/zuQBp/hRYK7DsnPGvvr3eSa4m0tsWeFfHaLWjd6LPqth
	xkLhBml6XJO0Ibb0Pt9tZMq7DiY8QLz61Oy+mNC5WZSU95H9b61R0RWWObQmIrPkLjxlBTEonzs
	z4hVgsfuqkt5Tkh9OtRDJKdj6YvJ2CetJmTqNrtRwISy93pX6110N+1UU0hRR3V84EvnJ5gmIN1
	UF77Q5tcKSThlhvMO6A75BfPMX3Wym3pMmH0WU5kbLOQpB/u6Xd2kD8YfpQv7BB+cPBj1JXTH1f
	ByxuTqRhqjFY4EIoalvRDFd80ezkOHnImNsJmdM5S9Dv1piviwFaRlit9AnnF3q4DxLrXSNe3DB
	yO8ZgtC1A0QHa0EExK7Pq/EyEyIubbhAoN188+Vk28n0nc7gHNqGHm1WBcRo8HqRHLjyTvQGI35
	fSKkbOeKDzxort8JgOIhM33q4Ll8w2F6Kya7IgdH1twT+WWENmjpDIhsIzvBT30ZzSjCo5hq6tY
	fbcz1uY45JWscm9iflEoPdLp6+7sk9+esEleycdLZgGj+FPLXHNqfuybo14mZU1hGXeiaio55El
	npqi6djsJFl6kTyAE8vMFrgQ7uiyY06F3f5Ly8kIEC1tiV74Vtd4aoV7vr1EI6veFazzst4Ws
X-Received: by 2002:a05:600c:3e1b:b0:4bc:c059:a349 with SMTP id 5b1f17b1804b1-4bd9e0aede9mr87922195e9.7.1797596763725;
        Fri, 18 Dec 2026 04:26:03 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.26.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:26:03 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 43/51] ceph: release the global snap realm pin only once
Date: Fri, 18 Dec 2026 13:25:17 +0100
Message-ID: <20261218122526.3429257-44-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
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
index 239c8d6f3558..14ea94609335 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -538,6 +538,8 @@ struct ceph_mds_client {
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

