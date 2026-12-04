Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350687;
	b=XBMpZJaeF8sFw/7o8g+ItPLJ7boySspqJUxWopBcKL5CRV2JFO7C+LqUHq3qMa0qxVPY
	 fe/Li+k3kUwdEQ+CTUwMwYJyrYPqe2CXZOVghPtRb/85f1km3p4Z5fOt7nbFgG5Yl9dKS
	 45dlyZGviC1Mo5UkVDhBCtOvHVEoQ5+yMyLBnPdlJKHisaDoza+MKuZrUMPiID6h+oxar
	 OR/lTjSHgT4NyO+63bcezFVRznx5YoWxnFTtlL3aDppQOW8D4i4JM9M5cKRlL4PEGBZQc
	 Ab8S3reK3duDZZ2IB7UWXJjGgXlFxtcxlyPOLNgomzfBtazxuEYSMgxT3O3PQBznztg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=OnegfADmaTxEbPGE+f039c+8zwMwA7Jql4OQWv9PHos=;
	b=h7wZmxViX30942LCeRLc93kpJykYFMBnCo2ZfHNGqQaRNGPTIkeLlJTC5k0B80Cg//Ts
	 JTG+dF0gsqJA3fFJ01KnU3lOEs1x+T1DB39RwTZIj9p5fqUjJRwf+378hzobwVKP+XZRI
	 RjWg+do0QKPLe7xrNglWIBCl/a6hRrWTbDb2ps612ZSrr4tOy8PsrKWemvvtQjICuP+ld
	 R2pKHhP6mOqVxLfUu8BlFXc1+xWA8+AZ7Q9G6KG13/kyQjT5uBdmrWqLYCQdBrR617YTv
	 wLO3Z6Z+WO42OXnGfLy8LCnZnfhMBQxdk9ZPyUg9UoCuKUUIOsXMvJFWVxgIEOVBAPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=iteFEPnH;
	arc=none smtp.remote-ip=74.125.224.130
Received: from mail-yx2-f2.google.com (mail-yx2-f2.google.com [74.125.224.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C89E606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 02:18:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C89E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=iteFEPnH
Received: by mail-yx2-f2.google.com with SMTP id 956f58d0204a3-67ec6215f4bso170450d50.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 18:18:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796350686; x=1796955486; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OnegfADmaTxEbPGE+f039c+8zwMwA7Jql4OQWv9PHos=;
        b=iteFEPnHrOgAPxXS+YjS7aUTqGhXMXWjvEcAH1akckJczcLzjxDcuA4c8I+eYef9Gl
         wYpCqOZoRBT5cWXhUzRE1OwxStTipMfVlg8ZNc7MX2Uk+LbJTSZHFpB4JXIcY3vq4I+T
         Qx1PZ5K+hqCQE2/L5sE8XhU8NzT+1mJyYu4xY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796350686; x=1796955486;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OnegfADmaTxEbPGE+f039c+8zwMwA7Jql4OQWv9PHos=;
        b=UjvLbhFxdP6fbyMUtllJqsLozP/uwIxqezqcKPoVnm+FLGcbjiogFU+Qqm1CDPcPfh
         v3hmBlURx3zyhnnqvOS2JhHnWA8yYA3slDHX9bsa1Hu7Hw+QFMIg0yd8CnZVqZGkfuVM
         PbV6lJfORFT0LV8glZhfjayGTNzyn9FusrXNXb3IxhYbcBG2cYkoldfIhHXRqJdvbUsS
         EyXsGCqHpe9skcn7nBhUwpeV4N+AMD7VuhTjj4QD7pTcDTRgLqGZTdIi7aJMAKWhQsix
         lmiTOgeLPKwMwMy8U2X7nD59vHbQNKZ8PccHSkelp8AN1NWIDAOQHpkhuTMf9pAwyxgB
         SWtg==
X-Forwarded-Encrypted: i=1; AL+hErEfdzx6L9hnE33NRz+spZmOlBWVUP2S9jrAuEyeGEqIUudJvW1FnSxSsOUe/LfOm/a1culo5NXVhiFlO98=@vger.kernel.org
X-Gm-Message-State: APuU4Z/X7iikVM/6m46jOPFTgAcyQtomJMsyS98JigoJEJ94ABFc2NTa
	qQTE665fxYt2mocNjM/hfmhUX4nPADsEzPQBD7GVj9UnNqtrCPd2eMfaltgn/04D1No=
X-Gm-Gg: AZFdTZcmeM8/i6eyvutc9bZFt2Mo5/O6TBzpwayTjMlwRXUhRbSkqIVgUlHFK5GCLt5
	rJgmuX73tfyV1ckzen4omvSWHThbJQSt0E/KqRfy7uIOkj0cPW5FzT6dSnEUtx31yAnlreDxIt3
	KqgINfQ9SU8W3fxE8ZpzYLFnh/6szsPiihfbOvBKN46bX7jaVWVYLmczuIzKUUbP2QnPkdXoAU4
	82bQWRCTWtxKY6jBCKZH6Cs09MnpLO/yW8Vq1/MnHi0CL8BCTUQyx8C/MTC5k1aimde+S1K1f9e
	i5FIYW84IetwzYLvZ0ka624+ZZuw8X7uq7qEXcf76kLmM/fp6KS/4dw6CCG83isGiE1TFSGKPtj
	mr/tjtJ4urVclMcIT82hupjoRqhuXNKXP9kPmU/hHFEsLRrBNxxVM4uo+PuoUz8EyPNfTpFaCw4
	2crHthT5fEV7VfnKglO6ZJBTueQ+gm0BLeIbVHvuT7ozkRq4zVRjzk+2GA5obCajE6L0euaCamw
	QbaCA9gXU2r+TzH0tP1+ZaIDwaLMUS2G2IDBiBpXrDTHmJctJgpAoFI8DCmRZNKBfKZPFlTPkRo
	ySsFnsii+jXI96LDpYysAG3zAO0t6TdJRAaSChmMqY3in/cNmX7kTp4BZO+3UzLy/mv14onjhjr
	xfJ5hjAaCAxG2g+LH+h4ViSTBWZobHARNngoaeS+KvArACye7zGExXA+C1uDOQDKdIm2+pwt5XL
	qZBs9bPgBse6/Qg40KqjiJI/LzlP9AyRls2Ft+Fx+V/gJ3F5oqyxE4CGXbW698uYS7Zz6+hVU1w
	3n9I1wXTU/U62AzSn+QIR/34auBCGoU6lHVn7QMrJvY
X-Received: by 2002:a05:690e:14c8:b0:67d:b870:a324 with SMTP id 956f58d0204a3-67f6a3bd57amr291700d50.7.1796350685808;
        Thu, 03 Dec 2026 18:18:05 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd1ba08sm459799d50.14.2026.12.03.18.18.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:18:05 -0800 (PST)
Date: Thu, 03 Dec 2026 18:18:01 -0800
Message-ID: <cover.1796349991.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 0/3] mm/util: use FOLL_ANON in get_cmdline() like
	/proc/pid/cmdline
To: Andrew Morton <akpm@linux-foundation.org>,
    David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Mike Rapoport <rppt@kernel.org>,
    Suren Baghdasaryan <surenb@google.com>,
    Michal Hocko <mhocko@suse.com>,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    Chris Mason <mason@kernel.org>,
    Paul Moore <paul@paul-moore.com>,
    Kees Cook <kees@kernel.org>,
    Willy Tarreau <w@1wt.eu>,
    audit@vger.kernel.org,
    sashiko-bot@kernel.org,
    kernel-team@meta.com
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

get_cmdline() reads a task's arguments for audit's proctitle record,
Yama's ptrace reports, loadpin and the msm and etnaviv GPU hang
messages. Unlike /proc/pid/cmdline, which has only read anonymous
memory since 7f7ccc2ccc2e ("proc: do not access cmdline nor environ
from file-backed areas"), it still reads whatever the task has mapped
at arg_start. That includes a file on a FUSE filesystem whose server
can take as long as it likes to answer, and some of those readers are
other tasks, or msm's hang recovery with gpu->lock held.

Patch 1 passes FOLL_ANON, so get_cmdline() reads the same memory as
/proc. This is the one for stable.

Patch 2 drops FOLL_FORCE, which get_cmdline() only has because it was
missed when 272ddc8b3735 ("proc: don't use FOLL_FORCE for reading
cmdline and environment") dropped it from /proc.

v2:

- Use a90902531a06 as the Fixes: target of patch 1
- Add patch 3, which makes get_cmdline() share one reader with
  /proc/pid/cmdline (David)

v1: https://lore.kernel.org/r/cover.1795891579.git.chris@chrisdown.name

Chris Down (3):
  mm/util: don't let get_cmdline() stall on file-backed arguments
  mm/util: drop FOLL_FORCE from get_cmdline()
  mm/util: make get_cmdline() and /proc/pid/cmdline share one reader

 fs/proc/base.c     | 134 ++--------------------------------
 include/linux/mm.h |   3 +
 mm/util.c          | 175 +++++++++++++++++++++++++++++++++++----------
 3 files changed, 147 insertions(+), 165 deletions(-)


base-commit: c6f53520f32302ea64cbcfd7cc25a31081e34548
-- 
2.56.1

