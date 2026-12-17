Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510104;
	b=amNF5tLcz+WbHx+QTCVDvOV/jlzBYodScLR9BytYior8N6iGsgXhwneMR/SdKMIcJ8zm
	 kmGRaoVH2eJjkWwyE6Ehj+x1r44wfoEVTFTRb+ZFU4NrrnFQ9pcC67f6QSPwi8s4rLcNo
	 FLw9WNbfc6+tDpmb4yaUzydUKknXK1mGHvNJW7W8lnAL1P76kvzzZATsVr9cFenuKtdtd
	 pxG8bh4X8HzUT6SrkSVd4RLjOr6gN9rYh3L/MXjIeHmaIVu9a/Ti6X7LgGQ/ewy9AvLac
	 16g81SJBEw6YVB8bgWfAmKmivEdF48CEZV9L/Kh0Ddb+YdCtbDtwDsEVUb/9MAxobdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=xKs/q5tLySHQtoysTKcV8fAZUSzahiAJYh/zmkPavcw=;
	b=0uFQJ1CeLLzMlFieRuuCDgYrMYDVnbMm+vDGdppxnzgkqFaNqq9UotYKlxGOqNknNfbg
	 MGt6zKG8r/KdSRyogLoMArxoLii4YH63pTXEW/hPGiIWnrj/4Ce5SB7zdZ7lGzEe5oJFq
	 lIFMa30rjOEFgqoXJCgykLhg0oewdLyE8ZYIPK19tcAklK8UZw6whWNVeKefcgZBMm5/6
	 ECFl9eXR24HZQDsOGY1rHz3L8LmgBb60PMILFpJvu/q+gpl5b5uRpv77DtIz25q2XiFQE
	 WISZRuEzX8kHoKxg0ONdRyW36VpHqT/FJTGY7coxC+nzGYzUPh2klNKGbJOScKHDKrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ci3sG7cd;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 453EA606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 453EA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ci3sG7cd
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-945e6d9ceeaso69089885a.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:21:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797510103; x=1798114903; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xKs/q5tLySHQtoysTKcV8fAZUSzahiAJYh/zmkPavcw=;
        b=ci3sG7cdkhlLJbmgg4DN8I5edFrFGbBA724ZsPjiPrk8hrvGNfk/f9EgfnZ8wJ8BM2
         XdioZiO2Vh0+Cm51s3GcnoBYB6dFaoqbd8TSB50xsX4m88rPEeG/Se8/1D6Vch4QcZwD
         hxGNpqQaFubxSw7xbcGw/WWT3iPzavvA+h04hIVDNONYxWTkLTHCslP9/zmZKy/ONoJU
         bTtrRv51Zt5Kap9/vMptqwlmr9WBY7QqdN07AhQC59Y9cbJY/a+ybVLdS7Z+f8IItf2t
         kT/FiQ3Caut2ltKWgDEUnAguYpnqhghdEoor5NJK5gUzWo5LEWA612rWx8p6vLfOzJHV
         1vOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797510103; x=1798114903;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xKs/q5tLySHQtoysTKcV8fAZUSzahiAJYh/zmkPavcw=;
        b=Mbt3Jt4kCI8A/JxL7bDiLEIjo53fEEKfr6bFK9+ORxcWNl/XtcE3AdW1iEcxBsbuxj
         Xjy19arddPZQ3mAaLuLyjPUdFaEQ3XaXTfnO6THbW/eUbWi2BRszYBkhnQv03c65POSD
         h3xSAbYX2HQJ5uuUeED65VPsC8L7MDLIZ5XjTsNEpHg2sH75W5ugJCLLlCl/itH6UDO1
         43VlKDKjr7Mkc5OKWoEcHvvNEZpR2uDYP3GuFvh1EnECoEP03zBf+Nj+ujDRMBTSvorV
         +/NE44FFYJdNtQ89MGXtcYEGTbmDxXcGIPXpdL71v/AUpPldcjHb1+QYKo5HHEh5hlpX
         zA4w==
X-Forwarded-Encrypted: i=1; AL+hErEKIqfqg1Nwk189Rx58mTnOnG21CF0HW1HREf3Yw2IkYetWtH3a8WJDOTQ1S5XvSee05/ECaDYK9V0s6L0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkweJs5TkZnQiudKY/HWyAR9vW+Yvkp4ZsNtPR8UydT3Xlx3sI
	/5bIS74Hhkk0v8lkO5W5ctvjIgzOsgJ+g9VekURkgM6I2Lc9WqNH4R4n
X-Gm-Gg: AZFdTZdesEymN0N843pT3cioYgdWQ2robYLWWDSwDb0Eiz+9d22JTj9em4T5KHsRbZH
	yLq/6HpNv7iaq12EbR4CaCWVkcdptTWBUL7UWBUOFm2Y6YKrLDGPT2a4vcY9IKVMgeOufK12Ldh
	AOwgJkfhLLcUJ3qjiJKU1+s2Rgp/7W7VjTdzLgBM3FVcL2quYUEPDF8rGq2FOQowoXf4Ur1Wumi
	wWgKZQhml3YAJb3I0h+0oeU+o6F3f6hQBMIG8pb4RfvOlC77563ibKLPzTjVsiNOJyWi/3xG9gz
	i87LTmyAddUuz6NnfNEJHyu3D9rY1obslZCN0oclp0o4LbGBdzorMfKF7+zcWFch3IxPXhxb7Ye
	951lBkwvR9VFIUu2pyIaIRiRvBZH2UukW0cMS788ytC7ENFzIFZo1/ysQesLMomxaxgWGS2QmeI
	NFwvXSctKeMiCM2wZdEV5dxq37005hzdViiWhHFgX6X8DrosYxBwrqOjLo0xZuhF2pIppFLxCv9
	jB5OGMcrCY9rtTL0qjnMVrEsasXXFtJ8Y3FzZyt2mg0qyw7UTHQ3VTZkw8xOrbSnnPiJ9Hr1FKw
	FkQXUn1kga5gTUGEsi85gh48HX+uC5I25Ujb7KNhPpwOU7HMQckvpaiywnyw8doF4ZrMfLno8cU
	FZo8+wA==
X-Received: by 2002:a05:620a:a881:20b0:949:75de:b222 with SMTP id af79cd13be357-94f1161e0d0mr190006485a.26.1797510103119;
        Thu, 17 Dec 2026 04:21:43 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:15::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d1b4bsm42790356d6.14.2026.12.17.04.21.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:21:42 -0800 (PST)
Date: Thu, 17 Dec 2026 04:21:42 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
	Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, Wei Xu <weixugc@google.com>, 
	"Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, Ingo Molnar <mingo@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH 1/6] mm/mempolicy: respect the size of the last input
 bitmap word
Message-ID: <20261217121958.500509-10-joshua.hahnjy@gmail.com>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
 <20261211-mempolicy-fixes-v1-1-25d5529aa0d6@gourry.net>
 <20261214113136.500509-2-joshua.hahnjy@gmail.com>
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
In-Reply-To: <20261214113136.500509-2-joshua.hahnjy@gmail.com>

On Mon, Dec 14, 2026 at 03:35:52AM -0800, Joshua Hahn wrote:
> On Fri, Dec 11, 2026 at 11:38:37AM -0500, Gregory Price (Meta) wrote:
> > set_mempolicy() and mbind() can return EINVAL for nodemasks with nonzero
> > padding beyond the requested size. On a 64-bit kernel, a compat call
> > with a 1056-bit zero mask ending at a guard page returns EFAULT because
> > it reads four bytes past the mask.
> 
> I the issue is actually even bigger than is presented, since the window
> is not aligned properly I think this also means some nodes aren't
> checked.
> 
> > Validate only the significant bits in the last word. Keep the backwards
> > walk word-aligned so it also checks unsupported bits on small-node-limit
> > configurations.
> > 
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Closes: https://sashiko.dev/bug/linux-63f6e8fb-3a25-4aa5-94b3-1e1eaacf85f1
> > Fixes: e130242dc351 ("mm: simplify compat numa syscalls")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
> 
> Looks good to me, have a great day Gregory!
> Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

I also tested this and reproduced the bug / fix in a VM.
- set_mempolicy() with a 1056-bit mask ending at a guard page returned
  EFAULT, and
- set_mempolicy()/mbind() with a stray bit past maxnode in the last word
  returned EINVAL.
With this patch both succeeded:
Tested-by: Joshua Hahn <joshua.hahnjy@gmail.com>

> Orthogonally get_nodes() was pretty dense to understand, a bunch of
> bitwise operations that I didn't really understand :p (but maybe that's
> just all bitwise operations)
