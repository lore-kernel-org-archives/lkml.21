Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663732;
	b=pINux2b/jwy14ol2lsCaBkswiXzVMOoTdepB8n9z53DgbVQVfbcKzozATP4PGQ7/QW1k
	 xX7oK0BezXiUwVt+fCklzKk4ytFhbkh+hIPPQTpUv6TVTvF5tZF5uK5cD20aByJgRuWc0
	 DzRy7QkwT7VdJ8lfXthFwIBvYlYAEEpvb361BRlAyytvSC98d7qBBeCycDmdWGgkSQ/vX
	 42AmAF3IUq6q2iS+ZODChPxx9XoVs9k/Box7jlnHf6DCH+cA802x5lZnk5BQ25fGo4VVB
	 x39OyEDZjTafF200Fv4Ccbdu9aJOwcDGzNj60GNwYw/k8uKvRoLtO9cGs41ObVsrySw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pa0La+wyijMEEHxoVA8jr87KVYoL7wtl5qYxamjmTKo=;
	b=X7YsJcgG/77iq7vIFIuNDNR2eK590f2WFj7ov+NkwWYxvIVegjSJtQKDOpPz32Md3sPq
	 Fxra4H04NqUTKxMcs1Uvl81bQW0EYZyqCzak75B+GbEFo5dDg6/v5wZ1+BfOkyUIXuw58
	 tz93hYL/Hwzu84/0QC/XMnNjHNci1sim1QYQMQTr5gRfNuOQO5Vu1NxsDQYxcxwhYndP8
	 luhe2F+7S1kPgVwxTKc21pzG0fJ7+LLTTq7wcag6aa7UseWHI4IKfxorQfHx6SFDiqD3M
	 8RRApyBKHrvBGC0tnpcXGxk+4rpeFym5NdJH/Xt16e4DvU9LKY+UxTAKftCR95Or89Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cs.unc.edu;
	spf=pass smtp.mailfrom=cs.unc.edu;
	dkim=pass header.d=cs.unc.edu header.i=@cs.unc.edu header.a=rsa-sha256 header.s=google header.b=CBYPLbHF;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA77F606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:15:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA77F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cs.unc.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cs.unc.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cs.unc.edu header.i=@cs.unc.edu header.a=rsa-sha256 header.s=google header.b=CBYPLbHF
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-921e49d62d4so22201826d6.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:15:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cs.unc.edu; s=google; t=1796663730; x=1797268530; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pa0La+wyijMEEHxoVA8jr87KVYoL7wtl5qYxamjmTKo=;
        b=CBYPLbHFlO5ccmUoHhzMxFfTHUVp5C5zH5Vq3rACZ5nMwP74j66srFF/mNekuvSGx9
         U/y1Zmp5eyo52/jUKHxGFaYg3uTvayp6pjSLUq31jG0WQqW50DtDQgILDk4ejkIacvIo
         ZVl1yikzUfz4Oer2miQSxGVEg73y00UXSpTpzja2E2v0cVYsU5paX88i6Rb7C5oevaPb
         Y/CakwLgWKjJpEs5h/3DFMmTcVBWCebBrWXMfkpfkAVlxOel8AQUeAj4bhcGBx6+lYb/
         CctZTIyboc9C29UmOBwQSaDgPPiDqsSmdWQwfV6qTH09mE76NmjQfXtRKcHDifd8iFMF
         wXpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663730; x=1797268530;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pa0La+wyijMEEHxoVA8jr87KVYoL7wtl5qYxamjmTKo=;
        b=EG1uEGotbOid680mrlQm9YbUdL6nYrUV7N6fyBVSvBjZZGSZAaGwscG08AUlEGTLXA
         7UUUNCiKdy4d23YnmJxEfP90Ul9P2GNO64mKBqMzJ+FRJUX7Pn0vpBAreJfp1hPfAc1u
         ow1VFY/GvnnqaTJoOwgDcuRJmR4F8YY5tRVkwEtFmDZBz6pSHK5zTWJ68uJmvLbLPU/b
         FV3WfX55l3bt0eUe6pFzfdJSpW3B3IGDQ7/eFPZXqyw76OxK6bCM5fbIdxaL2T7uNFB5
         pZPJJhjXODq5vP50XE5/So0akkJDGBU7m7Zk7BjBKQV8knqYwvgBjAZzHbikSkljyZaz
         vsQA==
X-Forwarded-Encrypted: i=1; AL+hErFCcef5lCEC4zcHcSvg5WQVZk3pbLQ+zaktoFJM5sSs+knLFhE/8r7cUAjc+kzknchgmlmPsZAqDFzz7lk=@vger.kernel.org
X-Gm-Message-State: APuU4Z99VQfyoyS4/Sop3NPV/nnHczAmexfD3QOiA73AOhWygyoYAnSb
	EqpRN9Nm+HdZ/IFYKfeidwpB1HLkILPQUKh2HYRzLY148RBQ9+TYrv1pd8zdMn/DWg==
X-Gm-Gg: AZFdTZf517jq3WpaROOyDXBoCNsnRSuw5+iM6q8xwEW0Og6/hSh2GEyoeyyJ4h75g1X
	zLg/1pQJYvtbUA1hLIfnr092sXLFlgvN3YJID0PaCESxCD1RM5vSXpLq2BvKJX4vcEjZ4e5sxAt
	1/fmBr/+9qxVtFX7071X7zZ0AtZMPEl2Xzc84pFsqfgIO13maUDh0yoVo/g2Mwq28Yz+QpAqh7F
	Epso606YI4gE1iMGiIrf9TbbTVw7/Fss9CCf25ckaeALTniC9f1SfCE6AgIEvLnq9+ZCepGtBIq
	OPjjGWDhtTW9f2UK76ut+79CYj2eEx6xSF07GDBPUIm5FsMeSpd0zrfXADECOWDSFCXjNGYcs1X
	ow7d4nsQo0hHBUBBt7DnZNloleeN6vW1+wdotT+A3L8a6U1N+ubH2YVq8Gxt7cu3HMeiOH9pOrn
	MUpf411UJsY+zZ6/GJVFfGY389Oy8wIBjUj/CgaTDctd7F54XFYJWQ4gFFemIuv5VSiI6kzeqvI
	XoS94flpGQTMGX+5sEaO84ZpcmpDaf1yk4S9Qg46OE5tPEs6HefZU6c76+pvwsFw6jG9ARHsfn6
	enLm+juqqYvvi9GRgrjLoT9ZVWV8ipvJxlK0TnJN/37NlcRv+DBG3WE3abaYxV+ISWgxUZHMZQ=
	=
X-Received: by 2002:a05:620a:880e:b0:949:7497:7c1c with SMTP id af79cd13be357-94a82f1fd13mr1532042785a.60.1796663730446;
        Mon, 07 Dec 2026 09:15:30 -0800 (PST)
Received: from cobra01.cs.unc.edu (cobra01.cs.unc.edu. [152.2.130.143])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f38b794sm970028985a.6.2026.12.07.09.15.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:15:30 -0800 (PST)
From: Hengyu Liang <hengyul@cs.unc.edu>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>
Cc: Baoquan He <baoquan.he@linux.dev>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	John Hubbard <jhubbard@nvidia.com>,
	Peter Xu <peterx@redhat.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] mm/gup: fault in ranges that start at address 0
Date: Mon,  7 Dec 2026 12:15:26 -0500
Message-ID: <20261207171526.1621748-1-hengyul@cs.unc.edu>
X-Mailer: git-send-email 2.53.0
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

Commit a7797e74bd39 ("mm/gup: clean up codes in fault_in_xxx()
functions") made the loops of fault_in_readable(), fault_in_writeable()
and fault_in_safe_writeable() stop when the current address is 0, to
detect an overflow.

However, the loops then do not run at all for a range that starts at
address 0, and the functions report that nothing was faulted in. As of
now, a write() from a buffer at address 0 fails with EFAULT when the
page is mapped but not present yet. Mapping address 0 is uncommon today,
and usually only root can do it, because of vm.mmap_min_addr.

The issue can be reproduced with this program, run as root:

    #include <fcntl.h>
    #include <stdio.h>
    #include <sys/mman.h>
    #include <unistd.h>

    int main(void)
    {
            int fd = open("file", O_WRONLY | O_CREAT, 0644);

            mmap(NULL, 4096, PROT_READ | PROT_WRITE,
                 MAP_PRIVATE | MAP_ANONYMOUS | MAP_FIXED, -1, 0);
            printf("%zd\n", write(fd, NULL, 7));
            return 0;
    }

Before commit a7797e74bd39 ("mm/gup: clean up codes in fault_in_xxx()
functions"), the result is:

    7

After that commit, the result is:

    -1

With this patch, the result is the same as before that commit.

This patch computes the page-aligned end of the range first, 0 if the
range reaches the top of the address space, and runs the loops until the
current address reaches it, like before that commit.

Fixes: a7797e74bd39 ("mm/gup: clean up codes in fault_in_xxx() functions")
Signed-off-by: Hengyu Liang <hengyul@cs.unc.edu>
---
v2:
- Compute the end of the range before the loops instead of stopping at
  address 0, and drop the old comments (David Hildenbrand).
- Say that mapping address 0 is uncommon and usually needs root
  (David Hildenbrand).
- Drop Cc stable.

v1: https://lore.kernel.org/all/20261125173202.3636133-1-hengyul@cs.unc.edu/

 mm/gup.c | 36 ++++++++++++++++++++++++------------
 1 file changed, 24 insertions(+), 12 deletions(-)

diff --git a/mm/gup.c b/mm/gup.c
index 7605da0e06d8..f9af6034248f 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -2075,16 +2075,20 @@ static long __get_user_pages_locked(struct mm_struct *mm, unsigned long start,
 size_t fault_in_writeable(char __user *uaddr, size_t size)
 {
 	const unsigned long start = (unsigned long)uaddr;
-	const unsigned long end = start + size;
-	unsigned long cur;
+	unsigned long end, cur;
 
 	if (unlikely(size == 0))
 		return 0;
 	if (!user_write_access_begin(uaddr, size))
 		return size;
 
-	/* Stop once we overflow to 0. */
-	for (cur = start; cur && cur < end; cur = PAGE_ALIGN_DOWN(cur + PAGE_SIZE))
+	/* Page-aligned end of the range, 0 if it reaches the top. */
+	if (check_add_overflow(start, size, &end))
+		end = 0;
+	else
+		end = PAGE_ALIGN(end);
+
+	for (cur = start; cur != end; cur = PAGE_ALIGN_DOWN(cur + PAGE_SIZE))
 		unsafe_put_user(0, (char __user *)cur, out);
 out:
 	user_write_access_end();
@@ -2144,17 +2148,21 @@ EXPORT_SYMBOL(fault_in_subpage_writeable);
 size_t fault_in_safe_writeable(const char __user *uaddr, size_t size)
 {
 	const unsigned long start = (unsigned long)uaddr;
-	const unsigned long end = start + size;
-	unsigned long cur;
+	unsigned long end, cur;
 	struct mm_struct *mm = current->mm;
 	bool unlocked = false;
 
 	if (unlikely(size == 0))
 		return 0;
 
+	/* Page-aligned end of the range, 0 if it reaches the top. */
+	if (check_add_overflow(start, size, &end))
+		end = 0;
+	else
+		end = PAGE_ALIGN(end);
+
 	mmap_read_lock(mm);
-	/* Stop once we overflow to 0. */
-	for (cur = start; cur && cur < end; cur = PAGE_ALIGN_DOWN(cur + PAGE_SIZE))
+	for (cur = start; cur != end; cur = PAGE_ALIGN_DOWN(cur + PAGE_SIZE))
 		if (fixup_user_fault(mm, cur, FAULT_FLAG_WRITE, &unlocked))
 			break;
 	mmap_read_unlock(mm);
@@ -2176,8 +2184,7 @@ EXPORT_SYMBOL(fault_in_safe_writeable);
 size_t fault_in_readable(const char __user *uaddr, size_t size)
 {
 	const unsigned long start = (unsigned long)uaddr;
-	const unsigned long end = start + size;
-	unsigned long cur;
+	unsigned long end, cur;
 	volatile char c;
 
 	if (unlikely(size == 0))
@@ -2185,8 +2192,13 @@ size_t fault_in_readable(const char __user *uaddr, size_t size)
 	if (!user_read_access_begin(uaddr, size))
 		return size;
 
-	/* Stop once we overflow to 0. */
-	for (cur = start; cur && cur < end; cur = PAGE_ALIGN_DOWN(cur + PAGE_SIZE))
+	/* Page-aligned end of the range, 0 if it reaches the top. */
+	if (check_add_overflow(start, size, &end))
+		end = 0;
+	else
+		end = PAGE_ALIGN(end);
+
+	for (cur = start; cur != end; cur = PAGE_ALIGN_DOWN(cur + PAGE_SIZE))
 		unsafe_get_user(c, (const char __user *)cur, out);
 out:
 	user_read_access_end();

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.53.0

