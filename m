Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798263834;
	b=migjkkbREqerimI3yjj6/FDbbN/bAgqV8egA0hEzCo78nzhCMFnaYW9YPgvHnQ36Edjm
	 +VOMVTZi6xyQLvRk26FmGWY1Z2g5r+V31EhidmjZM/rG1uHbQB5P4LekrHq6IKnCmQmcb
	 LeAyVGKy5BN1BznWxVOHqWu+vwaUSjB5693bDBOv4WRQ74VS345lFv/oEXUZkphLpReBU
	 gs/2/jn9ZoEVo48IpLOGGW9v8pGMy6N9QSqLMBN77+BAuhMjytSpR4qp5mu3nxTw5SLNF
	 mtRoMF9E/CykdstUShdhGOkz0oDR1TZxNUWR28L4ktv4IvZ2nyskn/I0xKxhFrdiUzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798263834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IMjohLbocFDP41O6LW4j/kb32Kwi4Db/XwagoMoJXHs=;
	b=fO2c42Dea7pYy9JslbWJgZZmZ+2WFakefD6QM36wow8i/Y6Bikn2AyUambX1ey8WmJyi
	 G3FqpGx/M9aMRhfhur25jr8w8XwA30DYMLr72GXYbb+6VNH7dJcx1hzIrS3Yta8cVv9yx
	 NcaLab6PR+7FSRi+6tqDF04lsZknnhECJhkZqcLobFqarcpFNh+6+L1ramsmcnqQu16Xz
	 kZhhzYrJFhtGtrV1AO8pL4QxE+1Ojl4x3GNhzH7XNmtk9dxaa2ZCU5EPhMx/EfahDIGU3
	 aejdFf527iF+hkT6z/rh6yA3achmaubW7HkKT6gh8eidC3mT2AjQ8qrkpZkh11IsUUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uvdx4V3y;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68447606A324
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 05:43:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68447606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uvdx4V3y
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38ab58f2d41so8999155eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 21:43:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798263833; x=1798868633; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IMjohLbocFDP41O6LW4j/kb32Kwi4Db/XwagoMoJXHs=;
        b=Uvdx4V3yuQjclyVF2HoJtChmcOrlDepSw/ZGV2nY7dLmgT70roJDDakUX7ZPqovQ2Q
         lVkIK5TKaN/bLeqgIsynJcmzEvHhbruD3Jo0gKT36T1ZXMPr0lgj8Xa9Nwu3+PIMn/5i
         TR/yuCy4KXBk5IMBIABxA5Nzi1gUmz1ZB74c2PS1pGCOaZwIrOuQ8bneYoX6x4ENqF1m
         A7CYOFLFTpP3cGJHp2af2qOnyR7FgKLjKPjOOCTgiBrWgapyJ08t9DAlCZ+LgkmUvLey
         CvXcZ2U9sjTulkeFpA/0qdQm39x81w80RyEawgIJgFWzxeeOMEMmIS+Qv2qzgV4eBy5V
         qBFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798263833; x=1798868633;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IMjohLbocFDP41O6LW4j/kb32Kwi4Db/XwagoMoJXHs=;
        b=fMPyfqw/TxCHtqpIVJPoLnx17sPczD4aSwSdqiMTOvRDE02c97xuij0rZVt1oKuNxw
         iVGM72U9FogQVU98fRDBez4JMQmTTjVcKwcA/fb3Rwi20w5FlFTuVcPdFGT3KZxIRBF8
         T+Qwi7m9fmLt8zKakVw1MJKbm+q1hJP/8C+WU8issAVqc28AlxbiOPO0U7Oxw+JDmcvC
         7AMHo2xRUPNNdRbBstGvRNncPytm4hu4E0peITcPl0ffVZZkfsOAd78ODr/GVhfXkClG
         jJjVn0nfECmMGxHF7v+ziDyDOxzgVwfGhFfkdJxSGGJ7Jvpe2TAoSSOz6qoydDDtTiDr
         uaiQ==
X-Forwarded-Encrypted: i=1; AL+hErEdnhr/T1KUPtF9SHaTGBx98VJKOrGjfq7zHw1Y6NnbBTzgh2w6MquEaLo5iIHoGhmT8xuTPaJ4u7BAH5U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFV2y8B/CbQjPht6EfKzrtHpRlTsxdmIhhftaRlHASzH30ZfyTe
	/hFhmvtez46auZDhXRyTLu38FenXMRG6ZNrblcyvHeJTLPpt+E9iCwTp
X-Gm-Gg: AZFdTZfd0YfGTp9xA0LFMOUdCGdP52hJU1W9qRUgMimMKBPa6teAA4HW6AK8q3UMl4x
	vUNNl4Nv4IVyKnG2xIlEogUjfFhM/E4WfPaZXYoq+ZCFQ3YRLh7Js3qExzDmyA0SgMtVGzNwEqZ
	eoG75ywKhktq6779iUsIIbdBRS1sI9eyN5eNTlWR62Le17KgQ1GTv4wDX7gbILUCOOdbCUVPXvx
	zoQHVLH7/YdRPn6xTu2P8lKffmgapG0ph7bPs2UJs5PQWXvNonwxBhs/I6/hx//RAnJcWxVVHAv
	BSngfCvo5/mCV3CUaGCFuCLvRMjjZXplWcRgz7AILKbdUu7UYwit7ybBl5zhP/vDImYG+Sq9mZE
	RbRuKYxN+aQG3nOziZ4glm2J8D4cqDZCHiyjvKBvGcMckbPctg5iWnLOlyUi1qSmi+lCLdvuzR6
	jEi7jq37lFKyRNeq5kadgcyw3SnqkoIP2MDXFaWviGZnpi2i3KyyO5SjapgVHnvSnykt0lMxpZ2
	5SOAw/lJtAeWrDjgzgeVJSbuZpY6TlEYFGO1hW/wtILmWjOyqIrZC3PIxE7/B52meH4AHwxw5sw
	oSi0z/kNWX5S5wjWBdz0WUIQa06sTVDQCw3A6poyGFGQwKBxB3K3kz0rrsGy5XZ+rZNg1D8HidJ
	NwOURnTxvEs1dstsPO4NsaCNu2Bc=
X-Received: by 2002:a05:7301:2f85:b0:38a:abc3:9e67 with SMTP id 5a478bee46e88-38b27967bf8mr20830825eec.27.1798263833404;
        Fri, 25 Dec 2026 21:43:53 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm21069515eec.2.2026.12.25.21.43.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 21:43:52 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: Carlos Maiolino <cem@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>,
	"Darrick J. Wong" <djwong@kernel.org>,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] xfs: flush zeroed page cache data on synchronous fallocate
Date: Sat, 26 Dec 2026 13:43:43 +0800
Message-Id: <20261226054343.55369-1-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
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

When fallocate() is invoked with FALLOC_FL_PUNCH_HOLE,
FALLOC_FL_ZERO_RANGE, or FALLOC_FL_WRITE_ZEROES on an O_SYNC, O_DSYNC,
IS_SYNC, or wsync file, XFS zeroes partial unaligned edge blocks (and
full ranges when forced) in the page cache via iomap_zero_range(),
leaving those zeroed pages dirty in memory.

At the end of __xfs_file_fallocate(), XFS only calls
xfs_log_force_inode(ip, false, NULL) when xfs_file_sync_writes(file)
is true.  That neither writes back the dirty zeroed page cache pages
nor flushes the data device cache when the log force is a no-op (for
example, a partial-block punch whose metadata is already durable), so
a power failure after a synchronous fallocate() returns 0 can resurrect
the pre-zeroing contents on disk.

Call xfs_file_fsync(file, offset, offset + len - 1, 0) for those three
synchronous zeroing modes so dirty zeroed pages are written back with
per-file writeback error reporting, metadata is forced to the log, and
the data device cache is flushed when the log force is a no-op.  Keep
xfs_log_force_inode() for the remaining fallocate modes.

Discovered and verified with a KVM power-cut crash-consistency harness
on mainline (isolated unaligned and sub-block O_SYNC
PUNCH_HOLE crash-recovery tests plus GCC/Clang W=1 =y and =m builds).

Fixes: 3c2bdc912a1c ("xfs: kill xfs_zero_remaining_bytes")
Cc: stable@vger.kernel.org
Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
 fs/xfs/xfs_file.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
index f55a2de84..416bf3e5d 100644
--- a/fs/xfs/xfs_file.c
+++ b/fs/xfs/xfs_file.c
@@ -1702,8 +1702,14 @@ __xfs_file_fallocate(
 		break;
 	}
 
-	if (!error && xfs_file_sync_writes(file))
-		error = xfs_log_force_inode(ip, false, NULL);
+	if (!error && xfs_file_sync_writes(file)) {
+		if (mode & (FALLOC_FL_PUNCH_HOLE | FALLOC_FL_ZERO_RANGE |
+			    FALLOC_FL_WRITE_ZEROES))
+			error = xfs_file_fsync(file, offset, offset + len - 1,
+					       0);
+		else
+			error = xfs_log_force_inode(ip, false, NULL);
+	}
 
 out_unlock:
 	xfs_iunlock(ip, iolock);
-- 
2.53.0

