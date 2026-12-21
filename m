Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839587;
	b=YbrOtuEzEdh7NY4a0u+rXZZ0u8wZ3KnpXN3BUgVnJgdsREx1fiomSxii3rfKCgLxr5XF
	 gB4qOXzPdPABV9xaXJt3HoG5sp6iM73ShvigQY9rZqf3QAaNMD4osytEB6MzlnJzzZU0Z
	 m5BJcB8p0iC8cOR2LLAaAH6wRMl70yG+Q3Q5neVy1qHqi9ta3xMlSm+5kWIh/FivXW+eO
	 Izg1eBRFO+fwJWz9OFadWaX/ChPnWeDA6j7ECT2fIQHitfHAurP6SoulQV/GfUkKNBKdi
	 f9iueuE9YQpwoMoOevuWBCfh0Y3BcxiYOL4hOyBCYAcrKh2cKZomSNVi9ZHAvETucoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1DIm0LEjZUNmgjKzNnkHnJrWv9cuB1QtlvOhbxeMTu0=;
	b=DN51h5P9qT0dVeRJ6g7dPL25maEcZODtR6fdnwMmZ249cXrhiKt55yhrnRG6NP15Zam4
	 iR1kKQrN7T378d7tkWPnDETNVA5tLqNPg2zY9wUbzQEOHGTQQ1J4w0fxW44Pr1aPhQ/pH
	 BCScptHGFrz8uLBAT/wZk2355BcTCDJj5gg9RQklsEGzcQ4M/MRXx1HiWO4efY43uw6Xz
	 ByqCAnzT1os0pRNKjZ+8C8WtgziN1RLAOIYeC1XETmEG2Khki3zEHWET1f0bnegmXM1Zq
	 p7xtV+F4E4M9XstO2GbbrPMG2YHSUhgQOEKXZm0OqxSlBsEG5MnIgGWAooZM5+E3H6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=YzL86chQ;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D544B60752CB
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:53:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D544B60752CB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=YzL86chQ
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so683846f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839585; x=1798444385; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1DIm0LEjZUNmgjKzNnkHnJrWv9cuB1QtlvOhbxeMTu0=;
        b=YzL86chQfFxHePFIAyxC0BIBa5Shtq52+HMvVPqO2SAx8NUau/C0JiolmPPINc+zhM
         X3u4QYtTZF6bv8RqVtH/qSJkfCwe4sNAZIU1uL8QjfifFf5LOAJwlmc5CdbLOSjhCCXE
         Ik+B7S1mAoq3MAXBouhW4UYa9q/PucnegYL5abVa8ti66r/aZbof2mOokz+kNMpE1dYz
         BnejAfQm4zY7NZMNoynLLicyJrbPLLRCwpLzatLThC0G6WnvArXk1GVdYKAuLPSJVDO6
         G2ssgM8J74oB2QgUokZwqVGnjzV5aBlyvCLNdS8tBahd6ZZlhJgl0QveCTFJ/LYu96pa
         d2FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839585; x=1798444385;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1DIm0LEjZUNmgjKzNnkHnJrWv9cuB1QtlvOhbxeMTu0=;
        b=IgoqgPrt8GDNqa+egUhoSCboyZsyA7pPLr9GXVxi9IYXWxb0tQhKTXw7RxLRpsqxC2
         2EjZUiLz94RQPDWViyM/fse2fwYW8ylwBdKwoh5NdvpdMVXjFw4Do+EEEedBXvqy9dw5
         ygl3p/iL7pnwxGYYdW8YBKAe8TkOci0u0Rw8W0Rj8FtHHaxBZsjPyKP0VRgGMZDL4tmh
         +1waXCg6c6RR5DHzZDwaV7P+M7fPlQbSp6vRreEUmEozLVXwKKC2zGVEEoOQk8f49LlO
         eQNWSm94RvUqc2vw6McyGs97NSIzmnO8eOxQl0fQHhQgNCOytEyY/oYxJT04qSp2CSsl
         yAsQ==
X-Forwarded-Encrypted: i=1; AL+hErGz0BAW6dd+x4rGKoqIfwZ4axs7aFPSN7WwsoqTUSm6iYdD2+mzHUFzRQ1Q9WpGQAj/NPInOaUkfj49LgE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHym2gVfyE6DES6jgQmbfq9gdzaF37eYHe2XzqxOHJ9m6gB6ID0
	aWj0IjNmBLyA52lWgO9nyN0uEWGMNUge3cdFSjH7mySlEUSTdlmNLlpTtGcXmfh5drk=
X-Gm-Gg: AZFdTZdABnVSiH5ogIbnV4lHCFdsrupPYZUBVea31fUjNBBiQX7fOPEFD+kS94nhRvw
	hvWUO2Udpc266gGhxgb9qi0BbCfcOP+fiBnxDGi7FmxBQyU4VupD2axec9BnteikkSVWOCDJ68p
	/I/jkkqijmm1qYuYZ4gEyJ/Ev905JMTaYzr6yd/BC34f+cdXkd1o+j5iW0T8tTAGW0mq05bBtb6
	lAkuUJUmPFHt2NjDBfqXHLbaZDtADxacewPFIamtjtzL/m+9TYoWg+kGq5gj35d2ZtSIlalcYAD
	/4Sq3NKrB90gNZ99rMTm5sRkZTuLyaCVdrbiQ+jb91jNhwtiKmWtM1FSrJY6zOWWIPOYzAQ7zNS
	CUGg6LwB0MVi4wYDsaa6D4Ghs1Sif2LSDWCEDHoVkE+ezp4fSnOIk2AeFHgNVdwZqv5CmXGaI0r
	cuXky8EfLVD/il4LhN8rDqqAAef37dxxEiqpft3NmGPP9gG+QFVzIlT18F4QV8wKztYf11LjTNI
	Sz7/R8LIPzpF6OGCSNdricyCzxCCRnxRhsxf2cECa3bL4wC814jpojL3OuxcFpl7uP1YGS0JNT0
	GNlPiDYHfVkUOsyMJR2V+0YuzR5xv/5qMGR9wBcsQDU7i+rPO4so0o/Wbq+PIChU5lGGsJa8rNk
	tOzd+3BLR5qVzkVmZtgLbvsBn0plI3s/bPk+E0xqbTumyqliv4g==
X-Received: by 2002:a05:6000:144b:b0:4ed:781b:658a with SMTP id ffacd0b85a97d-4eee2670928mr9548917f8f.17.1797839585369;
        Sun, 20 Dec 2026 23:53:05 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:05 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 56/64] ceph: release the global snap realm pin only once
Date: Mon, 21 Dec 2026 08:52:01 +0100
Message-ID: <20261221075220.308494-57-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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
until unmount; ceph_cleanup_global_and_empty_realms() drops it.  But
ceph_mdsc_close_sessions(), which calls it, also runs whenever the
client is fenced, and again at unmount.  Each run drops another
reference, freeing the realm while inodes and child realms still point
to it.

Remember whether the pin is held, under snap_rwsem.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.h |  2 ++
 fs/ceph/snap.c       | 14 ++++++++++----
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index 7f4f759a9ddc..af4690a197f1 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -542,6 +542,8 @@ struct ceph_mds_client {
 	struct rb_root          snap_realms;
 	struct list_head        snap_empty;
 	int			num_snap_realms;
+	/* the global snap realm holds its extra reference, under snap_rwsem */
+	bool			global_realm_pinned;
 	spinlock_t              snap_empty_lock;  /* protect snap_empty */
 
 	u64                    last_tid;      /* most recent mds request */
diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 5e406da276d3..36dd47ab6feb 100644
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

