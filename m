Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796127288;
	b=PY8/W9Z1b7A08wY/PjeYIZLLbhDXE0AB+58IBU7C9wrKm2Nt3XFxjzUUZbE0aJryo89i
	 7In7xabJhwxYF1hKZ8NCR4K1MV2PK/mK/fw7/uD9cHGAORSDf+3BUsjjZTXft0akdVZRz
	 veWPQfT2glf36VOgaxGx57DCrFUK7NYlTpyVjkFVHr5JniG6CD0p2XL0X5L6pZkl0204o
	 mJYgODp+3vPtJT8CpkoUbOB/UAMK1NiZKQ943jcxxweTBHvvQN/XxDhgg5mi0ZvvPfFLA
	 RARQ8SJd3aVgLf8YmRszBX/tX9rcL8Be0PpYAQOGFleydCnCI75WFyGY4GjSo2+Z9fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127288;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=rs3hsrpfWkSmb32oSFj6p28KjcKHRiA7Vw2TjNAB4dI=;
	b=lGFJLyWakYy7G0PntdCIMRqMCL9Jg4r/tOXJJUUrwHHnEpMeyzGohj2iWTp/pip0BtnS
	 M3OtbfdAq/VFTIfbrO0LhmLEac2XkDgPVm8o9Lsz2AuEgxW/R1uQTln1WlG8zVimaR7Oi
	 v3cKvhBFnHX7fegCZdgNqWHOkI801Hfn/B8xG9E0KKqaurQ6ZoVFRK+xnEpEK7dmXcNJh
	 Mq3xJEKR6Z1R4/SWoOQHWtRJuS0aPCuaMBzMouB6eE/QafGDUuhXgtvhFpRrpIDNpx4/P
	 p+4mvI+cidg5YN/KUohT0eE1gvTna5qrqPeyrbhEYMmJlFKJA+OzSzONAnNi80necZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=urPOwkuu;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 559FD606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:14:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 559FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=urPOwkuu
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B701C1477;
	Tue,  1 Dec 2026 04:14:44 -0800 (PST)
Received: from [10.2.197.99] (ewhatever.cambridge.arm.com [10.2.197.99])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0A21C3F86F;
	Tue,  1 Dec 2026 04:14:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796127287; bh=VftzzO7pZ7QVqUAU0aMkfUz+7GTceXTfYSTwOlVB6Ss=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=urPOwkuuvfUK4aDqTaJ4HCCgdC0DRtODhXMeUd2cs7gdHHnHpgxZHpmFeIEerZDWQ
	 tyPl8e4y1AkGiTAOdeZwOG9dV/kdO7Uq+BMMsUIuVKVpmCK3c8mCK9rRhQm+gFwbYl
	 zvOg+kMF960yZCCZk7yr0zdxT/S6L07t9sYBaXJo=
Message-ID: <257ac5b4-f996-45d6-8d7b-3fbc989c1e86@arm.com>
Date: Tue, 1 Dec 2026 12:14:44 +0000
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
Subject: Re: [PATCH v2 22/23] coresight: trbe: Restart trace source for
 stopped buffers
To: Leo Yan <leo.yan@arm.com>, Mike Leach <mike.leach@arm.com>,
 James Clark <james.clark@linaro.org>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Anshuman Khandual <anshuman.khandual@arm.com>,
 Tamas Petz <tamas.petz@arm.com>, Tamas Zsoldos <tamas.zsoldos@arm.com>,
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 coresight@lists.linaro.org
References: <20261016-trbe_enable_disable_irq_handle_refactor-v2-0-3f57cf3199b1@arm.com>
 <20261016-trbe_enable_disable_irq_handle_refactor-v2-22-3f57cf3199b1@arm.com>
Content-Language: en-US
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261016-trbe_enable_disable_irq_handle_refactor-v2-22-3f57cf3199b1@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 16/10/2026 17:55, Leo Yan wrote:
> When TRBSR reports a stopped buffer, the IRQ handler closes the current
> AUX buffer and programs TRBE for the next run. This creates a trace
> discontinuity. User tool has to reset the decoder when moving to the
> next AUX data block, which can reduce decoded trace coverage.
> 
> Stop and restart the trace source around TRBE reprogramming for stopped
> buffers. This emits ASYNC packets, allowing the decoder to recognize
> discontinuity without a full reset.
> 
> This duplicates part of the trace source enable/disable code in the
> ETMv4 driver. Reusing that code would require splitting the ETMv4
> callbacks into finer-grained helpers that TRBE can call, which would
> make the change much larger. Keep the TRBE change self-contained for
> now.

This is risky. There are implementations of ETE that use MMIO access
and this will break such systems. I would rather do it properly with
the etmv4 driver code refactoring.

Suzuki

