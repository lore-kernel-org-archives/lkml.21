Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248668;
	b=DTX1V6EnGJggyl4Z2q3DHLXxsMCT881yt9uI0PU7ik0W0Q8069EJF6tszB5Gbh4lIPVu
	 Bwr/uo+3g+OqEcUBgEgNDy0o5ZsOrQQWoC5hRgZlzGWySbJyEAIfwR2e4DOcrcvm69iR2
	 +tzHKSXDPIHLc3xtvuobjoOpHnsF9mR/KnzzLFMyfhPx8kCmtluENSt+XcMmbgQXSTUk6
	 btxvfZVJz5H+0tdsaaun/Foz9pKKi7JxjZ4FoF88VLdFSTRunQv4mLpfPug7I4oW0Gv7q
	 xz0v/rJIXfOGpJDduSHr3QIzZhYY9oDQ6SIm9TYcBceYAgYEUuvwOFFCeQPvY4ZwCJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=vppkdE5DGCdW5wk5JBG039iEPa93ujG3mtkrdG8nGYU=;
	b=YlrOKeMGJUCUTbs4rUhr1Q2fW54/cGK8JkrvqX1l4w28Z5t9eN4wtC5QZoOTl63C+pFY
	 m93U76rcEFLpl5XLVK3u1ok/uS2C1fsl++Ng7H7YsHVuUq+amm54AjcXwuiBhZEAA8qDz
	 9ncUFag/OlavonOXi1Cwsbaa8VhpL100PtWICqn7kINAlsKi5Td0JFtNs7cZWFE/VZZbH
	 OYoME+JZicEXkYK8rHAYFXQAwKFYbOC3uGi3jJvlPFi5P2pEVcOBWzFT1Rno/nUM/92nw
	 DQnqtFmmKqw18Uhm3jGGGNX9hJs0cyEgK2yXOV7bXUkABrs+dkaZgyT5hAa0TzKWyYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b="IQTuT2x/";
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26A22606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:57:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26A22606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=IQTuT2x/
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94958650b09so1280231385a.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 13:57:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796248666; x=1796853466; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vppkdE5DGCdW5wk5JBG039iEPa93ujG3mtkrdG8nGYU=;
        b=IQTuT2x/BXDDO5qJYgBQj9u/8CEJvkXPYzoUQx/3e56HkvDa3bbJpxrdWp+1kO8rMk
         CmJA7Ett001nzfYu+ZJSKAfEx+3ddMUwitCasIME6UEBj54a36JJiDYS8DK/NnacXOGd
         gpLawfmDU5a5vLw1bnDm4EYm92xdOrBOfUiGPZJyrOKazCz4pREKuuyXHYhnaF4TLflH
         vIGcNbaXOKLCvec7SphjiFJU4/knPYsFg/s+VZTKXQeY71hyf8nVDjQ08+6rHt5wq4s+
         reMcJ+Hu0OrfE+ZhdYvG74O27N/8h4mLVuyPZnm04NiNy2405g1Dv6JcrrcWzaEt9sA8
         ZYXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248666; x=1796853466;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vppkdE5DGCdW5wk5JBG039iEPa93ujG3mtkrdG8nGYU=;
        b=B258hpnuVT6onl3XqSOyBXa4OH5Jg491pIf9Fo0Gns74bhKFaSvYn9Zh1IEd1mBTMU
         C8MqP1GvlYOQKwsuLAy7qXze4ONZ+XaP1uiFAae8oHxiCt/V8UaqrxJa7953EDwapjtO
         ejRPhOWV790qD1/Ljs/wx0KjfFZITHb8vSznd194zmC/a4FGEmHAUM6oDd9yzPDBha1m
         WGp+cVG9hz3NcbwcbgpKrn+RHnGxWW3WuBddPsAgh9o6hmnxeG9YDY12qTzZOEacHkFV
         CJs/uzc9F+kegANi/94ZjbkbgmXtibVLZw88A1pfVOgZXrNOUIwDn1JrKJvsGJGkSKZK
         tDCA==
X-Forwarded-Encrypted: i=1; AL+hErHvCipSxOx9wLXJcTCvEiTYSAFI7SGh2yrlIzYRFEk2PZrXOxy7f1w4mFopE2jr2EOFdvz5jZ/CGG54kqY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Y47rYjGb6MK3/A4xEpRL3ZAmg/vdrYbXvKBvWArYK0B5Hh3l5
	dsHKT1NIQGYhT2nmGUe/dvHg2raOJYND7/L2ezK68gDUvqpTUJDeLYxciEcC3YGR/yQ=
X-Gm-Gg: AZFdTZdD/RyM+UqOy5qJulAVXX1IH38zGm/ovfLN4yquwxIwleCBuwCZFAgdlvtbJoT
	QItrNsm9w0KPsBPnh7lNO2rLYlmBkUgeAGaFM+R2lczpNcrmd8bWl1O8GnbG8a1BvJeSs+bxmnI
	gaPhm3aRpAZfcqqDiIhYWOpBhCyEEuT6bPPf2X4cXK1JS3Wxv3441RCRP32wo+CChCFP/pQpQSV
	NiYg5am/L9Cbz6LTB5aLnyV4L/1kdN+2757FDWM2/dpECSuLhYSMkOH9JuGduNhiKE8UI66gylm
	6SI7LYBpQ6O6UBP+Tc1HueDQPiHSjm3O40eRIBQ+GiZjwU/bxRBuSR+lS6MuWTOJ3d1arH2yRDB
	JD5rdKgdS8/ee5exqPedQkb5p1wykZqMOHF+psxl4UxoecAHEk4Oy3dURNcSgEr/id6r7ZGEQ1Q
	iYMi56cJBSVYSwAre+THhdB6K/FsLiyBVKvGwQkfRPIcw2JwI5gO7dSV0KbSVcHGSS09DwRT7RP
	/1/SP32oEz2O/+Y3YeAMgEeqa5ffZEOToDvyTLjYa//ncScfrH83sYggVaOnQklHqY50Z9gVQTS
	j3ui0AKms0C1XYYDcirm01l2KdFj5rgDvBnNmp+Loc/fDpjXJeZ+f7iI6KxyVIF5JaQpDlmKqd9
	oOpEpxSk=
X-Received: by 2002:a05:620a:1310:b0:949:7270:b96 with SMTP id af79cd13be357-949ba9a3d0cmr7322744785a.36.1796248666041;
        Wed, 02 Dec 2026 13:57:46 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0175c67fsm2178783285a.31.2026.12.02.13.57.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:57:45 -0800 (PST)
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
Subject: Re: [PATCH 10/32] mm/khugepaged: don't wait for userfaultfd
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, 
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
 David Stevens <stevensd@chromium.org>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-10-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-10-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 16:57:43 -0500
Message-Id: <179624866372.2841792.16383095983733005960.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> khugepaged and MADV_COLLAPSE can end up triggering userfaultfd faults if
> MADV_DONTNEED + UFFDIO_WRITEPROTECT races with collapse. The fault flags
> are FAULT_FLAG_ALLOW_RETRY alone, so handle_userfault() sleeps in
> TASK_UNINTERRUPTIBLE.
> 
> Consequently, khugepaged or the MADV_COLLAPSE caller can sleep forever,
> if user space never resolves the fault.
> 
> Let's fix it by rejecting anything non-present that is uffd related by
> checking pte_swp_uffd_any(), just like in collapse_scan_anon().
> 
> This has medium urgency, as unprivileged users can make khugepaged sleep
> forever.
> 
> Fixes: 2bad466cc9d9 ("mm/uffd: UFFD_FEATURE_WP_UNPOPULATED")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

I couldn't reproduce the actual hang, but I did reproduce the
bad condition that can lead to it.  Seems pretty difficult to
hit unless you're really trying.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

