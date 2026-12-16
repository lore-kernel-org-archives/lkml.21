Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442174;
	b=47oro98lbN/21G70R1H4Q9qO/rpbX8a1rCftGM/fFW7R29WJ0hn97dz/g0Ru824dSROg
	 DFE0ZKaMWBzVtRi4Gayv9MpTkQcYQqlYdUx3CKYEIaDfCOf9I/8+/EM0D7271ZJDaNTkD
	 ezMcLlY72lZwrhmeaxiv5Q6MkAhVu+aLJPc429fi9wn8M0lDhu2UUOUgcMKRMfdYVHce0
	 yxUp1BWRjEytZxQ1w9OIBufnxNwcwucY4oFBYKkfgmk8cp/+DohXkx7g4U7lGmfFb80Et
	 eyPwICZ63YxBktBmKrsgRNhc6nucmFD3++zZXa1uLe5g9yBJdEgPq9TZh2u5hKJjEdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=9cOJowtQZSwdLnwLMJkBeuBd283kIYDs32F6A1DRpR0=;
	b=cnQaOx3j5qClj0yyAQlOQVWIOBGXHSkny2rXp6ge1KDZ/j47A7Gnfst897ON4a8Mgl0R
	 Nhq4rNRjgoQxwz+Omxn2DMPyPqjC/I2l6tFkeU2l65wYjnTOu9Pt36C1USX2p5pXcKyfD
	 NK6EGNU/YE7wt+9QP8LJTUafyTHsze6Mo9XeAT8ra3VqxzbiB+FVxnD+WiDY+9L/VM8qB
	 nTtDIw2uOVq1Y7oU7flyTmtIAztVR7e61vhMhe7OW50UxEEk6y4U+Ox8eiLuiDCSiGaBd
	 ZjgPMDxXD4cdP5rvG+uzJ9QidWN9yN/qk7ECBGnQjSTc8ZpWsckYWVb+iXIXj7OxKfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=u0zMMBFq;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A6E606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:29:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77A6E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=u0zMMBFq
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94bc68130cfso202999185a.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:29:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797442172; x=1798046972; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9cOJowtQZSwdLnwLMJkBeuBd283kIYDs32F6A1DRpR0=;
        b=u0zMMBFqj9/YWPfHEQiizc7CNgKAMnB2P73/cGHd7CWvRITVICV/LQ/yDz9tSNoHcP
         5WGY+nuSPZAOH0rGB5T3e6sx0h4OjBSuRlurVUukbrg417Xx2VBpcGRiN/ywbeclp7wc
         se6j9bGjtdnWmLrXjD5lP/fgkGP4BR0MNCeC1P4OrbNyghXVaK4kDlRZ9/HMtXDqv01Q
         i/u64Wmb27PohwTaiV4FuVi3mth883mDHIqcNqQpX0WN7cN0vVDcdqYguc/kTMBoll2Y
         YXyn2Sv0lJBTmhB8GdqW3PHtN4eS062GcEkGuY7OEC1r4EFo+zxU2HTbYO/+Ig+kcoV8
         ctEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442172; x=1798046972;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9cOJowtQZSwdLnwLMJkBeuBd283kIYDs32F6A1DRpR0=;
        b=ASqeMlMLghdjUcyH9Tz7It/55p192A0jD2o0Mmfo4lmRhnjTVxsmx51f0jg/Edf49a
         TPhNjPgBILHqYdGi+jcL2n0jPKTkQqqVLBWpjGYfzhTXrawHgkbcX/6+VZXLeHK1pCw0
         lFjIRGcpfKDIhum0PMgyZJohcbW8fqNgPTF4Xc3+DLaKIeyS/18fbIVxQ7/rKHt2GgTr
         4WlrZeBPLzymMZKExiDYhbQEFkrHyRuBhEzbRWG2eG88isvkOx+5TXKhFO1b/Z0xr9es
         x10LLA1bFmjp9HElapqqrEIRRHzAP1OHWvQaxIgfdzmb6shLILqhtyWWpVchlxP0vliW
         zgKw==
X-Forwarded-Encrypted: i=1; AL+hErEakBljvRLfCecVd7dCpq93F/S/s898mPj4KC5QgYHGronToIf0PZgSI6f8VZ+Sz39S/shx1zDtiZZvB8w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJDAbDg3v1q/Oc7QgRC8x6Xobw6TSAjlHLzLhQ0le6DRDyLM4h
	qvQfJnp9Ee+/pVIOHz0gJho+E80RhJyNvJXDfJlSTx2ba/k3r2zbhbe9Z3fKHcKlehi2p6NugYF
	/uKbZ
X-Gm-Gg: AZFdTZfLx5OEwQkV3eKNfaPMo837/DnaIwib8l4n9yXxGqoDrwAcTeb8FmadWQCKfnd
	F5qrIqkeZ1U2Ld9Phe20xJIfuEOWy+OtuLJ1BOymOhF8eUEwIeI9IBByifbA1Aq1m1GVJ8wv7au
	xfkgp4fL7dCCuIzuBx2QWkjW2AWzjwDfTzv5JpN+Vy94qsWjtQCDzYVUlWTHMC3oPz5XZs4gYnk
	kWJVTUGCrkhnJ805dxZlBf9/DvpCwzQTHMe7U57MtoqlOQFfJeYDuHThbiWVyoB69NzjuN3V8Ll
	mEVkPZxVfuBah4vuydPw2UoBsRb5A3sgzwd+0JKYBtl0WvIdm0gJosQnhr6DaAM+mgqeOasmeB9
	sQTo/RtfsEE4X07NlQw2IW0jmZe6gOe9f4956Ajt+C8CFFA2ZNfW51zss860dzx0xi9+crcdz8K
	1hmmt4upxfzT/jM1PURv+dirOa413HfvYBvC28fs2si0wp60JwBRg48dwUp1pZF2q1hjf9ejuIz
	mNjRWHGV4on3MgTgqnD70+2GeYQFlAH9aXp3BK2p2SUXo9/5vPiR0P/ip3bHwQe/V/6AdJ8S3q1
	mFz3MJ9/6NYDyK5nOotxTz4JRqPzB4ipz/VN/BIE7G+bxiQUovcN/wV4WP0Tx85VCN8NfSx2B3Y
	LwyTfsOGV3Pq7KjXPr2FgB3OAais=
X-Received: by 2002:a05:620a:1a03:b0:94c:9e44:190d with SMTP id af79cd13be357-94d80c01c5dmr527343585a.72.1797442172354;
        Wed, 16 Dec 2026 09:29:32 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3aa7f91dsm223665485a.2.2026.12.16.09.29.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:29:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 3/4] fs/proc/task_mmu: stop PAGEMAP_SCAN walk on
 partial hugetlb page
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, James Houghton <jthoughton@google.com>, 
 Peter Xu <peterx@redhat.com>, 
 =?utf-8?q?Micha=C5=82_Miros=C5=82aw?= <mirq-linux@rere.qmqm.pl>, 
 Muhammad Usama Anjum <usama.anjum@arm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Andrei Vagin <avagin@gmail.com>, Stephen Rothwell <sfr@canb.auug.org.au>, 
 Kiryl Shutsemau <kas@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Ying Huang <huang.ying.caritas@gmail.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>
In-Reply-To: <20261215-sashiko-bug-fixups-v1-3-8973fe8293d6@kernel.org>
References: <20261215-sashiko-bug-fixups-v1-0-8973fe8293d6@kernel.org>
 <20261215-sashiko-bug-fixups-v1-3-8973fe8293d6@kernel.org>
Date: Wed, 16 Dec 2026 12:29:30 -0500
Message-Id: <179744217098.1830275.13523947604172975022.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-15 14:22 +0000, Lorenzo Stoakes (ARM) wrote:
> When using the PAGEMAP_SCAN ioctl specifying PM_SCAN_WP_MATCHING, hugetlb
> pages cause a bit of a headache in do_pagemap_scan().
> 
> This ultimately calls (via the pagewalk API) pagemap_scan_hugetlb_entry(),
> and if a written hugetlb page does not fit within the remaining
> max_pages budget (i.e. a partial hugetlb page), it skips the range by
> resetting walk_end to the start of the page.
> 
> However, when it does this, it still returns 0, so the walk continues.
> 
> Subsequent smaller entries may still fit, meaning that pages beyond
> walk_end are reported and write-protected, and walk_end may then be
> overwritten such that the hugetlb page is skipped altogether.
> 
> Fix this by returning -ENOSPC to stop the walk.
> 
> Since the range was reset, do_pagemap_scan() would then retry from the
> same hugetlb page indefinitely, so also terminate the loop there if the
> walk made no progress.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Fixes: 52526ca7fdb9 ("fs/proc/task_mmu: implement IOCTL to get and optionally clear info about PTEs")
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

bleh, looking at sashiko and reproducers, seems like we need something
like pagemap_scan_private.stop or PM_SCAN_STOP.

since we already check p.arg.* values, maybe pagemap_scan_private.stop
is cleaner?

-- 
Gregory Price (Meta) <gourry@gourry.net>
