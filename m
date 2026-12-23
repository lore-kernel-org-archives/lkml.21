Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797995125;
	b=0N3T3i0zo6Jo+a6NwevXBvrfmbnwNHEKMItf402zcvYCZyO+9HmqPfDntbIhhQwsAqra
	 1+8EqKEQd6YopvjPaDPw3PIZMMg7Vnp8YAk3y7ToF3/hco+fJPeQdZdJMb3DZt95413E+
	 YB+5uqWtMpOF1HES3eapl6gSxgBym9hpiXKMDcZXf/LopFiV0vk/FYmfj3BJX1vtH0JJw
	 O1kHGSTW6yTDkliM2J+o8cXWhKFXrdiRdMCJ1DzlFc3cVfCAFpB0UVASeIMkhWPvh67rI
	 UfB/MxX8klJguPf1irmV4xHr3cLu2ymHe7pqwvnQuT7kHBOWf2+EKtUNQiqcN94CiLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797995125;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=qbksG7tolJCfk/mWLOoirbMVa+4K7/pign56sW6wcME=;
	b=k0uQGEBY4X47N4GbLU7kkizqGPpYcSb7XhZkMu26H7wzXtVntetTB1N7kA0bCt+v8d2v
	 d0gYy+HyAq86rBRJwivOikze8gptymweRUJK2iJjPlfznQsunqJYPUucAh3Fj5x2eynXY
	 h8XGVPutcBWq8jE6qaqd+bdnZWxmiG/FaEccjG04g3xJJLLGsLtvddCNc4YSMdYTg4dOx
	 LnqRERID9FoSpyZBIA/KTaHdWmZbDkYNC1r2G38HcIlXSw+nHLcE5Rxlmrm5CSWT1dLf3
	 96yLarq2qm5dT4RFutQJ5k/ZnpHXPKss3lFmHB4LlHmSh0/bd3lOUpAUI2vjSh4FAOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GEOoQofn;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9375606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:05:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9375606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GEOoQofn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797995125; x=1829531125;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=9GUCdjY8W/4FTu3IebpGosKnDT5wFt0bcEglawsHDvg=;
  b=GEOoQofnQ6R/LaNpyCE+yLt80yqvIb3/2v12aWwdcNAkGubdmvtuiZlF
   wwd9gbKOhDWILZGRdbCKfqYKuBQDtdQisnj1yaEwfImuSWY72/bL0a2go
   Hau9d6Vxp/bgqW/HVXvlmkN9wfgYMpr7Oksekkbf/LVHrTGEfB/5o2JGo
   ZItgBGuHEOjV1DfDkPbPxR6UjBMtHF4SgDpQo2eEw1tZOOvDxdqwTKkxl
   uhuI7umw7+Lh05hf4Gp1JJP8OsDVZ+P3cIu88mBFn1BZ4lLf9tw6ri1pm
   wCQsX7jYoMos61Dr1HfRzjdZnc7UXwenuii8b2n4/TicLnyfFmSya6F7b
   A==;
X-CSE-ConnectionGUID: hctuFzkCQcyc2BMZGLFeXA==
X-CSE-MsgGUID: qxbyiOA6Tm6nbGLYZsgPkg==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="238569"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="238569"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 19:05:25 -0800
X-CSE-ConnectionGUID: 4Lws9GOsTvmZ3S0yRXZSvg==
X-CSE-MsgGUID: gE+4BhPARcK5+dQjzavHsg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="21137138"
Received: from linux.intel.com ([10.54.29.200])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 19:05:24 -0800
Received: from [10.238.144.109] (unknown [10.238.144.109])
	by linux.intel.com (Postfix) with ESMTP id 5D94E20B8CEE;
	Tue, 22 Dec 2026 19:05:21 -0800 (PST)
Message-ID: <0cf07d5d-0c76-4705-a2c3-baa3a6454cbb@linux.intel.com>
Date: Wed, 23 Dec 2026 11:05:20 +0800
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
Subject: Re: [PATCH v2 0/2] drm/xe: Fix binding a DONTNEED VMA whose BO has no
 pages
To: intel-xe@lists.freedesktop.org, intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 matthew.brost@intel.com, thomas.hellstrom@linux.intel.com,
 rodrigo.vivi@intel.com, airlied@gmail.com, simona@ffwll.ch,
 arvind.yadav@intel.com, himal.prasad.ghimiray@intel.com
References: <20261223020724.3967107-1-baoli.zhang@linux.intel.com>
Content-Language: en-US
From: "Zhang, Baoli" <baoli.zhang@linux.intel.com>
In-Reply-To: <20261223020724.3967107-1-baoli.zhang@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


Please don't apply this version.   Sashiko's review found issues, and I 
will study it and send a v3 later.

Sorry for that.

On 12/23/2026 10:07 AM, Baoli Zhang wrote:
> When part of a DONTNEED VMA is unbound after the shrinker moved its BO
> to system memory, the remaining prev and next VMAs are bound without
> validating the BO, and that BO has no sg table.
>
> Patch 1 fixes the resulting NULL sg table dereference in
> xe_pt_stage_bind(), with the helper Matt suggested: a BO in XE_PL_SYSTEM
> is bound like a purged one. Patch 2 fixes a page fault loop on
> fault-mode VMs that shows up once patch 1 is in: the remnants were
> marked valid even though they have no pages.
>
> The IGT is "tests/intel/xe_madvise: Add tests for partial unbind of a
> DONTNEED VMA", reviewed by Matt:
> https://lore.kernel.org/all/20261218063317.109394-1-baoli.zhang@linux.intel.com/
>
> Tested on NVL-H (8086:d742) with drm-xe-next 98209c0af1b6, KASAN and
> swap enabled:
>
>                                     drm-xe-next  + patch 1   + patch 1-2
>    partial-unbind-dontneed-rebind          pass                     pass
>    ...-rebind-scratch                      pass                     pass
>    ...-shrunk                              oops                     pass
>    ...-shrunk-mixed                        oops                     pass
>    ...-shrunk-scratch                      oops                     pass
>    fault-mode VM, unbind the middle        oops   exec stalls       pass
>    of the VMA, then WILLNEED and a
>    GPU write to both remnants
>
> - oops: the WARNING at xe_res_cursor.h:219 in xe_pt_stage_bind(),
>    followed by a KASAN null-ptr-deref.
> - exec stalls: the GPU keeps faulting on the remnants, about 290k VMA
>    page faults in 5 seconds.
> - With both patches, the five IGT subtests passed 20 rounds in a row,
>    all of xe_madvise passed (13 pass, 3 skip; the atomic-* tests need
>    VRAM), and there was nothing in dmesg.
> - The fault-mode case is a standalone test program, not in IGT.
> - Not tested: a scratch fault-mode VM. NVL can't create one; only LNL,
>    BMG and PTL set needs_scratch.
> - Both patches build with allmodconfig and W=1, each on its own.
>
> Changes in v2:
> - Patch 1: instead of clearing the PTEs of any VMA that isn't WILLNEED,
>    bind a BO in XE_PL_SYSTEM like a purged one, through a new
>    xe_bo_is_no_dma() helper (Matt). It is also used in
>    xelp_pte_encode_vma(), so a scratch VM gets scratch PTEs rather than
>    PRESENT PTEs to address 0.
> - Patch 2 is new. v1 cleared the PTEs of the remnants but left them
>    marked valid, so on a fault-mode VM they were never faulted in (found
>    by Sashiko).
> - Rebased on drm-xe-next.
>
> v1: https://lore.kernel.org/all/20261217013224.2207406-1-baoli.zhang@linux.intel.com/
>
> Baoli Zhang (2):
>    drm/xe: Fix NULL sg table dereference when binding a DONTNEED VMA
>    drm/xe: Leave a remap remnant without pages invalidated on a
>      fault-mode VM
>
>   drivers/gpu/drm/xe/xe_bo.h | 17 +++++++++++++++++
>   drivers/gpu/drm/xe/xe_pt.c | 39 ++++++++++++++++++++++++++------------
>   drivers/gpu/drm/xe/xe_vm.c |  5 +++--
>   3 files changed, 47 insertions(+), 14 deletions(-)
>
>
> base-commit: 98209c0af1b6728dbf0f9092b0c970016ad9faaf
