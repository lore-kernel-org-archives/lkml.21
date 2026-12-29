Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798525583;
	b=3+qr1JBuwtKOf8jweknzqr0g2iAkj4PgKEXHDQMuldG48sSCxTT6EyDK11kq+X7Cl5MR
	 22LtDcWJLWTwjUV5f4oGoIbiyDQh85S4fxYy51qGBJS5sb1bb6IoJVPlHy1Os7iYsgyZW
	 7yOtbgApGOlwXBI7KQm6010u+ly8qUi4fRNuAmiRRRu/ae5yYQlr4Ot151NA7Q8ZuNMGy
	 b90BaZWnPZ2MdW/m/FumVetUObk7RmEr/lXU+9+zXVQPn4jEHwY64fLE81c9BMRusyc3v
	 w+LNP1jbhHXeQXTKSTtfM7mDYSzmpsv5DPheYk2aweQ9RmErlfpUcNA0ewWBPuK/p6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798525583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=qg9vdu033ODi+c2L9pn6ycotLLHCAlyjPsGvdzyWhmY=;
	b=v9fwxMvrBr7ob+7U7b6lOZOz9W1mPRPwmfU3+tuhs/RC+Jp1d87MX23LEuojkh2WYaFy
	 RldyRFeL0O+637/zwl7dNkjO6HHaEwCPyWOmB2WA0Jfm9KAOMkMqVe+Qm3VYHJ3WkWJ6B
	 kikarTjWOmiWQOPCYYEyyboecnsKv7lv9olbR558ekLlBKyRxVjmguuWqtxHyKJxdEoOZ
	 S1RnSG7SeeQrT/uNcqq8kEpnlTSyuCDsjLxdD/T04VOKdPvSwJVgV5xNmh04VPnPaTMCF
	 wPtftcFomyOfEr0W2NOCNNE+0ctbBVnkPVH5SgONeb4jR568TUfEt4s9YCl3uZFOhow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BEe7QeKc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECB60606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:26:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECB60606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BEe7QeKc
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-924824cbf5eso66334656d6.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:26:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798525582; cv=none;
        d=google.com; s=arc-20260327;
        b=FThnSp6OSzL2SkOnBeOiqnoVDX+xkgC+HE2CDYHTpFzCSmQimjEep8VtdeUgEJQGea
         nLLzWiKWqLAfHzmVRFQlqDB0F2Q2XG/FIAFGd+JAdEQ8KADRzRTRu3fIg4BvDN/27bnS
         iJgqYPed79LJECVuXAlW55deFSDdE6g7u75ecFdTK1G/atfrK3XdCOznrY0q+ld+gPFf
         XaRkZSsQnrSwsWleTNhtWoNNEjz118xeLmE2AX+yFFnjMHfO7TwItjdPtJJpXjfFKeb6
         2ugVCtqdQxNrm2msbZzwos71Huu4lWllW0BTYI+MpcNE83Zea/LGNbT4vEQh0JJJxI47
         mxrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=qg9vdu033ODi+c2L9pn6ycotLLHCAlyjPsGvdzyWhmY=;
        fh=sFs6Yq0bGnQr1GFUviERfoXs0hKoQnNr1Jdv2QlnYeg=;
        b=exIf1L5DpjJIe5e49+7BhOaja15g4kK4o7LnEEsn7yxHlb9jF5PGI9nBrn7m6uc3xR
         bhSW3uze0uTpMjDitFvuy5GnKp92FddHUJlCqc+UYmt1GRrrm8h03rAV5VtUYYx2Q78e
         OC1oHzJ7D+92gdBK/HLQVHa9geABVXWFnY23fMBPLhO92VnZLUkoV6Nlx8zWdQZK5/4r
         GpkMjYofjkngPnQEsBW/vggDKAx/yYjGIOThOf2NFkfotMlJVNckLrxAIr46GWC8rnHp
         G4dbG2XGc74UQENRJhLwJ8AL0fnO3zDv/6DvXZJkq+W639N4ZWQ0co6uZGRdSTYgu3AB
         hi9w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798525582; x=1799130382; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qg9vdu033ODi+c2L9pn6ycotLLHCAlyjPsGvdzyWhmY=;
        b=BEe7QeKcTE8AL08ijrwQ6kb5qZlMf2ztVCdOpYeBzQU0Ql/zpcJOOkTrA2G4gITzpI
         JGzvXvzXAp5ImlMQBeW/+JuyrJhpJs9fvp5cSkQ/7Rwq8UBRnPEBiajw4oMcN5Er60t1
         2mTJQudl6DWDYDhe0TtrOqUl45sJNkdr0oUaQoNUXLcuQH2fO0H0nBogSw4qYoB06oVo
         PZxlqsVnlRVyWYV8RXbMs6Plz8d0r/vZ8oOfDtbzfGOcG5jxdCyt0UdPyz68EmwZDiA9
         ixFgthdKlcRWH8CHakmCwNnuxETBdytPfizCgJAO0zW3aDsAU4vV3UlTh5gFARxg/Som
         djiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798525582; x=1799130382;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qg9vdu033ODi+c2L9pn6ycotLLHCAlyjPsGvdzyWhmY=;
        b=iDfC2zZQ1R/qQ1c1iwhFxHstw0sBd30XXeRkqbjzQ7bm+GAt9kUC9PMugd4WBoBtGN
         OMMBZmxwl8pXszlhkGEE+UGAxQVJGKOEzD5GSBNnS0+5yZm8qB+/QZck6E39nuBDCeIu
         x6uepiVumDyi19R7sTITDrighGo1pGAv0YVikkXIiaSJXcIzXUvA+bmiMnv74/lJaPzt
         C62gzCh9yxgldWHqgsqyKuodxpy3opextkibbMbjBRUbTszV7mbzG8CNHnO0MiSLdnWY
         L77y/SpHS6S7dacLudH/TntWQrOe6tbcyWPz2nu5IfiAgstPQv9g3Kd/x6pRt0h/coYv
         TATg==
X-Forwarded-Encrypted: i=1; AL+hErHw9PPCQl6D6hl7UxYXs5uUlMCAOlRS934HLGxPce9KHepWt8GmvNNeL4vA/GM11/jNekH1rHMPr9kAp/s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRSZwmABXL2yuL8RavnHKu2MAygJkVTfWL97Y73J35a1ic8k7g
	79O6V7OAqw+QsyLbYpuYZZsffT4gA7pR8jMvN2e/rFlRTD/NHG43ECprYWMpRfZqaN74OhwgaqX
	hXMXR34RuuWwVst3z8zhuym62lemvwUs=
X-Gm-Gg: AZFdTZfCJVlTPI41P7tRWebJnDHY632cCsIn55X94wPdPRctsHJ1NSzkfBmQinj8eNL
	RHeGSffsaeZ5oUeM2kWVuSqyHbmgsMHBfy8usxM0+r02MHwYu+TGkg5+ARaezNjFnHi/OLO5B/2
	74S1+Ibq9irEwOSRsyCFJ5oVpTuGnqQFDQXLMAXOJ2j1ifkGkFOkQCSx2TTN4mDHs64L6yT3wnQ
	mQxhC4zucvCi/cHxXeC8lNo9Jl+TcLsLMCDIP+QMfkHa4PzU0Az/6cXg4EoVcihJ9pPw6dmIE+1
	WF78kKmdRx0W2TGuUr4DBUGPCjaeWx6S4AxilmYXBJUOLj7NLEi3bwrB7MeFcehvCQGyxlZmEHF
	kXOV7dLYqBWTQnMb8BHmjA9e9lbg0zflc6/i2MHwTwIJkxAOrU4DaatQpavEEuJN6ckYcvd0ANz
	X34bakKZKvQVPjxJ7TchCNZjaFaTKJ7KgENZ+U6B//TBLlXPAAoB6QTax7SOdkkVHAH79UDo23T
	XBPMZ0ZEN7qLx5HBlI5xluoKrU=
X-Received: by 2002:a05:6214:c83:b0:926:8a43:42a6 with SMTP id
 6a1803df08f44-9268a434313mr66382216d6.12.1798525581463; Mon, 28 Dec 2026
 22:26:21 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Shaun Eccles-Smith <shauneccles@gmail.com>
Date: Tue, 29 Dec 2026 17:25:45 +1100
X-Gm-Features: Aa3M54rnGKyYZsltEDkfGf7-djfYgoGRKq6XYg530-c7rtfyriAeAnOXWDOWeBc
Message-ID: <CAF86v68R1FsBTuwPWCgLgREWmyC-9x_NKx6-W_AadZRBLnOEzw@mail.gmail.com>
Subject: Re: [PATCH] mm: compaction: skip DMA-pinned folios during isolation
To: wjl.linux@gmail.com
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	akpm@linux-foundation.org, vbabka@kernel.org, hannes@cmpxchg.org, 
	david@kernel.org, surenb@google.com, mhocko@suse.com, 
	brendan.jackman@linux.dev, ziy@nvidia.com, khalid@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 01, 2026, Jialin Wang wrote:
> - shmem/memfd folios pinned by VFIO with FOLL_PIN | FOLL_LONGTERM [1];

Hi Jialin,

I think I hit a real-world case of this problem, in case it helps. I
have a Proxmox home server (32 GB RAM, 7.3.7-1-pve, THP enabled and
defrag both at "madvise"). I was having vCPU stalls during
timing-sensitive work. I got Claude Code (Opus 5.6) to investigate,
take the measurements and help write this up, and here I am. I have
reviewed the findings and believe the analysis makes sense. I have not
tested the patch.

- VM A has a GPU passed through with VFIO and 9984 MB of guest memory
in a shared memfd (it also uses virtiofs), so all of it is pinned
shmem.
- VM B is 2 GB with no passthrough. Its balloon device has
free-page-reporting=on, which Proxmox enables by default, so it keeps
handing memory back and faulting it in again.

VM B is the one that suffers. Its vCPUs froze for up to 10 s at a
time, while the guest itself had over 1 GB of free memory.

I recorded the mm_compaction_isolate_migratepages and
mm_compaction_migratepages tracepoints on the host for 12 s, and
matched the PFN ranges to each VM through /proc/<pid>/pagemap. Every
isolation recorded was done by one vCPU thread of VM B:

  isolated           530,992
  migrated             4,414
  failed             526,578

About 84% of the isolated pages were in VM A's memory. During those 12
s, that same vCPU was frozen for 3.05 s as seen from inside VM B. None
of VM B's other 11 vCPUs froze in that time.

Host counters after 19 days of uptime:

  compact_isolated   43,451,829,742
  pgmigrate_fail     43,206,536,129
  pgmigrate_success      85,274,062
  compact_stall              26,846
  compact_fail               24,941
  kcompactd0         58 hours of CPU time

I also ran a test in VM B twice: start and stop the same program 24
times, over about 12 minutes. From inside the guest I counted every
time a vCPU froze for 0.4 s or more. The trace above was taken during
the first test.

- First test, balloon driver loaded: 33 freezes, the longest 10.1 s.
At least one vCPU was frozen for 71.5 s of the 12 minutes.
- Second test, balloon driver unloaded and all free guest memory
touched once before the start, so that the host had already allocated
it: no freezes.

I did not test unloading the driver and touching the memory
separately, and I ran each test only once.

So the pinned memory of one VM can freeze another VM that has no
pinned memory of its own.

Thanks for working on this,
Shaun
