Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007201;
	b=sw0652Dw07rWp6UPXcm4LU0HXrl4Jm8XcKPQJ93Frt1CUzReZVAjXuG03QcpvNX4XQwg
	 rkI4DRH5RupmXm7ezM0/ueUsfw6C9oLjA6UBaqT2y0g3d3czev6pBUG3yRcr4nlL9WYI4
	 5BvuMzsuNN8U6T9rUB/Xcji6lUjmN8ySxChcVcSHwByV9tO0atu2JlK7EaiaOcTsT2rPv
	 S7b4gHjoG+EwQGGp+xaZzGrjodH6lS9+X2ylhnBShUuNrojVyiV6eos54crRboZSfSRud
	 gzLVTr91qlv494PzIQYLbWqL3aieX5gLc6Ip6yi8D5oFEEGaEUCBzw74k94tv6lPS+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007201;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Qa/yEN/0nMzEzJCTw3tr+jjx1gqCIedah+GgGCQgjXM=;
	b=bkt7qFJMDpK5JMvCYAO5V6VA62d2gojDWL9cn9ig5Lqqyppmh7MucSIoK9fU0U3M/eei
	 FzGbJqu2qRNxXGQIcaKzCUL92UQGhriH5XnmjL8aIXiMV0Z0o9XZ9cOVWzMuYuyyhklS4
	 GzYSNzmVkCoFuJOiKAT210YqD8ER9bFWcTInCJWgXdD1GXNN/PGkV7Lnqww7VGuoPZDqx
	 otfL5wk2cDL9X3+sDcsTdk3nEfilcTl+WJO95PUiGgpc4Tl+LQ17xi5A75OGfjxw0IkiW
	 F8i4EMlfCf1nesP7BCHuMdBup8ityfBLO/H1WKIbIWVI3Z33LwNAeET9OeKHR2e1IqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZOQPuSV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 647D7606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZOQPuSV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C26EE1F01562;
	Fri, 11 Dec 2026 16:40:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007201;
	bh=Qa/yEN/0nMzEzJCTw3tr+jjx1gqCIedah+GgGCQgjXM=;
	h=From:To:Cc:Subject:Date;
	b=PZOQPuSVt65Sb+fOsSEuty2pLCBtiCiM9IMUVx1TrJUnb93epB1si3I5OQ/HmCtoX
	 nGeFRW+MWB56oF4g/2R1ox6s5Rxk8NM9XnQ9t3Rbc+wY8818bUgHYbH8rzWNK623Ra
	 uE9bSnOUmeD65q6Vc2rTKWlICklDiVjFPDfeA/55SaGTbARispuXK9qwO9SbPykYAN
	 OOnKs8IKYTXdYVriCQxi28tFrbmDtJldiugeOUp2gDrqzkROIL5tPptwQTrVPAgzEg
	 Mnz3PnW1DvehOE6cr0NrRp4HVcAF5/BfkbzqNpaPLVZR+bdVA2eh4ZcGsvO3mjBPwT
	 BWxq/qS92zJHw==
From: Yosry Ahmed <yosry@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Hongfeng Chen <hongfengchen@xiaomi.com>,
	Hongfeng Chen <chenhongfeng0212@gmail.com>,
	Barry Song <baohua@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [RFC PATCH 00/10] mm: zswap: batch entry freeing
Date: Fri, 11 Dec 2026 16:39:44 +0000
Message-ID: <20261211163954.2782889-1-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

This RFC series speeds up freeing of zswap entries by batching multiple
operations, both on the zswap side and the zsmalloc side. On the zswap
side, the biggest gain comes from batching the LRU deletion. On the
zsmalloc side, it mostly comes from batching the class locking.

The first 3 patches can be split out and sent separately, but I wanted
to give the full picture first. This interacts with Hongfeng's series
[1] on the zram side. They both introduce zsmalloc free batching in
slightly different ways and build different optimizations on top.

Numbers for each optimization are in the relevant changelog, but here
are some summarized end-to-end numbers. Measured on a 48-vCPU Sapphire
Rapids VM (2 MiB THP, zstd):

- 16-class munmap microbenchmark [2] (48 procs x 256 MiB), plus a
  modified variant placing each process in a separate memcg:
  - shared memcg:
    - wall time: -79.6% (1427.1 -> 291.5 ms)
    - sys time: -80.4% (66.01 -> 12.94 s)
  - per-process memcgs:
    - wall time: -60.7% (354.8 -> 139.5 ms)
    - sys time: -64.3% (15.74 -> 5.62 s)

- vm-scalability usemem with the Silesia corpus [3] (shared memcg):
  - free time: -82.4% (7.51 -> 1.32 s)
  - sys time: -27.4% (652.3 -> 473.4 s)
  - wall time: -17.7% (34.76 -> 28.61 s)

- 30-process vm-scalability usemem [4] (10 GiB/proc, shared memcg):
  - free time: -88.4% (23.63 -> 2.73 s)
  - sys time: -36.2% (1742.5 -> 1111.6 s)
  - wall time: -29.4% (71.99 -> 50.85 s)

No regressions were observed on 4 KiB munmap or kernel build (kcbench)
workloads. Usemem throughput remains unchanged as it only measures the
write time.

Any feedback and/or testing is greatly appreciated.

[1] https://lore.kernel.org/linux-mm/20261211072047.1868714-1-chenhongfeng0212@gmail.com/
[2] https://lore.kernel.org/linux-mm/20261016120927.3191690-1-hongfengchen@xiaomi.com/
[3] https://lore.kernel.org/linux-mm/CACpmpofN-JfCgJtW9D0wNu0_pL1pRWGfNphUQnE9Bse-P5tHpQ@mail.gmail.com/
[4] https://git.kernel.org/pub/scm/linux/kernel/git/wfg/vm-scalability.git

Yosry Ahmed (10):
  mm: zswap: support basic batched entry freeing
  mm: zswap: batch entry freeing on invalidation
  mm: zswap: batch LRU deletion when freeing entries
  mm: zsmalloc: avoid nesting class->lock under pool->lock
  mm: zsmalloc: unify size class lookup helpers
  mm: zsmalloc: factor out locked object resolution helper
  mm: zsmalloc: factor out locked object freeing helper
  mm: zsmalloc: support batched object freeing
  mm: zsmalloc: batch size class locking when freeing
  mm: zswap: batch zsmalloc frees when freeing entries

 drivers/block/zram/zram_drv.c |   6 +-
 include/linux/zsmalloc.h      |   2 +-
 mm/zsmalloc.c                 | 245 ++++++++++++++++++++++++++++------
 mm/zswap.c                    | 160 ++++++++++++++++++----
 4 files changed, 339 insertions(+), 74 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

