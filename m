Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797073581;
	b=Vt5XKy7TkMPjTlKitXV4L3LSm/6B9GjSmtdj1MRC5cdTNTAfvxYELVLMFhqLHps42+iw
	 P54Gmoxc9wRY8i9/PiEQP/zqDJX9ie7Qgi1/SelI3YY3kyIWqIzVOhbB9FmPeryGGjsaU
	 q+lkKCDKGlkGEaI9uoBVf0O+8nur8aHI9zOJR0sKR0eZz9yR8OxpNMKBZuRABWC3pFmxn
	 teWAGhnDC3EZQKfNPz5mldLHiUZ3cSeEvDYPXOqdWP/Db/khUMxx3wfND0wERGkYrj/dU
	 D1Wqhf09usbVs+XkdA+B9uG6SapE6HXMrrQEiWtHJvMB3Ta1Os+NFsiSbR6ZLirffVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797073581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=csW10t/ceE8ekAi8iypG4oSe8TDfuPqs/gJaM/Qs8D0=;
	b=LoqBHTEatlnpgGIqSXRMsofPeFtzdSSsu71daEmklzGemOGtMUES8O0cmKsp/LAE9S6f
	 80wRYzUcJnRRrqdfIkH3shORMIumDw5Cnas6G3RMMyytpm1kGmEr3Ou8tUrnHClEgXxMT
	 U3s38Ulmzm6MA/AZpRZZ69qe8v1DZr/1Ftxe+VlKIbFh0UmAb+vWnXE8UKv3PeCMo02Gy
	 uIKycmsNyML3jl7b7DlC2bOpkiZVS96achRa8BqY1Las+wo/1/wDyM2gOYePd+c4pPXOx
	 smU8jioulEU3C/m7g1xyqAPvvALaCajW+O5o5M1PbUeyO02s0qXBvQYKsQOap9Z2MNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="d/ZV4K/K";
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B35B606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 11:06:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B35B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d/ZV4K/K
Received: by mail-pj2-f6.google.com with SMTP id d9443c01a7336-2f0a42f6d3aso7885195ad.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 03:06:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073580; x=1797678380; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=csW10t/ceE8ekAi8iypG4oSe8TDfuPqs/gJaM/Qs8D0=;
        b=d/ZV4K/K4etsEmbqvWSe4Lk+mAW+WAvaCVF0juOvPsNe0df2K5UG849n2av2DOl9E8
         jSPn1aWYu+s2xjXQokD6hYnjFLK2oAHRgeP6w31UQVq8CcaVpHp8kZ1gFSmKbA2yL+Qk
         qaj6mbLbKIreuuOj/PhhP5Ke1my5Zhp3YivgmHwUNH2Twd9ZWucai+M6EUYa27+bMFXd
         zeJL+RiJrvHbr6PHGU0vAlSP8cmDfDxOt2PUg0FA0A2p2u3q71hv+mjJWfeGH8XDcuUT
         Rct+HtPnib3vOO0yFBzclCyD/XK6EYvenE9nyRXT9BEYDh2CqIH4HdPuYsV3ngrqGQlB
         2SwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073580; x=1797678380;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=csW10t/ceE8ekAi8iypG4oSe8TDfuPqs/gJaM/Qs8D0=;
        b=U6RaZP9Gyh7OFoIAJbMLhHHW/CE8IfuLiAXJfD1JJeQmp0h3zzjHHWBPgdm+4+zZ06
         glKE+O6aIgTu3jNvSasFm5GjTnz4vRKM4wqa4R1btGccvwv12/lYS4AgFtOsOcvCVf/y
         W0kVqqP2r0WX6+5/mNZkKZXMlwh9WcOPKC50of5giullj0vxiJsTUdDVEdsn9I8y45cE
         Muq1rwhY3VXkoi0MmiPOmndT/BKM7mRnjmebxq30tqRc0VsyzeTx8M78HND65RfSLSzQ
         g2Ufsv26vBWs5ptOX2IJTjU7hE1rkaab0a9BBOn1JiQFS1MOdoSF7nzf/niV+fj098TQ
         Mn6g==
X-Forwarded-Encrypted: i=1; AL+hErEt2tD6FpmzgT5oRwwVQs1kyrZIdAFD0MkwwDEJf2ii7RNYNFgENzbM5kfaK7IW/Row9hYpmXlFI+xfgX0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkydFBC5ZN0i85PTNRjBqJgcUlnyaB0vUDTNmqEmJybRWbmESV
	tlWhE2sIfRyE7/HrqAyte7l9IJbC/eM8YhK8LKWg22ODSChsf2jljkYR
X-Gm-Gg: AZFdTZfllhNKmoEFjirTIf2GL5EW8UzbMKr/uEASZAIoKByDppqKYPpzB91Mr4nmVAI
	2CvR3CFbrGhVjTsHVTGABSLtB3Wh4vlDY0RvyPQcB+eTxujTCVxOFBA3IvvnCBiHvZfQMRgTZGF
	54PFqDVG2lYZK3SbhWjNAC4lt9HLrk04J0/1JrXowI1RrDum6dmvQMhAnK5QzQO5Aapex0MwyEq
	7jUeSNoR21Q67lspQwO7MXuQGnc/TXQRsm2uYkTRizcqj0ITijx5QavKq7RDMorT2fo0+qHV7gS
	OzEiEtn+ZSc+FM3WF0kJMFfLipH143ZsGMVXUF5s3Z2/+Swp2j6x2m5YKRKEblA73oyTcLxx5m1
	H2+ZHeDh7/qnU53R42uMsOmhEPc2g3GuRy/J7VcU3BL3gkQnTFvlVGAZ+BwzP2hbIj9UbD4hZdt
	s//8zdduQ2wYRiQm++K2WTks/LCcoyvf5aJWL+RQ/rHkOpERAMkUCL69TnH5z8SeE4hSaaVpuCz
	/6qpkDI9tA7BDyp3h7Vtl7+ltIYznINDVV78tnmVdYNunxvBLkaoFtPTx/f4w1acIukGwwpw0UU
	4n6LJu7rgZaHdVBOQ8PQGftqhFknZibBQXRdSihi00BdYd8jI0hpm04pF+ePG51gGz0ZsrCTXRT
	F3AuVj7QgBuXe
X-Received: by 2002:a17:902:f606:b0:2ed:107a:4f5d with SMTP id d9443c01a7336-2f49f38de86mr10952905ad.1.1797073579683;
        Sat, 12 Dec 2026 03:06:19 -0800 (PST)
Received: from nzzhao-ThinkCentre-M760t.mioffice.cn ([43.224.245.179])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71a0esm964145ad.51.2026.12.12.03.06.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:06:19 -0800 (PST)
From: Nanzhe Zhao <nzzhao.sigma@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Nanzhe Zhao <zhaonanzhe@xiaomi.com>,
	linux-mm@kvack.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Minchan Kim <minchan@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Usama Arif <usama.arif@linux.dev>,
	Yosry Ahmed <yosry@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Chris Li <chrisl@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Kanchana P Sridhar <kanchana.p.sridhar@intel.com>,
	Wajdi K Feghali <wajdi.k.feghali@intel.com>,
	Bala Seshasayee <bala.seshasayee@linux.intel.com>,
	Nick Terrell <terrelln@fb.com>,
	Barry Song <baohua@kernel.org>,
	Tangquan Zheng <zhengtangquan@oppo.com>,
	Bo Zhang <zhangbo56@xiaomi.com>
Subject: [RFC PATCH v6 4/4] mm: swap: allow reclaim for synchronous multi-page swapin
Date: Sat, 12 Dec 2026 19:05:48 +0800
Message-ID: <20261212110548.2540976-5-nzzhao.sigma@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212110548.2540976-1-nzzhao.sigma@gmail.com>
References: <20261212110548.2540976-1-nzzhao.sigma@gmail.com>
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

From: Nanzhe Zhao <zhaonanzhe@xiaomi.com>

Synchronous swap devices such as zram complete swap I/O in the faulting
context. With multi-page compression enabled, a block of up to
PAGE_ALLOC_COSTLY_ORDER pages is stored and decompressed as a single
object.

For anonymous memory the swapin allocation inherits the VMA's THP gfp
mask, which drops __GFP_RECLAIM for VMAs without MADV_HUGEPAGE.
Under memory pressure, the allocation fails and falls back to order-0,
requiring the entire block to be decompressed just to swap in an order-0
page.

Allow reclaim for swapin allocations up to
PAGE_ALLOC_COSTLY_ORDER to improve the allocation success rate and avoid
partial reads. Shmem is left unchanged because this path only handles
anonymous memory.

Signed-off-by: Nanzhe Zhao <zhaonanzhe@xiaomi.com>
---
 mm/swap_state.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/mm/swap_state.c b/mm/swap_state.c
index 886b58bea86b..cc55089c59a9 100644
--- a/mm/swap_state.c
+++ b/mm/swap_state.c
@@ -462,6 +462,17 @@ static struct folio *__swap_cache_alloc(struct swap_cluster_info *ci,
 	if (mpol || !vmf) {
 		folio = folio_alloc_mpol(gfp, order, mpol, ilx, numa_node_id());
 	} else {
+		/*
+		 * zsmalloc can store a compressed block in up to
+		 * PAGE_ALLOC_COSTLY_ORDER pages.  Allow reclaim for
+		 * those orders so the block is swapped in as a whole,
+		 * rather than falling back to a partial read.
+		 *
+		 * This only applies to anonymous memory.  Shmem keeps the
+		 * THP gfp mask and is left unchanged.
+		 */
+		if (order <= PAGE_ALLOC_COSTLY_ORDER)
+			gfp |= __GFP_RECLAIM;
 		address = round_down(vmf->address, PAGE_SIZE << order);
 		folio = vma_alloc_folio(gfp, order, vmf->vma, address);
 	}
