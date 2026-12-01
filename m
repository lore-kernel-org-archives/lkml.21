Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133185;
	b=tBs4/cMdYqWc7Zi0+eiCramJfvG6b/xZ7o2qLw7SsWKtVEzwWFclgwltwZhwtBMBUPvm
	 RZZcNnNL6cRrppio3tePSO4ti6f+mDIIIkQ94fw2HCdbsg6QeAANTQ8fdPy/wNTHTlP0M
	 jki8NjtRTTuSdZM9aUNMIwVX1gKFg6PiX1Ue6BKfdxz57egJ4sOsTWqbM5H4Y8zA5i0oo
	 SrIm9GXJMD8TbD8IFmFGnOzmRYYN8s5MJu1stwBURtYQ+lBw9KeZia7yrIfnobxze+jeE
	 ONXwzSDwhcrjgBSYWaIFYtyaS47forH/6LcJfHphg5Zy3b+cQsKJHwnc/JtusqZbPBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=x4OuzUCzv3vu6Dpm9snTl80aK0E/0wD5Gkc7Xk79ynU=;
	b=mn35Xtxo/eAmAEoRXvF2ar6lUBGXngIKm5sMrWnaexiPycLa9nOa+ZTYa1ZxL5dCN7o2
	 JakwfkwOPBRYHa2XwpBmhwag7cKvkz9vySUU1ti/AYQuyStCtdTHpLCrWZVUmS6EC1ns1
	 lwHPG2WVyTa2c6lfBwDrCsEctDirWgk89Butw20ZF4bfEUL1wpBja6pXxX2+Bs0W4CIQy
	 dP9l2p2N9ETG6Z4FeO+Z8lukzfg0oZT+Njw8roMjnThaAH/ykLDk+wbqoyz6lAxWE73cR
	 hPPF4WZaZOeGhszrR4uqkftCShALsKH8sbpORfVTgpOA1vtx+lLlY2yajq2BSxKMbdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=saNpFV9t;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25FED606A330
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:53:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25FED606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=saNpFV9t
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5361e313e63so163653681cf.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:53:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796133184; x=1796737984; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=x4OuzUCzv3vu6Dpm9snTl80aK0E/0wD5Gkc7Xk79ynU=;
        b=saNpFV9tMRIdnnQzkQ0Zh5JHARexLNZr+ax6crBC3GTy0xTZc88OKSknN42wYZcK2g
         x9jFKfx2ukgHcmIOwDT7ySinPtmEMOnz+gCRO/n+26k/250nqEt1XJ+z4fGpvhtBOIrX
         1nuYB9KiLwvT9KN7weelQC0FsvGsQkDmDQemSCDyOagKOPbmk1s+5udGlLRA8lk0jlMv
         sfCOSRbuv2Bvf4S9112O1+MxSNwnCx++dk/b4/j24DkzlUoCV6lKsmqXHCpYUO0LdXav
         CPF78kbqnBZl9+tO6eCHZMCtqKcogxJymQvRizVey8kDIqHLEmKiYBVZnXkS2ylrjJxl
         ghmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133184; x=1796737984;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x4OuzUCzv3vu6Dpm9snTl80aK0E/0wD5Gkc7Xk79ynU=;
        b=2kLynoY60x+fYSVXdX8i59vgTW65cVuqZ0mTIb0D1Y3pH6dKopo8A114KgUiYhWW0A
         GuQPqXmRjINQ5O1IRHHOf5SA53F1vbyGxvOOb9p8aVgtH3I9lLfOhDK3Ws5ikYpKJDwJ
         jRc7ogxOPND2ROYssEZdMTvq2Ay7UlWxRqmYWs8V4tNtBDeZMxzde3GNcy3JFtcxG1+y
         5RL44ffONN3V+4ePjC8FnTDqYx4cji6Bghg6GCdmg4hLuMQ/pvnagNpfP4ZZ24JJ7xet
         G5wupm/IQ2n8hoHjUGQRvFQTkX3oGxLuJFkogooT03FINZWH35ngHEXGOKGaq0nCI+/I
         7rKg==
X-Forwarded-Encrypted: i=1; AL+hErF75BNU5cj9gLk2R5h+8bca7E1o/FrlcWG4wvGd5CoEcCxt8cCUwTj59AXsI2y5Yi6lMdy3VXqAyM6EmIc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8gXdS4lCLQhOh2/tiWm38Q/3SBE1u4siTm82Bca4Rgk+rgZhvW
	6wQGVew/sKLKz6DqQMdTzwIrxJejzsGpYRFFriSLJrRJTrIDHpMLtzhPnpKskRh303w=
X-Gm-Gg: AZFdTZdqcNsWQwDciHsjWu1ciZ2QoOmHJ3xuBo2Uk8FwtKmOm6+HHtQLi+15dJiQNtq
	r8YRjpMAlzQ8oDx9xfwNxvc2/N6Olu96Y0xvmYbRrtF+rHAA5PvmSXc4Y/1HZjIhsRjlhc2tRM+
	RDqWoToYwJK0b7gNs/41o+fF7AZONTKQCHMnEoGv4SuNM1qT/Q/GvvATU54EKrMC5mLKMZ/ZNik
	duO3TUVdbyj8+WFIXNWFVlv5+4ORRVixwpCwWssJHQRsbgs/F4MowCU1thL9dv/022UHIKQcduy
	7jmLVY+eP4Ip002Nt35pZLoF4zTbdbdLFR5xEvl15dIVsNlXmphfRU9rX+8w1P9F0Uwt6F4wBVX
	cY4sFgrJLDS8xrUaFzfiCRklVl7p6y3vntTqzP/lH5vyx7InU3F8HiWbFz216OuvNAUms9/54D1
	9rWBJBIxlpbKqSBGyMFo0uJ92hiLg8Q5GCZSFXakoBXbca6NlrfosQAwmz6YZqVc5BiiaLFfkxO
	SxcKsFGgGL9Ne/G5FzkF2qjWGwgIL4lHokeV00h3des+sI8AHmUSMW2SVYg4cskRb5J+HcksSIi
	5sQq5rhZGz2GGQIhuQcLZhhj5KLssml+Ok/2rO1G+nPdNbL+jUofBbjKh7FzfGONRrA0V8Hbv60
	bao+xJfI1ITQbuCamuzBKElPhXMcn
X-Received: by 2002:a05:622a:ab0a:10b0:55d:bd82:16b3 with SMTP id d75a77b69052e-55dbd821b79mr269923321cf.77.1796133171485;
        Tue, 01 Dec 2026 05:52:51 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7889f8absm304792731cf.27.2026.12.01.05.52.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:52:51 -0800 (PST)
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
Subject: Re: [PATCH 17/32] mm/memory: drop the swap device ref before
 do_wp_page()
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
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261129-fixes_core_3-v1-17-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-17-f66094116801@kernel.org>
Date: Tue, 01 Dec 2026 08:52:48 -0500
Message-Id: <179613316879.412063.5173966058931866821.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> swapoff kills si->users and waits for the last put_swap_device() with
> wait_for_completion(). do_swap_page() currently holds its reference to the
> swap device until it returns to the caller. If it ends up calling into
> do_wp_page() and triggers uffd-wp, we will sleep in handle_userfault()
> until the user space handler has processed the event and woken up the
> thread:
> 
>     do_swap_page()                 swapoff
>     ==============                 =======
>     get_swap_device()
>     set_ptes()
>     folio_unlock()
>     do_wp_page()
>       handle_userfault()
>         schedule()
>                                    try_to_unuse() returns 0
>                                    percpu_ref_kill(&p->users)
>                                    wait_for_completion(&p->comp)
>     put_swap_device()
> 
> Consequently, swapoff hangs until the user space handler resolves the
> fault.
> 
> Let's fix it by dropping the swap device reference before calling
> do_wp_page().
> 
> This has medium urgency, as an unprivileged process can make swapoff hang
> for as long as it likes, using a UFFD_USER_MODE_ONLY userfaultfd.
> 
> Fixes: 2799e77529c2 ("swap: fix do_swap_page() race with swapoff")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: minor code cleanups, adjust comment and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

