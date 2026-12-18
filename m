Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797575410;
	b=1ZZaRabUdA1lIym5bh3wwWc+2eUC0resLFBtJhsyaD2PP5eyxGwbFzQZY/gQOfjxniWD
	 xTq/6UidfHWt8ALBuU2UKzU1RVQhLpy51kLchlg8hT/Lr8Ufa1xZaL/joMl8i5vs10/1A
	 edFDwxTSk93XxMP2ICMJqdX6HOzlgNqKs8Md6ES73wuwAYKDApxL3yn/N0zvjYi56G5hZ
	 kfITHILRPI816hwf2W3ZZjEeFDmnBBDSWUEfNDVCiRED7vEarT0NCUrT226S3q/KBSJn1
	 J9BwrALCjAT8GkCPceMY1bfpYsWlnVAPaux3jTHy0HhjweuOyXz/raSOeSkf56R4zPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575410;
	h=DMARC-Filter:DKIM-Signature:To:Message-Id:User-Agent:
	 Content-Transfer-Encoding:From:X-Original-From:Content-Type:
	 In-Reply-To:Mime-Version:X-Lms-Return-Path:Cc:Subject:Date:
	 References;
	bh=vhmR3wDKgxlecoCpzC+tCv702YAb9GPWQtMInpyKXU4=;
	b=rmEG5Dua1ISsHcGiJZPnM6u4NMchAgfm996SpzCFyCQjZxVfPJJi19SWC2hTOK7OlNva
	 3cN0H2n0HU1E8MvTXaHCENFNWKmUxKq4xQ2LcewOdnYVdVcd4j98j5HLuPMbwB6w+mt7u
	 w4x7AtrCtA0I3/Gk99EQEey6cWvLA4Itgz0MBLPvH50L7tKR//ogQq1shoXiI1Lqdwwse
	 ycKiQl5lhJxeBfxs7PUfoXAGPXbIwjPIsk+AcsNz3mBRuRA4wAA//rX+QyyJ6bB/xN+8k
	 s0tLlVGCFY25cDVUwkztwYf5kEkWe+wzNl0wHOWpooHwcSPHIdwVt57NgndYRZ2g6ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=chDqa+vE;
	arc=none smtp.remote-ip=209.127.230.115
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE118606A32C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE118606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=chDqa+vE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797575401; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=vhmR3wDKgxlecoCpzC+tCv702YAb9GPWQtMInpyKXU4=;
 b=chDqa+vEM7Q1jfSKhRPheDRUQkEp+B989uZNlKrbAt0zOVc91S1Y1i0Ub66KjNLgbloRAf
 yfM/EIewZR/u+Pc5JCJhHXGc0FchdSRVo/GordMzDY4CcrYrcthvUSzQy/RqxFalNWEkLP
 T/T59tdYa8C5DylzU7IIRgK/ESBKSvRdEmEPt70fsZm7z+ms53weZMmC5qaK2totBL6vRD
 j+P3l6Fn82YHHbJLpK/BXwzK9zunvPxkmch5BwNgwbsaXGtt5Pt8i4MaD00SHzm/umNe8v
 yIr1bvVk003iLCg7uVuIfELs8icwjQBTahNzWuGlvDKOVUHy1apWAyG/FbNKKw==
To: "Priyank Rathod" <rathodpriyank@google.com>
Message-Id: <76d3673e-5ead-4c8d-82a3-f73ea2a71aea@bytedance.com>
User-Agent: Mozilla Thunderbird
Content-Transfer-Encoding: 7bit
From: "Rui Qi" <qirui.001@bytedance.com>
X-Original-From: Rui Qi <qirui.001@bytedance.com>
Content-Type: text/plain; charset=UTF-8
In-Reply-To: <20261212000604.1124127-1-rathodpriyank@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b24d2e7+081403+vger.kernel.org+qirui.001@bytedance.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, 
	"Catalin Marinas" <catalin.marinas@arm.com>, 
	"Will Deacon" <will@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>, 
	"Paul Walmsley" <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>, 
	"Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>, 
	"Thomas Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, 
	"Borislav Petkov" <bp@alien8.de>, 
	"Dave Hansen" <dave.hansen@linux.intel.com>, <x86@kernel.org>, 
	"H . Peter Anvin" <hpa@zytor.com>, "Tony Luck" <tony.luck@intel.com>, 
	"Hanjun Guo" <guohanjun@huawei.com>, 
	"Mauro Carvalho Chehab" <mchehab@kernel.org>, 
	"Shuai Xue" <xueshuai@linux.alibaba.com>, "Len Brown" <lenb@kernel.org>, 
	"Chengwen Feng" <fengchengwen@huawei.com>, 
	"Jonathan Cameron" <jic23@kernel.org>, 
	"Punit Agrawal" <punit.agrawal@oss.qualcomm.com>, 
	"Osama Abdelkader" <osama.abdelkader@gmail.com>, 
	"mrigendrachaubey" <mrigendra.chaubey@gmail.com>, 
	"Peixin Xie" <peixin.xie@linux.spacemit.com>, 
	"Vivian Wang" <wangruikang@iscas.ac.cn>, 
	"Lorenzo Pieralisi" <lpieralisi@kernel.org>, 
	"Ricardo Neri" <ricardo.neri-calderon@linux.intel.com>, 
	"Dexuan Cui" <dexuan@kernel.org>, "Dave Jiang" <dave.jiang@intel.com>, 
	"Fabio M . De Francesco" <fabio.m.de.francesco@linux.intel.com>, 
	"Breno Leitao" <leitao@debian.org>, 
	"Terry Bowman" <terry.bowman@amd.com>, "Dan Williams" <djbw@kernel.org>, 
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>, 
	<linux-riscv@lists.infradead.org>, <linux-acpi@vger.kernel.org>
Subject: Re: [PATCH] ACPI: APEI: GHES: Cache EFI memory attributes
Date: Fri, 18 Dec 2026 14:29:22 +0800
References: <20261022115218.1937861-1-qirui.001@bytedance.com> <20261212000604.1124127-1-rathodpriyank@google.com>

On 12/12/26 8:06 AM, Priyank Rathod wrote:
> initializing `*end = 0` on lookup failure would keep the helper contract
> clean for callers

Hi Priyank,

On the riscv hunk: correct, arch_apei_get_mem_attribute() is not
upstream on riscv yet; it comes from a separate "RISC-V: Enable ACPI
APEI support" series still in flight. The core of this patch
(arm64 + x86 + ghes.c) is self-contained on mainline, so v2 drops the
riscv hunk here and folds the 2-arg definition into that riscv series
instead.

On *end on lookup failure: agreed the helper should always write *end so
callers need not special-case "was it written". But 0 is the wrong
value. On a failed EFI lookup the function still returns a usable
prot (the PROT_DEVICE_nGnRnE fallthrough on arm64) and
ghes_copy_tofrom_phys()
applies it to the current kernel page, so *end = 0 ("prot valid nowhere")
contradicts that. The loop consumes one kernel page per fixmap and
re-queries
at each page boundary, so bounding *end at the current page end is the
maximal
value that never carries the cached prot into the next page.

v2 will set

*end = (addr & PAGE_MASK) + PAGE_SIZE;

on the arm64 failure path, which is correct on all page sizes and lets
the "if (prot_end <= paddr) prot_end = paddr + PAGE_SIZE;" fallback in
ghes_copy_tofrom_phys() be dropped entirely. x86 and riscv already
write *end unconditionally, so only arm64 changes.

Rui Qi
