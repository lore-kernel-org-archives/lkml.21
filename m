Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366172;
	b=04/PDgYsMJsxgZvlF+DGFadElstAJZrzcsBfStRWiqSbrAxaHPrMdhjpdgdmoZ0d23LK
	 Lq91lwWQhCrl3qe15rJO3kpCs5fJHrYWUbtd9HixjY6EwopdyoPcysbSg1+AymRQkgq/C
	 +gzjQsdbTiITwnz4J97+i/Fj+57qNLJ8BNF/LvxxKiRX/yG5W7CQxgdi/JW/lMyzgduqX
	 ua+umMP/RQFm2d/J+V9dr5Vunc50r5vqh1sDWCjQr3JvoLNEIizFa9/cbEbWZsoB2TXKF
	 WXe2T4SAYB8vBAxa8Ahy9O7vxtmD/N8eZgl8bRSK1vuR6GoTWZJhLAMN8mD8q+cvXug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KC0QM3NNNmO6KLCQDvSd9hPh7Hq9Cd4asg9szZOd4Rs=;
	b=TIja6q1DhMH/hKMNIS6uBi7Bj1uMSUlVCKmFk8Dgzk6ppjAw/4dxnhiFWXJdW9dFL8we
	 HINe8/XiEukmBYXPjEBU8Vfl7tsLlHCF1neeFlNt9NKnYsWM5CmG1Pc0XlqyyKyycTeY/
	 CbRA//92YVxLr0i6Fwy0cwtFaZLWCcPSldUECDw2LYY4yt23sgsI4jSobEG/svB5g7ZhT
	 rdpnJdi73tffNvWlHlzZbkRM3G6rbiYTI4SgUGoJJSNheX6Bgavj8laLVnrA1z9CBo6Az
	 xZi9L7DpKXVEQQOx051bDC5W1TbK2sQpMXldz99NLbzMAWmZXQrcs2gKerX5NlSNYBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a39ZB9r0;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF19A606A330
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 06:36:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF19A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a39ZB9r0
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5cd9b3131so435899c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 22:36:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796366171; x=1796970971; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KC0QM3NNNmO6KLCQDvSd9hPh7Hq9Cd4asg9szZOd4Rs=;
        b=a39ZB9r0xgPR+KUQj0ktuHf6RWtyECu2PAflprp7OYOkVXYCXJm7tcnDokTyWNcUFb
         AzNW3kF8xn1n4fjL54RtgCJTHlIlx5swh2jSelM/dSZlB5cYrc44BeCnJ3sA1QTcuDQE
         uQi+2XCmZjJhxMRO3xyQW3oTqcRhUawWcuhoyaFRDEhLdNwKiPmXwE7RtMAQV/a2ZvHK
         S3NmzjnGB3waJIzjRdOCcgSr1QFKWJfkvis8sB0Vyb+ZFWWdvLNq/KkbQJD+uJwNLqa7
         cmStfrNDpmjYaksjZ/lho0iFU8Rulb1rI9827IyyzdQsLDpuOwylZkE53d93c4cknbbC
         UIJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796366171; x=1796970971;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KC0QM3NNNmO6KLCQDvSd9hPh7Hq9Cd4asg9szZOd4Rs=;
        b=RnUFgvBRCDb64bklyQcpwN3JjkDNMz+WlxH3mMF0Wufvv5gPRFjCdgXkZNnE/rn7fG
         h+/C/L6Z/ZywG5VFwjk01zZYq8RDn1wS44EIx/5Y+y9ARUic6z9A4ZaZT6l1IkpVO9Gq
         5Exes7y19D4YaHvfTt4BZ0Kqant5ghDfjVRy5P9GS3G6MLoOBZ7KZjBkGLQWb4ziODkC
         to9DetyjuDhDA5CkemaR21XaIt3jXu+DfdHbDCKBA3ryB4JcZw2ygmXsQwtC+sIcZ2m2
         UAzjnECedUSn0lnNzazMNb8WupL58mZx0wqWMzyItXZsJOb1kq1yX0i2UBctkZOpQVyq
         sXpQ==
X-Forwarded-Encrypted: i=1; AL+hErEsls445GmfeBXhD/6w4oJnzUqJNyKnAtFlwWD/hY0oNNaBMXjDz8Vw2AreEfX8t1A8g2/QvlvLQPXF8C0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+6dIB6/eVOHIKBz7oIWvbCozl9cW7x2C8uT/4yKkK7NG24ewjH
	B2zfhpujfN5q7765jji2m6AtSF/dlxrXduPPhUIAquAxLYPAIZNEUFIA
X-Gm-Gg: AZFdTZdcxL9SpAmoNPSQJLHYMm7OBeeh1q63XopJk45L3ZqaSyQYcHdI0NBJtGAnGxc
	iU6IrzRIDJ5nsmytTj6z7mvSQ240HTImQa7LOoSzra/fqDxURbfljy1+r0T6w/5KkD/VpR6RxKR
	tEBSsyh80c3swTIK6fmmxLNvG8HfCBxGZVC4omBgFATiziCroJ9kLXT6RF/m/7sxwVCNODRAKE6
	6yyMs5MLo6uhxcNQu+L1lPXHqa5imNemutkktQ2a+OwQW7RMbdTP/vLmhCWgf7uLttjKhAAe9Iw
	csTmf5CbvruvQhpU0OYEt+3cQlzt7wjAetxArVQdJLgrRavVW5wxr1n1N7WHhkr1litBRjoJPCF
	vrQ89j0U/7X0Qtp3VfKwqB5Ss9p6/xdFeUw5IX3lin2OjWfNYtHuOz0P1qouJK1+zMI7ffKG97O
	HTNLqqn8bORuiNqoyw2tp2O4OBqwD5c1i9sg6M1V1oaYe4cdZRuUtajRBCjcda5NhNf4so//KYs
	AFZzUkiaNxpJZq+2C73dwu5vdaa4KEo2VKQCIk3RaF+NzybbRZ1vpaXurB1AbEaWDS63JMBADBY
	/VshMt1ag5HjfYZChqhpk9s3JV2ZjOxF/kAb09oPsAJa/1k+DDShvp+MaFhwSV+7xz0=
X-Received: by 2002:a05:701b:2718:b0:1b5:4d7b:9ea8 with SMTP id a92af1059eb24-1b5d710e5aamr1237525c88.20.1796366170771;
        Thu, 03 Dec 2026 22:36:10 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644109esm4815278c88.8.2026.12.03.22.36.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:36:10 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
To: Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>
Cc: Jan Kara <jack@suse.cz>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	linux-ext4@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ext4: validate dot entry before reading dotdot in htree readdir
Date: Fri,  4 Dec 2026 15:36:06 +0900
Message-ID: <179636470936.1110822.11479118660789833770@gmail.com>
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

ext4_htree_fill_tree() locates the dotdot entry by advancing over the
dot entry according to its on-disk record length. A corrupt record length
can make that advance land outside the dx root block before the code reads
the resulting entry.

Require the advance to land at the fixed dotdot position in struct
dx_root. This check only runs while the root entries are emitted by
readdir and adds no work to indexed lookups.

Fixes: ac27a0ec112a ("[PATCH] ext4: initial copy of files from ext3")
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
---
Report: https://lore.kernel.org/all/179485814813.2717208.11773019866458970526@gmail.com/

While testing v7.4-rc3 with an LLM-guided test generator that we are
developing as a research prototype, we found this issue.

A reproducer is available on request.

 fs/ext4/namei.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/ext4/namei.c b/fs/ext4/namei.c
index b2753daad49f..6b3d82d220a5 100644
--- a/fs/ext4/namei.c
+++ b/fs/ext4/namei.c
@@ -1054,6 +1054,13 @@ int ext4_htree_fill_tree(struct file *dir_file, __u32 start_hash,
 	}
 	if (start_hash < 2 || (start_hash ==2 && start_minor_hash==0)) {
 		de = (struct ext4_dir_entry_2 *) frames[0].bh->b_data;
+		if (unlikely(ext4_rec_len_from_disk(de->rec_len,
+						    dir->i_sb->s_blocksize) !=
+			     offsetof(struct dx_root, dotdot))) {
+			EXT4_ERROR_INODE(dir, "Corrupt dir, invalid rec_len for '.'");
+			err = -EFSCORRUPTED;
+			goto errout;
+		}
 		de = ext4_next_entry(de, dir->i_sb->s_blocksize);
 		tmp_str.name = de->name;
 		tmp_str.len = de->name_len;
-- 
2.43.0

