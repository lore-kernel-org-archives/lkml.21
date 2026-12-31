Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798687383;
	b=nex1mhth7WsAy/y/mqQ2ll/FRCwCLapR9Io9pLJgySjYCn0z74r1iySb0uirpu4KfhSJ
	 Zb/aZRFarOIOtnbjY9m1/q7SiKezU3JIthW2APnBvlVGrmkIoqv3ebsNdYeOJnIU80X+x
	 m8v/S9LrMJwzg7EDN2+gM0OuTRg4piOfyOP7vMpu20f2dDQwKlDj8EF5qMAm/5i9K1rAg
	 PvSJe7VVlpjsxcJ08LIQW0qOlr7b0VxtcVozl9GfgfxV81MUFNFKl00IK9NF8b9jS+boW
	 qbNrs1tsJNnzhft+ptNXh6FXrlWRQJgtLUpCJ8hIIqi2WzoI5qMTCN1vgGUW5rNMEZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798687383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eFdyF2ZOtkjaEdz0z3k4jnUwTNIZhOSGEEOzHy/I6kM=;
	b=BlPKE1bZdHeQ5cUygolNdQvk3KJTP+y3ZgnrD6DYi5UsEHpELi3PuOlUJvIcmORjJQ1i
	 k823ZXCtmCon+OrSHDQBwRExzuGSUoc+5xht4vwS6/5IBjA48ZqZwFod3APkZXURlaK9O
	 D8l/8SVr7x45DwIbOWH4w2GLSDxWSQy9ZtVmBilPBpZtMEzU4xbX2OEXccpVxlEVTXuks
	 YGw7w0Kd4P+i7kQibyEMTRE2UOgL0wIwR9BEOgTHWr125LJ52AxFrGM0vTD9BEBnopoQI
	 SZyaQJf3/cgLrxyBIx2AtvhdGho9K4YaD6cmInlAvvArZ6WI8fApVNgmqCcXhusGXQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gPRM2HMt;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA692606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 03:23:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA692606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gPRM2HMt
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso12007773c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:23:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798687382; x=1799292182; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eFdyF2ZOtkjaEdz0z3k4jnUwTNIZhOSGEEOzHy/I6kM=;
        b=gPRM2HMtGnSzMPNvTHJ/YJc89+ZEhQTXB7roR3lndQB806dOB/ipwE/ObCmns0tRIn
         EDOaIGNKFIkoMgJvUFlmu6lPjkLNio6A9kFoyP+q6+HWTM612LF2dvGNEABISqRUyrf6
         XZywwqQRl9CiJDqIGHHQTGv/mvIfWKi98oxAiVx70DhhINwrvv8CkWC/bR5UTg3zCalL
         Pmwhci1hBN4dRyEMuN8EZyW2iZWPL5sxkjw02nM1oeRBggEXEpg6lUIElxv+6Ih5wzQ4
         9qPn3xXfzKU93tKnC6ucGn8JCbVqn6zWPZOmsLt5hvZk22bgswxmOa26amblsHyC/jMP
         /RkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798687382; x=1799292182;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eFdyF2ZOtkjaEdz0z3k4jnUwTNIZhOSGEEOzHy/I6kM=;
        b=YCr0e+2VOVCWmRKQStfMty9LNo2WKg9VbGXhBlUpX9xFJAOl3FtokXgxgTExF6GNpv
         qlL0gDybGYWv23xIobOwnQj8sbWpHUrbzVuPmCxCkIFVtFVnV5ax0Knum5RSAnRJtGc6
         kkDlEWnEiyXJhAJBDZ5Xam4K4GXr8ko50iHwt4urJgHpR7lp2MKoJpEBVKnCtbuGjmwy
         VhwRLTpxYoXqbjPkySu9TwAsME0iv+YPZql3Tu0q4IDgAXjg5Mhp95wo04gbH4Ukvmsd
         DJhfSUvMGqH81SmzUCzYIlw4ZPwO9Sgtx6zSDTmOzCAv55J0/BejCVZApIjS/blUCzfU
         d6Wg==
X-Forwarded-Encrypted: i=1; AL+hErGD7tE1GXjm1ExNwucwVd8LAtvsn7O+GTxKCUIUegQk31ZKAOwAQNnCVfow5BP+zNK8j8isJQGV8R7SgRY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqsPIX/vAEX0KP07I9KRtNzGYYsDqJeFLWo3TB7AAhbJVGW5IN
	AlYsxrWGWRXCcDl9ts/4khTWBEr/+MlS9K89v3BAdKDkFF4CM2/OYfVn
X-Gm-Gg: AZFdTZcRWhu3zFTLoZFOhruL/1QDac4GUxP5ZmHCgqLjUh1Gr4AHXWO236rQ8SROXi+
	baKJH3E26jB+gIr6zkzoOjqQBFRvUfKRKrBr/yNfStGvc8nqaqpB19nrAO32YsATkB2AQtj+nLL
	kThuQX8LHFuzGvGa/FwEffR2HP1vNlwZsa857HRrUwaOwP79ChjAJLd9ob9HMLqzpZQfb3ghalG
	7MiYnSNcLGrm6qtAoESVP8/TXIU0LRP1syWhFwWBPJl95HaTUrxCFWplx5LzLprzCPKBqtyTB41
	RECzBI8XrVm6ri+oNbfJjRB/WMVfpR1iWavmZ4WQ1nImL6jR2mU2dgY3OL6vBeZ2+vOMgF1sxQW
	6ecY7vjdbA7m8tnA5fpNhP+8kT6zGAfDBqVYSTpeSO65bA8cBAcLYRmrFuXgc7C435nYZ4WTOG7
	Gq5V0NcUqkI+UYGOrqnT7h8C7pzuYSEegzq2T5OTL0J2cDt3BlI1plL/a0RJ48XAVx1a2kpGZxv
	DwGFu1oXAnvGFSNamCd+Dp6X0APGC3d3ZNBjvmcB+ruexVJ4sJItuE2gzffGNLcKJbKkdbQ8p/K
	mEqN7Ysaap5dYiJkMLV+Kcbh2XRdLCakTHuRXAeLILySsYxzg532hIu10zh0XJF4YBKsm8rXFoe
	YmRVJnymE0d4wlmlD
X-Received: by 2002:a05:7022:b190:10b0:1c4:4be5:c872 with SMTP id a92af1059eb24-1c9b76f9b75mr28739428c88.10.1798687381864;
        Wed, 30 Dec 2026 19:23:01 -0800 (PST)
Received: from localhost.localdomain (144.34.141.108.16clouds.com. [144.34.141.108])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm110632660c88.10.2026.12.30.19.22.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:23:01 -0800 (PST)
From: Yuanye Ma <yuanye.ma20@gmail.com>
To: Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>
Cc: Benjamin Marzinski <bmarzins@redhat.com>,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	syzbot+edd08eeaddccb89712ee@syzkaller.appspotmail.com
Subject: [PATCH v2] dm thin: zero-initialize pool metadata struct on creation
Date: Thu, 31 Dec 2026 11:22:53 +0800
Message-ID: <20261231032253.449777-1-yuanye.ma20@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231031640.448702-1-yuanye.ma20@gmail.com>
References: <20261231031640.448702-1-yuanye.ma20@gmail.com>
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

The pool metadata struct is allocated with kmalloc_obj() and only part
of it is initialized before the pool metadata is formatted: the space
map root arrays (metadata_space_map_root / data_space_map_root) are
only partially filled by dm_sm_copy_root(), which copies the root of
the length reported by the space map. The full arrays are then copied
into the on-disk superblock by copy_sm_roots(), so the uninitialized
tail bytes end up written to the backing device.

Zero-initialize the whole struct so that the superblock written to the
device contains no uninitialized memory. This is observable by reading
the device back, e.g. a partition scan over the device branches on the
superblock content, as reported by KMSAN.

Fixes: 5a32083d03fb ("dm: take care to copy the space map roots before locking the superblock")
Reported-by: syzbot+edd08eeaddccb89712ee@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=edd08eeaddccb89712ee
Signed-off-by: Yuanye Ma <yuanye.ma20@gmail.com>
---
Changes since v1:
- add Fixes tag; the intermediate space map root arrays and their
  full-size copy into the superblock were introduced by the same commit

 drivers/md/dm-thin-metadata.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/md/dm-thin-metadata.c b/drivers/md/dm-thin-metadata.c
index 8fca13dcbe53..94f4081da654 100644
--- a/drivers/md/dm-thin-metadata.c
+++ b/drivers/md/dm-thin-metadata.c
@@ -961,7 +961,7 @@ struct dm_pool_metadata *dm_pool_metadata_open(struct block_device *bdev,
 	int r;
 	struct dm_pool_metadata *pmd;
 
-	pmd = kmalloc_obj(*pmd);
+	pmd = kzalloc_obj(*pmd);
 	if (!pmd) {
 		DMERR("could not allocate metadata struct");
 		return ERR_PTR(-ENOMEM);
-- 
2.98.0

