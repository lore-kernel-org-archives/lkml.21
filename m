Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798526773;
	b=BW6TztDd84pceADkA0Wz14oYzB+LB4sZjC0fpxK0lm25KTZZCdM4lC8YiModSkLj2UL/
	 ra4xDQmwvCjeiGFVK6fFnMY/743V4Ez2odiNx8J3WJ0Zwm2L0XbjtTtNm2Y57zK07tRDy
	 jtAAWro82Zv0VuwU7pYt2aJOyJgStZ6bH7N7SehMVYbTRP01KnTD6mVr53vgEZ2z78MnU
	 Io08Y2XrrNRbuNoST1O1bgfVdbB9vZkDDXfAC7WwvW1IT64F9U1bfKbleoVDycmEYLZnh
	 sIPXbWivjAW/6ISiKSQ6Z0g9blH6WqBa4Z27WB4eFB3tgAoeROPIYQsI93jQiBy7XXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798526773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yvkFdrgvOuBjEVsbEXcF3v6pnBi/CPpFyRaWZdx19Oo=;
	b=zBm2bcc2s/3NBRAoWzxdClAZZxi285F6CjlIGxLw5ilwdiy8kREx6wPlMiIy1GL24r3g
	 4WnEOJb/WBTu/moZuZPod9PRoSBvkQql6a0fka20lyLtgJqeGZIjsO0lk6LqG9ixLyiJD
	 6iqp8rRQ+JC6e04DcCuv8qJscqfUZKvh8CzgTZSrGFzZrbnrdtNIBaKKMkuYHmYM/d7lf
	 HnxpA2ACTHcFB8bij/fBLMP67eq4v6OheFnsaDH7D96A2GgFocKShBSCJ27DFI6cQmgLS
	 CMMeqQCj12bXulxpfJ/UY+TA8hXxy7/i71+CxiZFnu8U04n8YBH981YQYzrPLxr8bTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dqzg3lOd;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4157606A687
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4157606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dqzg3lOd
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8f23e273f34so2653588b3a.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:46:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798526772; x=1799131572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yvkFdrgvOuBjEVsbEXcF3v6pnBi/CPpFyRaWZdx19Oo=;
        b=dqzg3lOdNY+20MWjYLkNIcVXdW6ffgUwHrQnRA+w9ig8HLy5RfTQLKVsi50f/HSA06
         5nAZXQRbjaN5pS8bJwdz99IJBqTS0sULDGDQwwrcSBjSs4Rqpz6zAzIqpMkZrv7F5c8+
         aYMrXnZV8ws/pfs6z/cnorJcAKncuJZ8fouQ7xtHSuahK1tw4ShCZpD2I869b024pU6M
         EXTNMNpakdQLvdr8IeLqDFG3QGxqSaZPvGwBalj+CWQhsefbbQkvQMbqT3dz08+ZUEou
         fN9i7udfhEw66Ey1lbk2I6vx9R4Z7WayZdN8sI6D7BUOOU+C0erXBDaHVOYK3oLViSQw
         lQSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798526772; x=1799131572;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yvkFdrgvOuBjEVsbEXcF3v6pnBi/CPpFyRaWZdx19Oo=;
        b=m9X/HgzGiv3HBwPPvUrc82ZNwwZm71e3AEvQOrN7AvkyOb5CDXssMeq2gFweDqVp9V
         fBDEWFQAzNICJZAVtTGEatGr8uB2Zd5/PeNQ7GaNmsYaItnm+sjSD4V0iN5PnsNwXIuF
         r7vPA5qFopn/+YQ0/1ay7ftA2a922I9MxvjwK4J+ITpFLy3JqnHMn6WsIu3EN6S5EJ0O
         K4iNG2GYE21spidIHatbocgXEDon/1MbYo5CqGoZAw/8Um6TsBbSvRkoRj9UrJYxcTw7
         DKNTQBtRsmf8f+xgE9tvWll+5KDPezG0gI4i8PGDzufBOBhp9niFd495rOJqv0bsTmmC
         kgkQ==
X-Forwarded-Encrypted: i=1; AL+hErE96x55/fzyjDn5i1HqXhq4ukCcsSBLR7e0m8YiZwbQS23uLIpOj5zu+UiLwRqCn0PvWRohw6MMjTrfTnI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpwilG8ev3rsJYGiB3oBjnPe97pXBfS08DCvExplk3aMPb5Ph7
	KcTVyW0QZi++MHOmBKO77GmvQqG6+TPsqKQmLsOLZbbOReC7pMov0S6q0msD+LuGS48=
X-Gm-Gg: AZFdTZfPrE+JeH5s9rdzE6w1tOnvPcLhPOnk8LhP98GzoBQcgND0dJv7QHUzgbofQzi
	v2CrmjIrS3X6zC+wEVU2ikVmriSeTAcw2kTZbzHFPO3EhcZW8tXI/z3n6bNRSIAFEpsKuoZdkgj
	+RpQqGoIDUfE9B+I/eLLeNkdchCtkCzCYSptx5qYCZrWr9L8tE445f0C7+cwpEDC39BQM8QzUiE
	EHJ7ubaoFe42mj7NPLEMfXGrp5D3o+TZyrUGbYdTAqnZLLBlm3RinC6QvnfsiHqdshzBe3d7xQZ
	jN5lW431EUpTQXNnmticg9PqmRywThtt/keSSAZq3KEY+i/jqbzg3JP/nOgRp/+zB4cUknQnKnd
	uRBjaK2vKLWq8UhLEi6mchnHgFAn4XVS4nKrtygnyHAl9l6O7KHssAqy9/Wl1bl0JfuVXX8fKdd
	jzqA3nVHiPAE/C8U20SHUQcDlSfq/3gyyzHcw85blIU6KwlDfyHDb4+Q4XiOFcijR9Fc8HnksJf
	qkPFxnwgB5QU24WWoxuigj6RAEqENllcHk8yY0Ev1am9VpL6WcdKeqXvWsDBCYBrIa2Gkc2PBC5
	wRyhEeYiQPSXCIb3XaM10sgXk0h2zXjia/AeSigcBGUnLtrgwTzQfELVZ2i6ZpDhxw0CZKnb+wX
	3r6WdDgKFqE0/
X-Received: by 2002:a05:6a00:9504:b0:8e0:feb:2030 with SMTP id d2e1a72fcca58-8f274ddb113mr17108148b3a.60.1798526771864;
        Mon, 28 Dec 2026 22:46:11 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097ed7sm21622283b3a.7.2026.12.28.22.46.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:46:11 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: linkinjeon@kernel.org
Cc: hyc.lee@gmail.com,
	liubaolin12138@163.com,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wahid Khan <wahidzk0091@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ntfs: don't reuse an attribute instance number that is still in use
Date: Tue, 29 Dec 2026 12:16:02 +0530
Message-ID: <20261229064602.2823059-2-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The instance number of a new attribute comes from the 16-bit
next_attr_instance counter of the mft record, which wraps to zero after
65536 attributes have been added to that record. The new attribute can
then get the number of one that is still there, $STANDARD_INFORMATION for
instance.

ntfs_external_attr_find() matches an attribute list entry to a record by
instance number, then fails with -EIO when the type or name differs:

  ntfs_external_attr_find(): Base inode 0x1b contains corrupt attribute,
  mft 0x1b, type 0x30. Unmount and run chkdsk.

The damage is on disk. After unmount and mount, writing to the file and
linking it still fail.

One unprivileged task hits this by calling link() and unlink() on a file
with a few link names, after 150000 to 200000 calls, which takes seconds.
The counter is stored on disk, so it also adds up over the life of the
file.

Skip the numbers that are in use in the record. With this, millions of
the same calls run without errors, with and without KASAN.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 fs/ntfs/attrib.c | 37 ++++++++++++++++++++++++++++---------
 1 file changed, 28 insertions(+), 9 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index c9e5e06a3fc..c746e79b7a9 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -1654,6 +1654,31 @@ int ntfs_attr_lookup(const __le32 type, const __le16 *name,
 			val, val_len, ctx);
 }
 
+/*
+ * Instance numbers are 16 bits and wrap, so skip those which another attribute
+ * in this mft record still uses. @new is the attribute being given a number.
+ */
+static __le16 ntfs_attr_new_instance(struct mft_record *m,
+				     const struct attr_record *new)
+{
+	u16 instance = le16_to_cpu(m->next_attr_instance);
+	u8 *end = (u8 *)m + le32_to_cpu(m->bytes_in_use);
+	struct attr_record *a;
+
+again:
+	for (a = (void *)m + le16_to_cpu(m->attrs_offset);
+	     (u8 *)a + offsetofend(struct attr_record, instance) <= end &&
+	     a->type != AT_END && a->length;
+	     a = (void *)a + le32_to_cpu(a->length)) {
+		if (a != new && le16_to_cpu(a->instance) == instance) {
+			instance++;
+			goto again;
+		}
+	}
+	m->next_attr_instance = cpu_to_le16(instance + 1);
+	return cpu_to_le16(instance);
+}
+
 /**
  * ntfs_attr_init_search_ctx - initialize an attribute search context
  * @ctx:        attribute search context to initialize
@@ -2628,7 +2653,7 @@ int ntfs_resident_attr_record_add(struct ntfs_inode *ni, __le32 type,
 				sizeof(a->data.resident.reserved))) : cpu_to_le16(0);
 
 	a->flags = flags;
-	a->instance = m->next_attr_instance;
+	a->instance = ntfs_attr_new_instance(m, a);
 	a->data.resident.value_length = cpu_to_le32(size);
 	a->data.resident.value_offset = cpu_to_le16(length - ((size + 7) & ~7));
 	if (val)
@@ -2642,8 +2667,6 @@ int ntfs_resident_attr_record_add(struct ntfs_inode *ni, __le32 type,
 	if (name_len)
 		memcpy((u8 *)a + le16_to_cpu(a->name_offset),
 				name, sizeof(__le16) * name_len);
-	m->next_attr_instance =
-		cpu_to_le16((le16_to_cpu(m->next_attr_instance) + 1) & 0xffff);
 	if (ni->nr_extents == -1)
 		base_ni = ni->ext.base_ntfs_ino;
 	else
@@ -2757,7 +2780,7 @@ static int ntfs_non_resident_attr_record_add(struct ntfs_inode *ni, __le32 type,
 					      data.non_resident.compressed_size) +
 			csize_len);
 	a->flags = flags;
-	a->instance = m->next_attr_instance;
+	a->instance = ntfs_attr_new_instance(m, a);
 	a->data.non_resident.lowest_vcn = cpu_to_le64(lowest_vcn);
 	a->data.non_resident.mapping_pairs_offset = cpu_to_le16(length - dataruns_size);
 	/*
@@ -2779,8 +2802,6 @@ static int ntfs_non_resident_attr_record_add(struct ntfs_inode *ni, __le32 type,
 	if (name_len)
 		memcpy((u8 *)a + le16_to_cpu(a->name_offset),
 				name, sizeof(__le16) * name_len);
-	m->next_attr_instance =
-		cpu_to_le16((le16_to_cpu(m->next_attr_instance) + 1) & 0xffff);
 	if (ni->nr_extents == -1)
 		base_ni = ni->ext.base_ntfs_ino;
 	else
@@ -3641,9 +3662,7 @@ int ntfs_attr_record_move_to(struct ntfs_attr_search_ctx *ctx, struct ntfs_inode
 		goto put_err_out;
 	}
 	memcpy(nctx->attr, a, le32_to_cpu(a->length));
-	nctx->attr->instance = nctx->mrec->next_attr_instance;
-	nctx->mrec->next_attr_instance =
-		cpu_to_le16((le16_to_cpu(nctx->mrec->next_attr_instance) + 1) & 0xffff);
+	nctx->attr->instance = ntfs_attr_new_instance(nctx->mrec, nctx->attr);
 	err = ntfs_attr_record_resize(ctx->mrec, a, 0);
 	if (err) {
 		err = -EFSCORRUPTED;
-- 
2.53.0

