Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798886189;
	b=ay7kGLTPk+UHT+54ZrWeycf7BvIxQVBUQGSebBCRe5//M25JI/ykSoZCUVxq2wDtpPVP
	 ZFwPt2mZc+zNOY4S66vjIio4ZZCHbaBIXY6/wdic064HAB9/l2rUIA3AKNLKXJZSgYLGy
	 iCJ26/aExPWJqfpcqoB1Dm+jrjHJNzuryXxWilu89+LaOJSzWyrm8rGtFjeGnK/L41Lwg
	 wACBBMStyfEGLumiRv1YgwE/q26uPiA6Uz9QiL6yrsjWQcuGellhRvDVD8fXAemWavNKP
	 B3w9BntabBLZtQhcoofHHyMrR5q20tNGWyA+HOrcLn8z2mMg2WzqCM9KuoFFSkWHhQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798886189;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=s9Nn0Zm2DdbwzCZ8MRwBPiq8Z8Je9cBXQtopt0AgRpg=;
	b=hv2Q0mLc2w/CfHglEmINR3dumIArpKu0OVZEUnHbrFfwquKO9qxzeEw0hnV9s8MmlVJB
	 TXRC6KyOWNgaCMLhXsBpYHPLcsqWo3PQmKuKkZmoG8GpPcVxRK4+18VHKuBc3MWh98Xsm
	 JmO59i0jpzUNXpcolscwfdYO2MBgEZuKGqiq3OzAFizIRiyKHHSVnIZEJjRlgIDnDfp+N
	 D7OwU7jPu9h9WpXlUlLcpGgOx3HX5gz3qcivmluMi2wBvWzbuP793GFg1Uqc+2gmxINWe
	 bBb+TUy9pKHOsrbcmrs9GjCvMKBKQ4Gz+6Tt79LxigAQhmBeF5hIk7TNCO0TgB4juYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QHojntXa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E70EB606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 10:36:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QHojntXa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798886187;
	b=y4hBJH9XYiDeyVTvTZZ03ZSRXNu/81GfwC0owEi61VpqiGGZZ4ZESEokPzpqU9iiNdY4
	 XGZLvNauN9Q8s5e/LXVVqmebLd7AX1xIC5c578KiYidxO13epkfIZipftNmqZ8WewwZVa
	 lPEhRQrpMXI+pTf2Oogycl2WDoyxfCCIBur6JBNB40EfqZqT3q48WDAkaAMpJgxbWmrp7
	 eQUkE8SlzS3VBpqlqL///UKGgj6tL7fXNVPCT+gFCKV4tPYjjG88m5miuXln6+vPAEstc
	 hSFuU/cFzZOiyX5wyaa0Wxo2z/fzfvkBL+JlmQ9yFE2PYMP6a/FFtZJs87XWTFevz4g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798886187;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=s9Nn0Zm2DdbwzCZ8MRwBPiq8Z8Je9cBXQtopt0AgRpg=;
	b=TAJxtWSfzlpwSleW6EXTRexU+AG4ScLhKiDlK9MAKw4hssxVbxc7eR55HjxESYxk9U5t
	 ONY9WRxI+A4GFJig/VclkOIEgiCfkXaM6AEeXoz1SssTfUaFurwnXBRfe9sI7+PQPete2
	 vWrobf8RPOwE3tG4faztTk4r4UF2R2J9O+JzbnwTpQo5Fi6A8eUt+eJou3c+c9tAonX8y
	 pniHQfIlUATD+AmVcGMuwzN3JhYIksMQhyBBMSS+hJ+PdfJVAxQlnUvFUf7dOW/uoR1I8
	 vbNv4xTzySkP/lDO4xHhU8FHFh5i5Pd/hKZh28iWU2pE6FObHe1WJMUze+pr9/5+zNQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3FE7F1F000C4;
	Sat,  2 Jan 2027 10:36:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798886187;
	bh=s9Nn0Zm2DdbwzCZ8MRwBPiq8Z8Je9cBXQtopt0AgRpg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=QHojntXazLDZZUrFqTpH7F5xjeZRqdWGdxgvuRxonhRuUc7ZkwsKrH3SHxo7aIngY
	 kT+mQ3IcFzXcYOdk0zPC2OFDJmy/8mZr35OgJ1m69p7SqySZ7uchu14ZcbGf5uLs2E
	 okmjoZyWWFBWU0ZtwDQIeBZBFKisXB4P46vi8Sv1C/MPgei984Z92NGUBKC7JG4YE9
	 Y2CnqjUnIs/k2rlxUDQwGkWEvtxFlUNiUnhUXfSx0wvs10NodXOdOvDOq8y32JAOFy
	 XY9E2SLM+OCTPUoazaP9GGVdEhDx36pSSbQU4Z6slfi2+Cj4yq7WHVQjswIg7FpWhv
	 zFGXT3L+wfNaQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 95AFA5953A;
	Sat,  2 Jan 2027 10:36:26 +0000 (UTC)
From: Subham Roy via B4 Relay <devnull+rooney.steven9.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 10:36:14 +0000
Subject: [PATCH] udf: mark bitmap buffer dirty on partial preallocation
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270102-udf-prealloc-dirty-v1-1-d8374fd2b5e3@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2MQQ5AMBAAvyJ7tkmtQ9VXxAFdbCJIi5DG320cJ
 5OZBJGDcIQ6SxD4kijbqlDkGQxzt06M4pWBDFlTGMLTj7gH7pZlG9BLOB50pXOqeiJbgYaqR7n
 /adO+7wePLTeOZAAAAA==
X-Change-ID: 20270102-udf-prealloc-dirty-9399102b2278
To: Jan Kara <jack@suse.cz>
Cc: linux-kernel@vger.kernel.org, Subham Roy <rooney.steven9@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798886184; l=1811;
 i=rooney.steven9@gmail.com; s=20270102; h=from:subject:message-id;
 bh=j4jhQ/BpaO4Ru5lyQrXv68s8tRshAgh0sLs27/XuM2c=;
 b=YzFrytihCZ3M1dQHMVajnU+AxcSy30jfT1FfN+DhDqd2/zQn8M2pi6amMCcOz7+R0Hi7Rqxdj
 HE07t/TsNeiDd1SnhFFk1lRZLwMsIGFnPE3zBb3Jz3M8ihEdjqTshMg
X-Developer-Key: i=rooney.steven9@gmail.com; a=ed25519;
 pk=qELTF0I+0QlvzlVwK6ohf7SLSf8QmPTlDBagaR+OSP8=
X-Endpoint-Received: by B4 Relay for rooney.steven9@gmail.com/20270102 with
 auth_id=2092
X-Original-From: Subham Roy <rooney.steven9@gmail.com>
Reply-To: rooney.steven9@gmail.com
Content-Transfer-Encoding: 7bit

From: Subham Roy <rooney.steven9@gmail.com>

In udf_bitmap_prealloc_blocks(), when an already-allocated block is
encountered inside the preallocation loop, execution jumps to the out
label, bypassing mark_buffer_dirty(bh). If at least one block was
already cleared in the current bitmap buffer, the function still
deducts alloc_count from free space and returns those blocks to the
caller without marking the buffer dirty.

If the buffer was clean, those cleared bits can be lost on cache
eviction or unmount, leaving allocated blocks marked as free in the
on-disk bitmap.

Track whether any bit was cleared in the current bitmap buffer and
call mark_buffer_dirty(bh) before jumping to out.

Signed-off-by: Subham Roy <rooney.steven9@gmail.com>
---
 fs/udf/balloc.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/udf/balloc.c b/fs/udf/balloc.c
index 94baaa8fc..92bdc70db 100644
--- a/fs/udf/balloc.c
+++ b/fs/udf/balloc.c
@@ -201,6 +201,8 @@ static int udf_bitmap_prealloc_blocks(struct super_block *sb,
 		block_count = part_len - first_block;
 
 	do {
+		bool dirty = false;
+
 		block = first_block + (sizeof(struct spaceBitmapDesc) << 3);
 		block_group = block >> (sb->s_blocksize_bits + 3);
 
@@ -212,8 +214,12 @@ static int udf_bitmap_prealloc_blocks(struct super_block *sb,
 		bit = block % (sb->s_blocksize << 3);
 
 		while (bit < (sb->s_blocksize << 3) && block_count > 0) {
-			if (!udf_clear_bit(bit, bh->b_data))
+			if (!udf_clear_bit(bit, bh->b_data)) {
+				if (dirty)
+					mark_buffer_dirty(bh);
 				goto out;
+			}
+			dirty = true;
 			block_count--;
 			alloc_count++;
 			bit++;

---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20270102-udf-prealloc-dirty-9399102b2278

Best regards,
-- 
Subham Roy <rooney.steven9@gmail.com>


