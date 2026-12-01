Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115473;
	b=b3tDo/8LY+AGfM+L+LQCO/D1YDiQqEO+TaLc3qf6FBQZP1wm7qF3yUqDL2bCHIXUn9nL
	 kU6IOP+BaICQft6gWraeVZct1rBkxeQG8Naq+7EwUzrmF8AFFdZNpVUxpWaNkDdTgnliY
	 W01532dGbaKrp8gdVjlfOkNtbZ0p0p8jLD79SYPXNIj9Y3wlNSpNiPiDxtOt29SgxpQIq
	 TBiAH/TIaaHrTE0PdxjdzdZQHuaZ86H45AUC9On4iRDwP4NZdO4qJAbuWYUZ9CBpNgMBI
	 eHRccuSUmYzEqI/9aqUIowAX+Cc1M8yvxL7l4Yl/qjoEW42UKN6ULXrqhnsHIwF8dkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=uGh/bwX+9KucBi2DTlI0qNWh1kJOSSYbXzkInShhU30=;
	b=Me/ynmxNuOM6vo1AsYvbfrUjAIRNK9NqVD3n6jKET5mUxeJNFVDrl8djxcB+U2CIL1D/
	 EY47iNn2N+bSXec1SYlM7aTNVzqvZ8QrShPTCIU16LzokSeCgyYUXoTbUcrSQuQq5ajO1
	 sYtACkwakgCWa5nBY/r/u+/VxqTEbm5tala302x3r4tp6T6lkOb97hjU/Qei5996CJSFy
	 Tdb7cLpY9dTc3Ta/Reum3xT8vLfzKSnV6518gweTBcgydnkYIK4qZu9iGdSeVNY/uDHr6
	 2UcW56KjM+nZSMS+SKkYmiiOYrqgFQ+O5S93t4wH5/OmGoVwfJPVR2HSCAg8KvggAug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nfgEqQx3;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1305F606A327
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:57:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1305F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nfgEqQx3
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-3869c1275bdso3104227eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:57:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796115472; x=1796720272; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uGh/bwX+9KucBi2DTlI0qNWh1kJOSSYbXzkInShhU30=;
        b=nfgEqQx3Nz3Rk4jogx8xsUolH/wuyDntII5DocteHXY9UkfVYRBJ8TmXVroTR8862E
         127d0ZRlMR8Zh+VU/JsRpu84kvVVocog73bcQHWLTvS0StPvofvXpVmWfTKhl471OBPS
         TBDrsAGWWtjPWuIPW+c72XvzaVVyq0DMtMDKvbhRro+955jaX10AFFdNhSzkl2xLK6MS
         JHxmqWZB4HCPSVQFsiugVvBS1BndgSn2HSoQ79pO0tBy0Qiyd1d+DCwDsRpez24rFkly
         38epK3p0zZa28gn/Cyvkaxtp50V0CwEPKgBHd+uJKdGJW8tRQc8xEHteYQRBu2CbV1ah
         3Yfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796115472; x=1796720272;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uGh/bwX+9KucBi2DTlI0qNWh1kJOSSYbXzkInShhU30=;
        b=uvizoPqmDhiSm63SvUKgeK8pLfR3MAspfbm8AmYnYZBwdOXRL407/eKSgKaL/OiAJN
         0TrU91D7KtskG9wLDXR5NVsmGEETH74xOboD6zfbJrUumtG1fOvwA4NBtCMEqNweg0Sk
         52rZ5j+ilsCS6alTLiyhICNL1hA1FR4SbWFr4mVVWc3nTQALk59b+/3VSGlyOmFx78mg
         32MTG70rQJfFbDLNzaWfk0QUzo5XCAU7PYfaTCIf7v4AMzIBaRfJN1xV8/ImCwQuBk3R
         w5zJ7y2mG0eBc92Ojk5pbnzPND3sw0wz8bB0kPrBHvQI2lybeASCGaNY2xMOhaU1Akwe
         sORg==
X-Gm-Message-State: APuU4Z+PkmvXtegkGijHAbvJYCUiMKT6Olx1WXMxsbGDsYPF43hR9PQT
	iCVBO3ayQ6yOUSLVHbJsB9Q51SJtZr2MVZoJr5f7gyLlaYlSKxXB/kmLedHo4lm2viAldHbu
X-Gm-Gg: AZFdTZdcCgDSDN6B58udDX5GteT2BxAGqElVgeMr2jhX3fD9RmnWzvQw1QDCGYT6JcH
	YBpfWfjoffIzlUONNOvrhBZCoEEG2dw7en/TGhqvBshDOzgP65n4CTE782G5bnIYHeCO7xRZhNj
	Kcc1FlhfhzUZm0f4+PpBieX+G0GzsNOnC3/7cmMg6s/FbbDEV/pyUFdQOTOC+tbIWFkHJfM9yW4
	91LByk5cH5tVExXO5DNjD1Vzs8iEhQxCybGl+4QiR1bofCDOjFf8I23IWszvCW/6sbH1+EIZ/dH
	owooqBcSTAutPE3bENXIRHe+VQIwGQFxbcmZdasJCyk9ECi5545/+0cCYB0VfEZfG3MVHQz8pMX
	PtFXa9H+5M4RfXmFvWUhFuQv8aFMNi8mDx0eu32aeW5I45bO3nkCExlDmfRK5P8Avl/ar++Raj1
	3qt+XTveuztf7zILmY9yTWXJDESFcpGI1b4+2FbofNzlEnwyw1Cfgt+l7sYaMuO75x9p3QxI4Fs
	7MQ9espEI2JOHgMLugfIp6X8jSZfL6vbqFi5tmMsAPRmYFkfodw9BltJTs0LXzC47KJc/f2Js+s
	6x8n/PXgJ6zT7s1b6s03dElcdgFvP6D3gNYANZ5eXiHmzPYzIeQ6ejWj6xYa3Uu5AAFVBcC/fdJ
	a3+fsPvFH6sW1G01/uY381qINmePJVLVQhdXoQm4JKwH/8Vuv1zruAKDHaN9WHskAakU8THJpEm
	xAZ+WwzaTbmp7uCvFT
X-Received: by 2002:a05:701b:4555:20b0:187:c940:21b9 with SMTP id a92af1059eb24-1b5568d53d4mr35420636c88.30.1796115471864;
        Tue, 01 Dec 2026 00:57:51 -0800 (PST)
Received: from localhost (ec2-35-78-239-189.ap-northeast-1.compute.amazonaws.com. [35.78.239.189])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567e2bd1sm81210536c88.3.2026.12.01.00.57.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:57:51 -0800 (PST)
From: jianyungao89@gmail.com
To: linux-kernel@vger.kernel.org
Cc: Jianyun Gao <jianyungao89@gmail.com>,
	Carlos Maiolino <cem@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Yuzuki Ishiyama <ishiyama@hpc.is.uec.ac.jp>,
	linux-xfs@vger.kernel.org (open list:XFS FILESYSTEM)
Subject: [PATCH] xfs: fix typo and wrong terminator in xfs_attr_remote.c
Date: Tue,  1 Dec 2026 16:57:44 +0800
Message-Id: <20261201085747.1855-1-jianyungao89@gmail.com>
X-Mailer: git-send-email 2.34.1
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

From: Jianyun Gao <jianyungao89@gmail.com>

Fix 'Ox%x' typo in alert format string and comma-terminated
assignment in xfs_attr_rmtval_set_value().

Signed-off-by: Jianyun Gao <jianyungao89@gmail.com>
---
 fs/xfs/libxfs/xfs_attr_remote.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/xfs/libxfs/xfs_attr_remote.c b/fs/xfs/libxfs/xfs_attr_remote.c
index 7cd3f2de1a80..5e3e06d17d61 100644
--- a/fs/xfs/libxfs/xfs_attr_remote.c
+++ b/fs/xfs/libxfs/xfs_attr_remote.c
@@ -314,7 +314,7 @@ xfs_attr_rmtval_copyout(
 			if (xfs_attr3_rmt_hdr_ok(src, owner, *offset,
 						  byte_cnt, bno)) {
 				xfs_alert(mp,
-"remote attribute header mismatch bno/off/len/owner (0x%llx/0x%x/Ox%x/0x%llx)",
+"remote attribute header mismatch bno/off/len/owner (0x%llx/0x%x/0x%x/0x%llx)",
 					bno, *offset, byte_cnt, owner);
 				xfs_dirattr_mark_sick(dp, XFS_ATTR_FORK);
 				return -EFSCORRUPTED;
@@ -536,7 +536,7 @@ xfs_attr_rmtval_set_value(
 		ASSERT((map.br_startblock != DELAYSTARTBLOCK) &&
 		       (map.br_startblock != HOLESTARTBLOCK));
 
-		dblkno = XFS_FSB_TO_DADDR(mp, map.br_startblock),
+		dblkno = XFS_FSB_TO_DADDR(mp, map.br_startblock);
 		dblkcnt = XFS_FSB_TO_BB(mp, map.br_blockcount);
 
 		error = xfs_buf_get(mp->m_ddev_targp, dblkno, dblkcnt, &bp);
-- 
2.34.1

