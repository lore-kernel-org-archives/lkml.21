Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797981445;
	b=Qr/onjviUvL4lC/tIh/t+UlweASIL3qg/NJ773QvHoTyiXsBc29bOItxGAD5zWLUYbD0
	 VyUMqJbm2RzJrLG76ewVS1cDBmY32EyCDtw0r2Ek0D70er0E9T7s9sRzl8hf+tymr8OCQ
	 ZVJxlxW4+HFV43U1odFsS6s3/Ook/FV9IkLai+RagCKlTlmDGP6lRz1E7xnYwSTLB5Q3R
	 ymA24pZnpwgMZzhrXDonE3119QFpF/fis2uWhIqCh+f9jCGFkzXEUPOAClIeBJUp/hzSk
	 ii4YOpSp9LKlsfNBGndnWocUuqwMt2gAQG+rx0luTyLUcyRNrzFCPnCQ3HhsIE1yzUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797981445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=SP01Jk28NsEINILVLtjZ65rByloJyBk5qg3YXSIcl1s=;
	b=2F50MoKPX2yCxC5a/QEAvkoqK574ii8W/31sb5FYI7FnlzMF8lLlHyjF/EcQbsbq9WWg
	 LXJ2I9vFFZj8yiBmpqn77xvi0VXkOTFIwUq/X7q5zRTCbrt/mGFyMVY5O0XhsMhoUrYxm
	 y67LTj0dmFFESf4k0ODUqOr2ypD5MuvWDSryUoJcKFd7m7JFe7LXIjc18R3Fwcbi8e6cN
	 +yBaw00DTAIfC+dPi5E00cx9+nMZ4W7L/5QOJEQRn5E2nTg7hY5KReMhDF9GQW7XMmKCu
	 hLsrCRrnaoB3TJR3y7D2IhxiR3jayZFOa5XmFS1FPTepWgRnSHql/jtPTYjYQTYt7dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HCwNfXdo;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC79F606A684
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:17:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC79F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HCwNfXdo
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso603845f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:17:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797981443; x=1798586243; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SP01Jk28NsEINILVLtjZ65rByloJyBk5qg3YXSIcl1s=;
        b=HCwNfXdoZ6bhArIgVY/9AHmA4noPeWxj4P5/5ECC+WZkNy5eh8tiPmDP2mu01q+sbi
         WqbFBOBwFJKpJ4MZxWi9Efmkix6PJLp2R7M+IlZK4Pkm2M0jRzRDqNN8O/5uDZExujzd
         A8/mWIygUcc163a4O5GHEaxx8oJ6UUCqco7m0Wsc7jX5pOnQtNZXMWUhN+5hjZOnC3QW
         8mE3KNNNPr4GJ2eDOkRxLO/PLbPQIYsVOX+weDzkcEDQcsCX9vT95697xiCh4wN2v6Co
         Zu+K+ridYPWaLMHAnufhi359z9gZoIdMAiuzLPwbFy4ajGxXo3VVVQtjurkdTYej2j2r
         6ykQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797981443; x=1798586243;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SP01Jk28NsEINILVLtjZ65rByloJyBk5qg3YXSIcl1s=;
        b=n0FS1xbPN18jprkRUq/4QmniV31f5EbZ89xgqZ1QxUf1s/sJnuln/wxudJkrtb0JjQ
         dWTD1xvgfZoqTGFYN/cpkMdnysgZY9ypbY/mlaBFnLyRMy7rIunH4SYQZnwCJtpJTnfU
         2v2+GUHfNobh+EDjvWpGUJSHgleOXn6QBl5g/Sggh6nhAZLQVXkycsg+7f5EYzVkA1Vw
         6F3el6gKWDkd8Bx1WgK8JY0pqEW++yBnAGxr7/iCNEduZ9eWdB62gRuTEiSGFykVmwP1
         fblw1ElAN6Bu9CAe2s8E0rwzlnqVGJvS4bRA2TBtoAVQLMOoTawJmDu5B8wg3EVjV6Vb
         dYig==
X-Forwarded-Encrypted: i=1; AL+hErGuLpqdN/3l04eOiU60gPeJ4msnaAyk2M/WNX/OF5/D6T9csMdd8ZlVsNMd31SXAUtWAU3Ls4WDhaG+CFo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmeVuYm3Bz8IKg/2pfIE1uq0iHjwFcBttO03PcoRIjc/9Pl50O
	KRSOU3ifmMN1EkQakcqDBnQLwllvDlhrA3AjXN2DY6eyoXdqqF5B9+yy
X-Gm-Gg: AZFdTZe0MITTKnN5lECNCXkuZhxlx4gqq2n+EHS/7tv+FMlGcgpsrzvxZp5GA16M0H2
	xS8eyxf71Qe8jNyRaf0HCv42DD156EIN9J+oY3tR2QD8ED2mbTeS8HG1EVny5UfmfPu/gUsz2gK
	UBnUWINAb93tLQozJ5npoyKEntwmE7BveNJIWEO511W4ZM9PLXxYgXNAc9iFOvjmxBm2+jef2Wc
	C3MHIlisIgk5QAQyGLzm1SXAqrIk7Sb7kkQkakHXhxWXvri4Mcth0ziH5tGNMZmiXtWDPQgXuhe
	FnLFMWOImvtM1MC9Ae0b8PC04ow+Jv0bcw+xCbUaCtZqi+YqVohSagpQek9lZ4+HVpDYUOez4of
	8JNByAd7C1W2nA/8v9TREyxLlkw+QjiLGZCkFRT/z6w+Xq3JtwvJLYkAlUcwrxHgzUfmB61rddC
	ZTdOV4L2GWq+H4jpicLSpem2Cgh7r2BYOQXkBRsG2zt+RW3TmFJpJvEq0YIlGZImXMrkPVjsjy5
	9UUFtVM7cAD6saq9GA8UMGR4pEj4MUIT9GQZ3ho0eMtBKAt2F49uUXtQDWqQxXUj8uV3t5T9iBX
	/2krDs4jDXgFajXXL9i15Bu+FThDBHhhhUeWiB4GDICrCGI53lFaK4z/jBMQINiJDmZNEBUpTu8
	/Fnwgn+GzpRNis6eqdCi7ZSWfgG9RTK4PLH19eUWr7txz/RAm+nHbBQTickh1wLbK+kPfo+2Fe9
	cVMwPcAMC5Jmk29mEPjGV0hsWkR11ltfyf+ddaehhBQ5dJZlH7M877/DSPmTgQfw==
X-Received: by 2002:a05:6000:1a8c:b0:4ee:ea59:1d49 with SMTP id ffacd0b85a97d-4effbcc8debmr6579772f8f.32.1797981443188;
        Tue, 22 Dec 2026 15:17:23 -0800 (PST)
Received: from fedora.fritz.box (p200300c58f494d002acd6003b0229372.dip0.t-ipconnect.de. [2003:c5:8f49:4d00:2acd:6003:b022:9372])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm18771863f8f.37.2026.12.22.15.17.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:17:22 -0800 (PST)
From: =?UTF-8?q?Colin=20Sch=C3=A4fer?= <colinwsnm@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Pedro Falcato <pfalcato@suse.de>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] fs/proc/task_mmu: skip non-CoW VM_PFNMAP VMAs in smaps
Date: Wed, 23 Dec 2026 00:17:08 +0100
Message-ID: <20261222231710.319374-2-colinwsnm@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222231710.319374-1-colinwsnm@gmail.com>
References: <20261222231710.319374-1-colinwsnm@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unlike walk_page_range() (which skips VM_PFNMAP VMAs in
walk_page_test()), clear_refs_test_walk(), and pagemap_scan_test_walk(),
smap_gather_stats_range() calls walk_page_range_vma() directly and walks
every PTE of VM_PFNMAP mappings.

Core mm treats non-CoW VM_PFNMAP VMAs (without VM_MIXEDMAP or
vm_ops->find_normal_page()) as special PFN mappings with no normal
struct pages, swap entries, or hugetlb folios. Walking them (for
example, large GPU/DRI /dev/dri/renderD* VRAM mappings) drops and
reacquires the RCU read lock, takes the page table lock for every PMD,
and inspects hundreds of thousands of PTEs only to account zero bytes.

Skip non-CoW VM_PFNMAP VMAs before drop_rcu() (while still walking CoW,
VM_MIXEDMAP, and find_normal_page() VMAs, making this more conservative
than walk_page_test(), clear_refs, and pagemap_scan). show_smap() still
emits all VMA header, Size, and VmFlags lines unchanged.

Note on drivers/infiniband/core/uverbs_main.c: after device
disassociation, rdma_umap_fault() installs a normal disassociate_page
into a shared VM_PFNMAP VMA without clearing VM_PFNMAP (an existing
quirk that already breaks !CONFIG_ARCH_HAS_PTE_SPECIAL and is skipped by
walk_page_test(), clear_refs, and pagemap_scan). With this change,
smaps/smaps_rollup will also skip such disassociated RDMA VMAs.

Benchmarking /proc/<pid>/smaps_rollup on a 512 MiB MAP_SHARED /dev/mem
VM_PFNMAP process (CONFIG_STRICT_DEVMEM=n, CONFIG_XEN_PV=y, GCC 16.2.1)
in QEMU/KVM (-cpu host, 2 vCPUs, AMD Ryzen 5 7600, median of 40 runs):
  mitigations=on:  2.047 ms -> 0.012 ms (down to baseline process floor)
  mitigations=off: 0.497 ms -> 0.004 ms

Google Antigravity (Gemini) assisted with profiling analysis, patch
drafting, changelog writing, and the QEMU/KVM test harness.

Signed-off-by: Colin Schäfer <colinwsnm@gmail.com>
---
 fs/proc/task_mmu.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
index 1a3e04c4fd78..876fddc7afcc 100644
--- a/fs/proc/task_mmu.c
+++ b/fs/proc/task_mmu.c
@@ -1270,6 +1270,21 @@ get_smaps_shmem_walk_ops(struct proc_maps_private *priv)
 	return &smaps_shmem_walk_vma_lock_ops;
 }
 
+static bool smap_should_skip_pfnmap_vma(const struct vm_area_struct *vma)
+{
+	if (!vma_test(vma, VMA_PFNMAP_BIT))
+		return false;
+	if (vma_test(vma, VMA_MIXEDMAP_BIT))
+		return false;
+	if (vma_is_cow_mapping(vma))
+		return false;
+#ifdef CONFIG_FIND_NORMAL_PAGE
+	if (vma->vm_ops && vma->vm_ops->find_normal_page)
+		return false;
+#endif /* CONFIG_FIND_NORMAL_PAGE */
+	return true;
+}
+
 /**
  * smap_gather_stats_range() - Gather mem stats from a portion of the @vma.
  * @priv: proc maps private state.
@@ -1295,6 +1310,15 @@ static void smap_gather_stats_range(struct proc_maps_private *priv,
 	if (vma == get_gate_vma(priv->lock_ctx.mm))
 		return;
 
+	/*
+	 * Non-CoW VM_PFNMAP mappings without find_normal_page() are treated by
+	 * core mm as special PFN mappings with no normal struct pages, swap
+	 * entries, or hugetlb folios; skip walking their page tables (e.g.,
+	 * large GPU/DRI VRAM mappings) and avoid dropping RCU for them.
+	 */
+	if (smap_should_skip_pfnmap_vma(vma))
+		return;
+
 	/* Might sleep. Drop RCU read lock but keep the VMA locked. */
 	drop_rcu(priv);
 
-- 
2.56.1

