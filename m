Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418341;
	b=crLEYV+jrq6Tr80FtFiFbGhQBil3F32aDq1etx3z2tqc9csyaH1Pq5jphIGXZq0RXeqQ
	 ISvJATuFECLif+YCAu1spNOopHUP0dvOLVZZt0BwXufzwC3ZClrU0/McWDjDICyMt/aZe
	 VvofcFNIygC0Bm1Zhl2Y6djb9snK/G9bSdguPfHyTWB4zGeV0pCJ6RHHxWx/2R4Uv33Un
	 jtL6m9laWJK2KRe5ytJS6MfwTZcGRUeWcFr221YUzOC5JcO+wX7dGKsXeTsviX2DIl+Db
	 hrEbAeY35GURMah0UoRy7dD5SP9sQ994a9eM8jq2BA97ULCzy1kJgseQfyNhmRuq0Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gQpbzpMjRdS+Y+xEdbYdl7prPa1ZZSlqjXSwN6W8KZU=;
	b=g048tjW3y+jbInpgz5op8MOTO455QBo2hYVxRD4gXkouXAsAr4xXy1T+RHkak0BzM6Si
	 7h+olOCj9wGDbzjzs7MbZ2Jmc4Hzz7GOKgit+MRxXOYXnCCczuLfx+15vhGQThq9r/BTB
	 fUgEwEpaRjwsBUX2/vwk1JMMlmm1e9Do40b7JTebv9IC6tHMqLow/+rFW4ERPbOQJz4DM
	 F5Cq5lefM6+zpuQ3NQW98/bIYVQRjrIILV562kKEZ2Mv0SfmNdOICu9kkAnt+60WVvwSu
	 1ruH+Hi1gxhtpL5d4/v3aS3c+jh2GHazVnRMOdnitjJvKnjT47IUQjxiRWMvPuqcqOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pFYI7vvL;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3FC0606A6B6
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:52:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3FC0606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pFYI7vvL
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b5e1644e2fso970958a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:52:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797418340; x=1798023140; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gQpbzpMjRdS+Y+xEdbYdl7prPa1ZZSlqjXSwN6W8KZU=;
        b=pFYI7vvLgjyEbEAmpokp6A+l04EG4zefo6KpUQiTFNsMT5diJITE+C/VznUD3SlLyx
         vL7srQ/pQ988COEafxL5KARxlV6b+5vnQ/Xz591DIY/kaT2oCqoiT1R9u4zHYWn0l2aE
         itg2umd+YTU3nNtxRl+gcsbDJ20fcgbNo0HBVsVjPsB8ailCckUqrtFCY5M5/FU+cKNF
         CXhG8LSv1jE46vXDYKZV/oVwmaT+KkL9t7yRjXx0qY+fUads3rQmBEEytIzy3yNT+x18
         6cx9kmhSoAYLLElsux2rt02kDL5lVhqx4XR0Lm76N8eEFxEktMiQU6/9b096+p1JPK9R
         2/wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418340; x=1798023140;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gQpbzpMjRdS+Y+xEdbYdl7prPa1ZZSlqjXSwN6W8KZU=;
        b=GMpbbgnHLk1AMhIXbLnbbdB4Oucl744b4MHpknjsnbEn8YgkdMUmITZCzc5Ugx8DzB
         h7Bk6KlvBvDfHhI8wxKvbGH6DsvZFcJ4xybdOZ84/iz0SKYLPrHOvjEJXztRG2cMOVde
         1O15ixOUgSFJ8GvIqsqnQ4hOeRXq1EE4fxr76x78tl8fWFbZCKFEglZsPeYdBtEZoEZm
         1pDQE3zYHwsiyksuFFZItv9yEhZBpYXtaL84fAcEK2w3OdeYYqkcS0Aisu5M9p2A7OCS
         dLk/bWZ6VK3WQhCSk6bxW2aYd2aGFecl1xSg37jSl39euZtn3mP7yY8QNLgBRojMzIgs
         BLXg==
X-Forwarded-Encrypted: i=1; AL+hErG180PpHHMt0JdYrb3mO3A//qnGUC1xuyBBUKVgz8WnoFoSpEYihZIgqskEMl2bt4On8NhHsLLo431y9eM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkMsjBSutTDr7B1CNRErHiusik7tX7bOxQ9wX2p9M0xupQoA2h
	q/TiCcR2caSb49GdyerNiD6Zi5qyJQpvlZ902OOLkVl1IJIikdiPOrSyP+KF6JWph8k=
X-Gm-Gg: AZFdTZef+RV/EDYAmtrXgfR1ZNuRHE1ulWAcaz22zPU1O5i4zB6GzcIM9vbAr+SaPrO
	TLuPqLmYAlTw6V4GXK6jnkIZLmhcZXYV6pyvTQHRTSzMZa4DIxxhVF5E+/KqzOpAxWiRZhzVxIW
	cpwu/0v/5BRU9X11h/wQSfoblQ4fVbLuUt7s+QoLOxGJaUolw64K0IchxLdUynyw6485yYtf0wf
	sFYdPycxLGpZ6V7RffcycHrrn7Iq6fYmVz+BAoisfGAzJWTYBrg+vWRVxzCh08KTHst6RJGWGRG
	yhcA4I98bSEXWF85seox82tq6dkLcXbYoyAZWxWh7XydZbxh/pZgNIAe50/hRZq+1bBViFQk1mn
	veTVQHfRcuDcDcdWhaV2YPEm/KRAkH/nkRTz2zfxrd8ZDgyrxdfHJuZTUiUSvKdaPMaFES/2E2P
	ara3Sr/ZQGqiFw5LWqvyNejdA+O9ZjJ2weZY/K1pI5aMpAH2+PVPx1WUw3bAW/dxlb2E59tt7zs
	vfHrAsK3ejZmAf9xvT+r4r2myYXM+EWZ/WkaCGq8vAdoFExfTNqp9XuCnhld7OBmvEv2czLpsIg
	CYrDsIsWZOIQwpVFNIg0s3P2XzaE37WoX7TKFruWEUV5gIZpVf0CMRqXw7E2Dge8So3RIxm30x3
	Nsj/oRwnJoql83AA=
X-Received: by 2002:a17:90b:3850:b0:3b4:12a9:2dc with SMTP id 98e67ed59e1d1-3b94c74275amr1552901a91.8.1797418340264;
        Wed, 16 Dec 2026 02:52:20 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78f6sm9568079a91.6.2026.12.16.02.52.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:52:19 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>
Cc: Jan Kara <jack@suse.cz>,
	David Howells <dhowells@redhat.com>,
	Theodore Ts'o <tytso@mit.edu>,
	Carlos Maiolino <cem@kernel.org>,
	Dave Chinner <david@fromorbit.com>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/5] f2fs: report the project ID and PROJINHERIT in statx()
Date: Wed, 16 Dec 2026 03:47:36 -0700
Message-ID: <20261216105146.1375614-5-adilger@dilger.ca>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216105146.1375614-1-adilger@dilger.ca>
References: <20261216105146.1375614-1-adilger@dilger.ca>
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

Return the inode project ID for STATX_PROJID when the filesystem has
the project_quota feature, and report the PROJINHERIT inode flag as
STATX_ATTR_PROJINHERIT.

Without the project_quota feature every inode has the default project
ID 0, which cannot be changed, so STATX_PROJID is not returned in that
case.

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 fs/f2fs/file.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index e2c0f50833..6bf9cee444 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -1060,6 +1060,12 @@ int f2fs_getattr(const struct mnt_idmap *idmap, const struct path *path,
 		stat->btime.tv_nsec = fi->i_crtime.tv_nsec;
 	}
 
+	if ((request_mask & STATX_PROJID) &&
+	    f2fs_sb_has_project_quota(F2FS_I_SB(inode))) {
+		stat->result_mask |= STATX_PROJID;
+		stat->projid = fi->i_projid;
+	}
+
 	/*
 	 * Return the DIO alignment restrictions if requested.
 	 *
@@ -1087,12 +1093,15 @@ int f2fs_getattr(const struct mnt_idmap *idmap, const struct path *path,
 		stat->attributes |= STATX_ATTR_IMMUTABLE;
 	if (flags & F2FS_NODUMP_FL)
 		stat->attributes |= STATX_ATTR_NODUMP;
+	if (flags & F2FS_PROJINHERIT_FL)
+		stat->attributes |= STATX_ATTR_PROJINHERIT;
 
 	stat->attributes_mask |= (STATX_ATTR_COMPRESSED |
 				  STATX_ATTR_APPEND |
 				  STATX_ATTR_ENCRYPTED |
 				  STATX_ATTR_IMMUTABLE |
-				  STATX_ATTR_NODUMP);
+				  STATX_ATTR_NODUMP |
+				  STATX_ATTR_PROJINHERIT);
 
 	generic_fillattr(idmap, request_mask, inode, stat);
 
-- 
2.43.0

