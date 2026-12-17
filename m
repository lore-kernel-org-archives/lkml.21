Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526836;
	b=prgNCF7QvmFS7gXTyHCbB1sktiym6mPvzKDSNuIrsO3dF11a/RXKVjLkeIxZ/YGUsLQ5
	 wSHu6tOpximfS5kwsrAJvKnXb8ejAyhhU7QoPpcq8vS3zwUz5fDh90X3M+ZLjnnY3Hk4w
	 rzwdoFv8oV729vj9KtXkTrGX3hgd8yGg0idxzX9vqIB9l0OECmeUgoppfJs6yjQacb8aE
	 0mnMp1Fe/iUc6cZ7lFB+yiuW/2/7ct8e5QiorhboIj4kPASj9hYQIOQwT7ewtBKptaTPE
	 q3in37QXzR32P4OZRXyroK95GhGzDgAf89JsbbMtfWwLRMhB1VQ2NtGvsNJO5FqNkLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BBE4LI+A7FtMYpjpXKnHtUap/fnCNTIv4G5DJosku1Q=;
	b=n4qN0pqu2MNpBDoE/476daYzdHzT32KFzKkIW1lRhfeSzygC+OfRPyVEIEMxqHjz1nTh
	 Tj0z/hdgbgjvqP+i/UFx9vh8dfNgct7HH/59ZaBOuNSIy7/f7A4T9/kvVCwyIU5nQauum
	 +7m7SQxGbOKn2t/0ly57nOXNhbp/p/neaATRfsjM01AUg4hfIu2uNmUfiUKbuiINvIfw/
	 pNn+PDK/EyqeSySt6NLyGHCyH5w59Fk8b0u18E2HnGDhyzJr1XJiCA0P2Wn/eES/OgCso
	 /zoCR7B7z4AKP4o7DEIQeobhcF3Vd42wgILQe+2h8mAbvfKMT092+xrcmJ1zR5thS6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Wwx3L2rg;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75A3460A3813
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75A3460A3813
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Wwx3L2rg
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso657858f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526835; x=1798131635; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BBE4LI+A7FtMYpjpXKnHtUap/fnCNTIv4G5DJosku1Q=;
        b=Wwx3L2rg4RtUmKiWXfLx90C5Mc3EtKqCW+4dES7cHu8dOR5e2JNS7lMBBnEomYs5La
         Z8Xz193FVM+1XTBo5MHbc6d9d9L/z98bFJMXi5tv5a4KQJzI8YeuJ939liwJhvChLGMF
         8H4JSPiyJGyqHpMJwLu/Ii9szDtlz4m6W/5LSwGBRKgWqx8mwdd2Cre/k7laeiklXXi7
         NunWTP8mJZ4uYgoZ9Pv/lOCKovTxZC16CTIbVEI7VcPh1EyH4owrKx4jJhiRT31a4dD2
         kXhf2IXK72QvZezuQGfwEsGNaRRVG2EZfRNAWflXSVi4dyP4WD68P5uSwv+3iuOZ8TT+
         X1ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526835; x=1798131635;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BBE4LI+A7FtMYpjpXKnHtUap/fnCNTIv4G5DJosku1Q=;
        b=nouzFXR0ehOofkLbwkFPVR6ZXmkbb7Z3RVBJ81QVic+6fnMOwDqkuS91mfK9sJ6Ltr
         vH41EwulHG3CtxAS+nX3/PC5PNnIuAQoGGRvUQlfbEIAmhpmI7OtApeDaaZkgvJ2QuzU
         5WaQaNkU/IvRkl1ks91fjq3CU350JgI5pUrdroZTsOsXqebA8xJXUGJJaMq1PeYbbuzd
         ZIFmavecRO3HvCXzHSqhOdog8E0JAha0RYVxS21g58sjRu9ZMdX+mbDbIrMGT1+KXPDy
         eDjFutYcZDU0kFSoIe/p6Cvvvga/6gxHn1aZGOHubsjHhMDpwjvdSxB8fYAQaOaS6b8G
         KB0w==
X-Forwarded-Encrypted: i=1; AL+hErFHNXCm6BujlTIxwitMsRYITdyh441iFGWBNW1EfQ+7KqFwKcdWNic/GtVDmQRIgmh2B/gNGJM2rqzc4dk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJwZIPutfcfqxYkbibQB+J/GsE4mxKpBNVOYqXDRc47SIaNUhQ
	Ttbc3swl7hDZ6DXyR5Ci6ZbpLwL9kts03tBwe5j3TiRh89ap1gIZtTkyBJLDFgEeV4c=
X-Gm-Gg: AZFdTZelpKdzC8IQyroF/x+M5Avk29MM2vT/k+yiq4nXqZssTsSG5gnXv9s8e/dmPg9
	1AUbx1N5/Eh1d4MPqsy+N6eyEqRfw/2uXYKqn2JXHEMU1GvQE0MsZeaglfuHWO1EotSt9ErQXat
	sLCaM/VLqVdU9HxFYvAbSdKySrUbR2MoXNTFOqCzNQNqF1wC3VqlevrSPR7p5koZKJFCjbqcupL
	UTN1/sNnpufChpCiHXov7IfvKZsbLAACtZPq6e8a2v/b1obGJ4hPMUyqeORnbwPpN3iRmM6Hctx
	brKbmOfRqskAJ4rxgQ9lCYjW9QivSq7JxVzHMbtBDyyxfWv4z4N4vGWmThmJeCWbJMhdqZcMUck
	xGF1Fbi7tN7kUt+2TGHeAGfMr5ayQMxAn26GTGbX8KYKqaa2UScArcq7788VDneK9+RNiBhdysA
	I/DLfJlAo42a/bonT24xRne1D9RC/s4k9DWhriuu2U2oSZQjbGVOfpsb0hq18aLXEorbP95GJMQ
	M42hijUvytRMUT8X/icotb3ujJmsD8J6M03ci7bOpiWVCWmJ93HkV15KZsrUFPZ0nV1nuoCLJPR
	c2/7UIb1KeboB8BJ+PpmcKTJv0MHEaNFyvttGYgvt07RWYP7jmzhwP1UeQjPeCL6XdNgRMP6zAP
	uwGEvpV/uZl1QqQLRapjz2Xij+/p9Tmd4sCcL8/kOuBn5kst7ZCWNGmscmA==
X-Received: by 2002:a05:6000:2789:b0:4e8:f317:f845 with SMTP id ffacd0b85a97d-4ec1cdfa45fmr3454149f8f.23.1797526834883;
        Thu, 17 Dec 2026 09:00:34 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:34 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 39/43] ceph: fence the client if a snap message is cut short
Date: Thu, 17 Dec 2026 17:59:51 +0100
Message-ID: <20261217165956.2732454-40-max.kellermann@ionos.com>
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

ceph_handle_snap() drops a message that is too short for its header,
and a SPLIT message whose split lists are fine but which ends right
after them, without fencing the client.  A dropped SPLIT leaves the
inodes in the old realm, and data written after the snapshot shows up
in the snapshot.

Fence the client in both cases, like for a bad count.

Fixes: 963b61eb041e ("ceph: snapshot management")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 8f74cecd397b..6cc3806aa401 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1060,7 +1060,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 
 	/* decode */
 	if (msg->front.iov_len < sizeof(*h))
-		goto bad;
+		goto bad_lists;
 	h = p;
 	op = le32_to_cpu(h->op);
 	split = le64_to_cpu(h->split);   /* non-zero if we are splitting an
@@ -1098,7 +1098,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 		 * (with caps) and child realms that belong to the new
 		 * child.
 		 */
-		ceph_decode_need(&p, e, sizeof(*ri), bad);
+		ceph_decode_need(&p, e, sizeof(*ri), bad_lists);
 		/* we will peek at realm info here, but will _not_
 		 * advance p, as the realm update will occur below in
 		 * ceph_update_snap_trace. */
-- 
2.53.0

