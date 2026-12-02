Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181657;
	b=f2u3xDA8HL+hNWaOtuiv581U5Y8pNiGLxhBuiV4LFm3e2HubTUTPwieXcZFU4RCBywGl
	 6niN1ztsIZy0b2TGBPJNaB83YAgyjiUUnvtpxQlnUdo26w5HsaHkIFACt21boQLTaBjkr
	 AiA9qfWTVg2gqOSzaGCF3XGHGzku/rwafuThgU+0pBDjMRt3TSnflURaQSBOtvrPHB7IP
	 Knd+BIXGGUZJKFZueCYw0BwbgDeQG2MSyFtsnm9UoF+uqGQ/6ilh+H7eXpru3XAGcaTFy
	 zTW1zbvbL69BT0bMIzd2qtKiYnfSTWlKO6uyH3tyLhxN7MYlK36eCaMPQ1hVG1Mk8yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QnVGs1SQmb49oEDVK6oOJz3dyP2/ydkGEZAEElkw9Ag=;
	b=fAyG6r+qY/cbfugXlJGQJpQ68cwgQZaICL6dk1GMbrcbHM62/wpI1nlUzFR9T8+td2YC
	 x5TOeVKh/pzJtE5C0+Vba0JZRB7hM112zn2vyX79E+w3Do039Ku6xBz1bR491HPm2XtyM
	 2pghM0vnQMliagXwTeV1+mP3R8qUh+IiRw02nUkbKwF+5+k3SNAz4lEwLMgqucWnPLt1O
	 Yd2C01ZUGUED7csOsLmpEnFunZLd8s0vuI3gE3GIoAzHtqJtrsNB0Sa/04xIJn1cquokG
	 xe1h2q0uyGYitJSWi6IbC4xHA0LLyKYBbrjwglm0M94sc7vTv2kwZK8WxO7qNwns3Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VUClr7ZI;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ED3B606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:20:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ED3B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VUClr7ZI
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so131000055e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:20:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181655; x=1796786455; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QnVGs1SQmb49oEDVK6oOJz3dyP2/ydkGEZAEElkw9Ag=;
        b=VUClr7ZIqDcGamUjTIIzSGP8OoOt4i6cGen3P45ZsTwocXnPL5SCKl22h6IOdnobnD
         ZUjJkgPMVp7hc+MOnjtUdwg8dSvpC0wbTF6f7DJMOJbz2ewNHKy4iBCxtq6VQORTzNto
         Ew80mM5Hy3jJtD89S3nw47Vy6SSbuNepCcQvlOuzWQqBqhQukrsSzmG/aQ1n2YQiiVMc
         tC6L+OaqZiqaG7vHG48NO4EfYg41HR09kFjkMPwWypxWOqfs12meIglpBd/eOO5FDqZA
         o/qXaCb3o3M4ebXNrw28EVeyuW02lQVF7oOjjeIatvDu1qfnxYRt/+ysfe+SlnQ1PTN/
         lbPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181655; x=1796786455;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QnVGs1SQmb49oEDVK6oOJz3dyP2/ydkGEZAEElkw9Ag=;
        b=L3a/46IvE++hTVIbUV2i3h788QTC9AuQG2wYefnS8a+Ff6iS5T4wutf2NxmLX4nIFo
         dTNb6DzD94WEoKTut2eWrHu4OCt+q60GIaY5XWZ6ndNIfjGUdZGWuGdDnT/vYLbblfaA
         zq8lGHkCOFUf9vLpnuICoE7H1w/pfOP1y6TtD0EHiTy9+HgF9372qKW/+QtSRljJLfpR
         7fBoWib+yUOpEQ2dZrHJh9eP66Hzx4RmjsX3tUFdcLZVzMFw+lXAlYeVos5iyu0qAk1L
         fqX5FGOMtkaxMcQLU3VqqbkL5x5XflazgVNVipIEMysbivinZv+M+bIA73loCYPeYtiw
         vJxw==
X-Gm-Message-State: APuU4Z960Ny1arMZXqeZoJs6p/nfk/QSQRtszmUY9mFAc4RBSCRR6Lnb
	/w8dEK6uVCzS0voK8VPYEe62CbXG7G3oUYNtY3/M+9uUWkO4DRsWz7jY8Hqu62Jo1AXm79pf
X-Gm-Gg: AZFdTZeMqc8dj5QHxEdqRfN2uA9zi+hzomWhlZ23R/zJGwEcLiO+/jShHOF6JwqTiAL
	AU0/dsBd/25lj5BR5TBs/DH6jae1Vt2ymd3J7ZRTUq4SAPTD1OZLzHXgTBU4UuBGUoinQ+AZda7
	nDwSzYexMA3oULK2evFA3uSn6x8ZMXD0DzXiSIJnQvvVEBEupkajW5a4grafkdfImytdmkq839i
	Zyctb0sX5z1tPbDcC05gsISlhCY1jVyVySk9Z79z62CkZglTg53lRFKEZEkVuowQLNLlARK7LxN
	b9UBe22VyaBfgT0znId9pLdSfbPNqpRr1APJ8K2jTV96UgqaMRA8yKZIcTqidysLtidby6ILxpY
	61m1ZQS8Wws8T7Gb0VOcImZL+kiueENGw8KrSXjUmLZgfYwHLNMHoHQAstRkV7ghZCooje6IIw4
	RebgQSOzO3dGiTkb3f+bEzNZKU//1S4+hxzxI9WYmZIcwvVpbMzFs8GzMFXicwRDJzBh4iev0UI
	iispnKzWEp6bZOdWt6VOgMR3M9R+BSc/htIuAhJGH9B9wp+kN/9l4qkGeYlLV+V6YF9BvzZ9oSg
	invplY5h048p6ZWPxEIbTvWDyUg3UxhcoTqMTQ==
X-Received: by 2002:a05:600c:4584:b0:4a7:c366:d791 with SMTP id 5b1f17b1804b1-4bb887e266amr750762995e9.1.1796181655507;
        Tue, 01 Dec 2026 19:20:55 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9067a0e6sm571874835e9.4.2026.12.01.19.20.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:20:55 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	linux-rdma@vger.kernel.org
Subject: [RFC PATCH v2 1/5] RDMA/mthca: Make the direct buffer size limits macros
Date: Wed,  2 Dec 2026 03:17:37 +0000
Message-ID: <20261202032044.1705331-2-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202032044.1705331-1-ericcurtin17@gmail.com>
References: <20261202032044.1705331-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE is not a
compile-time constant, so it cannot initialise an enumerator.

Convert MTHCA_MAX_DIRECT_CQ_SIZE, MTHCA_MAX_DIRECT_QP_SIZE and
MTHCA_MAX_DIRECT_SRQ_SIZE from enum members to macros of 4 * PAGE_SIZE.
They are only used as arguments to mthca_buf_alloc(), so they can be
evaluated at run time.

No functional change.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 drivers/infiniband/hw/mthca/mthca_cq.c  | 4 +---
 drivers/infiniband/hw/mthca/mthca_qp.c  | 3 ++-
 drivers/infiniband/hw/mthca/mthca_srq.c | 4 +---
 3 files changed, 4 insertions(+), 7 deletions(-)

diff --git a/drivers/infiniband/hw/mthca/mthca_cq.c b/drivers/infiniband/hw/mthca/mthca_cq.c
index 39d4ff15849e..0dc018319340 100644
--- a/drivers/infiniband/hw/mthca/mthca_cq.c
+++ b/drivers/infiniband/hw/mthca/mthca_cq.c
@@ -46,9 +46,7 @@
 #include "mthca_cmd.h"
 #include "mthca_memfree.h"
 
-enum {
-	MTHCA_MAX_DIRECT_CQ_SIZE = 4 * PAGE_SIZE
-};
+#define MTHCA_MAX_DIRECT_CQ_SIZE (4 * PAGE_SIZE)
 
 enum {
 	MTHCA_CQ_ENTRY_SIZE = 0x20
diff --git a/drivers/infiniband/hw/mthca/mthca_qp.c b/drivers/infiniband/hw/mthca/mthca_qp.c
index 53f43649f7d0..c0578ae29ef3 100644
--- a/drivers/infiniband/hw/mthca/mthca_qp.c
+++ b/drivers/infiniband/hw/mthca/mthca_qp.c
@@ -49,8 +49,9 @@
 #include "mthca_memfree.h"
 #include "mthca_wqe.h"
 
+#define MTHCA_MAX_DIRECT_QP_SIZE (4 * PAGE_SIZE)
+
 enum {
-	MTHCA_MAX_DIRECT_QP_SIZE = 4 * PAGE_SIZE,
 	MTHCA_ACK_REQ_FREQ       = 10,
 	MTHCA_FLIGHT_LIMIT       = 9,
 	MTHCA_UD_HEADER_SIZE     = 72, /* largest UD header possible */
diff --git a/drivers/infiniband/hw/mthca/mthca_srq.c b/drivers/infiniband/hw/mthca/mthca_srq.c
index a85935ccce88..f2e52f410c46 100644
--- a/drivers/infiniband/hw/mthca/mthca_srq.c
+++ b/drivers/infiniband/hw/mthca/mthca_srq.c
@@ -43,9 +43,7 @@
 #include "mthca_memfree.h"
 #include "mthca_wqe.h"
 
-enum {
-	MTHCA_MAX_DIRECT_SRQ_SIZE = 4 * PAGE_SIZE
-};
+#define MTHCA_MAX_DIRECT_SRQ_SIZE (4 * PAGE_SIZE)
 
 struct mthca_tavor_srq_context {
 	__be64 wqe_base_ds;	/* low 6 bits is descriptor size */
