Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596770;
	b=Z8C4Vb3UR5B929E7qkOseAmh32qTge+Z9Wz4ysqwr4zPsZgJlicQ9rOEGOZlJTWNQkCt
	 GM4B5QEKd/A1UciByYbx+rOjMs6ThSkAar9GFzPoYu8wkhvaif5qofeaFu40pKLRjhdrq
	 /oXckkuUcjM3g8yj2vCUnd+nF0kAp+PkJLQTu7zZ4qhU805hwTyJxjs/h3ZsDwr6mj0yD
	 yjW0xl4Ed/ppiPBJ352dX4JkBtIcfd+B0EJ1Mu4T3yrdAM2Q7GCj13n+uA7U6rCv6u0HB
	 zdukGsu2AJmxwnpC6xWcK0W6UJ9AM7UycnAjBweKnLg7RCo5nlfk2t/qWHCpgmOfhSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fctIqy3OpySVDqO7ZjL1g1Yygqo3TJEfBU80SedXoCQ=;
	b=Av+uqHIUCNm9H4S6/3h0oa0sBo+nlGakoqWc4nUsOksPBcR3VjkXmhww1DKJ9tzhMYnr
	 vWC/pSJqCkO4P1iaVAOGdb66weSH4ITXUmJR3/ZpB2Po48fu0D/aFBbj0RBrcKTzPK1na
	 3dK1fZFrXFGzjW9QR/J9MDGyj6B7ayVkzOdOejKnxfsAMVGVeMTDgEflWsSBp5nBmqq56
	 VNMm7Ya0CME3E5X3xrzcySTY/3y/4VsSVvnqZBTQudBuBjQIjhPsMkGq7lqsKZy6UWYHE
	 qyZq8j+g52xIRhMrmysWcYaXhATkbAoLlyZAKHhnn1u7UA7Ch4mblvmxA6tMeqbN+dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="S/ieHKK/";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70B646073360
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70B646073360
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=S/ieHKK/
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso453760f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:26:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596768; x=1798201568; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fctIqy3OpySVDqO7ZjL1g1Yygqo3TJEfBU80SedXoCQ=;
        b=S/ieHKK/1/914I1P8pbUSrqQLk+2sYuhmHAWPgejPKJuEtuuUuCsQD9NApNDBqFU9r
         HLGxwJMYt3zhRzo1ecHg6xEvTEeRan8QR/Rua5Yc5QbJlEA8KALeigwXQZvlGaJciLnO
         sb/lireNrt4CUeFhLC2n2m97fNuJJAEBMrFDE20iF2iW/Sp/gihUhMTSrLQANaTMHeC5
         5teWOilU908wMXYJB0G7UbAts1MYaT43yz8KJ7yewlefi842wnq8aWWHrnEOzsEBEAwN
         2mdJ3w8oxMhm2raO0kR6IB53Uol44rNH7AKv9kvmHbx5JNT7Rs691ZyDJbj6jSVr6QlP
         IeUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596768; x=1798201568;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fctIqy3OpySVDqO7ZjL1g1Yygqo3TJEfBU80SedXoCQ=;
        b=p1e5HWfNDvfxJsRg9Pb9haB763Soyjx8GzkMgpnKqRh7EfQLfpqKxqClZFEPuRbLrz
         z3foLYDuO/UBmSG3g8XxoXd9lt9LNmUwfajuL/7QTGDOVbmhQMyAR7RCGUOuuuHLsTcs
         BSDrhWj/ZI7hUv6hybDleW0RlOu7bwpKOvqyatI7x9uZkVUItGnICtRG+H7fo6A918zD
         CGs/es1usiWujZllJLx8ReM+f3zbjPRql8Fg7FuVAaD3uoatJMUjLs0OQdGD87Z1F2sO
         0DCLECyF8s+zLpd6O9ibiD54SpAx5EVDQkBRZuaLO+jErLBo73bbceElxmV9yK2A8YeT
         UlNg==
X-Forwarded-Encrypted: i=1; AL+hErFZ1Z+4ra6epOOw5dBxF3L9J+Tofb8pPIiNsW6gkc97gNF9SvJSRgqP4l3vZ/lAYEWNnvKPEdrKoMFukVY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyagOcWzYA+86w3w3RQq336hKLF5VDw1JZkvZmS2osVcaemUtz
	ZvvXf6sfkhhkWDE2wZ503UCkikv5nhx3KIV/j0w+d2rP1rmN1DFRP3DWdfREY2xwQTM=
X-Gm-Gg: AZFdTZfZR171dHDXjKdUE01N7hkpIvE6ah1b0w5p8e86Re3VR9YnQ97AKH8d6Cj1w8z
	//dOgVkNDv02bGsmVv9s7Sl4ghby82B0YxVDSlcAXvXMzT+820ks9ZaPYnz159Hff2HRIUfZloc
	1c8VSGO4cFsZgDasNrY8ZWBIMRgpYoxo+Nurj48mA/7KCh/bB7cQNn/tCwBWwF2UjTvVcPN2YBZ
	0lONsV6XF+eWhuJ+2+LLUiqpzbZrtzUtpT8pMHRWMYb82yWLi1w5Yh7Efi7eiAWuca+9CD2gx/D
	tzV9eoxXfggV5FKA6nnwv5HGMq7C5OGCCn1WThoRHr9YJ3cXKOAefCTfglAmjFYMYD5ayFN8cSh
	4NypaWxopihUhrKnaD5mVwYjGKNgmaOfFdza3zBASF4gxiAqeCRM/O3vMAnk8VjRrUZEEKSeGes
	LZ+/goKNqNl19PwfUJ+0tzpXo3zhgb3P4pcqixUMhyH24LMPchOGCUrnbi9mdBmdNVKACv36+xa
	dYB7wdlVcY7KtPJT+pEpVihZiDK3PgugrMl4g3UE+x2t3ZL8dhCQOlGEQChJ1XJFtbYdUjh94hS
	UTzJEHD7StDucwl/mYeY//zyDwdnyOThSQSrevYxYKm35meVFlCcUrUW4D+YRhPOKjleJjHno2q
	em6JJvh7Js7wxSIZsAVH86X73NPNHuzKLrB7ndopTfegd3xSUxu1p
X-Received: by 2002:a05:600c:c4a7:b0:4bd:84ee:f6d4 with SMTP id 5b1f17b1804b1-4bd9e12a8d4mr80923445e9.16.1797596767853;
        Fri, 18 Dec 2026 04:26:07 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.26.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:26:07 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 49/51] ceph: fence the client if a split realm cannot be created
Date: Fri, 18 Dec 2026 13:25:23 +0100
Message-ID: <20261218122526.3429257-50-max.kellermann@ionos.com>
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

If ceph_create_snap_realm() fails, ceph_handle_snap() drops the SPLIT
without fencing the client.  The inodes then stay in the old realm,
and data written after the snapshot shows up in the snapshot.

Fence the client and close the sessions, like ceph_update_snap_trace()
does when it fails to create a realm.

Fixes: 963b61eb041e ("ceph: snapshot management")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 9df597f16bf2..ce9e6597a47d 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1111,8 +1111,12 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 		realm = ceph_lookup_snap_realm(mdsc, split);
 		if (!realm) {
 			realm = ceph_create_snap_realm(mdsc, split);
-			if (IS_ERR(realm))
+			if (IS_ERR(realm)) {
+				/* like ceph_update_snap_trace() */
+				fence_client(mdsc, PTR_ERR(realm));
+				close_sessions = true;
 				goto out;
+			}
 		}
 
 		doutc(cl, "splitting snap_realm %llx %p\n", realm->ino, realm);
-- 
2.53.0

