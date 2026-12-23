Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045292;
	b=dN/DLavElUaiCT2pmlqHWLUS/wP51A5p9i/fvIzkkeWlluGtT016Ud+cMo4yBFnY687J
	 SlEfNDHu0TCGh9b2GJJoOk+8MeO33cZoaYweuImJB7ADJUaZyV24bvN8y5HnYkBsylSHf
	 sdH+xK/dtD1zrjBl+O52rmNZhd37mTf4ROOlUC1Pg0avrvUjgsyLwpxGxcwMPOQzAkHwl
	 LqAzu1wkg847jVrRSzFeobmPkwIsXmU4r7Y8gUycnRBaEvEy1YqKQLKJ/Hfc6vdTMw1re
	 8ij6H52Ic1hmH+bOYXF2OtbvL5xcA0MFthP5o2P9BfCX58wb6vKKaIndSCW3dks+wvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sBs8kME2s2Wd7nFiGIKvREilSezoxGIDF2NLXT3YWFs=;
	b=OPT+TeU5CGl4nmcT0yBZZ9/T6wtGV5Qfn5SZoSV/iywUzhquH8G4i96r493iBMrExoTR
	 uv0XjjksztKlsAMaOn8wK8G0Jxj0djOYrFElnxzzCdnFRtxav/YAJa+uZdrqsQ4TQfhvz
	 AvrE7qqplytO7rYYnEqNLJQ0s7J9TutWSeGScbfZE1MSkBXbM3M9gFahjQUVBnLv1DzEe
	 szEiaMgr05Tv2ZIzfIwjtupXjXgo2wvCKAlV33e9fm3/gwvEWIJlTx/ZzY37N0hfHS49I
	 JNTUE7/L1WRdUn6KiG8SLdhnlxtvD5yIeOeDl12jYj0TMWYKAOWCgoAhLQSZHicydEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="P3Lf/482";
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD35606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DD35606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P3Lf/482
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3282db206d3so539535eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:01:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045291; x=1798650091; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sBs8kME2s2Wd7nFiGIKvREilSezoxGIDF2NLXT3YWFs=;
        b=P3Lf/4822kPaPHSJ4+YLQ1Dv7AXTW9eaDQxjyZ/xpCG4y4kq+p3xgpHplbtXtL1DCL
         XcLuduY9tJyd5SLOC4IQZinVE7cQ0vdphw5d70FObNSEc2vPiyAJzWs/OPmh067FMXxc
         41D13KxjzC6AFgNJF9aRjgNtpp+96Z6G7w1eVIDGeP0pog6aQpWGL/PoUDn2dkMrB0ES
         Ik/BmF9COrB/NRlYOqmzp/7fA1vQziF1Q9v/ghFytUFOjWP5ES6Zs/ExZIN3SBljspvu
         Xw3zQ4pkvXuwEYB5sJpPzhZ5Jgfgqb98GbbZACWaInbCjE2vnbzHuPcF1EI0RlRUGReJ
         v/Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045291; x=1798650091;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sBs8kME2s2Wd7nFiGIKvREilSezoxGIDF2NLXT3YWFs=;
        b=afaMznHYsqdfCzjdLfAujEGUxEFZs5kOZiYk6P+Ue+SE47Rgm1PCoFRowrDsY/oG7q
         ehAA9B/ecMirmIxpGup+XlRamp7vbCnIHZ4LIeXeE1nVGpRxoN9ZV8KsWvbl8SA7S8MR
         cyRIYjWnMgatfgaUEtr7pDTbX8k/nj9ynRXC87OzcNTO/raIXtTe1rsPaX35Z3hd3Glq
         vp3oSjyG5UNW1/cfaciSFUbQy+Js5324u/0jj0HCR5abEBwbcwHX9jMqvvxDjtCBrULX
         6v8fisnq7nJxxtp7Xe0t9nlyIHYQ/r+IK1ifUsvClGq3Piebe9zCTPEm+KuDrQpenuwj
         1K4A==
X-Forwarded-Encrypted: i=1; AL+hErFJhtMlMk491eNkBMU1KgIPNKTlALWdnPOgyjSyBZg5gEEwUWUQUuSuVIMCsvv/xEr9socLZAEl2pewUsw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFy7UfeZOmJmDvN6irkY9/YFt+tQFLroyT+rNxbPrqyB47v03WN
	/lWs4ELKJPi3uGO+v1bCiSpkztBQzBA+hhLn0hiYxL3kZ6Mpzfv30plT
X-Gm-Gg: AZFdTZcpVnzZxXuIDG0EKX5yTk9rjiHE+cyrQo7D720q1FVTXX2SRQAZUpW5hk+AK7S
	kk3UH16PuH6ngaCMt9FRO83PnXM6nh5vSrHKpMA/P8+oofwurr+yKpIFRy1u+DG4lguvfqiJugq
	LW//DAh+2HKmNRg0RYTV/Lj75MdhRtoO9/gOsKvk2qIkTLnEwTmgsOECUT1g2PfrBVfluY12O4Y
	Pc/eSZZ92QyP4NoY9femlf2/i6mTpQsd73UX0FEG0w5VWnE7A155zHEuUrCBWUYhr6hBbScIrzX
	2flldsDtVZXb8gX39AoYjSGLHzjlZhDNISvVGe4DQ69iSUJLuKu7vPI0uBtm9gqTsdn0QWbFGPN
	/9hAwDqk8wCcfjUokarZnQY/HKbDklfEUINv1fwmee/7TAKNi57D2Q5jbaFRCb1UBPZQrx7fhEr
	iXpFezWjheM28N6I8/74Z2u4DfUYTagUiRwGFa7QWLRC54MhWt2viM98p7BQeMLDpgDjCAjpWdN
	Nl4Spm/uPPc2P72NW0sKWqT2sb8oIJ2C3Iu4Pu8deuGuGaz/jY49nnqeVObNSm0uwggiC3qSJCa
	9IDTWov4qzJHVC3S4WFH5TYnCrILQus5PkXsqZEWJiuExCr73QBxPK9fW390PNlW7YbP9VQwL/f
	yxdd48BjET148zX2+3mUDUCl4QtnuG9XM3juh
X-Received: by 2002:a05:7300:f691:b0:38a:b193:6151 with SMTP id 5a478bee46e88-38b278cf5bemr9031753eec.9.1798045290833;
        Wed, 23 Dec 2026 09:01:30 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm41661665c88.15.2026.12.23.09.01.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:01:30 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	ntfs@lists.linux.dev
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ntfs: check attribute header length before reading length
Date: Thu, 24 Dec 2026 01:01:26 +0800
Message-ID: <20261223170126.73790-1-zhuruofan.zrf@alibaba-inc.com>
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

do_next_attr_loop() only verifies that four bytes remain before reading
a->type, then unconditionally reads a->length at offset 4.  A malformed
attribute record with only four bytes left before bytes_in_use reaches
past the end of the resident MFT record and triggers a slab-out-of-bounds
read in ntfs_attr_lookup().

Require the full fixed attribute header (type and length) before reading
a->length, while keeping the existing early AT_END handling.

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/ntfs/attrib.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 6ab27cc..97840cc 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -1469,6 +1469,9 @@ do_next_attr_loop:
 		if (mft_free_len >= sizeof(a->type) && a->type == AT_END)
 			continue;
 
+		if (mft_free_len < sizeof(a->type) + sizeof(a->length))
+			break;
+
 		attr_len = le32_to_cpu(a->length);
 		if (!attr_len ||
 		    attr_len < offsetof(struct attr_record, data.resident.reserved) +
-- 
2.50.1 (Apple Git-155)

