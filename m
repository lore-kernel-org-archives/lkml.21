Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910675;
	b=Q5qyCs3PNU/QERpCZx+kGgDp4D5baCjhSTtmWLwP62lrJ7HCMBgDipxKGJycnHB72CN6
	 OPs8E/hlU5uAS1Mgf5nJxfDxjt2Gk7izDFb+hJbKijz/wfa7xvzrJbcvBJy1riNHmO3OE
	 6yRU+ceDguoT22oChN+o90xXd7oVSN8mhAGsVWt+V9HkOCemuHmwN0zCSiEIZFoZahs0W
	 kaeCxfcu5IyXiTwlZ1PZTTIwb4OSkJgovt61SLiKdPty420Ll/QxFAV7b9OHqEKD7i6rt
	 RzRILjlrCI51AJPiSX3mCm4e8LMthIehQfw51tnMCedBjOhloMRv9i6XN3xufFmZRnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910675;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kHexpsBs5cjCju/2KPqY/UfQo9qBAHi7n3nO09P579M=;
	b=y3q5VdS1jSiK1hJw0gXibgiP5zvpUPwuu1FnnaPl0R1y8TOufsUemF/L2p2//hlHX05C
	 Noo2brWdAq9vupxQL1uYfQNfp2tDOR2YirF/77NQ8X0E2ys8DCuKDnMiuwM2v+aRufoLf
	 25e1+LdnMAx8KhZx9eAUlKYAMW/rI6ywCsGLa0zCLRyuBB3L7rvJw61wMn9KOlHq6MeJ1
	 f9j9v3XAefWE7QDEg8peVMGJayiOaKIjc1zziKeuCn9G1xcwhWXhbfxZLFsZ0UWFHm4eX
	 CS59p7G8KUOMgeQ+e/JhkHqLqv6NvIxDbIF0XEPS7oJ2ASpdLUDv/ZgyPKuBtbznmjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ZpXCjQ20;
	arc=none smtp.remote-ip=115.124.30.130
Received: from out30-130.freemail.mail.aliyun.com (out30-130.freemail.mail.aliyun.com [115.124.30.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBBB2606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:51:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBBB2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ZpXCjQ20
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796910670; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=kHexpsBs5cjCju/2KPqY/UfQo9qBAHi7n3nO09P579M=;
	b=ZpXCjQ20rbsh3akLUi9vXNiuUe50PvGq8zaN7NUk6ZhB9ULjecG1A7Y2UAsESZ8VCoL6NdW2X3tSV5hJUoZxr7AFzrDdLOB/85oTMMUm3zdY0Fh42CMduB65XpsiQvvBWD2Lt2KVhxlMcNqit8Y7VPVjk/MEg8TucgGb81YKxow=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R151e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=fangyu.yu@linux.alibaba.com;NM=1;PH=DS;RN=28;SR=0;TI=SMTPD_---0XGwpMlM_1796910666;
Received: from localhost.localdomain(mailfrom:fangyu.yu@linux.alibaba.com fp:SMTPD_---0XGwpMlM_1796910666 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 21:51:07 +0800
From: fangyu.yu@linux.alibaba.com
To: tomasz.jeznach@linux.dev,
	joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	baolu.lu@linux.intel.com,
	jroedel@suse.de,
	zong.li@sifive.com,
	andrew.jones@linux.dev,
	anup@brainfault.org,
	jgg@nvidia.com,
	jgg@ziepe.ca,
	kevin.tian@intel.com,
	atish.patra@linux.dev,
	skhawaja@google.com,
	vasant.hegde@amd.com,
	joerg.roedel@amd.com,
	tanchi25@mails.ucas.ac.cn,
	gong.shuai@sanechips.com.cn
Cc: fangyu.yu@linux.alibaba.com,
	guoren@kernel.org,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	kvm-riscv@lists.infradead.org
Subject: [PATCH v8 00/10] iommu/riscv: Add hardware dirty tracking for second-stage domains
Date: Thu, 10 Dec 2026 21:50:49 +0800
Message-Id: <20261210135059.47699-1-fangyu.yu@linux.alibaba.com>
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

From: Fangyu Yu <fangyu.yu@linux.alibaba.com>

The RISC-V IOMMU architecture defines an AMO_HWAD capability (Hardware
Access/Dirty update) that allows the IOMMU to atomically set the A/D bits
in second-stage PTEs on DMA access.  When DC.tc.GADE is asserted, the IOMMU
autonomously sets D on the first write to a page mapped by an iohgatp
domain.  This series wires that capability up to the iommufd dirty-tracking
interface (IOMMU_HWPT_SET_DIRTY_TRACKING / IOMMU_HWPT_GET_DIRTY_BITMAP) and
reports IOMMU_CAP_DIRTY_TRACKING.

Design notes
============

* The feature is scoped to second-stage (iohgatp) domains only; these are
  the domains created for KVM / VFIO device pass-through when userspace
  allocates an HWPT with IOMMU_HWPT_ALLOC_NEST_PARENT or
  IOMMU_HWPT_ALLOC_DIRTY_TRACKING.  First-stage (iosatp) domains are not
  touched by this series.

* The page-table side plugs into the existing generic_pt dirty hook
  framework (amdv1 / vtdss style).  RISC-V adds the three required PTE
  ops - is_write_dirty / make_write_clean / make_write_dirty.

The series is based on Linux 7.4-rc6 at 07aa4b02beee and depends on
Jason Gunthorpe's generic_pt fix for the top-level size check [1].

Testing
=======

* generic_pt KUnit test_dirty passed for Sv39x4, Sv48x4, and Sv57x4.
* With AMO_HWAD disabled, allocating a dirty-tracking HWPT returned
  -EOPNOTSUPP.
* For e1000e VFIO live migration, L1 ran on our RISC-V QEMU fork [5],
  with Tan Chi's AMO_HWAD series [3] and an e1000e migration test model.
  To reproduce the test, build the L1 kernel from branch [6] with
  CONFIG_E1000E_VFIO_TEST=y. The branch includes the e1000e VFIO driver
  for the QEMU migration controller and the iommufd MSI mapping patches
  from [4].

LLM-based coding assistants were used for code exploration, patch
review, test execution, and drafting/editing messages and this cover
letter. I reviewed and finalized all resulting code and text.

---
Changes in v8 (including Gong Shuai's review feedback)
    - Rebase on Linux 7.4-rc6 (07aa4b02beee).
    - Patch 06/10 drops the redundant SRCU select and retains KVM_VFIO.
    - Patch 09/10 selects IOMMUFD_DRIVER when IOMMUFD is enabled so
      IOMMU_HWPT_GET_DIRTY_BITMAP can return the bitmap.
    - Patch 10/10 issues the matching invalidation on last-bond
      removal. S2 uses IOTINVAL.GVMA with the domain's GSCID, and S1
      uses IOTINVAL.VMA with the domain's PSCID.
    - Add DMA bitmap and VFIO live-migration testing on QEMU with
      AMO_HWAD support.
    - Link to v7 and the review discussion [2].

[1] https://lore.kernel.org/linux-iommu/1-v2-563ee63886f0+1209-iommupt_armv8_jgg@nvidia.com/
[2] https://lore.kernel.org/linux-riscv/20261103120236.53474-1-fangyu.yu@linux.alibaba.com/
[3] https://lore.kernel.org/qemu-devel/20261108143934.129923-1-tanchi25@mails.ucas.ac.cn/
[4] https://lore.kernel.org/all/20260925151659.419512-1-andrew.jones@oss.qualcomm.com/
[5] https://github.com/fangyu0809/qemu/tree/a472878d04da07dc39987f3b2c39c5a61f404208
[6] https://github.com/fangyu0809/linux_irqbypass/tree/test/e1000e-vfio-migration-l1

Andrew Jones (1):
  iommu/generic_pt: Fix the RISC-V supported feature mask

Fangyu Yu (6):
  iommupt: Add RISC-V Second-stage (iohgatp) page table support
  iommupt: Add RISC-V dirty tracking PTE ops
  iommu/riscv: Add domain_alloc_paging_flags for second-stage domain
  iommu/riscv: Pre-enable GADE for second-stage domains
  iommu/riscv: Add dirty tracking support for second-stage domains
  iommu/riscv: Add IOTINVAL.GVMA invalidations

Tomasz Jeznach (1):
  RISC-V: KVM: Enable KVM_VFIO interfaces on RISC-V arch

Zong Li (2):
  iommu/riscv: use data structure instead of individual values
  iommu/riscv: support GSCID and GVMA invalidation command

 arch/riscv/kvm/Kconfig                       |   1 +
 drivers/iommu/generic_pt/fmt/iommu_riscv64.c |   3 +-
 drivers/iommu/generic_pt/fmt/riscv.h         | 158 ++++++++++--
 drivers/iommu/riscv/Kconfig                  |   1 +
 drivers/iommu/riscv/iommu-bits.h             |   7 +
 drivers/iommu/riscv/iommu.c                  | 255 +++++++++++++++----
 include/linux/generic_pt/common.h            |   4 +
 include/linux/generic_pt/iommu.h             |  11 +
 8 files changed, 367 insertions(+), 73 deletions(-)


base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
-- 
2.50.1

