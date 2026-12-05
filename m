Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796483790;
	b=aIGFlXPkCN1rT9psAjlBHfDo9SEJhxU9Ip7wTFUEeyOAMTE6b6+zy3/5xoTwgZvGMZvb
	 NUW6oPqXEuDXNGPDAwDegdu1uuKDfSCD1xgA6L7unjArfQLqH8GGJMD6dgXkUKzIQL9eF
	 iIgNNzHs+V/Z3rqrFbBTAUiEYt0zmmqhjJO08zv2QQeWBnN+Votw/UaPCJw6dOD5UYdiJ
	 2fnUsRB6tCDdqK0StvzQWf2JayHwhZZJG8RNjTIH9G3LyYCRrldTrjrTuxVmJ2zZmdVlM
	 0ijAVGVgpdcjgUUnvCJgZ16FX90GkjHE5cvPNUWmvwdrvHiawuROA4k7YD406lGlCcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796483790;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=QKRZb0CtS3VfuBUFxFCSPqiUG41AsnZBOUI7vZVpe90=;
	b=vJeOFv4igdV+qXSkDXjG8kDBlZCG0SZmmN8GNq8r0gca2pfCIr9ipEt/B5JCuMYcUq+1
	 yxmXPzvl+tN2DPnV0RD3UU21dbM8doNXnI8LFJREmZfbGGKAhuQj8DX2i7lR2KH4worjk
	 XBRpar0gLwdWEs1CpnHViOqiyt4M+e4Hbg63V29fuZQwcwOnQYDWhOWGDKBomGHIHclqf
	 eIH51JYCn56b0MW40LfqtH5Sy5qH3nPozCeMPpGDO68s90TyRLCF7Ae+aC7j5570Twq2W
	 w+2kvbA5EtrpBdO33MiLLiTWPnimjq/H+zaV0x+u7FDlrqgTQffXZwujaIFDKjQzfag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EsCN+1kZ;
	arc=none smtp.remote-ip=95.215.58.184
Received: from mta1.migadu.com (out-184.mta1.migadu.com [95.215.58.184])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C13CC606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 15:16:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C13CC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EsCN+1kZ
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=UpvmOX6EFKlzxamPB54cGsg3Jd81xo4cgjAtG2ND8Ss=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796483787; v=1; x=1797088587;
 b=EsCN+1kZgsrbe1t/e8EaMGKURhTPZz6S2UPYKIEGA5neEJ6y2t6o4+oZAyMGwx0l3KBc69aF
 lRkIkRkCZv1Mm0S9ecaPToGAwszGni+/No7wHU2O1DbcIhsJZq4Gr1DcgPNpV5gJgEMrbCJ4RFC
 8EzlYNW0YtqB41TDD8BtGY5M=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 23498e8392d4346c;
	Sat, 05 Dec 2026 15:16:27 +0000
X-Mizu-Trace-ID: 23498e8392d4346c
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Sat, 05 Dec 2026 10:16:07 -0500
Subject: [PATCH v4 1/3] dma-buf: align large mappings to PMD boundaries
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261205-feat-udmabuf-huge-pfnmap-v4-1-c1e1a1d22e27@linux.dev>
References: <20261205-feat-udmabuf-huge-pfnmap-v4-0-c1e1a1d22e27@linux.dev>
In-Reply-To: <20261205-feat-udmabuf-huge-pfnmap-v4-0-c1e1a1d22e27@linux.dev>
To: Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Shuah Khan <shuah@kernel.org>
Cc: =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 "T.J. Mercier" <tjmercier@google.com>, Philip Yang <Philip.Yang@amd.com>, 
 linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linaro-mm-sig@lists.linaro.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>, 
 Natalie Vock <nat@pixelcluster.dev>
X-Mailer: b4 0.13.0

A dma-buf exporter whose buffer is backed by physically contiguous memory
can map it with PMDs from a ->huge_fault() handler, which only works where
the user address and the buffer offset are aligned alike to PMD_SIZE.

dma_buf_fops has no ->get_unmapped_area(), so mmap() places a dma-buf at
whatever page aligned address the default allocator returns. A 4 GiB
udmabuf, for one, lands 616 KiB past a 2 MiB boundary, and then none of
its PMD-sized ranges can be mapped with a PMD.

Use thp_get_unmapped_area(), as filesystems that support huge mappings
do. It aligns a mapping that covers at least one whole PMD to the buffer
offset and leaves smaller mappings where they would be placed anyway.

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
Reviewed-by: Christian König <christian.koenig@amd.com>
Reviewed-by: T.J. Mercier <tjmercier@google.com>
---
 drivers/dma-buf/dma-buf.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/dma-buf/dma-buf.c b/drivers/dma-buf/dma-buf.c
index c81c0e2ed4f87..2db3059824c71 100644
--- a/drivers/dma-buf/dma-buf.c
+++ b/drivers/dma-buf/dma-buf.c
@@ -608,6 +608,7 @@ static void dma_buf_show_fdinfo(struct seq_file *m, struct file *file)
 static const struct file_operations dma_buf_fops = {
 	.release	= dma_buf_file_release,
 	.mmap		= dma_buf_mmap_internal,
+	.get_unmapped_area = thp_get_unmapped_area,
 	.llseek		= dma_buf_llseek,
 	.poll		= dma_buf_poll,
 	.unlocked_ioctl	= dma_buf_ioctl,

-- 
2.43.0

