Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798861404;
	b=SztuIMaRbLkphzjuW3KUL4nJFkgO/L0GE+27bve4HrkQ062tXOAHhdj8BhP65axwQEXP
	 cLG1NCKxfZnRDYV36k3DfSyToURxEFP1/HLD8lZozQVTc74gEMeH2Rmd/vXl4g1qlSME/
	 5Wy90wvB28Ns6jqZxEa2rKsBcZjbLogAz8vNe4PfX09iCV4UsumQx+HWb4Q3df+mzCmrY
	 S9hS20z1Ytks1P9rx4EdleRBy74lJpC5ummmsmgZKHuGIHb7U286ADX3iHxTr0+gMdvEx
	 VbC//iBnHg9cXRxfqqqwK6IwRHVyPRkXNXT6I+Sg7ZLIX/1Pv3uT5//zgcDzCbAkGlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798861404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=nsGqWK4MvXmAtu/B/zdw2dru3OtkSThcTnFFRua/7bs=;
	b=lNbGLT/8eb4a6ow51uXQH856k9ZTp740Q+Pfx7fE4yNu8WNODw9Mz7zyCkDxlDc+f960
	 JG8sCcjfoym8y0ppWKK4tmoYAnpFIZxb4v5n1E0FYBQLJis7MFMWdSJYBctjzeSdVhVQd
	 qOPQYuEAHN89/qP0t425yMZ5M9sQ0OXyqC1R7lSld9UInUNooUmbx3BoMgUtCIq1v/sSF
	 PGn9VyOwRrv6nYvOz8mxi8VO91O9ie+kYxvX0T9JnNhWQEvzOtcEC10R6Vog4GF1/g7Kd
	 +7tSItqNtpIjFG3kiE4ussacOTCZ12FizZID4RA9yXzbwfXpQssXC8J6/fu5Nw/w0fw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FwIsJMZj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.42
Received: from mail-vs1-f42.google.com (mail-vs1-f42.google.com [209.85.217.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E110A606A68B
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 03:43:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E110A606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FwIsJMZj
Received: by mail-vs1-f42.google.com with SMTP id ada2fe7eead31-7db2122e74dso4806605137.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 19:43:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798861403; cv=none;
        d=google.com; s=arc-20260327;
        b=QPxsHT3bjB3xCHJkb622Asy8fUIXdolqrxaZsrCjofWow8erYzuoVbRMz4VkGbekhP
         O0p1dmfLKAvRtG2AfP+EcdeE25Shv3FAnAjDSSY4adFrLxhOTsxS/zFF71/ANfyWOEM7
         JZcC8fddERK9HYFmXajO7kJjfuwn4p52UW46qldsKBS51S3sowb5T5sdGqM0yTUZvKDW
         VEIZDKU4qvzZCWOfI/XlK7v4FJhnWxUZa3XZByBMjVaY8Rfnx+lAJcY47w+bG9UxNNls
         zwNOnQrOLWPUPp+UXnhXbicse9QFnmx/AfzJ9kuiAMnQX8JDnmp0VX1Oi3+Zb6TmVbCz
         2MqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=nsGqWK4MvXmAtu/B/zdw2dru3OtkSThcTnFFRua/7bs=;
        fh=16x+OGJicEMhWS8eaxe2CrE+cmD4jwDq3iTLQuferHY=;
        b=rwaj0Af/mWBdDYNV7+wW79gBVXLgXMBdTRd+TqshZ6NzOy1U7PMJgFbsPPqJcka19b
         Ccit5S8RhHbQNoJ1H58rZB1nWo1cXVwrcZzXYwgLqvCnuemCKQD5VEhUW7NOcr7pvrG/
         lZ0bWodkYJK+xA6QiuysxaqkCNtyctplmpNxnFA4o/VHb+xi8C17BSVoqDADgai6sWXu
         E14IkkNn7jUks5eHBbUPXYB5NScTH0P+FZqAMWt21uNk+s13xFWzrNkZKl6wvSWXFzdF
         oxdNpwIKdos7H6GlybPi1r/dQrcqFr/EgkqrZ40iu0ynxw1W+4TZTEUKGowLWjiyWSep
         lp4A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798861403; x=1799466203; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nsGqWK4MvXmAtu/B/zdw2dru3OtkSThcTnFFRua/7bs=;
        b=FwIsJMZjxm87jDkpNJK6hInDuVGxYGVNfge7ohwPJuOX9vvgyj3hlh+TOQEUWWyu8r
         B2JrKFw8YWmRMjBEVf1v9MWFgicXVgUTKEwpplikzSeK3L2nlohmkRokkISgYTRj9D8B
         u8G7O8vr7WR2qw1cF2cQoLZ459GnIs/mI5NO+bKhVvURisC8b7xm+9yns48Y9d9zMBNB
         5Lv8T3QoGYXryP2BcR5iexxlR8fVT6Lqyf6HO1agiSqGsrOWhWGslse6q/I3pidKETa4
         ow7GQgAkDZo1qxrh/jj4J+uqK3L8RS4+JZGXFE5HRMHKOG1rrQLsOBOhwbr679hmzahT
         Co5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798861403; x=1799466203;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nsGqWK4MvXmAtu/B/zdw2dru3OtkSThcTnFFRua/7bs=;
        b=NdNYPtWooO/1SXu/gLbk7Rn2DOwuj2j66//dJi/X7d/Z2CLcXadv9OWNL0Fa5BJBaM
         RGuksW3CkuE8lfNEB3Uxg4bJxoOasuHSF7GDFtjoBdnqS5DS5lmet7smLv85Sxhn2vaV
         KxXKoiQG3YUBp5YSsCsKbIL86gjt3xnEAphOjqtTv7Gd2xjqhn8QvzmK65lNwDwb0Vsy
         7H9j/2QXyObkvlxk8TMSVKXBNy4dEjnJK0cj6OFI1BT3gY5wQ+9Zlbv2XMLRdLhD1Y8e
         Az9Doss9bp62zlPeapGQo9W6gNwvA+Hz3JKPscgIg+z+3UKJtqQTOsl2IW7cREE5ZZiU
         N1Qw==
X-Forwarded-Encrypted: i=1; AL+hErHx9TCwcU/bCrCsnJXZ/rmPZSl+BFeeAKomdcfZs0CsgJoE3yu1Hz8Ko2kd4GQb1VuLs8sXi24fXNgv4cM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtu5xvc8Me+2fU6tHbOU6mrncgIykHvu6eJbU/6UPVqpxtdUH5
	CPxFhaUd7iwkp/XsI2+sZjtGgWad8e3+FZsORR49by+8W3w9db4Bwc2R9Yo1OmsaQxaEt/14rPe
	dVyJ7CdqL4xtyXnGIgDwbN47IASVNduk=
X-Gm-Gg: AZFdTZcIW1ulkI9FD4Wdi39PJAbUZddPLn6lIPZ+RC7f75zHAlL1L323shy+OLb2JTB
	tTGcw0+CTdTT1zbGgeGppIjt28x7CtNP/v0/fosbiz30D//NMbIH/y1vxA70UT2DnPy7PYxij/L
	wMUnjITR3KnjVG4unAQveE2lorNE10PpjrL7TqmQMhGdsExlBV5hr0Z2MCxp+UdDHbLsRokigji
	UHgHMPflVEvW6+Jtu/HOtQw58nycRFWjlYp5iKCDC3EzPSN6PPelUH1b5iENk0NkBUflPIafpiL
	CFeK9zMOJbvN/ZNYzu1pXM1HZNcI39nQjSBqczDJsvRMV99tN87ad4EGjWs9t+ISlxqu+G9au99
	IG9tOJ1oF060epejxNe3v900TfSc/2v8DfudJ/4QDVzeF6PnfJ6rkj8SC3+4=
X-Received: by 2002:a05:6102:54a0:b0:7dd:884e:452 with SMTP id
 ada2fe7eead31-7ddbfe664c5mr10662225137.5.1798861402952; Fri, 01 Jan 2027
 19:43:22 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 1 Jan 2027 19:43:22 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Lorem CDMX <ftruncev@gmail.com>
Date: Fri, 1 Jan 2027 19:43:22 -0800
X-Gm-Features: Aa3M54px0_QpSKjlb41CRKxTb1GheAJ0W56dwupKFeSVGJfeTLggzVy3NeO1TZE
Message-ID: <CAMNKhA52En8B4JgkoOedVBc7OomCJYOaED2OmfSNEjJrsbJPOQ@mail.gmail.com>
Subject: [PATCH] btrfs: tree-log: avoid O(n^2) ordered extent scan in log_extent_csums()
To: dsterba@suse.com, fdmanana@suse.com
Cc: clm@fb.com, josef@toxicpanda.com, linux-btrfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Fedor Truntsev <ftruncev@gmail.com>

On the fast-fsync path, btrfs_get_ordered_extents_for_logging() builds
ctx->ordered_extents from inode->ordered_tree in strictly ascending,
non-overlapping file_offset order, and btrfs_log_changed_extents() sorts
the collected extent_maps (up to SZ_16K) in ascending em->start order
via list_sort(..., extent_cmp).

Despite both lists being sorted in ascending file-offset order,
log_extent_csums() restarts list_for_each_entry() from the head of
ctx->ordered_extents for every extent_map, resulting in O(N * M)
traversal when many ordered extents are pending during fast fsync.

Maintain a two-pointer cursor across calls from
btrfs_log_changed_extents() -> log_one_extent() -> log_extent_csums(),
advancing the cursor past entries with ordered_end <= em->start so each
ordered extent is skipped at most once (O(N + M) total). Entries
spanning past em_end remain at the cursor for subsequent extent_maps,
and ctx->ordered_extents itself is left intact for post-loop cleanup.

Compiled with W=1 (0 warnings) and boot-tested on Linux 7.4.0 x86_64 KVM
with Btrfs fast-fsync stress tests and CONFIG_PROVE_LOCKING=y (0
warnings).

Signed-off-by: Fedor Truntsev <ftruncev@gmail.com>
---
 fs/btrfs/tree-log.c | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/fs/btrfs/tree-log.c b/fs/btrfs/tree-log.c
index a27fbee..0fd77a9 100644
--- a/fs/btrfs/tree-log.c
+++ b/fs/btrfs/tree-log.c
@@ -5090,7 +5090,8 @@ static int log_csums_from_ordered_extent(struct
btrfs_trans_handle *trans,
 static int log_extent_csums(struct btrfs_trans_handle *trans,
 			    struct btrfs_inode *inode,
 			    const struct extent_map *em,
-			    struct btrfs_log_ctx *ctx)
+			    struct btrfs_log_ctx *ctx,
+			    struct list_head **ordered_cur)
 {
 	struct btrfs_ordered_extent *ordered;
 	const u64 em_end = btrfs_extent_map_end(em);
@@ -5105,12 +5106,19 @@ static int log_extent_csums(struct
btrfs_trans_handle *trans,
 	    em->disk_bytenr == EXTENT_MAP_HOLE)
 		return 0;

-	list_for_each_entry(ordered, &ctx->ordered_extents, log_list) {
+	if (*ordered_cur == &ctx->ordered_extents)
+		goto out_csum_root;
+
+	ordered = list_entry(*ordered_cur, struct btrfs_ordered_extent,
+			     log_list);
+	list_for_each_entry_from(ordered, &ctx->ordered_extents, log_list) {
 		const u64 ordered_end = ordered->file_offset + ordered->num_bytes;
 		int ret;

-		if (ordered_end <= mod_start)
+		if (ordered_end <= em->start) {
+			*ordered_cur = ordered->log_list.next;
 			continue;
+		}
 		if (em_end <= ordered->file_offset)
 			break;

@@ -5144,6 +5152,7 @@ static int log_extent_csums(struct
btrfs_trans_handle *trans,
 		mod_start = ordered_end;
 	}

+out_csum_root:
 	/* If we're compressed we have to save the entire range of csums. */
 	if (btrfs_extent_map_is_compressed(em)) {
 		ASSERT(mod_start == em->start);
@@ -5161,7 +5170,8 @@ static int log_one_extent(struct
btrfs_trans_handle *trans,
 			  struct btrfs_inode *inode,
 			  const struct extent_map *em,
 			  struct btrfs_path *path,
-			  struct btrfs_log_ctx *ctx)
+			  struct btrfs_log_ctx *ctx,
+			  struct list_head **ordered_cur)
 {
 	struct btrfs_drop_extents_args drop_args = { 0 };
 	struct btrfs_root *log = inode->root->log_root;
@@ -5198,7 +5208,7 @@ static int log_one_extent(struct
btrfs_trans_handle *trans,
 	btrfs_set_stack_file_extent_ram_bytes(&fi, em->ram_bytes);
 	btrfs_set_stack_file_extent_compression(&fi, compress_type);

-	ret = log_extent_csums(trans, inode, em, ctx);
+	ret = log_extent_csums(trans, inode, em, ctx, ordered_cur);
 	if (ret)
 		return ret;

@@ -5387,6 +5397,7 @@ static int btrfs_log_changed_extents(struct
btrfs_trans_handle *trans,
 {
 	struct btrfs_ordered_extent *ordered;
 	struct btrfs_ordered_extent *tmp;
+	struct list_head *ordered_cur = ctx->ordered_extents.next;
 	struct extent_map *em, *n;
 	LIST_HEAD(extents);
 	struct extent_map_tree *tree = &inode->extent_tree;
@@ -5442,7 +5453,7 @@ process:

 		write_unlock(&tree->lock);

-		ret = log_one_extent(trans, inode, em, path, ctx);
+		ret = log_one_extent(trans, inode, em, path, ctx, &ordered_cur);
 		write_lock(&tree->lock);
 		btrfs_clear_em_logging(inode, em);
 		btrfs_free_extent_map(em);
-- 
2.54.0 (Apple Git-157)
