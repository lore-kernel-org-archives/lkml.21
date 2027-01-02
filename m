Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798861327;
	b=aloHBD/tI1zftA4rJrvAJ7DGQ+v8mSLyEJUsUcQvzL28YBnOauwrYpKqlozrhIeZFUbh
	 y/4Eq4tYwe6DJYvzsABLBsph3ps6Z676AsUABvwzFZDpNokciERPErm1kRUepidK25mqQ
	 biwioU8n9qPPUn/T2CaMcARiO07RTzvo/zwB2NWZXTELm/tnoPbGWlL8h9T2+xQ5f/Gl0
	 E0ftIp04Kwd7xBQsozFLuZIyxSuVUb3u00XG364izCmTnuOqsaN+q1PoewdGY8C5HmRwa
	 u8zuRyZUVBx/bi6L2MbcroAttW+/T2udctTIY9FS1AIIOjtyIGkaWGpla0cK1QX2t7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798861327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A3ZHXqX94rDkry1XWpkOM2Vk1Aw71N1LhxX9Z3N/prM=;
	b=JAB+G5L1TlvNGbo2dW0fdhj+NC1Ry5FCyG8nz3Nf6UTzC9KD/sT0HCq9hGYqEPYoHiUT
	 uG6zWWAOYUyl7qx1VC8FTJ/GkQWIbMsjaXJouejlXZJdiuFy2aJez9suuv54NPjaTwo/y
	 KL1prLjgCcj8UjNG7juQc6jWBSQSnpa30LtwI610Z0vl4Vhj523elHWdnzWew//zQDLSL
	 xm7/PkGHTWysXUnqonFkZ51Pa8P7BXKnwf8CPu7b1mFdPAmT+bfIGZgH8JydrMTw/WEWU
	 jSwFdEUZ+OZf1SiikurpwFjUCqSbRSckOoQuLV4aOb8g8ZQVKU7QzT8gzNErwpDDZXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N+XsradM;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF467606A683
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 03:42:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF467606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N+XsradM
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f717c964faso73220145ad.2
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 19:42:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798861326; x=1799466126; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A3ZHXqX94rDkry1XWpkOM2Vk1Aw71N1LhxX9Z3N/prM=;
        b=N+XsradMrqEqRDFN46DlzGui0rT3xXUEtufvlvEFaQvIwFvREMNif74k7UFn3vJI8D
         t9aZoQgdyPankottHsSZyixfhx2VPvPCO58BwbWm4DnUM5x9Jrial4DWp67uspRi8NTx
         pzNjQLRvlTfKiBWq+hUQ+QMqtKuEoIrHCbnFjKbXySwiiGK69dyAPKgkEntA2tZRC0wc
         CDsJ76CezJiKISCiwt5G1gy/k5PXo5nWCjjanwo00QU763PbdwYAW2fayY/GFG86q7xK
         Nafx+1+x0UfKJz0Pp1B8rvwiH3Vh0zOxPxNBnr8l+A7FOJhTuVk65o1ms5ozFy0TGCSv
         zq0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798861326; x=1799466126;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A3ZHXqX94rDkry1XWpkOM2Vk1Aw71N1LhxX9Z3N/prM=;
        b=IeRqwOVHi2DCxoLmZcuHYyrWRUlJNY8MZksfqtOScJhbk4qJ68EfKuzCcx1VHA0vTq
         daXzMrqqqr5kknNRcyC4Q2Aed2IFmTKPSnTSMMHX3u74bjEVQ0JPKhywh529BzohoRQ/
         /QIFShhN8R+gqu5/62XlpeQEb/U/a5lKFFHyTYV+DvFoRyHpW3fFkDj5r6f/NsUJ4+gZ
         eMQ9gIdjnWPxr0CYm4q0lBQjwRPb5ai0gF0aYlM+sYP8/3Whz7PVJQCXwmWeaIglcza5
         tAMYXYx5WEnRVpU3vardNsG1FNo20cuE5T2Utne2QbWopwhAwFIeL7gclb9hzmonG2cZ
         dsZg==
X-Forwarded-Encrypted: i=1; AL+hErGPjBm4Zatp3fsNzGpm5y9E6sGBvoWdBcg0Jt+qOmHImG3iY2JRWmXxKBVRzhR24fM4gQRv0L6kB9x7Kxo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDoDpn8DV1mWA3JrlXWGBh3V8gb+CeLQiVLkNcgmArVZSZ2Eq5
	wpGTJ+hywi0LGvYz0rHYfFaVAgFy0/vgK7u+4WzSN5/AyXKK8gukqJU=
X-Gm-Gg: AZFdTZeFP8pNVpv3WQx/Wp2sez5YRdFMEjssAsbRK4fplVIzaOAiCq3q24x7BfWX9GP
	ekQnplnE69aHwzjS3cqdBynD0xOP+WkxkNXWAZDs+JqgXXtPVo15MP9zIgNDjxrqrvQwijLVXQI
	uSvG60wL3+vLOM9rLDLUJM9MAScvkAQ0KInbw7dEhipeRmod+7OMi1wYkSIU25Y9MfhicvZIBMk
	O3G7tO6zCRAMqdX8TjY4/psjwUEnFGrPsM2e1bQBgHS9fCa7kvKfYkdPFGA7YJoafpotQf8tv4p
	tSr5iJDDRgwdhe/ksVgiB9t8Hr143sne9WawSw7qNk94Hnb3jkkvV0rmrEiZkEoLYXUNRfrm6DV
	DxtFn4IGkWlEGrx7kgoQstR6vfWSnq1upCcJQsGChgexb6jtIN1Vor2vrINr9SqSDuCj02Lgp25
	xMqy1z/gzkbG+CUJDZEuNbabAUbG2jwkmK9NGEZIAqH+Xe2/CI7L6b7CoCWx7X1FZwTLDnELrfa
	B0+/NJrzYl5YhUoSwOp2LeZwRpn0kmmtsRmFnKGaiCO8CUta7woviAJbtYxNPn5Wpxai6iLR+xR
	sStEfcPOIqX13Q2mwU1eYQV5fGihRxgQA/oyHgBk3Rmhl82snBJ8ovvX02n5hmFl3f0GZr0OM9R
	tDnZKtJl5Q3bYBBjf
X-Received: by 2002:a17:903:4405:b0:2f5:595d:d3fa with SMTP id d9443c01a7336-2f77232129bmr243146465ad.33.1798861326022;
        Fri, 01 Jan 2027 19:42:06 -0800 (PST)
Received: from localhost.localdomain ([103.175.98.14])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7c6e22920sm158844555ad.22.2027.01.01.19.42.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 19:42:05 -0800 (PST)
From: dangyuyan <dangyuyan0427@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Pavel Begunkov <asml.silence@gmail.com>
Cc: io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuyan Dang <dangyuyan0427@gmail.com>
Subject: [PATCH] io_uring/mock_file: do not queue async hrtimer for synchronous kiocbs
Date: Sat,  2 Jan 2027 11:41:51 +0800
Message-Id: <20270102034151.1277-1-dangyuyan0427@gmail.com>
X-Mailer: git-send-email 2.39.2.windows.1
In-Reply-To: <20270101030125.77-1-dangyuyan0427@gmail.com>
References: <20270101030125.77-1-dangyuyan0427@gmail.com>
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

From: Yuyan Dang <dangyuyan0427@gmail.com>

io_mock_read_iter() and io_mock_write_iter() call io_mock_delay_rw()
whenever mf->rw_delay_ns is non-zero without checking is_sync_kiocb(iocb).

When userspace performs a synchronous read()/write() on a mock file with
rw_delay_ns > 0, new_sync_read()/new_sync_write() passes an on-stack
struct kiocb with ki_complete == NULL. io_mock_delay_rw() arms an hrtimer
referencing that on-stack kiocb and returns -EIOCBQUEUED, which hits
BUG_ON(ret == -EIOCBQUEUED) in fs/read_write.c and then triggers a hard-IRQ
NULL function pointer dereference (and stack UAF) when
io_mock_rw_timer_expired() invokes iocb->ki_complete().

Complete synchronous kiocbs inline in io_mock_read_iter() and
io_mock_write_iter() instead of arming the async delay timer.

Fixes: 0c98a44329c1 ("io_uring/mock: support for async read/write")
Link: https://lore.kernel.org/io-uring/20270101030125.77-1-dangyuyan0427@gmail.com/
Signed-off-by: Yuyan Dang <dangyuyan0427@gmail.com>
---
 io_uring/mock_file.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/io_uring/mock_file.c b/io_uring/mock_file.c
index b318ed697998..d4ea46b59e16 100644
--- a/io_uring/mock_file.c
+++ b/io_uring/mock_file.c
@@ -137,7 +137,7 @@ static ssize_t io_mock_read_iter(struct kiocb *iocb, struct iov_iter *to)
 	if (iocb->ki_pos + len > mf->size)
 		return -EINVAL;
 	nr_zeroed = iov_iter_zero(len, to);
-	if (!mf->rw_delay_ns || nr_zeroed != len)
+	if (!mf->rw_delay_ns || nr_zeroed != len || is_sync_kiocb(iocb))
 		return nr_zeroed;
 
 	return io_mock_delay_rw(iocb, len);
@@ -150,7 +150,7 @@ static ssize_t io_mock_write_iter(struct kiocb *iocb, struct iov_iter *from)
 
 	if (iocb->ki_pos + len > mf->size)
 		return -EINVAL;
-	if (!mf->rw_delay_ns) {
+	if (!mf->rw_delay_ns || is_sync_kiocb(iocb)) {
 		iov_iter_advance(from, len);
 		return len;
 	}
-- 
2.34.1

