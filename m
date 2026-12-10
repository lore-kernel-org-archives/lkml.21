Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915273;
	b=vcCDwy4ZeAwSHHJB/QsmAtA0yHo5OmXycRpl+Ihs1gOvQikoO7swWcASdEra4HjmpHyW
	 PrrtWH7TamcNQ+fqAKDKfiwQXQWVUvkfrQ9Z9aeLPQopS5b0v2wDPxs9KcHVaESki58LT
	 kLVn1rKTTRTFM26o7oMGpgubS8P8uFxC25skXgTD6p7UXgrFFNdxM2l3aDbYyAgE5aYOH
	 0i2+aAxDGKY14aNCVCugYmkaV2GZu+defEDP8tb+D47mwRH5Q//9QaBwfrXAGLR/EH1oc
	 QSkft4PcroR97/yzxM7OatAPaSJzMKw7sHnHFuMovOtDWAgXaZeBPiws05trKFFIF+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IhuOl0zr0GZV34QxPisIgeL+HQLz5I/+TbZnQ5MBou8=;
	b=vYedAk4KFeBL9vmUkICt64+PiWLM0uJ2ZgHj11ruKUWMEn7AzXOWjJxqAehnY6SkkyGp
	 0oKsCeAlkrUazLXZgiCydzDWgHtqppenWtGH19uOwqCkSe+Em5JvJ0D1hzj4ddP2SXpw6
	 8OVUjwMUcr4Zdf0U71cPKmpYIRkO3Fn79kO1bT22S9VKa0+JhUIjWQmpVIRn1QHk2qcI+
	 DTPshcJaDv3t6TIwH7zj7/l7j914igyRKq2bc7rW9oKedDbu/iNX14lCYUMoVgkslDSn2
	 u3lneT1D9t6VBvYSWZeLObP5Z2kyRX79PKPfW/50m4YgxGuCKBVZrXxKzlHWFqnZUlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N4Y2BA9V;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7E75606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7E75606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N4Y2BA9V
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce14e15a4b4so984436a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:07:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796915272; x=1797520072; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IhuOl0zr0GZV34QxPisIgeL+HQLz5I/+TbZnQ5MBou8=;
        b=N4Y2BA9VNhzvxZDyBhgq35bZkMGD4dtG7qckidwrrxZ5kAm5Zf8b/tGsqXxdI2OXio
         HhvNWNvcjRfBshpzMyNGz57JoU3zz0gLAWkbHeZCyY16xqwXunUbmfYhto3JI1gonBh9
         j1HtmjxQAb2jXiEXGewhvbe3yDr2Nq+FKo0EZDkmDB+eNl5O9KDU61sayAJ91JztE0l0
         1vn/Hs6yFn3VzzKZXPhQoz3Hgjweo3wA4zC6/m7MqNulb5H/U4r7UggmYwo782S1xJXp
         PrTQVKSV4UDzL2D0Fib1UPfdJNqbuXElhKBnDEh7fb0CoWOligurBnGuWq5DCcrb/7M9
         ugKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796915272; x=1797520072;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IhuOl0zr0GZV34QxPisIgeL+HQLz5I/+TbZnQ5MBou8=;
        b=dGFgayG+nCWae5RLAtcvjC+nGbLkbwrJnoaNchptzee7o7TNQ+hJXbn/ROOBVwmfj9
         poyH2akQ9SzsAA1U+YWLpG8UhDUUKKbP728p6eStt4Fiflh27eb5UzevuRTUN28bjHTG
         azbp7mPqZ0yHZoYMyIlUtVyAbVR4cJgrGZxeikrv0+THnAH6aNNVkWbeLfKSt2g3cWD8
         /gV3RIrtgNafs1FyX27ep1s54IT2qL4TiofKkyvByoYAySTx4i/8oiINX9CZaP6MEypF
         x3TZ4O+fzAbklxcVwtsnLFIlNmQtEzZYd+mJWw4YMpvJD4YlEA2jI1urlefBWHDmzPhT
         EGMQ==
X-Forwarded-Encrypted: i=1; AL+hErGMyifk3v296CuKkPHLBqe2VZkNsvR2gcW+wgEM9eU4aYPuXyzk9I57fBBjswnrx61z+zLUotqY1F2UdQs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8AyEgc5ppXgo5MVxDwb3+SLduA5PKEJsDIHJ0MtgGCVp7PBvH0
	nKGqrSKErjRcQmNORYwmnHNZtOlO41guVvkCmBkwZYQPgFw/x+HhMNxw
X-Gm-Gg: AZFdTZdOUkAFxECllFrBx9dfbeLWXQqHb9jsU7J3Th1mXc2MIFJ3zekE0AljF44MWSA
	YMNLhAPYqjX82v8zBEGScch250KsdJr4LHvJXSV2jm5ljGx5aVy2ZENnwVYmzBnvM054Gvp+1m7
	d8vMsB8ZQ2cvfTpOduKXBc4bY144vXyARpgKZ471eX2Iu68IfOoZKGG30rP7Wdsy7ReQKSi6obE
	VEB+mDhTVj6NKZf9EKrsjE5XDYGVf0pgxhsKLCE5qfTATheO+GC9FMG3GzslJ7DaqmcC/J4YB9/
	rNXeTV6Me96wkHZcJoQOzmWE/MhxkCQJp4BpRnCM+mZW09ez8u16TNU66H0DlPF9dq4dnLxmlJd
	oN4VIIemYfDcXyWtd5D++/lTl4pPfJ3gaQItPqErJrj6LLj0flHTE102apXMaSzMUswYES94s+C
	l4puQS2DXGaBjSvj8lzHbl85elWJ45MqBsxWHc7ILd/5VMHmYaSoUxujmbZBUcWkZc0ADkqwCvk
	BLEz0utzOD+FUVLixajbW3Yie7QACsFVIUQY2rhlWxksWW9eLfxpYHdWlCjbT3BrMbILTkrmDgX
	4UDK2d5B0G3CXF3SCMajE5wwqQekUN3DQR1zcl4wXvqsWA==
X-Received: by 2002:a05:6a21:e01a:b0:3e1:fa57:1d4f with SMTP id adf61e73a8af0-41c5b6df871mr5283849637.59.1796915271747;
        Thu, 10 Dec 2026 07:07:51 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:1df9:a600:c693:b19f:ada0:748])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce172f7c087sm3919737a12.0.2026.12.10.07.07.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:07:51 -0800 (PST)
From: Vernon Yang <vernon2gm@gmail.com>
To: david@kernel.org,
	akpm@linux-foundation.org,
	muchun.song@linux.dev,
	osalvador@suse.de,
	manfred@colorfullife.com,
	dave@stgolabs.net,
	nao.horiguchi@gmail.com,
	hannes@cmpxchg.org
Cc: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Vernon Yang <yanglincheng@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2] ipc/shm: fix SHM_HUGETLB size overflow in newseg()
Date: Thu, 10 Dec 2026 23:07:43 +0800
Message-ID: <20261210150743.613959-1-vernon2gm@gmail.com>
X-Mailer: git-send-email 2.56.0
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

From: Vernon Yang <yanglincheng@kylinos.cn>

Two missing size overflow checks on the SHM_HUGETLB path in newseg()
allow shmget() to create invalid shared memory segments:

1. hugesize = ALIGN(size, huge_page_size(hs)) can wrap to 0 when
   huge_page_size(hs) > 16 MiB (e.g. 1 GiB) and size is near SHMMAX.
   This creates an unattachable segment backed by a 0-byte inode with
   no reserved hugepages while charging ns->shm_tot.

2. hugesize is passed to hugetlb_file_setup() and assigned to signed
   loff_t inode->i_size without checking MAX_LFS_FILESIZE. With
   SHM_NORESERVE and hugesize > LLONG_MAX, hugetlb_reserve_pages()
   succeeds and leaves an inode with a negative i_size.

So check for ALIGN() wraparound and (u64)hugesize > MAX_LFS_FILESIZE in
newseg(), returning -EINVAL for both.

Fixes: af73e4d9506d ("hugetlbfs: fix mmap failure in unaligned size request")
Closes: https://sashiko.dev/#/bug/linux-839d5886-6759-40eb-860b-64bf7599f112
Cc: stable@vger.kernel.org
Signed-off-by: Vernon Yang <yanglincheng@kylinos.cn>
---
Changes in v2:
- Move the MAX_LFS_FILESIZE check from hugetlb_file_setup() into newseg()
  so oversized MAP_ANONYMOUS | MAP_HUGETLB mmap() calls preserve their
  existing error codes (e.g., -ENOMEM instead of -EINVAL on 64-bit).
- Cast hugesize to u64 before comparing against MAX_LFS_FILESIZE to avoid
  a -Wtautological-constant-out-of-range-compare warning on 32-bit W=1
  builds.
- https://lore.kernel.org/all/20261208130536.291507-1-vernon2gm@gmail.com/

 ipc/shm.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/ipc/shm.c b/ipc/shm.c
index 83ac223352ba..2e31ce05715a 100644
--- a/ipc/shm.c
+++ b/ipc/shm.c
@@ -748,6 +748,10 @@ static int newseg(struct ipc_namespace *ns, struct ipc_params *params)
 			goto no_file;
 		}
 		hugesize = ALIGN(size, huge_page_size(hs));
+		if (hugesize < size || (u64)hugesize > MAX_LFS_FILESIZE) {
+			error = -EINVAL;
+			goto no_file;
+		}

 		/* hugetlb_file_setup applies strict accounting */
 		if (has_no_reserve)
--
2.56.0

