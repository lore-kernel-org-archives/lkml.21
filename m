Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839590;
	b=fmxl9dgvUoDNepxZXUGjA0q361tmD+nuHP7pckm4mS3KFeq9HxknRltQodvpiWetA/MY
	 E9SPjP6UHUET6oB2c/wtvISP2CfTyIJeICEG2bwcTREI+tM3Ql1PKbFKnvDFRst0OKP8M
	 ZZdDRi1oGORn/7MGhHBr3SJzXNbPRwVGD/slg5xW1jo7E9fxgAQ3QkPbPq1L9oowEZN2a
	 B3SkmYTi8bISOKqGguqpXapdc32rFnGDre3qkIrqzBM9A5VFqtML3CUtC9lTil3KCMc1m
	 1odJIOnktooPxwMpWODvUCTSFyx9ZrpOVfsB7iwLqbVTt6S/c6yiLxMOPb3Fk4vK7mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xZBu+CibgJwxZmoOJmirqJkwB1MZXsTH+vtwtH12tkA=;
	b=RPbNFRwv9fSZ6iS5LWBv/O+oVeFCllAuYHp3qgKBzWPQoqBX+wHp9yRalYBCTrimma7s
	 qgTzGg+7BQIcVTTLtHDbzQbe6fcWs3shE6VtTP7YePSD07v5PGrD+SwbM3/fg87DRc9fG
	 OaRST3j0faM+LnAehGMV6pF8z9pnDOMcPlPkG0u9Q1KtrZB2RezcixewPm4xofnGsezRj
	 Tq1Su+oqlJOq/mCSmgZsaTuDZOEATxXrotq5RgFOGU+a/QDaGux4w+noh/MlNGTUJ9i7w
	 INJe5F3mY49Rweh58vPcW6CuPiqsMXvNyhwKQxTjALHRZJ5y3OYTSeIwW31MscD7Kdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=DBH+r8ov;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFBC86075F2B
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:53:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFBC86075F2B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=DBH+r8ov
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efdb556955so272754f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:53:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839588; x=1798444388; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xZBu+CibgJwxZmoOJmirqJkwB1MZXsTH+vtwtH12tkA=;
        b=DBH+r8ov5uC/upYEaciLRyATMKGaET3Ap+o9chX9velty9iQ6OYNGN/1MUfFibvqwC
         LjZ1h0h03nGPkbtzHDYTUNqtW1b+IA5auO6BwNUvm8X554kBI9YZPsHhox/fr1+863MI
         hPILNjdhdPPyBE5L4FEuv9ITvJgfwOPlMhxif5O0A/HTculKKbRviiBUe3Ip8epLi7Vy
         dtQbApqt2Oq+3pOtlug69XsXxq65BIEehoFo8Mqo5Irl1pAY+uIfJMeq+nFHEgv/y2Lw
         cV3oHOoSkJu0fJcckK9Mf5/7PsXFsAj/sJmj6H1bZ7h2hL0ywPN4idkgd/zIaIEuxXjn
         tp0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839588; x=1798444388;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xZBu+CibgJwxZmoOJmirqJkwB1MZXsTH+vtwtH12tkA=;
        b=Z2kytorgWxKs585tw8lAFIrYzU/BgLyAIGwuGvlbRF2KMBqLHHPRVDVuanhwQeM3Rc
         qqc3WVd8dkLr++6T1e+L8TD/ljHnPmu9vMZmh6rY3PQylcgfS263lVwsGqQUCvlQp3Do
         AvDU2IIYgUu9PgvQjX5TLhGRjboarsaT5uBGrb3c0+HLqPhxknsOtATOAdbyGVJB/gRb
         Ijqozyr7J7emlOgDzR4+0yJdrjmnN9okhEiamecLT6p41ilQOHEEcNuxzpx8HJTWAnj9
         CKaXLEsNj71PFqvjMfPspfOBs8xV/PMpMf+G7Q7aeU+fwI86zX6YKAWkitLc/AHPTFx1
         P49w==
X-Forwarded-Encrypted: i=1; AL+hErGwcwHothLdnYQLqOtQJOq/Rqmo2K4v+PZ7iDI7PiYluJjc8Sav+2kdjJYawwztqXPoAv+LIl7UttGTIbc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0/qSk6Y5jQ2XYDsvcgJJm9w+DgAtATSDtPWSjtbx7GE9LiB9M
	x2kgsw0jc0ulJzlQY6aS1WN4TUKSCF6FqGhEoYukRYOZ1MOnRebSm1LPNUAyaZ1jpUA=
X-Gm-Gg: AZFdTZcj6caJYdLiVPdASLnoLs8wVuatoNwg/ZjmRjPm1T0aZ+pZTKvvmz40k9EnqKX
	oHslmTww3ZbC6t7LaTcDvtsY/yyzKUFO0ds36AtvII1bMKwgGafjYvgw4vp1zN5YpfghrM5GTxO
	5wQj9NojJTKJY6ECYu8bAZaDi7QI/vSFTP1iCmnACb/UZtHhz5Whac37gJEgYXx1WI+W72EPT6e
	HH+8r97LhoSGcXit7iDjdePZO5d99EYjP6s4HT+6HLmO4dwSbgVPBlDT1rhYc3VLdh4FHzhFniX
	MTgIpElVXa97DvGTdeeEYjHy0/V7/tq8gjqsnRRb7PunSsPbHequQ0a5mEgUIFrSsd66t42rWCN
	EPNKh6j5qpoFUz5CxpA1dwLixgke49jRiFEDBW54g6W2nFaDyqeS4ICIVQKzm2qb8a5ukD2ZDWZ
	M6+7RWKTtndk6Kbx5v5z/jc2c6aEwL2DpeB+l6Det7g3NvTiWEl34EkUtDpoGcD9t0+kkoXEi8e
	AJZechXjhzVMpVsGWDg45q0mpFdDfxeGI4q3x+Lj0cQlAxWVhqJTqpoEL77wqyDNMohNX9TVECK
	/h40ihXyGSroa5sfHP+2E9rfNaOOtqDgsrArbS/xMrcEEJgEFgZbQ++5IFn9WctsfWq7vGEj6h0
	ZmZ6gw0putlQkXufy06V47R3QXq0wR+BJmnS4VjeGhhx80kdmi8k=
X-Received: by 2002:adf:e746:0:b0:4ef:88e1:cebd with SMTP id ffacd0b85a97d-4ef88e1d15cmr5470622f8f.19.1797839588245;
        Sun, 20 Dec 2026 23:53:08 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:08 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 60/64] ceph: fence the client if a snap message is cut short
Date: Mon, 21 Dec 2026 08:52:05 +0100
Message-ID: <20261221075220.308494-61-max.kellermann@ionos.com>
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

ceph_handle_snap() drops a message that is too short for its header,
or a SPLIT that is too short for the realm record after the split
lists, without fencing the client.  A dropped SPLIT leaves the inodes
in the old realm, so data written after the snapshot shows up in it.

Fence the client in both cases, like for bad split lists.

Fixes: 963b61eb041e ("ceph: snapshot management")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index be4bbde3239a..9287759b5c75 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1062,7 +1062,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 
 	/* decode */
 	if (msg->front.iov_len < sizeof(*h))
-		goto bad;
+		goto fence;
 	h = p;
 	op = le32_to_cpu(h->op);
 	split = le64_to_cpu(h->split);   /* non-zero if we are splitting an
@@ -1100,7 +1100,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 		 * (with caps) and child realms that belong to the new
 		 * child.
 		 */
-		ceph_decode_need(&p, e, sizeof(*ri), bad);
+		ceph_decode_need(&p, e, sizeof(*ri), fence);
 		/* we will peek at realm info here, but will _not_
 		 * advance p, as the realm update will occur below in
 		 * ceph_update_snap_trace. */
-- 
2.53.0

