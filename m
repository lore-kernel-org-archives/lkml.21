Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534673;
	b=WEVGIiH6rA9eSngZlfb0DXOf17uTQJGbxD1A1coksxg40QF0CGIcsiCrhLSfIe1IR3Vu
	 95O7qoj0qfQgJ6ZzUjThAe5ELNRcWp2vKCIPw369/1XuRkKu0gyKodxpDbgdZBFLFBWaJ
	 l9yyaHMBImXWkk8H3zOZ+146GGAR9pgEaT2Tg1FuU1Z/32ZK/7U5kZOIdXaxHeNJJ9vRa
	 Afs0S1ej+WYtAFkc3x5OOGQHzaDsCGK07XvCq/1kQO8oj4P5JxB4XTXhv5oNDFXtxvWRh
	 UV9WFLGKMKeKrm8rtEvlTBB5vMAtPwhbpPSy8B+thp3LpH12O+2FWemEfajeMn0pk3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G/BPj8iooAvYgdZc5PFkvQfvgJpgy+2tMXKCzqEjN70=;
	b=5ZGhqvvLl4Ds+sFj71HqwxUiv4m3SzM9EohPMbyRaIrprwujtqoKf2ugoWZw4K9QAcY1
	 uQ0BR3UbNCy379EcaMEdbOWCxy9Tv0+qj9gd6rBgdLtZhSr0UEdkMuMzlxuZhNYA8XxDp
	 lAExYxGV9kiHvfRu1Ihfa6DzOkp65YKI1exR/CC2SftXkWS5lpGW4snhfIpchbn0mmL7H
	 d9BKFOw6nMsgWDSSn9pErRn9TVD72AVRzOEENG1QSboE8HXf7/zw0TEHxruE1crPTx2UQ
	 4zV4em8eq660MlyCYeK7iLOaFXp8v0VoQMT5InR2sDDMHpNv35XlhZ9H1TsD7q7xRww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FUOmx0LF;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41006606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:11:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41006606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FUOmx0LF
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94de109e147so125783985a.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:11:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797534672; x=1798139472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G/BPj8iooAvYgdZc5PFkvQfvgJpgy+2tMXKCzqEjN70=;
        b=FUOmx0LFQb0G/a1qqyUWmXk8otanNz2/PLDWCraPz0p/JWt0y139b3O9QCjqSS3Ygm
         Baf2yiDMwd3bSFZODj01xqtGHzMBTeMc8sOocg6Op7yeT033KiyzoEiFDoQMocp0CAfu
         SgSXz0txqVA8VspxmguJYfwQ1Qos4d6yjUK6lK/zKsUlQrW5RdbPjaIYXZUYGHbOPZZU
         q6HarbXUi6K90GVVwhp2Xm0hKFB7L858VZa4ErxYNgNWsDVzWvW9EGvKHqDY6pANW70J
         5u+pKTz+auBrEz4vJFS9rQFIDUiJokOkaErJrBPb5vPVXR+U2RCA7loKR56W1q7+btG5
         V/MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534672; x=1798139472;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G/BPj8iooAvYgdZc5PFkvQfvgJpgy+2tMXKCzqEjN70=;
        b=i9JMwK7HMCKXYnKSfVYFL/edQBPduRrs8hIqp6Stap/Ke5vR8czrEqTpFnfOFOBNQz
         IogcJA8d5v9AxyG9ZZOxG6vG7LyNK/wky4KZMl100IRC7MjnUCyFli+7ixzNDHmkFDUu
         J1CMBcz9XKm0cwZhH2W+0QU852/l7BWHPmPHhQLYDEsF6bCZppV3aoK9sPKa6veB6Lkb
         qEACYZxvDz+EW0bdo03x3XbAFeqot1HU6a+j8XkCaxR0seBLvfgqG/YgD2TsHn5w3zyO
         ny1fbLtARCj9ocM5GFlDmVuYEPTfYm+nPFiEch7cc5kL5nM4f5d7a96wyQBJ7JGec3it
         Hiaw==
X-Forwarded-Encrypted: i=1; AL+hErGNUjqQfvr7tplddbB69TJiotGiDUegt4bqrqzuM4tu1WmFLDaIaFhxCP37ehsgKuF+UtKTM4YsCo9Eac4=@vger.kernel.org
X-Gm-Message-State: AB4q+uErBXRgzP1JSYHU9EVsLrtRlhAYeTU7keS1V/iNm5gzizugP7jm
	PqGKo54KHCRMgIDAcHAgrY/tnnx3NaXW/iWSas72Xi5bNj221HP5jiFk
X-Gm-Gg: AZFdTZfnoTFYJ6hlm8sLjs8vWp79MxEXEl+GI+BZ4+qxt5JPHSyho1NjcevkXsLlikO
	0UgyjjE3TEQyyIwx4x9P0/gR9DCtKxNCmUxSpRCqGBmShZ6YP2xl7u2W3RzlFdYzXq45Vyf/l+y
	4AIZ0T+jzv0D5oSHVvGOUHAAy6KHj06WS0WjkcBmWaZgB2kV8bXbYNPHNS9IWqNcKSZKC2GObqv
	+Bsw/JPFnf/RPfdq1HSTxxH3+/47FTGc32I8Zkk9cvJm2Q7OaD8u6BNNI8ZtjhsKycsjXE0xoAY
	z8CaD9M4v9c5PiTCoMQRUnELrIhnkUNyNB8mvbuTYmHsJ53kkFTj6RPpBYi1u/I4XnmZXT/sppk
	2iiSLVz30T0WPLdR2QIpYVPhITc8TIH0tw8StlyeDrpKDow8Vvmez+FXbhybNx1HeLmo8d3I658
	VISPqiDfcRqUqZNWnqWlkZUTTKEcLxxa72wOAAFftUG+GOhhZSPxhmoDsvq1VMK93jUfKtznrbc
	KQBwpir7jEbb+Krigp6xjoNJguaIrvxWEDkyiKNLK8LK+o8HmANJxrQ7oNTA02PcB/mR4lyjFVw
	2+V30UEuvxr/fXArG4W3yKhTsRm7OfhtLXi1FkHnDEyRquxr7S/Za3nhLLyZGqpA/nOH//nihzN
	JPK4CF62M2aleIdD3CX0qO1sTVg==
X-Received: by 2002:a05:620a:2808:b0:949:c454:291b with SMTP id af79cd13be357-94e6e1faad8mr853709385a.37.1797534672286;
        Thu, 17 Dec 2026 11:11:12 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94dfe81f958sm369075885a.15.2026.12.17.11.11.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:11:11 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] perf/core: Fix 32-bit truncation of address filter file offset
Date: Thu, 17 Dec 2026 22:11:09 +0300
Message-ID: <20261217191110.35-1-ndokutovich@gmail.com>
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

perf_addr_filter_vma_adjust() computes the VMA file offset as:

    unsigned long off = vma_start_pgoff(vma) << PAGE_SHIFT;

On 32-bit kernels unsigned long is 32 bits, while a file mapping can
have a page offset large enough that the shift overflows.  The truncated
offset is compared with the filter file range in perf_addr_filter_match(),
so a filter matching the low truncated range can be applied to a VMA
mapping a different part of the file 4 GiB or more away.  perf_event_mmap()
in the same file already casts vma_start_pgoff(vma) to u64 before
shifting.

Use u64 for off and widen the comparisons in perf_addr_filter_match() so
the full file offset is matched.  Replace the endpoint-sum range checks
with subtraction-based half-open overlap tests so that adjacent ranges do
not match with a zero-length range at the 4 GiB boundary and endpoint
additions cannot overflow.  Use min_t(u64, ...) for the clipped size.

Fixes: 375637bc5249 ("perf/core: Introduce address range filtering")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 kernel/events/core.c | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 0b015a868df6..0ea60e68eab6 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -10074,7 +10074,7 @@ static void perf_event_mmap_event(struct perf_mmap_event *mmap_event)
  * Check whether inode and address range match filter criteria.
  */
 static bool perf_addr_filter_match(struct perf_addr_filter *filter,
-				     struct file *file, unsigned long offset,
+				     struct file *file, u64 offset,
 				     unsigned long size)
 {
 	/* d_inode(NULL) won't be equal to any mapped user-space file */
@@ -10084,13 +10084,10 @@ static bool perf_addr_filter_match(struct perf_addr_filter *filter,
 	if (d_inode(filter->path.dentry) != file_user_inode(file))
 		return false;
 
-	if (filter->offset > offset + size)
-		return false;
-
-	if (filter->offset + filter->size < offset)
-		return false;
+	if (filter->offset < offset)
+		return offset - filter->offset < filter->size;
 
-	return true;
+	return filter->offset - offset < size;
 }
 
 static bool perf_addr_filter_vma_adjust(struct perf_addr_filter *filter,
@@ -10098,7 +10095,7 @@ static bool perf_addr_filter_vma_adjust(struct perf_addr_filter *filter,
 					struct perf_addr_filter_range *fr)
 {
 	unsigned long vma_size = vma->vm_end - vma->vm_start;
-	unsigned long off = vma_start_pgoff(vma) << PAGE_SHIFT;
+	u64 off = (u64)vma_start_pgoff(vma) << PAGE_SHIFT;
 	struct file *file = vma->vm_file;
 
 	if (!perf_addr_filter_match(filter, file, off, vma_size))
@@ -10106,9 +10103,10 @@ static bool perf_addr_filter_vma_adjust(struct perf_addr_filter *filter,
 
 	if (filter->offset < off) {
 		fr->start = vma->vm_start;
-		fr->size = min(vma_size, filter->size - (off - filter->offset));
+		fr->size = min_t(u64, vma_size,
+				 filter->size - (off - filter->offset));
 	} else {
-		fr->start = vma->vm_start + filter->offset - off;
+		fr->start = vma->vm_start + (filter->offset - off);
 		fr->size = min(vma->vm_end - fr->start, filter->size);
 	}
 
-- 
2.43.0

