Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798599211;
	b=DnnTa6q/VCHfIn4yllbNjKhA5cTXyyBwuok3AQEFR75yufKmf4SLB9V4nRStDZJ3ItJd
	 EasKjr8adDQUhCc3Mgi4Z3YVd256AcHrptld4GwATRFieiljjAz2s/9QcT41k60tgM8CP
	 aoDfqMeTCnW5zqW3reiGJDhP4+08JoPyhjSqBx2nDdSsHauXOX3DhdZke1hcYygsitc1a
	 87LAeJa+vzmKEHkeDS6LZzq/8X9EQPaGTRr7ZICHwfB83FQVlLcPC+ceE2IsqyPBcdNxf
	 o50Scwj2zL53u9ldYPnDFYayC0OJYSEeLg9Sco+ywtVP2IyP6Gu9qBdrURP6krTOp6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798599211;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=/Ru4re9oaBrkPd4e8NCoRS6oGGu1qgrlYXdFhX+7Ix8=;
	b=QDOkGUgG9tQtru0YkgSVfeYl2XmCTDpZKcVnhQ0GWM9iiiymLSB+/KcKyFiHGZzDeMcB
	 jMzmP4WSGZxF2x/taRsbP/PAZXbBIzg04P03dc2EbuxLiIbYlNPI3hD8LL39jVWHuXtbB
	 zA8URT0Q4OQE9sQ2BA85lzzjJfVWvlCSEe0S+Hl5poHqYToAc0f2xLJRAr5claivYgP45
	 UVL7CNdcTP2njuU2f10JY8o+1+BFQpnxD7DSTTxlTlDgi8FfTITw7XQYitnewyhDZ1dKV
	 FB+QL83gGLORsLUHlMNMVfjXHr3Mnbhwv8DaRoHNMlTCchTdjt2sB9+5W28eQM6WZTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ba7BVNP8;
	arc=none smtp.remote-ip=91.218.175.20
Received: from out-20.mta0.migadu.com (out-20.mta0.migadu.com [91.218.175.20])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FB9E606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 02:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FB9E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ba7BVNP8
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=PXz1CWG7JYa+MTp+p9ZJ5HOmIDzI/PHqKqXCViSRp20=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798599208; v=1; x=1799204008;
 b=ba7BVNP8bVDm3LXFR4ki49qeCfwtZY+87c9X1deE9AKzZC8r1nRfC8ENv6LoTBNq0dF1i6DU
 BseWVRUImNourY3U4eolvsJMsiFfyVLM/0oIa9K2SLBoY0ue5As68icSMIvcQzPb7u8QEAJL25F
 0TKWkgpBuVpyayVQOE2Dmz8M=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 01b2462b07f66fc3;
	Wed, 30 Dec 2026 02:53:28 +0000
X-Mizu-Trace-ID: 01b2462b07f66fc3
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Wed, 30 Dec 2026 10:53:10 +0800
Subject: [PATCH v3 2/2] mm/filemap: extend VM_SEQ_READ readahead below
 descending faults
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261022-bug-mm-mmap-readahead-descending-v3-2-30401a597474@linux.dev>
References: <20261022-bug-mm-mmap-readahead-descending-v3-0-30401a597474@linux.dev>
In-Reply-To: <20261022-bug-mm-mmap-readahead-descending-v3-0-30401a597474@linux.dev>
To: "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Jan Kara <jack@suse.cz>, Andrew Morton <akpm@linux-foundation.org>, 
 Vishal Moola <vishal.moola@gmail.com>, fujunjie <fujunjie1@qq.com>
Cc: Roman Gushchin <roman.gushchin@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, linux-fsdevel@vger.kernel.org, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.12.0

On a VM_SEQ_READ mapping, a synchronous fault reads ahead from the
faulting page towards higher offsets through page_cache_sync_ra().

A reader that moves towards lower offsets finds the pages above the
fault already cached, so each of its faults reads a single new page.
page_cache_sync_ra() also looks for a stream only below the fault and
takes it for a small random read.

When the fault hits the last page of an aligned block of up to
VM_READAHEAD_PAGES, the page above is cached and the one below is not,
read the window of ra_pages that ends at the faulting page instead. Raise
the folio order each time a window extends the previous one, as readahead
towards higher offsets does. Leave a congested cgroup to
page_cache_sync_ra(), which then reads only the faulting page.

Reading one byte from each page of a 2 GiB file, last page first, in a
MADV_SEQUENTIAL mapping with a cold page cache and read_ahead_kb 8192
(median of six runs):

                    before     after   change
  time (s)           43.50      0.52   -98.8%
  major faults      524288       288   -99.9%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 mm/filemap.c | 30 +++++++++++++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index 39f993845b7e..016c8cf301ac 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -3473,8 +3473,36 @@ static struct file *do_sync_mmap_readahead(struct vm_fault *vmf)
 			return fpin;
 
 		if (vma_test(vma, VMA_SEQ_READ_BIT)) {
+			/*
+			 * Expect a stream that runs towards lower offsets to
+			 * fault on the last page of an aligned block. Random
+			 * reads seldom do.
+			 */
+			unsigned long nr = min_t(unsigned long, ra->ra_pages,
+						 VM_READAHEAD_PAGES);
+
+			nr = rounddown_pow_of_two(nr);
 			fpin = maybe_unlock_mmap_for_io(vmf, fpin);
-			page_cache_sync_ra(&ractl, ra->ra_pages);
+			/* A congested cgroup reads only the faulting page */
+			if (blk_cgroup_congested() ||
+			    !IS_ALIGNED(vmf->pgoff + 1, nr) ||
+			    !filemap_descending(mapping, vmf->pgoff, 1)) {
+				page_cache_sync_ra(&ractl, ra->ra_pages);
+				return fpin;
+			}
+			/*
+			 * Read the window that ends at the faulting page, with
+			 * larger folios each time it extends the previous one.
+			 */
+			ra->order = ra->start == vmf->pgoff + 1 ?
+				    ra->order + 2 : 0;
+			ra->start = vmf->pgoff + 1 -
+				    min_t(unsigned long, ra->ra_pages,
+					  vmf->pgoff + 1);
+			ra->size = vmf->pgoff + 1 - ra->start;
+			ra->async_size = 0;
+			ractl._index = ra->start;
+			page_cache_ra_order(&ractl, ra);
 			return fpin;
 		}
 	}

-- 
2.39.5

