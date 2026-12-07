Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652799;
	b=iO9TX9H05e0UzmisgbrJVkqrduSyNok2/ASEwhfyAVYcFzSp5/3TJ1t2M273ywtqX6C4
	 aMMADghbf4GOREoVKu4BiYpb0Rea72FfGMOYvQS3a3oURQi6eYKHuS32i4XmFWo/wYKAt
	 MszCC9r0zAzb2xzLef1stP+itYGZ98gM/8WitmtjFqQyokCfZWd9rG/+f15amRq4yyuGi
	 jLojqlFWui3eLdjL766Otscqo6xFhXR3pKk9AhMwz/ee2KZF5BZJ13RHzGIND1+2YFf/R
	 cYJasViFmjCCFVEhoRfKPECtC7OXQNeETK418zDrbLOYBLV2Kv8wIOf76QF/taxcPYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Tp/a26TASq2Yi1k4ebrEP9YzqgyiVyrnlyY1WCGohz0=;
	b=lScT8VCsCAq1Hw/L/x9Kwg7PepY2Q51YpRUUghLHZDmEeVLvndm/tMkbA10ZAz6VBf+P
	 lv4dAZ6PhkmWJFSqyBIIOWcerm80FWUPIOnbUgZT4ffDlAcAUbl+CuAAIn3O2wIBW105R
	 lLSzdgPNlgQkuzgFDvKSjPw7IsTAlvDQVS0z1UwspkRz1VU02ETPUbUvBCUXMjKhYq90t
	 uyYNU1CSLl44JcVjNJ1RUUWyTzoQanral5USkgGHNbRG1CPDOTRMkN2KntlFzd34k0k5b
	 yX3A9sJpoYG9croZ8bZZynpIiDy3IP8Xl70DxapfYXofemLb625KCekiiveYDknjOTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jprusakowski.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Uj/Zxhc2";
	arc=none smtp.remote-ip=209.85.208.72
Received: from mail-ed1-f72.google.com (mail-ed1-f72.google.com [209.85.208.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF661606A335
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:13:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF661606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jprusakowski.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Uj/Zxhc2
Received: by mail-ed1-f72.google.com with SMTP id 4fb4d7f45d1cf-6babdbe05e8so2708346a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:13:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796652797; x=1797257597; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tp/a26TASq2Yi1k4ebrEP9YzqgyiVyrnlyY1WCGohz0=;
        b=Uj/Zxhc26DcY8xcJgIAGWwKysCibSHcW7vyUdj3bgH7B6MdFtL+kkf3GW7C5KUs936
         LvVyzkY4Ohr9xuJ8DYwomdCUlkvGTtjB7JY40OaTdHifZtandf87PJV/Rh3lkAcDAOIN
         CvLok3lw1IcaAOGb/DMxn1QJ0m1X2mIaT+mk2bBSRhhkIcCw+E2m2YdzqhLndG3IX2JD
         v2X9/gcrQ9G3Kj+O5AbkRxuv1Nt4CQKwe62+ZPotLfLp6bHJir29zcvtx2qiqOq0RleS
         PRjSe38GBI0zaATN+IVMNDOAVGj9JeU6fyjW6sFwoCFuxuI+vqKU1ajvIJAHFAXvSosO
         EPTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652797; x=1797257597;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tp/a26TASq2Yi1k4ebrEP9YzqgyiVyrnlyY1WCGohz0=;
        b=apewzitFbZFIuX4xACe0E6c/2HtLACKoTnQick/qVkBFHRPFhQrd24q2f0IyaKrVQ+
         9WLrPw+0sqBIhiV6S8tuveS5ex3NAwmR7mZz6QIZsPhKT8d3hq31Ne5fl1VDJblMmxYm
         xNKdqdAyrtW/c4LQV1MbuSS8i6eOTrdfP+gjGhvKvgBMjNQNy8p7u84mEZeZxru7Rcrz
         3Jat9HYjn6Eh2egWwPSWC5vTGIUXI4vVLWNE4M3f3SwPW9X3Z5A3FAlGrjuewrYZjjyK
         OhCRvAwxfJXcOnf1Zt+9OJXd2zKYrM2zpgdUESFH1vfChhTzCSh/66f9OQ6M8taHA4Jk
         i1XA==
X-Forwarded-Encrypted: i=1; AL+hErEd8UJEU0UL9DPkajNPUB8gcBI9PNqU97G46cq92qLxdVYTahDFeJe4sSazxOh4yXc9uNnB1sdJ+vL8BSM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEA06Ivc7rlTA/OYyEmBFA92Pe4PhNGTwnkfJel8q/yw9neu5yw
	KcELIyqwZ3iyUnt3+CeQU/0DzZeU7QWg7CltFv3nA3AbevMjbdJ37GRO3U28J5itjOP/ePUPLAo
	3IsRlMkXaKII3J/9vsBPOTt8Ev7zm3w==
X-Received: from edcpr28.prod.google.com ([2002:a05:6402:c1dc:b0:6bb:6f5:e7d8])
 (user=jprusakowski job=prod-delivery.src-stubby-dispatcher) by
 2002:aa7:c710:0:b0:6b8:854:da16 with SMTP id 4fb4d7f45d1cf-6bcc0c4f18cmr3945755a12.18.1796652797225;
 Mon, 07 Dec 2026 06:13:17 -0800 (PST)
Date: Mon,  7 Dec 2026 14:12:55 +0000
In-Reply-To: <20261207141258.4085122-1-jprusakowski@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207141258.4085122-1-jprusakowski@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207141258.4085122-3-jprusakowski@google.com>
Subject: [PATCH 2/5] f2fs: compress: abort on read error in prepare_compress_overwrite()
From: Jan Prusakowski <jprusakowski@google.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
Cc: Eric Biggers <ebiggers@google.com>, Daeho Jeong <daehojeong@google.com>, 
	Hans Holmberg <hans.holmberg@wdc.com>, Yonggil Song <yonggil.song@samsung.com>, 
	linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

prepare_compress_overwrite() reads the existing pages of a compressed
cluster before they are partially overwritten. If a folio is still not
uptodate after the read, the function releases everything and restarts
from the beginning.

When the read failed because of a persistent device I/O error (e.g.
dm-error in generic/250 and generic/252), every retry fails the same
way. Commit 3147ee567dd9 ("f2fs: fix potential deadloop in
prepare_compress_overwrite()") bounded this loop with
f2fs_handle_page_eio(), so after MAX_RETRY_PAGE_EIO attempts checkpoint
is stopped with STOP_CP_REASON_READ_DATA. As a result, a read error in a
single data cluster shuts down the whole filesystem instead of failing
the write with -EIO.

Return -EIO as soon as a folio is found not uptodate. Keep calling
f2fs_handle_page_eio(), so that repeated failures on the same page
across calls (e.g. from background writeback) still stop checkpoint as
before. Both callers already handle errors: f2fs_write_begin() fails the
write, and f2fs_write_cache_pages() stops writeback of the inode and
returns the error, leaving the pages dirty.

A folio that disappeared because of truncation (filemap_lock_folio()
fails) still restarts via release_and_retry, which is now a separate
error path after the success return.

While at it, unlock the folios in cc->rpages before dropping our
references to them in both error paths, so that a folio is never
touched after its reference is released, and drop the check of ret
before the success return, which is always true at that point.

Fixes: 4c8ff7095bef ("f2fs: support data compression")
Assisted-by: LLM
Signed-off-by: Jan Prusakowski <jprusakowski@google.com>
---
 fs/f2fs/compress.c | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/fs/f2fs/compress.c b/fs/f2fs/compress.c
index ecaabc19a98c..d7839bfd87fe 100644
--- a/fs/f2fs/compress.c
+++ b/fs/f2fs/compress.c
@@ -1287,23 +1287,27 @@ static int prepare_compress_overwrite(struct compress_ctx *cc,
 
 		if (!folio_test_uptodate(folio)) {
 			f2fs_handle_page_eio(sbi, folio->index, DATA);
-release_and_retry:
-			f2fs_put_rpages(cc);
+			ret = -EIO;
+			/* folio i has been added to cc->rpages as well */
 			f2fs_unlock_rpages(cc, i + 1);
-			f2fs_destroy_compress_ctx(cc, true);
-			goto retry;
+			goto put_pages;
 		}
 	}
 
-	if (likely(!ret)) {
-		*fsdata = cc->rpages;
-		*pagep = cc->rpages[offset_in_cluster(cc, lblk)];
-		return cc->cluster_size;
-	}
+	*fsdata = cc->rpages;
+	*pagep = cc->rpages[offset_in_cluster(cc, lblk)];
+	return cc->cluster_size;
 
-unlock_pages:
+release_and_retry:
+	f2fs_unlock_rpages(cc, i);
 	f2fs_put_rpages(cc);
+	f2fs_destroy_compress_ctx(cc, true);
+	goto retry;
+
+unlock_pages:
 	f2fs_unlock_rpages(cc, i);
+put_pages:
+	f2fs_put_rpages(cc);
 	f2fs_destroy_compress_ctx(cc, true);
 out:
 	return ret;
-- 
2.56.1.915.g69d5ec7298-goog

