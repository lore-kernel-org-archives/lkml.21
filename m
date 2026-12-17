Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532386;
	b=Bfzs6PdI4wBMson3JXwDPAVbkT/QmQOVONblPrjZ7oSHrOwnzsKnDRRbppgVL3CazQSx
	 qNyZUGWoIvkK0Tg3nDwPPZdTNgJJ+GESR12IEEhWSvLjrXfK7j7oOkEskatXS9fM5+YFD
	 V+PwXtV8naQDqr/aiAV0lL2RD6ulUj4aK+asPmGWtBoPnrtqNyJdSkyh3WEkTq+FeVHKO
	 VCcvFtipnmAbKqhyWebOvlPi8BvBO/FYT8trt15TH2hJg925u0e+XrMzsKm2jBWIAccyy
	 dDGaucgSzhSfd+04LAmLuxvvZBJlu8u0gwyk00pZ9pMbdf7A7sDQFFm0+L+EABTSY9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=2iVpYVCA9KHZoSolqFfvx6HqwvUWMcjSI5O3GhEkIyE=;
	b=mB/Gm+IQ5JdXLjbc10WU+jaT1J9SwP1e0MMQiBH0M0clWCe4rqC48y68HQpHkMiDovYa
	 5vR8wdXOLnac9ueTRBZtXQXVA6JdXONjQAjUoW2n3//QxH31Znv/z9GLLVK6ZfnWS2LkK
	 35HPQTvw/ZGjcODqVWH1aFmqUvhtHTUskZ/JkZWNh1SxU4wEcnWHQXCSCpHyYPQ3kyAVu
	 nPkIMIJEMWqM9as+Jd5bDv6XgS82IXOaMsniXmVDv5iu2B97vTkGvwGKRfdLBq9rBNjEh
	 VEcT7vjK7S2cDWmYxvrTDyth7qIU5FtYrQJEQpJEQwhdlW5aU0OpXpIfpvtbFTBVJ9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=gJHKCzOe;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7599606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7599606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=gJHKCzOe
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-945e6d9ceeaso100839185a.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:33:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797532385; x=1798137185; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2iVpYVCA9KHZoSolqFfvx6HqwvUWMcjSI5O3GhEkIyE=;
        b=gJHKCzOe7VNt5giiBIxyXQVvsJ47TgVqWo7DkFKv8NPiR9OrSj/oJTT03wQX5VgDTm
         efHzxVmcXWJ3XeuxcDj2k56Y2Dk4Oj8JnkS94tkOav31XwGnoXPrLKllP0UgAwSfT9wX
         kMlmUjjPSyViUsx837k7C1V/H30v2a0pfyVuUdlDCclE93L1W6LjZPqngkS27AjoYQIC
         OEISgua/ICQnSWAN0BawKNS4aOBuEDvo9vRqaZ04HIvlQjJw358UlQxqKGEvo0iBBhHE
         hK5jsYNYi0FD7PJ6/BUiW8zUetj45XTA3YvwyV1YkKJckG9yh82iz483riuXeCB59xEH
         3seQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797532385; x=1798137185;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2iVpYVCA9KHZoSolqFfvx6HqwvUWMcjSI5O3GhEkIyE=;
        b=0tTl3wNySDB4P+hRRJZ43x3RJHJXdIJIhvJJacfdCwiUjr5O/EY4Hhg/p7e8sKSqGr
         LdMqvDRDEXPkfwBEdZ6b52KRmtwfiuUH6Rt/pBnAnYRqb/mbp2rXIkw/a0RU0dIttgkD
         NXHZ1VyqRXhXn/jNv818APnvulPUGHcctfsBJTArB6zDwjEdTMQiYNmlM4IpBQZWA0f2
         7TbZYQSxgtoM5zJgcLVIbzP7iQ+A33DK4doKjbJacUgSlVWNwU5lg4GWi6OJgEha5wBD
         +HI8ojLv55ezFiaOrT/3WKNa2xa6X8egn4IHIKF0YZOu9z77DAG/OA03eCjMX5ZoUnj5
         jK0g==
X-Forwarded-Encrypted: i=1; AL+hErHWVr2NjU1syxaP5ZYEo9UCxlZQz1i8dPF6h3DMYxg9ObXjWwx/hqj5uQUPACDgxFgDZGiV0yO24hH/sG0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBg/TXVIjLgcSfOM55B1qx835fnuwdFDH9Zpx+gMs/sAVpBagc
	R+lATPEFoXsGtsHuDuwX80EceYgvTWLt7YzF5JI8nkESL3Ip7NL7B3hK1RI0KVsSZjM=
X-Gm-Gg: AZFdTZeK4Tr+79GVqv2pRSIPt9eJABrIZIj1GvgQsSC+A6GnHj8quYWUCwcpr3sbKvl
	E0IsojjYUW8G3yeTZWgDZHILBNn6z0Um0hlBiDrnApFPnkg+hzAM9ydQ6/3MnSfnJY8du9mCbBU
	uzTGQad91ZoeKiTXasJMSfqrGR4CJm3UNTvAFx27Jj5M0RuaeeRwwLsWgQ6W4SUpH0YqaqhojL0
	IfRTGcm/igalrEQrKYMGMfLmdyA77exaIDQvhdJAcw8pdRftGiMSQeDZ6c/JAS4ow8Pk3bpYxQX
	ISvZ3AozG//QiOmnm7WjV+D/i3Sr8qIrRylkYoKBkcmPZJXz+aS7uoIys3ASHu5d3zDkF9n2s8k
	erGxbmEWgjwJuCTDlz08St/tzjChujX0P7o+PbPa6XzkROaJ9rRHFy8mjNZZbI2yKXE8/Ofu7k5
	hGd2TSm2N27aEAnr5KwcAW0fb8VbIPWKXcDstTvmr23MQk8HVCA/YHV+gDWyZ4qV3kj5zQUaqIU
	TdYeu1CdLtOqPSIimMvhj47UjMYlqIRnkD+y+lL5fLTBstaJef+6txJjfo8kRQmFWNdOv4qHhUI
	J+n46ga0laZ/D/LP26ZnPeFbeH19jZLNgy+tsUFQnM8hzkHxo6Fl1JRoYA9nnHly4NrmqdXVyBO
	+kGM6F9pjur2gp+oSeyIUpJUb/yg=
X-Received: by 2002:a05:620a:4447:b0:93e:746e:235c with SMTP id af79cd13be357-94f1161e071mr472005485a.15.1797532384707;
        Thu, 17 Dec 2026 10:33:04 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f26c51csm470623585a.36.2026.12.17.10.33.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:33:04 -0800 (PST)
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
Subject: Re: [PATCH v2 3/4] fs/proc/task_mmu: stop PAGEMAP_SCAN walk on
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
In-Reply-To: <20261217-sashiko-bug-fixups-v2-3-87011d1a841f@kernel.org>
References: <20261217-sashiko-bug-fixups-v2-0-87011d1a841f@kernel.org>
 <20261217-sashiko-bug-fixups-v2-3-87011d1a841f@kernel.org>
Date: Thu, 17 Dec 2026 13:33:03 -0500
Message-Id: <179753238355.2329398.11813575849614586957.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-17 18:14 +0000, Lorenzo Stoakes (ARM) wrote:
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
> same hugetlb page indefinitely.
> 
> To avoid this, introduce a stop field in struct pagemap_scan_private, set
> it at this point, and terminate the loop there, if set.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Fixes: 52526ca7fdb9 ("fs/proc/task_mmu: implement IOCTL to get and optionally clear info about PTEs")
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
