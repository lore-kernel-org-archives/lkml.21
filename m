Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374537;
	b=q49wZs2s7hNZ8usWExNAdmEdqY8TVw5shmvcMyMjDw6ish6Eqs0O67jZKn/mkFJ7Fbcf
	 nsn5aRa4y1VqIDAmGFVt7XT68p9qBbG6w9nAUmMvqYQYPa6h7juoSE99FUjbQulOW5Q75
	 1Z4GsP77atosqTKmRdQo3EECXAEs+Js3/4rJOcJdLk6iCwjft2CYwJgmXx7+dz6CuChRM
	 R0Ei7G01eyd/Gne9BLB5kDIr5UWRJgkseJnL9dWgD/xowaW2ojbDNoEMJRXQOF3ExlOrl
	 BdCh9dCYZlUYvX+3ZWG6W4gQ1JKv6i1nsYY/Zfpsa+/G7aawt1/NchbQ8TJj6i3aQ9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374537;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=aY7hBVZbGkWl3Fww0usRl25NtLH8flyLKkfkUnpg0S0=;
	b=mIynunldLPgbyDpcN8c4hEbTRJ0YHIEsMHWZMalP0tIM60MuGMLgDuAOu/H1fOh169dL
	 cv08ZuWm3PNPWX+eEsFfXW+RDirnDSpwumasuIC44vbdFwZNtiiw1TdlcTIifpg/jQ87O
	 X+nzRw+W/xjH9HFZg31UNCrqUQrYMPYLH4udz2/DICYgGbKVUzU0+AvgIWF80LAr5qf23
	 KJQ0h+q2qR3T9visotRbgIQkFI7UhTGQFyhNCTFOEs28w4gLYS86FH0vnnrstvJ88mWOe
	 kA9KxluD0xVFhzothmeGVfh6r3yINBDAhiar7ilwrn852ti8z34EAy8kHpWmmp84U8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="aaAWvm2/";
	arc=none smtp.remote-ip=115.124.30.110
Received: from out30-110.freemail.mail.aliyun.com (out30-110.freemail.mail.aliyun.com [115.124.30.110])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5727E606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 08:55:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5727E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=aaAWvm2/
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796374527; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=aY7hBVZbGkWl3Fww0usRl25NtLH8flyLKkfkUnpg0S0=;
	b=aaAWvm2/sqkMOwunYdhazMZlkxEhCzcKly7qUT3jsFy2RA7LTEZ+Uv5vPg1qJJBj9zwcGV8cPF5lqMPv8rA/ziFADE9mgtse4VD3N64usJmPQCbvLgl6USUT+1PgzzRsVn2Uwzt6Ly6PiIXiqOm3TV8Mb6VvUtLsqQsAidDCGBQ=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R131e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=16;SR=0;TI=SMTPD_---0XGGk4r9_1796374524;
Received: from 30.74.144.139(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGGk4r9_1796374524 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 04 Dec 2026 16:55:25 +0800
Message-ID: <3663acfc-354a-4b45-8b9d-095b0d46e5d7@linux.alibaba.com>
Date: Fri, 4 Dec 2026 16:55:23 +0800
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
Subject: Re: [PATCH v2] mm/huge_memory: check VMA end bounds in insert_pmd()
 and insert_pud()
To: Elkin Cruz <elkin@google.com>, David Hildenbrand <david@kernel.org>,
 Zi Yan <ziy@nvidia.com>, Andrew Morton <akpm@linux-foundation.org>
Cc: "Liam R. Howlett" <liam@infradead.org>, Nico Pache
 <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Kiryl Shutsemau <kas@kernel.org>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com
References: <20261202200056.3555477-1-elkin@google.com>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261202200056.3555477-1-elkin@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/3/26 4:00 AM, Elkin Cruz wrote:
> insert_pmd() and insert_pud() currently check only that addr lies within
> [vma->vm_start, vma->vm_end), without verifying that the full PMD or PUD
> mapping fits below vma->vm_end.
> 
> All current in-tree callers already validate VMA end alignment/bounds,
> so no existing user triggers this. Harden both helpers defensively by
> requiring addr + HPAGE_PMD_SIZE <= vma->vm_end in insert_pmd() and
> addr + HPAGE_PUD_SIZE <= vma->vm_end in insert_pud().
> 
> Signed-off-by: Elkin Cruz <elkin@google.com>
> ---

LGTM.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
