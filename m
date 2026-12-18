Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596739;
	b=3i4AOLqbxREDhX7GrjS88LKrKTbPl0PRBMZXYMTanyuuSm2Oux5W+mJ4s2YgpE7U8l5j
	 ObtUIIFIAHykz5O0vcPweZn1rYc6Tq2FD1RXI/oMof/ON3SF0V+gSwerjCWJGOtXrANdZ
	 dvdTLXofwt2xnsHAnlhg+g/KiGUU9E99zcYECDOBKqSLI54k3PzEufVwz8U/NuIHf4YU3
	 9HKarRdkcY53SzRybX2D3qfG8ugAuWvNv5KxkbGF2RetFYP6AS3B0tZTVVpuqbB4F2Ryt
	 okG5z839LyvMrucxW3uIRfrIJZFrcdctYs2xYRgKc1WsLTNcPrdIKYfCCQd2RZRSM8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X7xlbB4YNAulOIpLClWHvwzRMFIH7EsVjNn4Lt8Nuuo=;
	b=vkFddHXSCxG2P5HCpxxMkz65HPjS+4dLUTONVEyb8vHpEoBQ+XR0qHKk6HqcMA8VK02c
	 Pv0I0e360/8BQzJOZ57VRfKGVSxTTW9eCeHTGs0bmooyctCnmizgDR1agWtQPihilwTWO
	 6NwAih981vjVhTWxbqwfgiKnK5arl/B6m/lHJEO68iSmRBfIGYdSd1socmEIWi4sH2BOO
	 +jk4Olg8VbLbeZQ71hzB7iBMRgqvlGkeUJDI4BS5lFaPGrP7XwMGP9aJwGanSeUO9Izk7
	 oWlVXcayXszVdNi6dattbuftO8/O/hLw+n62ObpZczZs8NvngQYI5UBHDgcfWr7eIeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=BQkWWGen;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC23D60A2608
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC23D60A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=BQkWWGen
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso14201165e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596737; x=1798201537; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X7xlbB4YNAulOIpLClWHvwzRMFIH7EsVjNn4Lt8Nuuo=;
        b=BQkWWGenwPGtD2tGIHIs0tAz9y6ADmxUzpKxNLNT7/mGt34m0tWShuzHIio+oEI1P+
         vVmVwseUFTfpwkc75tX+sLaF7aUzRrfOcopER2ifv6PYjsc9h8xafUervm6NCEVyEydq
         zzpeHtgHKz1hZT+a9BH5swyKKlAeXeChgiaga9gElSDWjHZ82yN98gdnP28qCC/Iob3z
         QfVO8HsCP3YM6HMs4qgEmN85j47ysVZd3FA7cAxBPVQPMfexAQ7nIgi7Wmg7Eqk3GRDM
         Il3WeL0Y3ZhqwNnsZ5v4Az73kdfGEfCri30tAw2k/iFhZDXRhuRuqg7rppk9+N3uVV3f
         2rag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596737; x=1798201537;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X7xlbB4YNAulOIpLClWHvwzRMFIH7EsVjNn4Lt8Nuuo=;
        b=QnLQ6uhwF3PbZ/r/1UKfTeNW2Ulq5qNqdAeckA1QfnNiYzSjbmVJTJPe+QDePmPOBI
         3L2UT9ndQdXzq+YiZe135wEbiblEgJNumcYebd1revLui1cOjZIrg89yzlnj2gOLdI2q
         luvi6TkTBVLLRVutI1f9lkNEKNOD+OfbOAXdHTP7TLtWxsu/RgMZ6jPW3HN9VhnzQL9w
         slXH/w7FlRKQ3cRhrlZQ5VYgpXojRdiMfpL2L87wQeaZPGSFA2SK0ofQgnfOBiwNtMTA
         5svxkC808f7aKnPL33kDEGREZ1oZHniYt4l5vhdSsHiZp78CbbRURzX5mApQTTXK0rO8
         zpkA==
X-Forwarded-Encrypted: i=1; AL+hErGpT5OkGRns0y2y8dMLHp/LSdCi/bA8BO+dVX/FwJM6ZgPAikQebGmpAa+wPWL6hxNhUJCr4qLpX6AOthw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtKYNakj5hG6kQpM4Us7CIt8BmDgcllxr/IJ48K6DIrmkWKfhB
	rbwIMJwqt8DHgHEF/pDN3m3thzdepueCd7PPcwMLUKtlrWp/1cY2Le86WzAXY90thsD5WA1i2x1
	ZL9XqJqQ=
X-Gm-Gg: AZFdTZfUyGgLhSr/F6moDNxvwTG5DbAaPlaZ+/vD4WIMvl3iVA1fnXxQ6LrY7X0yuW5
	izksMsb/ZNerjJaGGa6NgFBoEOizGAuUom5sroNM2iTVDbSfBomCK9FpAuAtDOTn+dt3HsF+O81
	PfV0l8zKbkusnQ+GbZ5pqcE9n9UqbqPwhLcnCUUWm5CVGh+h0sPBm5cwiwk7/MNfYVzF5Phf/kz
	crWELRjVeRxUP4bIp6V5MEMONhCS8N+xleNAP75JwQmX4mgBWZsvaBg7HMR4o0kozMn2jBioI6d
	ycxDBRibpOFJziYpGhMvbdjzpg6GXE2fOr8AhjxhGUPKoPqhWoI3+ieaR7i3JPwInp13I0428fa
	8N9QgAYGgcTzS+tdze9FfEethVRxagQpeOF2rWODe0PrSsXbk2S+P6NBExHmqTtTxq/jEpBBXQH
	ooXW8XrXG6iQStJ5/m1p1X0qKeKFkdz/BQmeU9wAyLuxojO8govsmPT9lf1i88AV8lsMhnnPL8O
	bYvc2t9HjDIK50qPsHDHlZmOy7GLQ5f/Q+W0cCSglbfUHrkXM7QVLbhKtbnvsMq13S5Ptsi3Qh4
	XSy4M607oazcXSbyof/Hq7dFF/RRnYWkH6S2994tUbjnCPUUFIeAnRHzeQaeTIH9jvHre6nWmF4
	jQcJGXGdOkYvYvUdT75Ha2u6/TyzPP/m6k/P4d+DVQ04URgAZ4aY=
X-Received: by 2002:a05:600c:3e19:b0:4bb:76d9:f81a with SMTP id 5b1f17b1804b1-4bd9e139903mr82384555e9.34.1797596737045;
        Fri, 18 Dec 2026 04:25:37 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:36 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 05/51] ceph: wake unmount when the last request is unregistered
Date: Fri, 18 Dec 2026 13:24:39 +0100
Message-ID: <20261218122526.3429257-6-max.kellermann@ionos.com>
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

wait_requests() waits for safe_umount_waiters while requests are
outstanding during unmount, but only handle_reply() completes it, when
a safe reply unregisters the last request.  Requests unregistered in
other ways, e.g. the unsafe requests of a closed session or requests
that fail when they are kicked, empty the request tree without waking
unmount, which then waits for mount_timeout, or forever with
mount_timeout=0.

Complete safe_umount_waiters in __unregister_request() instead.

Fixes: 1c841a96b5f3 ("ceph: cleanup unsafe requests when reconnecting is denied")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 49df651408d8..5fe29c2b42dc 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1370,6 +1370,10 @@ static void __unregister_request(struct ceph_mds_client *mdsc,
 
 	erase_request(&mdsc->request_tree, req);
 
+	/* last request during umount? */
+	if (mdsc->stopping && RB_EMPTY_ROOT(&mdsc->request_tree))
+		complete_all(&mdsc->safe_umount_waiters);
+
 	if (req->r_unsafe_dir) {
 		struct ceph_inode_info *ci = ceph_inode(req->r_unsafe_dir);
 		spin_lock(&ci->i_unsafe_lock);
@@ -4235,10 +4239,6 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		set_bit(CEPH_MDS_R_GOT_SAFE, &req->r_req_flags);
 		__unregister_request(mdsc, req);
 
-		/* last request during umount? */
-		if (mdsc->stopping && !__get_oldest_req(mdsc))
-			complete_all(&mdsc->safe_umount_waiters);
-
 		if (test_bit(CEPH_MDS_R_GOT_UNSAFE, &req->r_req_flags)) {
 			/*
 			 * We already handled the unsafe response, now do the
-- 
2.53.0

