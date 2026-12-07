Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652801;
	b=aT0XgjiLFGgvTY48+AGUvkEbs40gvIP6R4wQu6a087523NCdHuG5yBDsLGWCv6Gx7a8g
	 OHt5/njnckUNVxCWHs/6HAxMdraZPzW/Wjw1053j4o5FUtab17n8riBzFnJ15NwNhZUsi
	 eQlbCG8rS32w9lZwJ54xeT5xLRa0XRKWVoaUalJfYe4gORl/6C9n/qcU0nu8tcSW3kEdC
	 8qXw0o0t4AkfKbe++aW4Gh+Uo9Ldbdzh4FG6UM1V87Ad8XxjCMtSjsXs2uCuOi5jcLlKT
	 8Vf3CR5YZ67SH18krD/y2jw+G0TLLrNA9pgUT7Q7WYYjG6wZLDcl1NOyB7f21w9+ylA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=/FuvS2V7oc0914++UjPkFrzeqJSvgXf0BxErVIc+Des=;
	b=pZOFfzpF+IaSZMccmz94wo5oFYibyi2wYifX0zUVwRtrp2JDQ+EaMB9169+p+o+K14ow
	 AErCJzashmIW4OI16YVFNPQ9TfkhYgrQHHew2U3CZ9VjasknSFoNgzJtAHr23Iw+3fJTs
	 SkkFtEo6aPG/BqaHFPsOmP2MMTge0jt9D+hvGM6l9Bi1bAsSkbCxPaFZPpmoj14TPYJph
	 m0Yrt6gdxwYX+y4Fo/c7LuHdNlGCKC5q9AMD7MQSUVDQ7rbpCnnYRTnXlmQICpLLWoMx6
	 6gVPN+58tB4siashk7FqBcPm5JhjuLM0Fvj9UGH81Ox/lXkO2CIgAxRvA1mw06iOnEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jprusakowski.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S+GnAoUU;
	arc=none smtp.remote-ip=209.85.128.71
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 803FD606A32D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:13:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 803FD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jprusakowski.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S+GnAoUU
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a0284121c6so37252805e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:13:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796652800; x=1797257600; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/FuvS2V7oc0914++UjPkFrzeqJSvgXf0BxErVIc+Des=;
        b=S+GnAoUUjzBvn4iKQ2azWHOHk5YdbP63QaQY/9Xuyb/A/kwaeQMODOQPm+Hi19q+AD
         y3EBND/dPtRGewdkCyZiSxoWGMLKnUtverCdxAyEhKP/qRR0AweLxbbr8jzLgPQfG2mg
         Y67pRQ7/5kFTVUeT65hqlAJB+9xMta0EsrEDFdLZqIaXdj9IM8KOgc9LYK6o3qtecB7Y
         3rLvJU9h9qy73HEqzQ/UgbAkRMRnim17tv5gF0NDBrxFDaBQrQDakgK8cIUnmTxdDAQF
         aYSolGSmBWjjwmfJIU8nFrKn8vQhdoJ2/UEEBHd0P18S7g5PFwXDdnU6D/LHLjU3XxFP
         ppRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652800; x=1797257600;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/FuvS2V7oc0914++UjPkFrzeqJSvgXf0BxErVIc+Des=;
        b=J6lTG0qIV5+BXPO8cc1WHMP/2xKebd5MLW32/UdOyL87IjFI1D2t0PcfIw+xmA57Lc
         2S+mkkRW5gX0u3UbrA6vmBa2DKT1JloPzL8tjkZWjCozy2jrVTQ+hjdupMwhp/1Qumih
         +GZBb/qg48hZN5bpyuDHyNNLhVm80xYmj8OaJZxneo16bgHuwTNgqt1crPuLzDR/F7l3
         zpLFduMuIRBlthh4uKErR09KfZRQNSy+5eDBJMnFLndMhU72iyj6Kgdoy6tCy37PufsN
         7iKsez1sEW1KWNS278oK7c1MB1s42tODds0w2tC5ZGouORGK8xAShAH86JF5K0R0BJ0A
         zerw==
X-Forwarded-Encrypted: i=1; AL+hErErLbk/yaWKiRioQzS1SB1ar/JHo1jybeocizfcUurnw+UQV/rO8yp/EnaoUuIDHZXqM1Z2mU1GTLBPdqU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9OBkqi5Vo18sbe5WuLwvRqWIImQ2nTUCzB3+voDSUoo1ds+6q6
	zA4cqlCBrI314mtOH2cnk3bB7PJB3CY/cSTbNBAxhk3hH9ypfjCQqZrz310F3T5vRSnCHW3j8rt
	9NG07VTNQCQtk4ZiYgehZv/Mf+sX1sw==
X-Received: from wmjl3.prod.google.com ([2002:a7b:c343:0:b0:4bb:76bb:3497])
 (user=jprusakowski job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:1988:b0:4bb:fb6e:bb1a with SMTP id 5b1f17b1804b1-4bbfb6ebb72mr88757025e9.24.1796652798242;
 Mon, 07 Dec 2026 06:13:18 -0800 (PST)
Date: Mon,  7 Dec 2026 14:12:56 +0000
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
Message-ID: <20261207141258.4085122-4-jprusakowski@google.com>
Subject: [PATCH 3/5] f2fs: keep old block address when out-of-place write
 fails to allocate
From: Jan Prusakowski <jprusakowski@google.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
Cc: Eric Biggers <ebiggers@google.com>, Daeho Jeong <daehojeong@google.com>, 
	Hans Holmberg <hans.holmberg@wdc.com>, Yonggil Song <yonggil.song@samsung.com>, 
	linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

If f2fs_allocate_data_block() fails, do_write_block() ends writeback of
the folio without submitting it and f2fs_allocate_data_block() sets
fio->new_blkaddr to NULL_ADDR. f2fs_outplace_write_data() then still
calls f2fs_update_data_blkaddr() with that address, which replaces the
old (or reserved NEW_ADDR) block address in the dnode with NULL_ADDR.
The block stays accounted in i_blocks and valid_block_count, so the
in-memory metadata becomes inconsistent and the old data becomes
unreachable.

Only update the dnode when the write was actually submitted.

Allocation only fails after the checkpoint has been stopped with
CP_ERROR_FLAG, so this does not reach the disk, but it keeps the
in-memory state consistent for later reads.

Fixes: 7d009e048d7c ("f2fs: fix to handle segment allocation failure correctly")
Assisted-by: LLM
Signed-off-by: Jan Prusakowski <jprusakowski@google.com>
---
 fs/f2fs/segment.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/segment.c b/fs/f2fs/segment.c
index 84fa9b95de82..60b5316d40e2 100644
--- a/fs/f2fs/segment.c
+++ b/fs/f2fs/segment.c
@@ -4276,7 +4276,12 @@ void f2fs_outplace_write_data(struct dnode_of_data *dn,
 		f2fs_update_age_extent_cache(dn);
 	set_summary(&sum, dn->nid, dn->ofs_in_node, fio->version);
 	do_write_block(&sum, fio);
-	f2fs_update_data_blkaddr(dn, fio->new_blkaddr);
+	/*
+	 * If block allocation failed, fio->new_blkaddr is NULL_ADDR and the
+	 * folio was not submitted, so keep the old block address in the dnode.
+	 */
+	if (likely(fio->submitted))
+		f2fs_update_data_blkaddr(dn, fio->new_blkaddr);
 
 	f2fs_update_iostat(sbi, dn->inode, fio->io_type,
 					F2FS_BLKSIZE(sbi));
-- 
2.56.1.915.g69d5ec7298-goog

