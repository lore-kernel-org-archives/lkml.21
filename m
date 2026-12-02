Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200796;
	b=njGHKQ0YYxd+fpRm465EWuodB/mnYja3morJJI7jXQM+tutCAHRaPHuFfMKhsUHKmTyq
	 B5GgCcut/W2Y1vUbdPBiWKHESfeQ1PSGFyADwFxAwxHFFVrKDkclBOz7O7UwAzXnzCRly
	 8E8G0N42CSWOHfc8vwhE/a9KANFm3kR1L+noPPw4Rn4ksSUfmbuJlpxLw3dBY7GiV0mEA
	 lJyqLLypdMdKoItPFLdEQds+47+hWlgBEL6zaDGsGpCt/5k892dCFyZlJWYjTnUX3FHN0
	 LCO48qup4tCRQAYWKGHenYTDCLrxo4ODVflGO7mxj8T4nQo6FQ4atBx3FivwvBNe/ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YsikYCzVtt3J2SwgulIVeNyBmMD2M/Gok9wD+JXomxc=;
	b=NcVFdM4WUCDrTHMIlZd7OZenrUQsThbWZ7RyZeZKBLk4Zu9oaLZqLEF5cU3TwRQYBYCv
	 nlizVgSZvwn4oTuXT2OuMRoOgwRpGkirbsAG/XzrizSOeF1r41E6ALDeKsBZO0x0w1cRp
	 wVnFZ2rzy4jMd+6scoWaAY3haq1KfA12Hkbb3/EeIPt6EmlT8rJwV6nn7vGC4vE5eXGGc
	 f7kezbpBfwYxW6bKKlrcBxXmriL1zTO210Fryx3gMmcrji5lnWITQDmAkYhKvgwHWbN8k
	 sowqHAK5bOi8NB3fRRa/BfJxDeWy4mQUNKPYw+Ki3ue8rVhcytjHqLYmp39Gma0A8IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rjrno5VE;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89D68606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:39:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89D68606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rjrno5VE
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f045b921caso73249685ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 00:39:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796200795; x=1796805595; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YsikYCzVtt3J2SwgulIVeNyBmMD2M/Gok9wD+JXomxc=;
        b=rjrno5VEaT4RKv6SVSGnWbm9f92tbdWWY/FdojVxEkxpITPJIPDkzBhWfwbOP7wB1t
         Cv+IuN+xyw6lbqogtwq2jhihLEy8yoP2bF0DhcBWcE+J+oSEILRGVSpK6VIP88zIpDyg
         +h7DfmPyEM3SrvRepgH2KFn7s8g0FYirViBn/5Z8vS29G4HPgVgQ1NjFx8LMqYIMo8sN
         yVeZKIXD26uzA5nNc0Tk2v9XUNAHdpEiqJuqbKQME3qcqU6nZCQn1wkn+tapmOfWNalO
         gyy/VIMaDFWjvJKHx687bAAq6fHd8T+hwAVZvdj0W/eDyn9K0Py+3QsV6GjSX3MVp2gO
         kd9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200795; x=1796805595;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YsikYCzVtt3J2SwgulIVeNyBmMD2M/Gok9wD+JXomxc=;
        b=vQPCUguUlVe+qgEKhatkPt9FOdklMXoMk1UtvtjNf5ONxiNUn2y0Ax/vHy4I5uyjg5
         zfrUleGMX+UsuR9PEIL7xLroMX83Oo99lByVXRD2ZCVOURxcBIkJFlbUhxSHvHyuKBfs
         /tMkx9RkifI/V6xC0eKxE2xWMW68rXeKzTqCnhkfV7vN2L26Og4yP3HXYwFBS0lsvTFI
         /tf365Fpyf+KF+OIIFNEGaEwGr+DWNshMARZmRZfrjLx481C6IHNFhbXMl2MoS7hitBN
         l1yH8D59FHdT+Zg2jesk9L0ap61sepsheRvUxRhBgYfaJn4yAiFi57kgGP2lCs7+DEbt
         jn0Q==
X-Forwarded-Encrypted: i=1; AL+hErHmc8mHk7vxbzuEwYY2f2Fem8Lg6d53GadQvRiKWAAkc4nfmGeXKJSf4clmkqBwSldUoRxisBxFaOCpys0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/0VJQgWiHrepwa7WvzdtbvTP6gie3Kk+ah3H6RE83FTGzQi5bJ
	vPRmLJZ4Pg/JB/UvYfCHyg2SWtbGmyhImVNOtqJQkp+KprqU5Unw0GJA
X-Gm-Gg: AZFdTZc338svTl2YAICPUHMwOIB9LzqmSNiXkfGtjV4vH2KFjPuMGOoLqx6EwiYivwv
	B6mB5QDW+da7+8iWYRlrK9QgNLYilwz0kRJTpG6qZ8gm81y5pPFURQwjO+z1JB/cwsQtscStXwP
	DoJEISOqLtwqFHhcfxJ53JOjQ5tPPkr5hhmz/tPYwhKHnJn5ado8kIFbALtUuO34aMvRly6cG1O
	TN3rbR4c6NBl+MQXkB/3AmqMDZ62ChvqtBUAU+axWaVoRSPwnYlObQFEjmQCg2fphnr/0wx4fx/
	a0fgnTam9LCyFzSB+JZQ36OmF8wwefAUoOAsnteG14NDZgZhP9G6qztyztNJx4Bh+ay99uoMR3O
	UuracGiVOHiIhW7lqC3T/CZtPCDmtue13OXVVeT2Xh7ICgQ+b3GgTHJwUJp+u6Orih69Do360wT
	iojsmvPcKSXxkebwbSGcobhvEAxA6h6dz6huDx1xco64c9S3GJRKRlU/cY1Nz/vQi2UqgZFcmLS
	Bd1gKJDuG+PIMaox+g336xmNZvlAQaFiWkpWqQSe63k0ruKesPdUzXgMZ9PZTuSAbnsjRFxhRSe
	uFFdWVTU33gryn3OnY4+6AbIP7mefN9gQzFxpY3/wI//ABYzdg==
X-Received: by 2002:a17:902:ecca:b0:2f0:4e5d:ff9a with SMTP id d9443c01a7336-2f04e5e0119mr358039755ad.55.1796200794622;
        Wed, 02 Dec 2026 00:39:54 -0800 (PST)
Received: from fedora.tailc1fb0a.ts.net ([172.219.65.15])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0b8a43768sm139087055ad.31.2026.12.02.00.39.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:39:54 -0800 (PST)
From: Artem Novak <artem122novak@gmail.com>
To: phillip@squashfs.org.uk
Cc: terrelln@fb.com,
	dsterba@suse.com,
	linux-kernel@vger.kernel.org,
	Artem Novak <artem122novak@gmail.com>
Subject: [PATCH] squashfs: remove excess blank lines in decompressor wrappers
Date: Wed,  2 Dec 2026 02:39:51 -0600
Message-ID: <20261202083951.110901-1-artem122novak@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Remove redundant blank lines between function definitions in the
Zstandard, zlib and XZ decompressor wrappers.

Signed-off-by: Artem Novak <artem122novak@gmail.com>
---
 fs/squashfs/xz_wrapper.c   | 3 ---
 fs/squashfs/zlib_wrapper.c | 2 --
 fs/squashfs/zstd_wrapper.c | 2 --
 3 files changed, 7 deletions(-)

diff --git a/fs/squashfs/xz_wrapper.c b/fs/squashfs/xz_wrapper.c
index 6610af241449..b4f7aecf85ab 100644
--- a/fs/squashfs/xz_wrapper.c
+++ b/fs/squashfs/xz_wrapper.c
@@ -77,7 +77,6 @@ static void *squashfs_xz_comp_opts(struct squashfs_sb_info *msblk,
 	return ERR_PTR(err);
 }
 
-
 static void *squashfs_xz_init(struct squashfs_sb_info *msblk, void *buff)
 {
 	struct comp_opts *comp_opts = buff;
@@ -104,7 +103,6 @@ static void *squashfs_xz_init(struct squashfs_sb_info *msblk, void *buff)
 	return ERR_PTR(err);
 }
 
-
 static void squashfs_xz_free(void *strm)
 {
 	struct squashfs_xz *stream = strm;
@@ -115,7 +113,6 @@ static void squashfs_xz_free(void *strm)
 	}
 }
 
-
 static int squashfs_xz_uncompress(struct squashfs_sb_info *msblk, void *strm,
 	struct bio *bio, int offset, int length,
 	struct squashfs_page_actor *output)
diff --git a/fs/squashfs/zlib_wrapper.c b/fs/squashfs/zlib_wrapper.c
index a29001311939..d9ddf391da40 100644
--- a/fs/squashfs/zlib_wrapper.c
+++ b/fs/squashfs/zlib_wrapper.c
@@ -38,7 +38,6 @@ static void *zlib_init(struct squashfs_sb_info *dummy, void *buff)
 	return ERR_PTR(-ENOMEM);
 }
 
-
 static void zlib_free(void *strm)
 {
 	z_stream *stream = strm;
@@ -48,7 +47,6 @@ static void zlib_free(void *strm)
 	kfree(stream);
 }
 
-
 static int zlib_uncompress(struct squashfs_sb_info *msblk, void *strm,
 	struct bio *bio, int offset, int length,
 	struct squashfs_page_actor *output)
diff --git a/fs/squashfs/zstd_wrapper.c b/fs/squashfs/zstd_wrapper.c
index 487fbc51d264..2ff1d5d2219d 100644
--- a/fs/squashfs/zstd_wrapper.c
+++ b/fs/squashfs/zstd_wrapper.c
@@ -47,7 +47,6 @@ static void *zstd_init(struct squashfs_sb_info *msblk, void *buff)
 	return ERR_PTR(-ENOMEM);
 }
 
-
 static void zstd_free(void *strm)
 {
 	struct workspace *wksp = strm;
@@ -57,7 +56,6 @@ static void zstd_free(void *strm)
 	kfree(wksp);
 }
 
-
 static int zstd_uncompress(struct squashfs_sb_info *msblk, void *strm,
 	struct bio *bio, int offset, int length,
 	struct squashfs_page_actor *output)
-- 
2.56.1

