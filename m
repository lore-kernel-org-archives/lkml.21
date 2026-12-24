Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108425;
	b=xSQ4j2ZTKJLSnxiF2tEWczkuIXUMJfwQkXG2G02LeQxogdg0uWz5NkB68gfl6oEL3FQL
	 X0hHiJSNe9I8TqcgcXeZfUmzO8Mg0jU4JWPr4q4ECrf+lCl/igsUlx0VIYbQwTBY6ZG2h
	 2NkTRVFvo6A/RTt7xcAapyR7gYI3h6nHevhaMya6zaBizSJKXSv9v+GHhvnGOY2AsKERL
	 l5M2IJMsfTa0NFdap456Di4RqQ6SQePVs4Oe2jLW7so6Mwbr4/5xt6aL6ZNtEEsl4rX5T
	 OsyhDuh8Br8qMkdEdDVYjXjNxkTcK+T3z+mmQNjXafRENre1SheUvy/Lzd2mUNKB5JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Chs4qq6K2uvT3ABVQpaIKB2whdVFFdo6qtGQGRbg3ko=;
	b=JLA7HBWII9bg2yIUXEm6lciIyxplfi0W74FEIB9bMU3BKeXjlw1eqVraa0/UZuNsBA8S
	 i6OY4Wfc/LtJM0E3Ww7/B7dscPvye6ReEUHDpotZ9fetVlYoGgo22u09uMilWutTsSTTN
	 kYXFZdCqXU3hufHgs3hDUw2ej8eExpLuEQD3nILLTUkrlgvXTcB2GCMLQfRmMSR1OMtYR
	 PXsO+C3+XxKzZGs0GYpcLas/9Gvyhw6ooltDQv4Rez2E1WT7Jevpwsz/mGbPXF2dPKmcz
	 SbaWXhM8e6MDGoIU0r7spb1B9U+7YoE+5eSvdhMP9c0nY2pvNBXyBfq8gF0viDUxNEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="v7sAI/G6";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D6F1606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:33:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D6F1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v7sAI/G6
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38af265f23cso5391183eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:33:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798108424; x=1798713224; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Chs4qq6K2uvT3ABVQpaIKB2whdVFFdo6qtGQGRbg3ko=;
        b=v7sAI/G6ovszd8jowtkWqmMAjfNjdUSBdPeYfVAokjzGVYmYsk8V9BC1ewxoQwo2mp
         UqUDDpzg0AAIFKYOdt3oEkXSusfDHMzifs7/nOeEY40L/uy8W9yyXJMZ5jBtpD9r7Pov
         GoNMC43O6Oej0PUcOAeQ5b3SATYvIA202Od0828/mckApwp9OVw8YLvm8uJaRqQ3s+ZX
         QVVsB2ymXPa1Xq82i25NJrBz5vlY6/YVljiKW+JVs51v3+gzNpvTwKirnzOU8e4tCCEF
         u38r8RijxHLdIxWhmxrbzemdsb0nIykcSdyoc1ciZM+/0FqQOTeIuR1yOVdhbuZn52uK
         LURw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108424; x=1798713224;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Chs4qq6K2uvT3ABVQpaIKB2whdVFFdo6qtGQGRbg3ko=;
        b=XR3kCW0qS6Z+1FSqSszU4s1CpMTLiKPaTI1Xtj7y89kyotYSPMVv0VNWQtU2S3Wkz5
         Cp5bGuzm13f8xITjj2sEH8CqDWNW6W251JSthZ3MhtlnEhtmxngqj7RgliZ7Vo/BPe2y
         8P/PTi17WClRXi8XawMeGBqHlzcp2K5GBrc824Tvjm9BazZpcWhbVk/g/5YGajTUdRP/
         kAJ0IMA+R67QxkfRAOdUf1sMmjpHVds7rvmrCaYjnq2YXdv1Dz8Sn+U1SKjXQ6Om3xVi
         69Zfg0/FB+QVQUg349oDOZ5p19hYq9GUT8EWqWHqL9MnLb3UrTp6YQX4oN1S9v1ZxRl+
         L9Sg==
X-Forwarded-Encrypted: i=1; AL+hErH4jDkPLtIKMZJFQBYa8M8/OPoD+5KNi63WCYjBSo1SfNnw6amhWDRL2S/jGrJjYE8ABOukhhcsKBsdo+0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmQwn5e+fmW+D5+wjUYQu8MAbcaiQ/Ce0A6sB6Irfxps0kZ21U
	u/VsprtwKsUQnKsLxuFlXsL2TSjSeFLrgxN3NLjTPyfNhzNgBZGvbpfp
X-Gm-Gg: AZFdTZeZPH5kZ5EcZ8S914jBzJvT8EU6ub0DQeUVlyOe0gwQtxEtrrXtKdbsQRdERx/
	gZ6KT0NcgHgwFlSeriAZqNooQYTTNR4qIf6D3es4MAF319nrHPb0cbjoYocbHj0eLUoA0OsJTa/
	/Psdf0+CotazJsvBGyEcSL/iQ1wBCjhG9eYcuFMsVrXhTJJuZnULMyOyniRGwxDbPkiayY7hChK
	Q3erN2Pc4667EsNy2B9Y8J+k7/QH87eehY2EOVFYj8HibJEoM0HMNANxX79XLpZMyO067DcStFs
	hpUt9XpjDXf5tR6POyijzqrnXMOgei4UesrEaiGmh/L2yuS3a0n5US9p2HFU+G7A3OmJ2DmtzYs
	Xjlqik1/mF7CiBZ1j66qz/1n52avwfZERceAp+w5KdlD81UZhaD/Stou1yut4UrPMq85uTpcy8d
	iDvLfIjd0wL+NagmWk8c6BkoO09D2XZyMNkQWf2XkBIgXjFnExKK9LFlRAFTM4SHMbAkECgkwgO
	qZgiq+tMGWWCM/zuobSEeyNZ+1H4jQXPTg/cLECv1DdYUP+MKjAgq2D2EKuWsEDlqPmGqg6RUkC
	g4rAecZ90SvYgDcI6S+cUpGpi2J8KPNZjgC0spqVtwAGbKD6dGhfk93rNjbUTJW5sbJJvcRJAIz
	c6fiUq3ustinUohA=
X-Received: by 2002:a05:7300:1888:b0:389:c27a:e550 with SMTP id 5a478bee46e88-38b27835666mr11897429eec.25.1798108424506;
        Thu, 24 Dec 2026 02:33:44 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm46115589eec.4.2026.12.24.02.33.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 02:33:44 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	ntfs@lists.linux.dev
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baolin Liu <liubaolin@kylinos.cn>,
	Baolin Liu <liubaolin12138@163.com>
Subject: [PATCH v3] ntfs: validate index entry node flags and VCN bounds
Date: Thu, 24 Dec 2026 18:33:37 +0800
Message-ID: <20261224103337.68840-1-zhuruofan.zrf@alibaba-inc.com>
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

ntfs_index_entries_inconsistent() does not verify that each entry's
INDEX_ENTRY_NODE flag matches the index header's INDEX_NODE flag.  A
malformed internal (INDEX_NODE / LARGE_INDEX) index root or index block
can therefore contain a separator or INDEX_ENTRY_END entry without
INDEX_ENTRY_NODE, and a leaf block can contain entries with
INDEX_ENTRY_NODE set.  Paths that assume every entry in an internal
block carries a child VCN (such as ntfs_ib_cut_tail(),
ntfs_ih_reparent_end(), and ntfs_index_rm_node()) then read or
overwrite the trailing 8 bytes of such entries (which may belong to
the key or entry header) as a VCN.

In addition, ntfs_index_entry_inconsistent() checks key and view-index
data bounds against the full ie->length without accounting for the
trailing 8-byte VCN when INDEX_ENTRY_NODE is set.  A separator entry
whose key or data extends into its trailing VCN can have its payload
corrupted or interpreted as a VCN, and ntfs_ie_dup_novcn() in
ntfs_ih_takeout() strips sizeof(s64) from the entry length, leaving
key_length or data_length exceeding the allocated entry buffer.

Enforce that every entry's INDEX_ENTRY_NODE flag matches the index
header's NODE_MASK in ntfs_index_entries_inconsistent() before VCN
validation and the ntfs_ie_end() break, matching fs/ntfs3's
index_hdr_check().  Also reserve sizeof(s64) for the trailing VCN in
ntfs_index_entry_inconsistent() when INDEX_ENTRY_NODE is set so keys
and view-index data cannot overlap the child VCN.

Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
Suggested-by: Baolin Liu <liubaolin@kylinos.cn>

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
Changes since v2:
- Validate INDEX_ENTRY_NODE against ih->flags for every index entry
  (both separator and END entries) in ntfs_index_entries_inconsistent(),
  as suggested by Baolin Liu.
- Drop ntfs_ie_vcn_check() and its three call sites in
  ntfs_ih_reparent_end() and ntfs_index_rm_node(), as every entry is
  now validated when the index root or index block is read.
- Reserve sizeof(s64) for the trailing VCN in
  ntfs_index_entry_inconsistent() when INDEX_ENTRY_NODE is set so keys
  and view-index data cannot overlap the VCN or exceed the entry buffer
  after ntfs_ie_dup_novcn().

 fs/ntfs/index.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/fs/ntfs/index.c b/fs/ntfs/index.c
index f80cd42..708ebcf 100644
--- a/fs/ntfs/index.c
+++ b/fs/ntfs/index.c
@@ -34,9 +34,11 @@ static int ntfs_index_entry_inconsistent(const struct ntfs_volume *vol,
 					 const struct index_entry *ie,
 					 __le32 collation_rule, u64 inum)
 {
+	size_t vcn_size = (ie->flags & INDEX_ENTRY_NODE) ? sizeof(s64) : 0;
+
 	if (ie->key_length &&
-	    ((le16_to_cpu(ie->key_length) + offsetof(struct index_entry, key)) >
-	     le16_to_cpu(ie->length))) {
+	    le16_to_cpu(ie->key_length) + offsetof(struct index_entry, key) +
+	    vcn_size > le16_to_cpu(ie->length)) {
 		ntfs_error(vol->sb, "Overflow from index entry in inode %lld\n",
 				(long long)inum);
 		return -EIO;
@@ -55,9 +57,9 @@ static int ntfs_index_entry_inconsistent(const struct ntfs_volume *vol,
 			}
 		} else {
 			if (ie->data.vi.data_length &&
-			    ((le16_to_cpu(ie->data.vi.data_offset) +
-			      le16_to_cpu(ie->data.vi.data_length)) >
-			     le16_to_cpu(ie->length))) {
+			    le16_to_cpu(ie->data.vi.data_offset) +
+			    le16_to_cpu(ie->data.vi.data_length) +
+			    vcn_size > le16_to_cpu(ie->length)) {
 				ntfs_error(vol->sb,
 					"Data overflow from index entry in inode %lld\n",
 					(long long)inum);
@@ -399,6 +401,14 @@ int ntfs_index_entries_inconsistent(const struct ntfs_volume *vol,
 			return -EIO;
 		}
 
+		if (!!(ie->flags & INDEX_ENTRY_NODE) !=
+		    ((ih->flags & NODE_MASK) == INDEX_NODE)) {
+			ntfs_error(vol->sb,
+				   "Index entry node flag does not match the index header in inode %llu.",
+				   (unsigned long long)inum);
+			return -EIO;
+		}
+
 		if ((ie->flags & INDEX_ENTRY_NODE) &&
 		    ntfs_index_entry_vcn_inconsistent(vol, ie,
 						      vcn_size_bits, inum))
-- 
2.50.1 (Apple Git-155)

