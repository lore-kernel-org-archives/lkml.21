Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596768;
	b=zK8nG/fMLHYlD9ONhC6sharSRwZA+ZN9WraJm4cxG/aDnfyEGvpiYvKv/bnqoq0qnVxy
	 2OhgQQ69QGo5hfAaKhAKjjwtUoxd+zh8y7SQuymcI6hh0l2sk/Oor9Wh2iIjnRrTfJKc7
	 LSb5hU7VUaO+voOy2a1QRWGMK0636Wb3G7rMYDzdF0yZUIAAqoW3P/PE+Y1ptpfzHM/li
	 h3r4YYteT7tGeX/UJ/fnqkZnXHLP+vUC1aasNHZoy272ucSmKPHhZcjFz1WRD1i4fbtss
	 XBzo0tlBpAZjRYSEuJydVmjn9Ji4+Y021BWvQvrXsE7gVNcwIeGFpYygE8givl0o2JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BBE4LI+A7FtMYpjpXKnHtUap/fnCNTIv4G5DJosku1Q=;
	b=fiQzwCEWoKLUZiwwhJ9VuELmwQEvOshg36w/HZ08VepDSh6FAyhpmbNjzSMzmjXhjjro
	 AGSxAW81x5cFiJ3wE77CT7PD5kv6GyAKJP7flrMsMINhpRFlYR8KMNH8zYqFLdJ2DOV3O
	 lp1g4I/QOPLrI07cukKUyTE49rvxjEKUIoLXTzn1gehXWvEq4OhuDBWp5K7lcW9H+tO9F
	 auTn+OuBTwNvD4awpkkxoH3vS+LrTgLZMXPzT/83op0RzLi8dbKxGQ6irty6Zc2HR3Wez
	 fJ/K3UL5M52jzXmHt1uFObOPsL21qQcFcthwVQevx1xR8Sj6R34e9TBlq9GsQWMLJGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=OcWefN26;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F35CC60727F7
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:26:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F35CC60727F7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=OcWefN26
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so11318825e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:26:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596766; x=1798201566; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BBE4LI+A7FtMYpjpXKnHtUap/fnCNTIv4G5DJosku1Q=;
        b=OcWefN26P5SsDEqjfpnD/iv/RVTHKD+k8Adzs+ZjCO0WsR4wzEGbN2XmGOZhtQTl8Z
         fjK0ACgiimEnh6KW+6+hMZJS7RDieHEWsD8Kvo0eXaJZNbwyKEZfuP3jla42J9XD5mNO
         WnlZ+8oGsLqBJ+8iU1NyXynTqf6SVe3w4BYBx3tPiIVgWrNm2aBJwdi/raLjovEZVbi/
         WSO47Q2DNI5h+edRuSwgyXvBCvAioUoo2W/OfKDV6zZarAqq0Teyij0SALf8CCT7jpSe
         BXC9a0fiVvXHmfWZDfkUZpBRtojzpBGqxzg5KmgFRl/0xHzFYqjYjgcO4gP4YGWt+2k9
         ImmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596766; x=1798201566;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BBE4LI+A7FtMYpjpXKnHtUap/fnCNTIv4G5DJosku1Q=;
        b=aRIjk6qDjOWZtBNKyx/hzt9aCY3Rheyr5Vtp8ZrsSjGgkzjrpKY5PVyKD0B0OBPVjT
         stHpb4jj9aTpm8hnnjU7Prh1dUTAZapwGfBEXdSQjPWX5p0lKt48Apemw2WWvcvIUK8K
         p8Z57HFWWmnHr1Foo8EBZF+9zul5r2ZekRpnDenX+7EuCAUmiikVJySG25kE2geWS57a
         PLmLyCti4LvWbDwdFmBOWgGCo00L4VXxONSo6GFRs+FdozsUuEbCQny/5ykpPV59loAr
         eXv4tZFASH+G0VFHuZPUz0jfO2rstGSZPO3Uy7b3zHB/q5HS/0hYyaiYlXvdHlkctZvh
         QE8A==
X-Forwarded-Encrypted: i=1; AL+hErHYUHaHBFQa7hSvzOMLPRONhSQ8MS2nodWoI3h19bqSJYL89Fjf+WYRfbEtY3PNyWTBX2Kilz001HagH3U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoQpmkiRLvKoDoMqvdoasH4HyWnpkQPVqwXch8ViTR/KAuPu2+
	30UExE+hea7PAsVnDiYgZGIWeK8oEQDLJOEIGRxuYHWi1pHjcEJKrk3hAQvi18r1hVg=
X-Gm-Gg: AZFdTZd+zQDPHhPFFscxJrP8KsAV/Y+M7dlP8hLrveojSdBhfy/A1mDdF0Cn+xkve1s
	9X77lT9bTO/HBhtSmHSX9Ca3AD4aKm+oeV6oUc4dALxWvGK0MTvzQQ26Pcn0+hlwsxdm+GPuKh1
	BJkpKAlAAoHo9wysoe31bnUZ5mAdqSIe6YTCTREQ+YNNyIsFZKXcP+4esWQHB8waS4XfvDAHYQI
	PNgfDVaROMMldyr+xcHjt/ds3225x0JKqw8F4da+c2qoKGhrF14D5tjfC6PtRLl2asHvsA0iLit
	DLzwUpv2iIC4Z8fkPp1xTwCr30HSmjiS0/ZmQBVCYYoB3m8PBVhDLTtjR+aXrSVlewnC3ooq+Yz
	gqEcaYPTO4W4h5KaIYI/AEwaFp4OHy9bxRhxL/aiFzvxF+P0Agtyfypj2rAIo5SwpCCwOiYROg8
	Wtsg8bV4Unw8tI8lQ4FCN/nrkEYf9jS6N+YTACV+2GdFdBIr4H2VnMSRP0EYdLfglL5gY1Bt+V5
	f0QN+ye/dpMVbB/BOEb0EFSOJeMyhSkbJJ8Cz3CKURuopnN/YwA17l/hKrLJA8Xbf+0nwrgDbDI
	4r7eugnq/rv1DIWRhxowz3hdg52pNqnWig4hfIeUT1uTepsizRxqeT+fIvV6P2daRpaYnENrXVp
	l6EtPOL61pHCYS+TDAXnP9Ydlm9OwBo5fqyUmy8qZ5Kh2nQU9tyKUB0TwIcAJEzClbOrNSt9tGg
	==
X-Received: by 2002:a05:600c:384f:b0:4bb:6814:7391 with SMTP id 5b1f17b1804b1-4bd9e116e16mr90941365e9.25.1797596766488;
        Fri, 18 Dec 2026 04:26:06 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.26.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:26:06 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 47/51] ceph: fence the client if a snap message is cut short
Date: Fri, 18 Dec 2026 13:25:21 +0100
Message-ID: <20261218122526.3429257-48-max.kellermann@ionos.com>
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

