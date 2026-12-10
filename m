Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928787;
	b=eB+Cj5PZyQIChgcsqepID3uu9CYZ5tRt1HZFSpUolgtmLqFfYOd0APKY73rzE37QvhgP
	 KiCM3ugh0WF2qsVLmcjd1nMrna/LFlgNk6UNhAPMPXSBTb0VJbqbtLmfT/Av6NAGIQOyD
	 uoCw1Ti8U9DZckEiSfXiw+ZAs79UH4Pg3dkHD8K+V6jHkCYPYmZ5ujV68svJLqBdY0oIC
	 EpkvBGvIOoJOlDaCbqdtbCQPqLktC+BjuSlJwaiAIvHnhNGbIBy+GrD+YGeqOXorpLc2L
	 fPuO0fk9OggCA7shGf/JT2GEiohzTLedLV4SYOHA4pLJzRvDSpTbfxfl3BvEyEMj/3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N53CvFDEaJ3/llDsRexir9eNgaxvNbNtnPmmTx90e0k=;
	b=N7S1devAPZWfd2qw8K84lhNFrLrgYe3ImzoGSrVDJ8E+5H3WB2PbQiXzGwdR+opkSwM6
	 nLO70t6L5homgXD1kMaj+bUQRRE2Sb8mzg/c8B92oARhBpFKDN8sHV1Hd/PgoM6FGALhk
	 X+m8wv9OJSFuOisvzxhwbl+3WAVPl0jQkjDZWUdvY3jBCBi3gymR6UXkCc/Bj1JYfL9YA
	 P9NyoElgfOcV1MRtbAGlg5mHCcWGD5bx+3kuqjTuY3OhgImpAwpZH6a8gpb5Q/LDOtQJj
	 iq1yJp7pJlkpXqr9cJcF5X9O3DXmRBLGa6msNYvkBVUyh2DH3Hrc76cth+BSsavRlbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aOChbSJY;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9F5D606A686
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:53:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9F5D606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aOChbSJY
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so1262845e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796928785; x=1797533585; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N53CvFDEaJ3/llDsRexir9eNgaxvNbNtnPmmTx90e0k=;
        b=aOChbSJYRd6kH0CUVzpFKkjqliowBQ3vH11P7zt8wBgNdZ7VIPUIJOYqW+E8NXltHz
         S3vA7+sgfDfHfUCyIowau2+IMSNTLpDEIm1jNvupm4Pj0VXqheAGPro0SRbpsBym7MsJ
         /ubnDmxYUaqkIuPzbIydFay69Mc0gcS9XQuRFCMwlTMWbRTU7LRZ8lTZdrvPG4kiqBue
         J3H15CZHgpCKB1nF+6Rh6hp94mtNdLD6g/W57P1scwkTX1HcpAJ93XkqOymTHDyyIPOF
         DchuFv9j3jeZSL6f/z4bpTjg4jMcqxFGhTI2YUPJtoCHPAT3J81Vt2rwwJu2yPUwcr6S
         v+dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928785; x=1797533585;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N53CvFDEaJ3/llDsRexir9eNgaxvNbNtnPmmTx90e0k=;
        b=bS67Xvr4gYgnE/UpS/cOvqOFxGhtpNGCsWzD6TWUXr5/3/QfSM1s79X1/kwzsCTv4o
         Z2XI7JaQ3w48TA864AcryqH9gGggECdtSlp98pNH97X/T7R0WySHGAQ80H2cU8jDeh3z
         9loZl15cDlgZL6LpyCQ3d4JUMS6Cx9D9XWki6H59s2JiefYpzzDwaGiUdy0bT1K484oI
         Cke+MqdCCfL2Z6nyTqS6YXPdxys6hgeA2bO0zYiymyAiEN7flQkh4omh1RiOmI8YXHgC
         wpzJ1q11r1fA8gSWkSzgM5ib+nHlDOtZlwflcu3PwUYYlqdcxu7T9IhBVwPjL48JvTLG
         dACA==
X-Forwarded-Encrypted: i=1; AL+hErGjPEUxXzvzNB8+n2m7FsyHhFf1oAQgU/PvwQ4xCYsAPbOZR1NaKSokfRCQhSIu1RF/LrMGUH3WfrmpfgE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Wy2G9vZTTM10WId+siZ4N8tnwPHrd2izcIhRQjAShQYQAhmSK
	vBXU2+59WOm7XC52fAUTnPmYnPOVAPB9zZl4QzdZOqFcOKARNZPhPOeN
X-Gm-Gg: AZFdTZfcmIQvTkq6PUW2gsMnVE6NivuTxkJORwykBWR+UQHWSHPADxvRvMJJxapeh1P
	9v5XqDAj4cQhN661XXmBuv+ucsRf68DZKK+EUPX2EZIjb4seRcXYzyOgD2O9IeODpGfedZbVMlU
	QIMll5ztDyQCfXat01E+s9FrcSBhq892LXuwwen2bgEA7zsJYGp1szXw6eTRlirW0xXClucmClJ
	5U+RdPo32u7tyfYk/Pfw+UBT4NHK2n7Z5AC1W6U9Cv95iT5xft/8fyvh4bqO4Ouu56yV6IesFXK
	Wl5GE9Cn4SnaJSt67Dd48sAb2MQ6aLxchgf63v7Xhi9GUwBhnIK8+xY95FOLzhQR8Dkam9F7nHP
	vaKhN2S0QTlDB48MN7ZzNgDJX0CBbn+9WHcOY4xxschKE++AywhSpb8oEQamsIkX+I2ApAWCuAo
	AIG4r4T7PcyKEj36+eo6tF2kohH+0XnlsOg9tcFBl+N3TFQ9Nj3BbyQ02UGKyYAkqBSSG8G0JQi
	bZNFVMlni8CzIzIx8vKNmdWkcyO1GitZfF7VKPIAOHX+Rnz7AUXdnv8tLNrJVTrSEGdJI4QXwHr
	cBNCWTUlf1P1E/FRDPvKLVK5++p0zYtRVsQ=
X-Received: by 2002:a05:600c:46c6:b0:4bb:efbd:20fb with SMTP id 5b1f17b1804b1-4bc27baadd5mr4414325e9.32.1796928785069;
        Thu, 10 Dec 2026 10:53:05 -0800 (PST)
Received: from gmail.com ([2a00:1bb8:11c:be97:58ac:63c1:646f:5db9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a33c66sm3641265e9.3.2026.12.10.10.53.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:53:04 -0800 (PST)
From: Stjepan Poljak <stjepan.poljak@gmail.com>
To: Stefano Garzarella <sgarzare@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 1/2] bpf: Add a map_get_pages map operation
Date: Thu, 10 Dec 2026 19:52:53 +0100
Message-ID: <20261210185254.555018-2-stjepan.poljak@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210185254.555018-1-stjepan.poljak@gmail.com>
References: <20261210185254.555018-1-stjepan.poljak@gmail.com>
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

A BPF ring buffer can be read outside the kernel only by mapping it
into a user process, as its pages are private to ringbuf.c. A
hypervisor can read guest memory directly, so a guest kernel that tells
it where the pages are lets it consume the ring buffer with no copies
and no exits, and with no process in the guest. Add map_get_pages, an
operation that gives the pages mmap() would map, in the same order and
each once, and bpf_map_get_pages() to call it. Like snprintf(), it
fills up to max and returns how many there are, so a max of 0 sizes
the array. Only maps whose pages are fixed for their lifetime implement
it, so that a caller holding a map reference may keep using them; ring
buffers do, and give the consumer and producer position pages and then
the data pages. It gives struct pages, so how they are addressed, by
physical address or through the DMA API, is the caller's to decide.

Signed-off-by: Stjepan Poljak <stjepan.poljak@gmail.com>
---
 include/linux/bpf.h  | 10 ++++++++++
 kernel/bpf/ringbuf.c | 16 ++++++++++++++++
 kernel/bpf/syscall.c | 12 ++++++++++++
 3 files changed, 38 insertions(+)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index ff0436781293..0060f96306e1 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -148,6 +148,15 @@ struct bpf_map_ops {
 				     u64 imm, u32 *off);
 	int (*map_mmap)(struct bpf_map *map, struct vm_area_struct *vma);
 	vm_fault_t (*map_mmap_fault)(struct bpf_map *map, struct vm_fault *vmf);
+	/*
+	 * Fills pages with up to max of the pages mmap() maps from offset 0,
+	 * in order and each once, and returns how many there are, which may
+	 * be more than max: a max of 0 sizes the array. Only maps whose pages
+	 * are fixed for their lifetime implement it, so the pages stay the
+	 * map's until it is freed, and a caller that keeps a reference to the
+	 * map may keep using them.
+	 */
+	int (*map_get_pages)(struct bpf_map *map, struct page **pages, u32 max);
 	__poll_t (*map_poll)(struct bpf_map *map, struct file *filp,
 			     struct poll_table_struct *pts);
 	unsigned long (*map_get_unmapped_area)(struct file *filep, unsigned long addr,
@@ -2918,6 +2927,7 @@ void __bpf_obj_drop_impl(void *p, const struct btf_record *rec, bool percpu);
 
 struct bpf_map *bpf_map_get(u32 ufd);
 struct bpf_map *bpf_map_get_with_uref(u32 ufd);
+int bpf_map_get_pages(struct bpf_map *map, struct page **pages, u32 max);
 
 /*
  * The __bpf_map_get() and __btf_get_by_fd() functions parse a file
diff --git a/kernel/bpf/ringbuf.c b/kernel/bpf/ringbuf.c
index 447863ece26a..1283c8b79e52 100644
--- a/kernel/bpf/ringbuf.c
+++ b/kernel/bpf/ringbuf.c
@@ -241,6 +241,20 @@ static void bpf_ringbuf_free(struct bpf_ringbuf *rb)
 	bpf_map_area_free(pages);
 }
 
+/*
+ * The consumer and producer position pages, then the data pages, each
+ * once: rb->pages has them so from RINGBUF_PGOFF, and only the kernel's
+ * mapping of them has the data pages twice.
+ */
+static int ringbuf_map_get_pages(struct bpf_map *map, struct page **pages, u32 max)
+{
+	struct bpf_ringbuf *rb = container_of(map, struct bpf_ringbuf_map, map)->rb;
+	u32 n = rb->nr_pages - RINGBUF_PGOFF;
+
+	memcpy(pages, rb->pages + RINGBUF_PGOFF, min(n, max) * sizeof(*pages));
+	return n;
+}
+
 static void ringbuf_map_free(struct bpf_map *map)
 {
 	struct bpf_ringbuf_map *rb_map;
@@ -380,6 +394,7 @@ const struct bpf_map_ops ringbuf_map_ops = {
 	.map_alloc = ringbuf_map_alloc,
 	.map_free = ringbuf_map_free,
 	.map_mmap = ringbuf_map_mmap_kern,
+	.map_get_pages = ringbuf_map_get_pages,
 	.map_poll = ringbuf_map_poll_kern,
 	.map_lookup_elem = ringbuf_map_lookup_elem,
 	.map_update_elem = ringbuf_map_update_elem,
@@ -395,6 +410,7 @@ const struct bpf_map_ops user_ringbuf_map_ops = {
 	.map_alloc = ringbuf_map_alloc,
 	.map_free = ringbuf_map_free,
 	.map_mmap = ringbuf_map_mmap_user,
+	.map_get_pages = ringbuf_map_get_pages,
 	.map_poll = ringbuf_map_poll_user,
 	.map_lookup_elem = ringbuf_map_lookup_elem,
 	.map_update_elem = ringbuf_map_update_elem,
diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 60c4d84b9aba..8ddeea8870a1 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -1725,6 +1725,18 @@ void bpf_map_inc_with_uref(struct bpf_map *map)
 }
 EXPORT_SYMBOL_GPL(bpf_map_inc_with_uref);
 
+/*
+ * For a consumer of a map's memory other than a mmap() of it, e.g. a
+ * hypervisor that reads it through the guest's physical memory: see
+ * map_get_pages in struct bpf_map_ops.
+ */
+int bpf_map_get_pages(struct bpf_map *map, struct page **pages, u32 max)
+{
+	if (!map->ops->map_get_pages)
+		return -EOPNOTSUPP;
+	return map->ops->map_get_pages(map, pages, max);
+}
+
 struct bpf_map *bpf_map_get(u32 ufd)
 {
 	CLASS(fd, f)(ufd);
-- 
2.53.0

