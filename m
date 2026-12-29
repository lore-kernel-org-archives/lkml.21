Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798508335;
	b=kpG8Q+UrPYy6caufjQrkjRDa0gg11vONLgry2CuSQSFm0P6FyurKm5hpYOTf++pTpgT7
	 GFlyfSa/72MLy7KEBkVNVFgg3x8QZ5m2YRUJh5f+IDQjlGSHncmEBKXLHt3bdF5+IkHE4
	 JD+q6xxHzCb1j5cfxZ7x4S8RtP+sMVQkg1O/+jdjHMR8KoB402+RjheO/eZLJXgArfDgl
	 aTDv1t6YTgLnaJU6psQrQBhP4TztxbxPKetp6+QJXZBOlJ7fAENQ27ar+o1C9lvcqyIFe
	 3n6P9WFSWvO3Mb0cfJdz/9dSYgLgYzJXl8e4oHxk5uHfajy5s1NxAapfjC6sHKyXeYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798508335;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Cc:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=DAuHr16tv2lOF/pGLdo1JZWyt2KnmrOdBl7LvJ9gN1c=;
	b=DI+N3R3pXnSWfQPMsszACr0oC9PIw3qYOzBL/vdV2xi6bxSsap7C+fZSm+sH28sp/Qo4
	 D6zdJX/yrPCQjqzlWBY+ssXI2VZez2jwn5Z37J/VMfhR0W12fCYJEjMV7RljqO+3/zL1x
	 03qgZuZ0PnDGHE+S6rymUH0SbTc+DB0clQkOiV4sdHxZPmTJS5K2k9MGZkIUT8OmpzT9l
	 ZP65qu+v1igBZH+3KtPrCx+hLq1oJU91zt6g/UQ/Z7swJVydKnnFS8g1ubggoZsHaPhoN
	 sVdbqjYTBDGygYutv0nD3aEeqKz+OmPkvVeECdUjtPbFkbuf/WGVEwIKmEeKTlSMmfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V5NpqVTU;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D145606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 01:38:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D145606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V5NpqVTU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798508334; x=1830044334;
  h=message-id:date:mime-version:cc:subject:to:references:
   from:in-reply-to:content-transfer-encoding;
  bh=DAuHr16tv2lOF/pGLdo1JZWyt2KnmrOdBl7LvJ9gN1c=;
  b=V5NpqVTUTZg8x7ws+Wu4ZpgXaUHVD5bZNRBdVTUiBqtDa2YyYR9qtU5p
   7BLzwz8Zv8+ukK0gfRBh7pqInwgpuM4FUON54fY5V/ZK1zUu2kOF+SYsH
   rEyM6VuiLg8vDwcKESpH9i9zM1k52igKUZENYVT+icCdjdfRX2hH9MSNZ
   GIyAn/zOF8BhO5f42QH45gxu0mixWe0h55eLlMuMpfYYfaFRXzsNTs0sW
   GrmYjnECJ19A+FLHMxGbHS1oFlKHCXzEmm5QurSVspdBQTqD04oGEm99e
   PeFgonNtx50KzrU06qAwHfxD/19LwTlMo0coqBOfdJ3nP+pM4sN+HiO8c
   w==;
X-CSE-ConnectionGUID: Q96l5v4+TWKK9K9g/nxuJQ==
X-CSE-MsgGUID: I9rEUqNrS2qaOg7UcdmE2Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7444013"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="7444013"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 17:38:53 -0800
X-CSE-ConnectionGUID: 20mD08kbSLi05lvaO1cmzw==
X-CSE-MsgGUID: M49JDpI5QBuVElXUWHaCQw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="21994303"
Received: from unknown (HELO [10.238.1.144]) ([10.238.1.144])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 17:38:50 -0800
Message-ID: <7f01e685-bc6e-4db8-a602-282698745efe@linux.intel.com>
Date: Tue, 29 Dec 2026 09:38:47 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: baolu.lu@linux.intel.com,
 Michal Camacho Romero <michal.camacho.romero@intel.com>, x86@kernel.org,
 iommu@lists.linux.dev, tboot-devel@lists.sourceforge.net,
 linux-kernel@vger.kernel.org, Mateusz Mowka <mateusz.mowka@intel.com>,
 Adam Pawlicki <adamx.pawlicki@intel.com>,
 Pawel Randzio <pawel.randzio@intel.com>,
 Stanislaw Remizowicz <stanislaw.remizowicz@intel.com>,
 prabu.renganathan@intel.com, ranjan.dutta@intel.com, lili.li@intel.com,
 tian.teck.chong@intel.com, chun.yee.kong@intel.com
Subject: Re: [PATCH] iommu/vt-d: Add abort-dma mode support
To: Michal Camacho Romero <michal.camacho.romero@linux.intel.com>,
 Thomas Gleixner <tglx@kernel.org>, Borislav Petkov <bp@alien8.de>,
 baoli.zhang@intel.com, paul.mei@intel.com, kris.pan@intel.com,
 periyakaruppan.kumaran.kalaiyappan@intel.com
References: <20261228130222.1659354-1-michal.camacho.romero@linux.intel.com>
Content-Language: en-US
From: Baolu Lu <baolu.lu@linux.intel.com>
In-Reply-To: <20261228130222.1659354-1-michal.camacho.romero@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/28/2026 9:02 PM, Michal Camacho Romero wrote:
> Abort-dma mode
> ==============
> Abort-dma mode is an optional translation table mode of the remapping
> hardware, defined in the VT-d specification (Rev. 5.20, Section 3.4.4).
> Support is reported by ECAP_REG.ADMS (bit 52) and the mode is selected
> by programming RTADDR_REG.TTM to 11b with a Set Root Table Pointer
> (SRTP) command.
> 
> In this mode the hardware behaves as if no root table is present. With
> DMA remapping enabled it aborts all DMA, without a root table having to
> be set up with every entry marked not-present. No structure in memory
> is referenced, so entering the mode takes register writes only and
> needs no memory that is already protected from DMA.
> 
> The specification describes the mode as most useful while DMA remapping
> based protection is being enabled. The recommended sequence is to
> program abort-dma mode with SRTP, enable DMA remapping, set up the
> translation tables and then switch to legacy or scalable mode with
> another SRTP. It also tells new software not to use the Protected
> Memory Regions (PMRs), which are planned for deprecation and to protect
> memory during DMA remapping initialization with abort-dma mode instead
> (Section 11.4.8).
> 
> Implementation
> ==============
> Add intel_iommu_enable_abort_dma(), which puts all DMAR units into
> abort-dma mode with DMA remapping enabled. It can be called as soon as
> the DMAR table is parsed, long before init_dmars(). It has no caller
> yet. The intended first user is the handoff of the DMA protection from
> the Intel TXT Protection Regions (TPRs), which have to be disabled
> before queued invalidation is enabled and so long before the
> translation tables exist.
> 
> A unit switched this way is marked VTD_FLAG_ABORT_DMA and handled as
> follows:
> 
>   - init_dmars() does not treat its enabled translation as a leftover
>     of a previous kernel and does not install its root table, so the
>     unit keeps aborting DMA while the translation structures are built.
>   - At the end of intel_iommu_init(), once DMA translation is enabled,
>     the real root table is installed, which takes the unit out of
>     abort-dma mode.
>   - If DMA remapping ends up not being used, intel_iommu_init()
>     disables translation on the unit again, so DMA is not blocked
>     forever.
> 
> The iommu_disable_translation() function skips disabling translation
> on graphics dedicated units of some integrated graphics devices, which
> can fail to drain in-flight DMA after a power state transition. See
> commit b1012ca8dc4f ("iommu/vt-d: Skip TE disabling on quirky gfx
> dedicated iommu"). The quirk does not apply to a unit in abort-dma
> mode, as leaving it enabled would block all DMA of the graphics
> device. Such a unit is only disabled during boot, shortly after it was
> switched to abort-dma mode.
> 
> Requirements
> ============
> intel_iommu_enable_abort_dma() switches either all units or none. It
> returns -EOPNOTSUPP without touching the hardware unless all of the
> following hold. The capability bits are checked on every unit of the
> DMAR table, including units the driver ignores.
> 
>   - CAP_REG.ESRTPS (bit 63), Enhanced Set Root Table Pointer Support:
>     needed on entry and on exit. On entry, the hardware invalidates its
>     translation caches as part of the Set Root Table Pointer operation,
>     so the mode can be entered before queued invalidation is set up.
>     On exit, RTADDR_REG.TTM is changed, while DMA remapping is enabled,
>     which is allowed only with enhanced SRTP.
> 
>   - ECAP_REG.ADMS (bit 52), Abort DMA Mode Support: the unit implements
>     abort-dma mode.
> 
>   - ECAP_REG.SMTS (bit 43), Scalable Mode Translation Support: in
>     abort-dma mode 128-bit invalidation descriptors are treated as
>     invalid (Section 6.5.2) and the driver sets up the invalidation
>     queue with 256-bit descriptors only if this capability is reported.
>     The capability is checked, not whether scalable mode is in use.
> 
>   - No RMRR in the DMAR table: abort-dma mode blocks all DMA through a
>     unit, including DMA to the RMRR ranges that firmware-owned devices
>     rely on. The specification rules the mode out only while such
>     devices are active (Section 3.4.4). Checking the table is simpler
>     and stricter.
> 
> Limits
> ======
> Abort-dma mode blocks all DMA through a unit. No device can do DMA
> between the call of intel_iommu_enable_abort_dma() and the end of
> intel_iommu_init().
> 
> A unit that the driver ignores gets its translation disabled by
> init_dmars(), as before this patch and does not block DMA after that.
> 
> Tool use
> ========
> An AI coding assistant (GitHub Copilot) was used to analyze the Intel
> IOMMU driver, to propose abort-dma mode for this purpose and to draft
> the code and this changelog. The author reviewed the result.
> 
> Link: https://lore.kernel.org/all/204fc4d1-2f45-4af9-8717-d6c7a5b657d6@linux.intel.com/
> Signed-off-by: Michal Camacho Romero <michal.camacho.romero@linux.intel.com>
> ---
> This was split out of v11 2/2 of "x86/tboot: Add Intel TXT Protection
> Regions (TPR) support" [1], as suggested by Baolu [2], and supersedes
> the abort-dma part of it. It has no TBOOT dependency. The TPR handoff
> that uses intel_iommu_enable_abort_dma() will be sent once this is
> merged.
> 
> Baolu, in your review of v8 2/2 [2] you asked for the Intel IOMMU
> abort-dma mode support to be separated from the TXT changes. This
> patch is that separate part.
> 
> I am not familiar with Intel IOMMU driver development. As you maintain
> the driver, could you take over the implementation of the abort-dma
> mode support? Feel free to rework this patch or replace it with your
> own implementation. The TPR handoff only needs a way to put all DMAR

Sorry, but I can't take this over. My time is committed to work that
is already prioritized, and I don't have the bandwidth to pick up
another feature.

More fundamentally, it's not yet clear to me how the Linux VT-d driver
benefits from abort-dma mode. From the driver's point of view the
current initialization sequence already works, and this patch changes
the boot flow in ways that need a solid architectural justification
first.

> units into abort-dma mode, with DMA remapping enabled, before the TPRs
> are disabled and before queued invalidation is enabled.
> 
> Changes since v11 2/2:
> - Only the abort-dma mode support, without the TPR handoff.
> - The capability and RMRR checks and the switch to abort-dma mode moved
>    from dmar.c into intel_iommu_enable_abort_dma() in iommu.c, so
>    dmar_has_rmrr() is no longer needed.
> - Rebased onto iommu/next.
> - iommu_disable_translation() no longer skips a unit in abort-dma mode
>    because of the gfx TE-disable quirk, which would have left the
>    graphics device without DMA.
> 
> [1] https://lore.kernel.org/all/20261222140533.1443424-1-michal.camacho.romero@linux.intel.com/
> [2] https://lore.kernel.org/all/204fc4d1-2f45-4af9-8717-d6c7a5b657d6@linux.intel.com/
> 
>   drivers/iommu/intel/iommu.c | 100 +++++++++++++++++++++++++++++++++++-
>   drivers/iommu/intel/iommu.h |   4 ++
>   2 files changed, 102 insertions(+), 2 deletions(-)
Thanks,
baolu
