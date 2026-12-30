Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636998;
	b=vmg/6enrAty+fe1KSxYBtMFGqYO5fjomyyYrXkAHd2aua3zy22mQR2uBj4re+4P0INAx
	 IJWEdDbVnO6SuVr4RSBqjCzXQuf77QHYMXgov8ve1irLZVNtrh8LEOYGod7wdOVMrmo22
	 NSWIDaNo03PIu+jXaFoLLs8SVVcnADISKdk8Md0AQko3kNV1pBqEoQ43+ERGORByUkFVx
	 7ikxzsO+NX4zqR2KSp6itth3c8yQIQ5PK3SU4vORM7xAgrXbLgg4Sk9R9ilYvJPPqHf57
	 oYtTolQmgYcHfUKZEFn3OdebpDvdDJcPUW3wb3rJFA//Xe4s6akU/QrZHM3v2syxvwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Z4lYK28aB/komltj8Jdr2/SZA4Rs/HiunLXYMO7IaCs=;
	b=lONErDfpKDEYnL2R4kY2z7H0l3zv0s+Lz/jyBKGy4+3UfySoWrKgF/r6hHUqsvsv5uK9
	 jHP6ustDHA4g9lhXPNCviqA3HXxemkCyqbGv6+gcOM4AzhF32h5rQnS61BJmVYT/nlb2v
	 A4UGHgqDcIeahsCiT7rCXtWsIVCa86pXiw2Dq2MriYOAZUF/uKujqbjN/NdGACtChbzzc
	 EFvPxIxrlp5katceoRxKYC0IoMCalpf5RYvXLmlGs/WkVTcc96Op7gsSkbHi4s5kVr3Oy
	 3j2lpPnRU14g2Kc5ZxnhT2h7otNlXcVnfYIheqJatZ+aCdlK61efLGv7PiFDoisdbXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jjWeqKBo;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F05E9606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F05E9606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jjWeqKBo
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f71330bc20so61721685ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:23:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798636997; x=1799241797; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z4lYK28aB/komltj8Jdr2/SZA4Rs/HiunLXYMO7IaCs=;
        b=jjWeqKBoNaecEP9uhlePEzgoreQusrfEP+uwDuEXGJpMJzRnSeefEMzaTk1yJlCA+o
         sVGuAATS0Abw5vikKfgDmf1KhnEgmSbAbU60u0MUgtdE5zfW2YceAe2XVlBJrZTx6W9J
         IE8z+Gkr1iGRxlzOTTlvcUQOj+KwnGew9IdhNEWKoGr4mmnJljbPrkj/9MF+kEVFr1P6
         F3oplVUs2ZNDYSrA2hqFXnJH2FsvwrYv9hjzTbCOvR54jMr674VYboBpnp73QlmtVJFp
         0EwPd3RjiUoBJNsKULEZe9A6kfaRxKyE0xWCal7U7nRTXqOsr4mtnfy0BCiRc9hoEp1c
         bcWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636997; x=1799241797;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z4lYK28aB/komltj8Jdr2/SZA4Rs/HiunLXYMO7IaCs=;
        b=NQ/XpxK9DXOCuD9G7xkoFI7HjgQL2TxHt1NRTn6vEPqHMH0VA/FuLPJe5NanHS7xyp
         0RW6kt0eGVjuaXzjOPzT5xe82zHjzFULiqli6tqmrm4e+7y7hInCrwtzltcLYD9szxYu
         JQCgp/+wotZ33a6w3J+mHLXaG0wwOmjQ5Y9XFRHla1K3npABX4mi0TQVDVrJ8U0M0tCL
         V/3hQx2bY96yu3/ks6Bx10v/o8Ct7JxptEBSZFII77Ru+e/58jhaOtBUzOmrUMYU/1W/
         hHQDA1IqOdHp2Ij/HP3m3EKebUF7wg5O54JjRvp14evTmzqZWFR9DIWwGhl3pAxD04nC
         yiYw==
X-Forwarded-Encrypted: i=1; AL+hErFEQubBcCljeh5Oo04L1jpavw452gdOGzPsP5KDZ+ZOBxFCQlLzF4XZVUUoreFbtJhRM2yD+RImY4oAkYk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMoUz+DAUEjKK/chc1bWfnsyIqC7R3uC9vWIpFTptsgZNPH95W
	wrdvd+wVsuuCg+AgmYWHhU4QxLD5Y4xj5ISAXyjStMcb6xlNIgRupXOZ6E61cd0QLJw=
X-Gm-Gg: AZFdTZdx8C8nTQgFGOuXDWFBsbBHmZZHPgR4MlUAVHz/ptETFFd7tsSYqiwrwen7qzf
	DTaiHfakdUjJtvv6x6gzqRMjgc+zLbiKS/BpRVmDzDs1AeuqK3XjH6mxKhOun5IrPzqykrx+Cx2
	0PVfVgda4pZ6a+KvOD4V34ujBAdIvVdNR1ef3L4KR9QFFSPtpJfPhw+pfN5zvSYmd8prgWTYcMr
	TLUa5kPuXua7Cbtc4UfuPfor41IjgPYQtva0J7O/rxzzooOm6TTP5LNKW27xuyFwUk5ZopPnLVq
	UcpK8F5vAVQRttxjOylwbxNbfd2NxgKWWmXxExq85tNxxFIWN17PS6p0sJGXzAs31izpaUcA7KQ
	bIfAFpQaCSpc+82L8G7tc5uuAC785fezPC45uIiZHuHXWrB+UclDmpzOTC/rwVg7nmS6b+WL6r8
	Q6vkVwCz4t1ufbsyzbfd6zV81y0LuZjwIno5JxEY3spEO9s96qYKWWrX1zcVQfVMRMmn3X9v4DO
	lxqZb2Z7cFp3NoHoQwD47OnQuLbh6563Msey/6axklGsd4CyVxsgaLuHAQ3AF0kL7iN/Styoxkg
	tB5bjwuYjRIYqjw18OSLMONTje50o/c5OP2OKo9GtyAmVUk6R0xvlDixomiaR27UrIMGIc+nobk
	kK9FLH4/RdQ==
X-Received: by 2002:a17:902:db05:b0:2f5:96ef:d4c with SMTP id d9443c01a7336-2f77239dbeamr239314115ad.56.1798636997026;
        Wed, 30 Dec 2026 05:23:17 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([123.124.147.27])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff7bfsm227092485ad.37.2026.12.30.05.23.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:23:16 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Petr Mladek <pmladek@suse.com>,
	John Ogness <john.ogness@linutronix.de>,
	printk@lists.linux.dev
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>
Subject: [PATCH] printk: ringbuffer: annotate speculative reads in desc_read()
Date: Wed, 30 Dec 2026 21:23:10 +0800
Message-ID: <20261230132311.3226013-1-r772577952@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The lockless printk ringbuffer lets readers inspect a descriptor while
writers recycle ring slots concurrently.  After checking desc->state_var
and issuing smp_rmb(), desc_read() copies the descriptor fields and
associated info fields before re-checking state_var.

If a reader overlaps with a concurrent writer, desc_read() re-reads
state_var after smp_rmb(), sees the new descriptor ID, returns
desc_miss, and its callers discard the copied values.  The race is safe
by design, but the plain reads still trigger KCSAN data-race reports.

Annotate the reads of desc->text_blk_lpos, info->seq, and
info->caller_id in desc_read() with data_race().  Keep the writer-side
stores unmarked so KCSAN can still detect unintended writer-vs-writer
races.

Fixes: b6cf8b3f3312 ("printk: add lockless ringbuffer")
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
This patch fixes "KCSAN: data-race in data_alloc / desc_read", which
was found by our modified syzkaller. The reproducer, kernel console
output, and kernel config file are available at Google Drive:
https://drive.google.com/drive/folders/15nNSmFPHwIJvzDMO74GWF-oQJjx4ghcH?usp=sharing

 kernel/printk/printk_ringbuffer.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/kernel/printk/printk_ringbuffer.c b/kernel/printk/printk_ringbuffer.c
index 46a79ec0940a..8f109b7b271a 100644
--- a/kernel/printk/printk_ringbuffer.c
+++ b/kernel/printk/printk_ringbuffer.c
@@ -492,13 +492,13 @@ static enum desc_state desc_read(struct prb_desc_ring *desc_ring,
 	 * cannot be used because of the atomic_t @state_var field.
 	 */
 	if (desc_out) {
-		memcpy(&desc_out->text_blk_lpos, &desc->text_blk_lpos,
-		       sizeof(desc_out->text_blk_lpos)); /* LMM(desc_read:C) */
+		data_race(memcpy(&desc_out->text_blk_lpos, &desc->text_blk_lpos,
+				 sizeof(desc_out->text_blk_lpos))); /* LMM(desc_read:C) */
 	}
 	if (seq_out)
-		*seq_out = info->seq; /* also part of desc_read:C */
+		*seq_out = data_race(info->seq); /* also part of desc_read:C */
 	if (caller_id_out)
-		*caller_id_out = info->caller_id; /* also part of desc_read:C */
+		*caller_id_out = data_race(info->caller_id); /* also part of desc_read:C */
 
 	/*
 	 * 1. Guarantee the descriptor content is loaded before re-checking

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.43.0
