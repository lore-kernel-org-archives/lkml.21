Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037245;
	b=3EuRUVqo3J4SBTwkemhjDEQaGF8nswED0PP6a+HM9yBIL8bLy2sylj+vqhlsiOTmnWvC
	 sYpENqHFSXdogbCNpyxxGzuh3LYAb1vjrhY2auXK+1dNcrbU8IPbA3oalcis3mGhLSmuw
	 l2z8TPu+dgUA4Cq5XDAugSqhpaYLTeu7Em5ooieKf0FeEKX2dFzRYOEc+/AOprOOE2QZk
	 7yATx2uLTIJ5/c876hTb2ckFAIySLtFSb2ioP4Fkmc3tW9DbeUb7QJozhpeoM+r8+cSyg
	 r7craKGR8oGJg5HvqW3i8jg+UOB88XgB/33AH3eMSi6V3t6lc0wGvqaS+EiicgBVbpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=/sJ4Ry7yXi1S0VcZK9X+JIFN93Bcu8Nm6uPakdP3Svg=;
	b=a16BJK4TBzxQI9H6Hh2ufmG04QzJjIw/nujRNDCuCk48dvhmQ0vPyl/8AS62J7w9bEsh
	 W43jVPBB8RewyiDpYbPRJqg1nk1h+3OMuBiQkLKsEScbcFpsO/V3jIinvkDYER2kym4qs
	 TUJokiM+a7tVa0WHsKzY1WuKZYQv1NkVO/rsU6f/8aopvXKYZhewuX34PC4h2P2iSL/2I
	 lScyXIUS6tSeO9jQeIMvrL6QHq5fZu7rWWcIn5P3S1WI0rWfQtHPA6WOLmlfhHgxwiECq
	 cR4rcy2GTrlGd6F3dGUtbHZ+1m+dktRyram3T3P8Af5LSvEhnGPSd9U9E8TfehqOYmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eDT3yJLE;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E16606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 01:00:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94E16606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eDT3yJLE
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so22785ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:00:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797037244; x=1797642044; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/sJ4Ry7yXi1S0VcZK9X+JIFN93Bcu8Nm6uPakdP3Svg=;
        b=eDT3yJLE3Kbgdj4lwZsA8ptBU2aSaalb7lM5Ia6Gs/uPN5liGhxmEjtdBubeO/j/2g
         XN4dYaS98iWDoHpK8L1f5h3KEk3w42vRAN60x6pPw0Nj5S/Gz+9IG6Za/FDfZ0N15hA1
         h0CT33lupykEUfz9IPYR6MpNz3SLOXXeTS2PIV7GmowdFdq03WnH6zWMih7LzrEDOg/R
         n8ozoA9oF+bgJ8tfLzdMnIY1vXqaL0hQwe0iHtl/jqaSt61EtZGFAFPz/s0xvRKkNLNW
         x+SLVO3vbC3pHRWCadtOHDbIrud/EWngpI+cxvQqRatShJgkc6NKmhFyUDscrjUTYnfA
         CA7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037244; x=1797642044;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/sJ4Ry7yXi1S0VcZK9X+JIFN93Bcu8Nm6uPakdP3Svg=;
        b=gJI/j0k392vCOQPRet4zkYEnSWkEHR5y4XoH+wuQTpbIJIFslI4kTh/vLgFsHXRCVQ
         Bzl6iQ8uRl4pTw8YLq5EUvpTzmLXnuNB44S74/tDu6NBUQgisNid6sjP1nfqSQed8jtS
         +Escpynbh55yztLL/J4w6m/Pf8Z30Gsba5d4F9VbfCrp9s94UHbp3q+fvxSsViTrOkat
         G0h+FcVVk/1755iPoujc6kUbjMZ0PZEaR9jD+ACbwXz49SLJnpotBgCr5tdwLAxhh0B4
         IJ88O+6i1Yw5jUubK2oLw+5BN0lmU50MyJSlRZdo+4JaxxEOQZvpv2lXOv76vNPr1GYZ
         WM6Q==
X-Forwarded-Encrypted: i=1; AL+hErGNfU9drE8Jc95Y41LPqx37yOM5YQLAEn7pBBSY8EN3LxX9l44Z/VhcfAnfxa2ZERiiWlyn2Ty3xmf06zU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHStz//MO06KVo0tBVI35aS4x/3t3yxYRv4DlEaaMM4KucmTqgr
	8yy+hhj8qoiP5SBGFhMQQ6X/KhK1adYiClhUX9ur5hWI2etniCT4hCzFAKNRCcX9wQ==
X-Gm-Gg: AZFdTZd5i4jtL1TGIFsX2Biha6zTYGqkDgzEXdpgj0YR63EnH1eTZWbx2fBsLISnQmC
	LemjKSyZ0IpG4ZLjoojjMJ8Vpt1rm4t1bvrCYH8gXA6vriHbKqbHKulbTsnAHOlEpPIuTzRHXgd
	an00BmhAtGt38hoMtXoEACR8mRGiWIQ9Tw4ordDKxiBoXwdemYC/lklJuSrdMRBF7f+jo5g2cRK
	C+43cLJfNzSAPsvGTTGd9wycSG81ztlb0nXCPB8ogHTjLT01yZoNfqDMGXZWd0Rn05nDBbNWRxj
	aSZ2Re0HhdJpGD+bgwOyR6vhfGZov1VxQVrBkusQEEmAzsqU/TB13AH68///t/vIsOj7ddhALrR
	rlxFAn7bPWpAtLcJl3AHvve675ccgixhr+OpUNXUEQKDJkZ293xUwZbfLTjvWiE47ULd2E66SHH
	bKhTqqHWUjvJ9h65EjQF9vh5A9CfbA9n4dAfRIMs0oABR7nSHChzat6s8IpmcuzDzv+LBnr9vbh
	phPHxyJU09pt0dhHBRsDXTHHdG9yfFeJWxKyM7ctcBgEzPevTHEA/6i5kJnAjiCe8CmLjsODhE7
	H3tbK45duOoKVWL+sdzZL+0VtkIO8Ddw3jW9s39aZS7g8HPSD03PB9t+MpSoVA1RQ1amEwwKS+M
	Cieetz/PWSSNft2wTQxofA+qcNa42s+U=
X-Received: by 2002:a17:902:e5c5:b0:2dd:8958:f8d5 with SMTP id d9443c01a7336-2f499021108mr1340385ad.6.1797037238405;
        Fri, 11 Dec 2026 17:00:38 -0800 (PST)
Received: from google.com (60.89.247.35.bc.googleusercontent.com. [35.247.89.60])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e96a9dc638sm314087b3a.26.2026.12.11.17.00.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:00:37 -0800 (PST)
Date: Fri, 11 Dec 2026 17:00:34 -0800
From: Vipin Sharma <vipinsh@google.com>
To: Mina Almasry <almasrymina@google.com>
Cc: Alex Williamson <alex@shazbot.org>, Peter Xu <peterx@redhat.com>, 
	Andrew Morton <akpm@linux-foundation.org>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, David Matlack <dmatlack@google.com>, 
	Shuah Khan <shuah@kernel.org>, James Houghton <jthoughton@google.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Raghavendra Rao Ananta <rananta@google.com>, 
	Simon Song <xinmengs@nvidia.com>, Matt Evans <matt@ozlabs.org>
Subject: Re: [PATCH v4 3/3] vfio: selftests: Test BAR write faults after
 clear_refs
Message-ID: <20261212005622.GB1084876.vipinsh@google.com>
References: <20261211190049.1029532-1-almasrymina@google.com>
 <20261211190049.1029532-4-almasrymina@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211190049.1029532-4-almasrymina@google.com>

On Fri, Dec 11, 2026 at 07:00:49PM +0000, Mina Almasry wrote:
> Add a regression test in vfio_pci_device_test to verify that huge_fault
> on writable MAP_SHARED VFIO PCI BAR mappings handles write faults after
> soft-dirty tracking clears VM_SOFTDIRTY and downgrades vma->vm_page_prot
> to read-only via /proc/self/clear_refs ("4").
> 
> Read the runtime PMD hugepage size from sysfs, use
> vfio_pci_find_mem_bar() to locate a verified memory-backed BAR of at
> least PMD size, and inspect the BAR VMA in /proc/self/smaps to confirm
> both huge-fault eligibility (THPeligible: 1) and active soft-dirty
> tracking (VmFlags contains "sd" before clear_refs and is cleared
> afterward) so unsupported configurations skip cleanly instead of
> false-passing.
> 
> Zap existing BAR mappings via PCI_COMMAND_MEMORY before each sub-test to
> verify both:
> 
> 1. Read-then-write fault sequence after clear_refs, exercising in-place
>    huge PMD/PUD write-protection upgrade via wp_huge_pmd()/wp_huge_pud().
> 2. Direct initial write fault on an unpopulated BAR VMA while
>    VM_SOFTDIRTY remains cleared, exercising
>    vmf_insert_pfn_pmd()/vmf_insert_pfn_pud() with FAULT_FLAG_WRITE set.
> 
> Suggested-by: Alex Williamson <alex@shazbot.org>
> Cc: David Matlack <dmatlack@google.com>
> Cc: Matt Evans <matt@ozlabs.org>
> Signed-off-by: Mina Almasry <almasrymina@google.com>
> ---
> v3 -> v4:
> - Verify soft-dirty support directly on the BAR VMA via /proc/self/smaps
>   ("sd" present in VmFlags before clear_refs and cleared afterward)
>   instead of relying on clear_refs write() returning -EINVAL, preventing
>   false passes when CONFIG_MEM_SOFT_DIRTY is disabled, per Alex
>   Williamson.
> - Read runtime hpage_pmd_size from sysfs and verify THPeligible in smaps
>   so the test requires a PMD-sized huge-fault-eligible BAR across page
>   sizes and skips cleanly when THP / huge_fault is unavailable.
> - Write and read back inverted/restored values on both sub-tests to
>   verify the stores complete and leave BAR memory unchanged.
> - Drop David Matlack's Reviewed-by tag given the changes since v3.
> 
> ---
>  .../selftests/vfio/vfio_pci_device_test.c     | 152 ++++++++++++++++++
>  1 file changed, 152 insertions(+)
> 
> diff --git a/tools/testing/selftests/vfio/vfio_pci_device_test.c b/tools/testing/selftests/vfio/vfio_pci_device_test.c
> index 1b1baa1e1c85..54e11e226768 100644
> --- a/tools/testing/selftests/vfio/vfio_pci_device_test.c
> +++ b/tools/testing/selftests/vfio/vfio_pci_device_test.c
> @@ -1,10 +1,15 @@
>  // SPDX-License-Identifier: GPL-2.0-only
> +#include <errno.h>
>  #include <fcntl.h>
> +#include <stdio.h>
>  #include <stdlib.h>
> +#include <string.h>
> +#include <unistd.h>
>  
>  #include <sys/ioctl.h>
>  #include <sys/mman.h>
>  
> +#include <linux/compiler.h>
>  #include <linux/limits.h>
>  #include <linux/pci_regs.h>
>  #include <linux/sizes.h>
> @@ -104,6 +109,153 @@ TEST_F(vfio_pci_device_test, validate_bars)
>  	}
>  }
>  
> +struct vma_smaps_info {
> +	bool thp_eligible;
> +	bool soft_dirty;
> +};
> +
> +static int read_hpage_pmd_size(u64 *size)
> +{
> +	unsigned long long val;
> +	FILE *f;
> +	int ret;
> +
> +	f = fopen("/sys/kernel/mm/transparent_hugepage/hpage_pmd_size", "r");

There is lib/sysfs.c file intended for /sys/* related read. We should
move this function there in generic way.

