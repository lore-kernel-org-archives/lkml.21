Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798536782;
	b=gXdaw6i756D+9fVrlNNTF0aT1oTvVtpIbvT7pF2hsCMjjSYwFk3XSpF4FNyLV2BE3hR1
	 pL7BknZsEUqGhszs8cPesUDWmfswB0Onwd0qFV92cILX/0blL0+ZSLvVQgcoqLIKqQh7h
	 1MeauwLoSbgqtN0qt2cIh+wfk8Kif4i46SiY3DFbikHc8t3+/pC3a05pFoQ0YzFAs0iOR
	 AOWaJxactfSf2Pg3PowIQkTEpkDxvlx2ReZqLIgIGwQ1nwErZ1RtJFo9YwHWoTomJ0UOg
	 BkPdRTX1c96KvYzv1KuKXnaR5pe5y80UdIfvnws/eJi/9jQvv57tRKey8uqAFB/ZqIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798536782;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BwayxgowzsaXn23T8IhAGrRT3nR9/xBb/X9tknqHaQY=;
	b=z4WMGcq7xXtnz9WRyR5qSxCQAol1nCOQat9taTZB5Rpkomkv4/cHP/tiqEUFqSk6MZqM
	 IVGhZW68PAHARNfhHHdW6JO+iuF6Hl2nhdoYy2j03FgY0UclCyhNeQaHYZCTR4i+KqmnW
	 wtDhIWMPqmETPCug8XYWFBk5znUyb0DGcxw0+CZoh573UBFAKKwUEddz66+rf/48WIr1o
	 pcKMUzx64kVduptWp8BNzZ2KNtve8cVglgrTdsvX9Ib7k5CBnXp4uIbOCzuGj0eq+169T
	 bSj5rgWR1OW3iZrGodXl04lvA2IrQa+awYIM5Gv93HNwZ+ugsjKEb16Hup1x0u7TYvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=K1qNJAsC;
	arc=none smtp.remote-ip=115.124.30.118
Received: from out30-118.freemail.mail.aliyun.com (out30-118.freemail.mail.aliyun.com [115.124.30.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5B23606A682
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:33:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5B23606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=K1qNJAsC
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798536774; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=BwayxgowzsaXn23T8IhAGrRT3nR9/xBb/X9tknqHaQY=;
	b=K1qNJAsCkiUa5THCD8NipdgRWy/gZIY4322L07P2yRlSbmMSXGpq8IflXCcFnp0ViK56wEvl1nJeTSdbSgU51RtMUVHcusPs+GzKvYYrBkA6hS9zQ18ze4SoQFBpvZqNCBXhDAOhRjzk3Q0yi2+Vc6ieVTJNUsEBVf6aigN+/L8=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R161e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068157011;MF=fangyu.yu@linux.alibaba.com;NM=1;PH=DS;RN=16;SR=0;TI=SMTPD_---0XJ28Fhr_1798536771;
Received: from localhost.localdomain(mailfrom:fangyu.yu@linux.alibaba.com fp:SMTPD_---0XJ28Fhr_1798536771 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 29 Dec 2026 17:32:53 +0800
From: "Fangyu Yu (XuanTie)" <fangyu.yu@linux.alibaba.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	anup@brainfault.org
Cc: david@kernel.org,
	muchun.song@linux.dev,
	jszhang@kernel.org,
	akpm@linux-foundation.org,
	rppt@kernel.org,
	fangyu.yu@linux.alibaba.com,
	guoren@kernel.org,
	linux-riscv@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Subject: [RFC PATCH 0/3] riscv: mm: Use the non-leaf G bit for shared kernel mappings
Date: Tue, 29 Dec 2026 17:32:46 +0800
Message-Id: <20261229093249.78801-1-fangyu.yu@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

Global non-leaf PTEs and two-stage translation
==============================================

The RISC-V Privileged Architecture defines a global mapping as one
that exists in all address spaces. Setting G in a non-leaf PTE makes
every mapping below it global [1]. Clearing G in a descendant cannot
override that property.

Linux already marks the leaf PTEs for the linear map and kernel
image global. This allows hardware to reuse cached leaf translations
across ASIDs. When the requested leaf translation is not cached, the
walker may still need to traverse the intermediate page tables after
an ASID switch.

Marking shared non-leaf PTEs global allows the walker to reuse cached
page table pointers across ASIDs and skip the corresponding levels
of the walk.

With two-stage translation, accesses to VS-stage page tables are
subject to G-stage address translation [2]. A walker that reuses
global VS-stage pointers across guest ASIDs within the same VMID
can skip intermediate VS-stage PTE reads. Each skipped read may
also avoid a G-stage page table walk.

[1] https://docs.riscv.org/reference/isa/v20260120/priv/supervisor.html
[2] https://docs.riscv.org/reference/isa/v20260120/priv/hypervisor.html

Changes to the linear map and kernel image
==========================================

The linear map and kernel image are shared across process address
spaces. Reusing their page table pointers can shorten walks for both
kernel data accesses and instruction fetches.

Patch 1 adds CONFIG_RISCV_NONLEAF_G as an opt-in feature for RV64
kernels with an MMU.

Patch 2 sets G on new table pointers at each level only if their
entire range lies within the linear map and below the KASAN shadow.

Patch 3 sets G only on the pointer to the kernel image's PMD table,
since higher levels can also cover the KASAN shadow.

---
LLM-based coding assistants were used for code exploration,
implementation, patch review, test execution, and drafting/editing
commit messages and this cover letter. I reviewed and finalized all
resulting code and text.

Fangyu Yu (XuanTie) (3):
  riscv: mm: Add an option for global non-leaf kernel PTEs
  riscv: mm: Mark shared linear map table pointers global
  riscv: mm: Mark the PMD table pointer for the kernel image global

 arch/riscv/Kconfig               |  11 ++++
 arch/riscv/mm/init.c             | 103 ++++++++++++++++++-------------
 arch/riscv/mm/pageattr.c         |  10 ++-
 arch/riscv/mm/pgtable-internal.h |  49 +++++++++++++++
 4 files changed, 129 insertions(+), 44 deletions(-)
 create mode 100644 arch/riscv/mm/pgtable-internal.h


base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.50.1

