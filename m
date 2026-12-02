Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181387;
	b=MOPmI90DXFDz+v7CH1AxNCcdTuCM95Q1zl0APgmW2x11lcxdpeXmsYLkpwThbY4gf/1y
	 11rq5yzm5pONAZn9xlYfJOLY/lJg4rltenO8D3jEvRCijWDhmTlFglWQhSMGEtRX7XuYw
	 t94dS6Gf3L30iAFSZ+nvbEDxv6SjohCUmjiaDrv1aSYzGVASYMBU5zl1T7vs3E9/fzE0v
	 A676J8YT08Xz1UenrNFClbMCrLnQhRvv4zWJilR3/JP18Zj55LwrLhGIzs1EOgK/l935R
	 UI0sioTMoM3TAiC2ZGQijqvhSpKKFsgVb8frgZN4RRofPavqJHqwmb/QzvnD60qewNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZfMpSaIEQozeGzQSnkpX1a3Snhaba5uqJpzqxlidh5M=;
	b=IcyqxEksKyqwGcH0zq0uMqA0HYh8BpJo6axHLPq+OBzpZa/0LOws2IFWN4YUEe2R2zpM
	 2sRkhoKQ0nNsAnKJD0qGm5kWThnGj2CdT4xwNq5A9Ks9JbweA5JCVpiZRQNEQvoAAXQm0
	 KjfsroDnsaEZcXBE3dyqjDgfgtQJErOfvCoqYbA+L9gSbVqqwBETkaHvUkrD4qhPFiiGW
	 OywFjIHcxaL8pxtzFy7uZgr85CZFpjismW3PXgnTte1MSHia8bu0/PQiXXyoTNMouubjW
	 ywCcD+KSxB58kSFc+x4ZTGUidUx4T63WKUJHzxAr3baZg5NgRBdQvedSCTvUc8B7IeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DldPKy2s;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB26F606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:16:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB26F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DldPKy2s
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-492690dd5daso9681797f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:16:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181385; x=1796786185; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZfMpSaIEQozeGzQSnkpX1a3Snhaba5uqJpzqxlidh5M=;
        b=DldPKy2s0DNWmPbKv0HgN5JcESrTIo5vv6Xvr441v3TGucp4SYSkbCddKd1bOOJ1kP
         XtKKw4TAC/FkgpZTkAY3K5amFyqX+3mwnMdA818ODcZ+8hMVSV5qFyXwK0j23KQzTZke
         adTDNgt+6ogXUNfBuS1/8Z+SLFDc0EVs3sgEMceToYDjRvOiJ2dz3TfHHJ+dOkEeCY+3
         3NtZTL5/iR2uSnbVvEVn2GoWfcMTNganblFuHFuko1VidlgmZgWN/qdA7xO12cIfWeZT
         ZEi/S68bSBzmYifnVe0BCfT2xbxLUzw99U9CuZDnloXGGaSx2P7x1LtMbNrQgoNBh+mC
         e6Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181385; x=1796786185;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZfMpSaIEQozeGzQSnkpX1a3Snhaba5uqJpzqxlidh5M=;
        b=GPC44CjQELvxcT70NWrQhmjBt++lclLkWF+alVgMWRnqwJzUuenHrHXp+P/ALLNFto
         klTZl1lAkwSGQ8RygxqKB66NPCibPoGEzCKTxakhgZXEfbq3CUfahfs128+kW8xTF9ng
         9562gZPwxFzLuWlg4EB8zPJiQKB7bPDemNMw5gj8nWZvyx/UHvPTGL1h8QhT5PXhtO6C
         OVaMmWLU3Mdy90zDvC3NjKQJLnotuTXXq4xnB2LChuxzII8I06V1CQLKWadNa9JyY5+I
         YanCN7XZCIFavH9JccmGsfG6DB7UGHaI+BEt2sty/XQRychtR6BPMikGEJH9MKt5xdHG
         wD+g==
X-Gm-Message-State: APuU4Z8xu4QXiWwlC776r9fpc2td8PuZdBamoItj+5/T5MSsg2crl0NQ
	Yz7yB0xnde9UN5K4/Ti7wVgGmBrXRyyzXkfS4ZATFB4aoHAdqubuATyzgE8m+DrHEUzKvvQ0
X-Gm-Gg: AZFdTZfemhTenZxffQDh/x1AzvHR7fq7vwX0P0MDSCjpqKkNAl5O5m0XyvqoLm+UCqS
	vN44Tmr2n4pZxhvFb86Ghgnzg0GpQMV9361Ve72lr3GBCUtZglq0DGc3KBVxlr7Sp9UcMPK1nbF
	MVU5KMprafyQsvp2jfxKn+284XtTVop4nEmIk9NdI4SCdwDl4LM0BnYqiz9yNNwBeJioXWN4yos
	c4bXiFA1V0CcgRTJFACQAygETae2a0FptRLczcFoMkJoAXs3CaJ+J1bZ3SCmSgCtxe8W3dRQw0l
	4TT3F3M0RaqYK5HjxV++aZkMWoTy4EKDabwG6/P4wSnkO4awQy9o9Sw3LZoKyLckc1qzJWd1iMl
	tie1O6t4jzVUWziylECKqv+hh/R+FzU62bcTPaFguV1HPsiO7gDL+Kb/FzFFqdWzzFwUdgZWLAr
	Vimsc/eDkl/9Nw18up3DmyU3zx6qpmZbAMBIkQy1y554kSVnJC/envSW/vsyv54tDzqMeluHWlD
	gggulhdWvifNQx10YbncU0whqvpz4qjiKt9D6RipYxem7hFSIi9/K0vy3Pw/+UwbT7hemICFcSt
	2KGOMHxYrMWuo7f4oODRqHCpkEEmbkw+Vp+91Q==
X-Received: by 2002:a5d:5846:0:b0:4a6:4ac6:d950 with SMTP id ffacd0b85a97d-4abb400ae95mr76480012f8f.39.1796181385179;
        Tue, 01 Dec 2026 19:16:25 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.16.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:16:24 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	David Howells <dhowells@redhat.com>,
	Marc Dionne <marc.dionne@auristor.com>,
	linux-afs@lists.infradead.org
Subject: [RFC PATCH v2 17/22] afs: Use PAGE_SIZE_MAX to size struct afs_xdr_dir_page
Date: Wed,  2 Dec 2026 03:15:20 +0000
Message-ID: <20261202031533.1665444-18-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031533.1665444-1-ericcurtin17@gmail.com>
References: <20261202031533.1665444-1-ericcurtin17@gmail.com>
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

With arm64 boot-time page size selection PAGE_SIZE is not a compile-time
constant, so AFS_DIR_BLOCKS_PER_PAGE cannot be used as an array size.

Add AFS_DIR_BLOCKS_PER_PAGE_MAX, based on PAGE_SIZE_MAX, and use it for
the blocks[] array of struct afs_xdr_dir_page. The structure is then
large enough for the largest page size. AFS_DIR_BLOCKS_PER_PAGE keeps
using PAGE_SIZE for run-time use.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 fs/afs/xdr_fs.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/afs/xdr_fs.h b/fs/afs/xdr_fs.h
index cc5f143d21a3..02c4bfa2bc6a 100644
--- a/fs/afs/xdr_fs.h
+++ b/fs/afs/xdr_fs.h
@@ -38,6 +38,7 @@ struct afs_xdr_AFSFetchStatus {
 #define AFS_DIR_SLOTS_PER_BLOCK	64
 #define AFS_DIR_BLOCK_SIZE	2048
 #define AFS_DIR_BLOCKS_PER_PAGE	(PAGE_SIZE / AFS_DIR_BLOCK_SIZE)
+#define AFS_DIR_BLOCKS_PER_PAGE_MAX	(PAGE_SIZE_MAX / AFS_DIR_BLOCK_SIZE)
 #define AFS_DIR_MAX_SLOTS	65536
 #define AFS_DIR_BLOCKS_WITH_CTR	128
 #define AFS_DIR_MAX_BLOCKS	1023
@@ -99,7 +100,7 @@ union afs_xdr_dir_block {
  * Directory layout on a linux VM page.
  */
 struct afs_xdr_dir_page {
-	union afs_xdr_dir_block	blocks[AFS_DIR_BLOCKS_PER_PAGE];
+	union afs_xdr_dir_block	blocks[AFS_DIR_BLOCKS_PER_PAGE_MAX];
 };
 
 /*
