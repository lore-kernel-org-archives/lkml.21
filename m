Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929846;
	b=oo1DYvRGkJ/qqcWK7IGw/zQYZLi4v6fWwOxqBBkK58eQGnY3YDEr6KyIrY8xDIyCwKLS
	 62C+XXNro6IWmB/6tGWRWqvO92hAIzK4BgEfVxHV1MAJBBkjCS8rI2waiGDOi+KWgghXU
	 SzgmJpmU7hpNNSSMPjdHEPRtMs0VORMV92ri8Y7RtpxPRDHMLqmJDSvVxtG0QHlxA7t7p
	 xqicxgfjGWUZ5fDxCH9ZNQxfzsaFv2fo88hcROn2S7AxUgkJM4DCDDFZN9xQt23nfQ9FL
	 FEKFgZ5Yr7ENdxuhQkNsScTzOajMnAnj6xu9hMo1ILYP5mThqEhcrM5nvfCueB+ZokA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pp0+EK9qT+2x97VpWV+18OgYEVa59SzBods16eP9daY=;
	b=Iyka0kvueE5gQg9Nr7bDTJzfo3sb1np91/LQGrm5jdKtUJQmiAeFhoyPEnbNenyyrabp
	 Ne9GFBgPdpA1+67YAqFR6oOyKmERGRdpyQA+x9tlWGzfxm3feM28ZnLhg3k8ZosIi0xOn
	 CHX5tEKcptKcEoE9Sj2nvKnZNFcG8gxzM1CQyzSxmY0qXMg6W8enhcy5HLOe2xm9Vn7G8
	 CF9VYB7Db2x06t0cK6fIshrEM+xs7TmFHg/VtacA36B6MTHiqXktfA6zkLPkQxlRkMZ1E
	 vGtJx0I2wKNetccQ+h0Hw9sdIrL83mLR7Yiuc458boEkZcM2anO49IQOlGJ2hqtDjww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBGNRESn;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E8A606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:57:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74E8A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBGNRESn
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso4539155e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 00:57:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797929844; x=1798534644; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pp0+EK9qT+2x97VpWV+18OgYEVa59SzBods16eP9daY=;
        b=kBGNRESnPKpPVcmiBoGwu2WSrJJ5vEVDfBebL8FYzwyjgOHGgD+0eZMgCRbVW1U8KZ
         e9G5qJPHaave4doqy35TgQHmif4Hj5TeiXUZ+H+DTrOW72r/McAu5CAbSqYlEwfLK3a5
         AZ3/kgitUr/sI7FG7nKMPKnUP8DdDhJpAl0D/ufhijpdpV2MMWOBt3f8qAiCaMmJUoN0
         FYeEo+lK/4kmx1H5b9kHuvGW5NF/ttPk9NmGLRefEYKxoalRZBqCnsotdto4xgucO+1t
         qKaWXVJT4NcQEjdyXMuMdmbT5sCobELDXW7Xu4Y0JwVxfKvBQur7rM3tgBOX4SylVSFz
         H47Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797929844; x=1798534644;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pp0+EK9qT+2x97VpWV+18OgYEVa59SzBods16eP9daY=;
        b=p7mYMtsC6KNVUGCZU0MRb/bcodipkvV8T/mAs67MB+Gk19qOVBDv23KoK5UCmJLniL
         sUw366kteX/DThmD6uDe5dXCZOfJAYCDOhYhW6G1X+aUkLanUvwM7G2h8ZhFGOtNKrpb
         l6aZkJxTgu+sngcyvy5wbockpEXGcfmO1hv9uPedSwS19EEbQwbhjrelSZuqo/Yi0UvF
         bjdTWshWAhkLjk2KmfX1kpEpNCxlXTl56zKfLKi9ehYR/3BoHUZfGUHWfZrSe1+Bnvhl
         Al30rtHIpOXH8zOX4/tVsMctig/+TBWKtTIDMnvrS1CzTwtJVND+7fV0MFywxhkV6FMM
         odnA==
X-Forwarded-Encrypted: i=1; AL+hErGvP/sc6vvxQB9+dsQPldLu+/dDDCmU33jq9KBmNd8NAuYRsx9DGgoW4BnCM5oyWj6RrOJ8UJSg3m/m+qM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHORod7yAZNBCtaRUNUBEuWxoeHwrp6lB+fCpZO5Y8QdrJMUEQm
	8RE2x61QNSVMCe5H6dLjISG/fETcpnIWgKFoPTvgP8HelHbVVkmzV2lv
X-Gm-Gg: AZFdTZeuJ4d+tOLoDlPdu75jRowmtcnhGFrF8HV0bovb9l7bkQfdCFTgEiW2pFOaBG6
	zKycs1dgamdv7+xKtcJWPE5aJlwrl6gZfnLv3dR3wOlulGUk90g2OnQk/LX/uPaBb9ycTgzo5Jq
	o2qlgzOzFCE3cezs1JjbEOSRJ0YCj9QumrIRE7HwD2u8fnIj77WXIVrpXdnR2n0WU0YzerdQ4Ry
	CscRxsvQU3QQl155iPYXETB8K3hF0+9JTWu46tE3oOrG64RtGAi/cxFtLl4pcacD8eNpFW8+HX5
	HEDO+sdCVg0o9NOnyj39SSOJ9Q7FaqFkMKNZH01PpUubNeoQBdWiTI6FsjvkpsaujvjD1FhyB2U
	5rtOeHjgVNslIHH9spdS51IArtpIICIv5ITDBT4t+Gud7cHPJIErkkFbdvqftWy2kHpNE0EabSS
	d5FgEfgn62ib6p4EoI/ZjQaLkQFgZGGZC/RZ3nzJcmVs1BVXChwFXmp2JnPh0QXQ85xcZo43C8z
	Lt36LhmmKhS4DsU2M322ml537G7QAyhKOPWeb2BwihHahh0pWgNu2P/YPAaK3sz2p873aOU7YYj
	m2G0UW8KTazbPlx7p466ON1GuuKA35v09Nz40XqWt2pjDdWRH9yNhDTTy1I/XPFpAi7qhmsjwAs
	Yj1ycRRmIuqlhNbXopHbDy+VwUTB8GVXF+A==
X-Received: by 2002:a05:600c:e41a:b0:4bd:c354:3892 with SMTP id 5b1f17b1804b1-4bdcf85bb6fmr21524885e9.2.1797929843743;
        Tue, 22 Dec 2026 00:57:23 -0800 (PST)
Received: from MacBookPro.tailc5ff58.ts.net ([2001:16a4:13:60fb:f46a:92ce:2d9a:7e74])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm209992535e9.7.2026.12.22.00.57.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 00:57:23 -0800 (PST)
From: Mohammed Alquraini <mohammed.saad.alquraini@gmail.com>
To: Eric Van Hensbergen <ericvh@kernel.org>,
	Latchesar Ionkov <lucho@ionkov.net>,
	Dominique Martinet <asmadeus@codewreck.org>
Cc: Christian Schoenebeck <linux_oss@crudebyte.com>,
	Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	v9fs@lists.linux.dev,
	xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org,
	Mohammed Alquraini <mohammed.saad.alquraini@gmail.com>,
	stable@kernel.org
Subject: [PATCH 1/2] 9p/xen: don't read the ring order back from the shared page
Date: Tue, 22 Dec 2026 11:57:12 +0300
Message-ID: <20261222085713.34698-1-mohammed.saad.alquraini@gmail.com>
X-Mailer: git-send-email 2.50.1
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

xen_9pfs_front_alloc_dataring() publishes the data ring order to the
backend in the shared intf page, and the frontend reads it back from
there: XEN_9PFS_RING_SIZE() uses it to size and mask the in and out
rings, and xen_9pfs_front_free() uses it to bound the grant revocation
loop and to size the free of the data pages. The intf page is granted
to the backend with write access, so a malicious or buggy backend can
change the order after the rings have been allocated.

With a larger order, p9_xen_request() can write and p9_xen_response()
can read past the end of the data pages, at offsets the backend can
choose through the ring indexes in the same page. At teardown,
xen_9pfs_front_free() can read and write past the end of the intf page,
and free_pages_exact() frees pages beyond the end of the allocation.

Keep a private copy of the order in struct xen_9pfs_dataring and use it
instead.

Fixes: 36f9967531da ("9p/xen: increase XEN_9PFS_RING_ORDER")
Cc: stable@kernel.org
Signed-off-by: Mohammed Alquraini <mohammed.saad.alquraini@gmail.com>
---
 net/9p/trans_xen.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/net/9p/trans_xen.c b/net/9p/trans_xen.c
index 690d941236b6..9c02aab53584 100644
--- a/net/9p/trans_xen.c
+++ b/net/9p/trans_xen.c
@@ -22,7 +22,7 @@
 
 #define XEN_9PFS_NUM_RINGS 2
 #define XEN_9PFS_RING_ORDER 9
-#define XEN_9PFS_RING_SIZE(ring)  XEN_FLEX_RING_SIZE(ring->intf->ring_order)
+#define XEN_9PFS_RING_SIZE(ring)  XEN_FLEX_RING_SIZE((ring)->ring_order)
 
 struct xen_9pfs_header {
 	uint32_t size;
@@ -38,6 +38,8 @@ struct xen_9pfs_dataring {
 
 	struct xen_9pfs_data_intf *intf;
 	grant_ref_t ref;
+	/* intf->ring_order is backend-writable */
+	unsigned int ring_order;
 	int evtchn;
 	int irq;
 	/* protect a ring from concurrent accesses */
@@ -299,7 +301,7 @@ static void xen_9pfs_front_free(struct xen_9pfs_front_priv *priv)
 		cancel_work_sync(&ring->work);
 
 		if (ring->data.in) {
-			for (j = 0; j < (1 << ring->intf->ring_order); j++) {
+			for (j = 0; j < (1 << ring->ring_order); j++) {
 				grant_ref_t ref;
 
 				ref = ring->intf->ref[j];
@@ -307,7 +309,7 @@ static void xen_9pfs_front_free(struct xen_9pfs_front_priv *priv)
 				ring->intf->ref[j] = INVALID_GRANT_REF;
 			}
 			free_pages_exact(ring->data.in,
-					 1UL << (ring->intf->ring_order +
+					 1UL << (ring->ring_order +
 						 XEN_PAGE_SHIFT));
 			ring->data.in = NULL;
 			ring->data.out = NULL;
@@ -380,6 +382,7 @@ static int xen_9pfs_front_alloc_dataring(struct xenbus_device *dev,
 		ring->intf->ref[i] = ret;
 	}
 	ring->intf->ring_order = order;
+	ring->ring_order = order;
 	ring->data.in = bytes;
 	ring->data.out = bytes + XEN_FLEX_RING_SIZE(order);
 
-- 
2.50.1 (Apple Git-155)

