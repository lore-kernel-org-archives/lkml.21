Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796153833;
	b=hPBdjhcHxlyr3eYqPx/H7kBD+qsp3uzFcpkl1VpSmwUelUjzlM9OjDLqCmTNtf01q7c8
	 zEHxKQ6W9JESoBDFikZSqqYMxtxmsW/RZeQRkni8cuxSIxptpKB6shIBA7MIE/VMmj43R
	 wfXb10Lh3f3TQZix8Q3wG0PjGD9arRfi3PbmWRlSILkQ2rkxsloQnsQ1Drm1uvrdetfgx
	 qtPK7zbgJdy4eWDoQEpzca0nOMgGR7LlARamMzjzXr1NH6rxNLU+q1Ita2pJ+HK8zGlye
	 ur9uoxqG/JtKAl9OiIoy0rNwApeG01fwNiW4zCDF0Ai8GzXOJV/GSf8RwMuZy+ffwRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:cc:Subject:In-Reply-To:Message-ID:References:
	 MIME-Version:Content-Type;
	bh=KSFefIR8qpYuYHNZnyxRlrQghrN69dnpeXdvtXTeYZs=;
	b=dO4kA6PA4+msfuHMd0uNzUTeTZichRvp4VsqTIKa8CtsbRGVly7uX8CuGy0Exr2XTgd8
	 M6kY0Du8KfLmhEdnXsojrhkdKU+MRRxD/sBCMmAv11pSeYXYKe+5Np6tA3C4QgfnwVeCu
	 QUQgTHY8qnpUljygxF9wRgdj1HvekpFfDesnnhK1GuApBzkhlbXW4V2YVA67zN0255Gcn
	 t2KdTE/DuNnLxF+I7xPnFQSCEo+UZCaglAD2JyqeULlvlfbDb158WxXLmvPVKWjSwh4mn
	 dJE7qQGDMpk3lDzRfB9KuoLqTC13Vs0SN90U7ssVufd0G9tQQzZhSYoM1VlzCAfhDwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WWpv9tF3;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E640E606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 19:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E640E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WWpv9tF3
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f146d5607aso7765ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 11:37:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796153832; x=1796758632; darn=vger.kernel.org;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KSFefIR8qpYuYHNZnyxRlrQghrN69dnpeXdvtXTeYZs=;
        b=WWpv9tF3yBDzdW0Ld0lhDaZXSlLVytfaimJ1EWmhpjV3N/s6uEiiFbeAJ8UHNE5EHw
         ipEleLulv2XIk88V8aWBBCLYUpthoHXnT1eJc9HLhUsOXqyJZyY8NxWXeDHJGaGzhWoh
         SnV8vNAfVXaQaCdnWK5/Z6BJMlntV9uTgCxicoepU2P2dDT7TJC4Fjh48T3mbvbusUuJ
         dZ4snfuPihtBmdUry6YFnZI8blk7YK/6OcYeVe/LCfpPy0frjBX8z1/vDjX/i2CsxxMq
         ut4HlkgkXD1R7Cf5g8+vqDE7eB0UgJC3wDvhrD7aSmbVpR3ZhWY+G1ZhySjouAk0BMmY
         ejCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796153832; x=1796758632;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KSFefIR8qpYuYHNZnyxRlrQghrN69dnpeXdvtXTeYZs=;
        b=U41AIS5lIxo9SqdrTCW1osHFGW7Lc2dE4mdlckUnHSywjb3duvXck4Ja3AM3AaZLT1
         RGJvzNUNxRl5D2vcInxJ1l94XEyDRv56wzE4Burtla1LDkTJUw0BzGVPuZP9xCWC4qJu
         AkkLaJcFtkijlXSz1kTBIqueUqZirqVTefLankiqn01/ZfNcPFL+KEzjEQmbZz41vWBh
         yTh7bbmTZbDlOOguJcTZUwtVpJZqyOFz3rUaWEwOTQrtwYz8dvgfALyJm8bkL/3RAjRr
         D9Pa4cXF+JJ5tmtaC/G8PqCotzigJSybEKVJY7vCuL/583QuU+dBdLs8svBot10RyC2t
         p04g==
X-Forwarded-Encrypted: i=1; AL+hErEEVepOfWFCgH5fjtqosTJGuRePOOsAJkpgCYx1Rmobsaewk5ftxROcmeYWdWwU/eIqomMsFAS5hKKJWCY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/VOvr5L89tNSUEjT9wmvH7w9QTJz9h3Lz/4x9XCjLpKJrs7Aoa
	2T5+kfEVULTwhax416EtehHqt4RJUcTB30qPYQa1Bl5+4njTZ+yv2vKuSOAtEowAbQ==
X-Gm-Gg: AZFdTZdjxO+GJiGJvJR6qMQsflSxRy+m68gq+5YlcYTPM/sPkLvxFGebLN2G6BXPCTq
	H4Jqu5bVsY2lDdX3WZp63dBYcjEP5OL67Tn7kxiC3qAP8FNdSnxoJTjhIrjjC8Jqu9AaTJDn6Cd
	ae0i8rqiZCYw9l+DR+nBEoxVWDiLpZBAowexKAW9F1omGYsQ4GD39W1EZKXef2moVWm9spOJZ26
	raHWe+Zm1iVDDZ2W4flvliD1HVDPSSlKCY36Pnf4ZcsaqI9r+VxJfFAkU4d6suyUiQPSpJ1RZJl
	PXW3TPnkHF/pA9H7gmyFqXjqwJlSb69Txz5Idh03jVbxOPAKitoSu9WR8ZkFQQVJL8YwMDwQNLk
	dABMCXkKBSKHEdKppRSSHBUOKxMHTCZ9ff4epZcGhf1meu4GS7WqbVcw6gnB7wro7bWfO9URlMm
	deH35dBzioRGOkiairrgxEVeHOhT5MNfmGXger2aUfucHfUmrFrx2r7KlCQHT5jmF0Obwf7nZZZ
	2ZnteVCII9AbdE5+RV8cvIjvLDHE+2Cjtse+1497uMmiHCo4KGDIJZ0/xDduvjh/USvlJ3xElq0
	VEZSDvEAG8t9+3RkrbA7i9pKYCm/AEPypC/Rpba98JTs0SLxtssMTgQuU+2LfKFcELM0Cz7UQT+
	3jtofgeJrmRI6psYfLQOTw8SyYXQfLTdN5aUHjCVyBPnqRIJ7mMmUbMCecSkXkaqENnQrKX7mD9
	upJ0ldtHKO7oZw6engSHEPX6y8ksW+Qz2J2YvlNZENsKG5m0vWy9cJ3AoZjakHm+jVMw==
X-Received: by 2002:a17:903:906:b0:2e7:e742:8bb5 with SMTP id d9443c01a7336-2f1619a4216mr6404685ad.14.1796153831414;
        Tue, 01 Dec 2026 11:37:11 -0800 (PST)
Received: from [2a00:79e0:2eb4:9:b6d2:bb1e:4b3d:3798] ([2a00:79e0:2eb4:9:b6d2:bb1e:4b3d:3798])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285ccf4sm19751654b3a.12.2026.12.01.11.37.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:37:10 -0800 (PST)
Date: Tue, 1 Dec 2026 11:37:10 -0800 (PST)
From: David Rientjes <rientjes@google.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
cc: Andrew Morton <akpm@linux-foundation.org>, 
    Miaohe Lin <linmiaohe@huawei.com>, 
    Naoya Horiguchi <nao.horiguchi@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
    Pasha Tatashin <pasha.tatashin@soleen.com>, 
    Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
    David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>, 
    Peter Xu <peterx@redhat.com>, Xu Xin <xu.xin@linux.dev>, 
    Chengming Zhou <chengming.zhou@linux.dev>, 
    Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
    Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
    Axel Rasmussen <axelrasmussen@google.com>, 
    Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
    Baoquan He <baoquan.he@linux.dev>, 
    Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
    Matthew Brost <matthew.brost@intel.com>, 
    Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
    Gregory Price <gourry@gourry.net>, 
    Ying Huang <ying.huang@linux.alibaba.com>, 
    Alistair Popple <apopple@nvidia.com>, Michal Hocko <mhocko@kernel.org>, 
    Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
    Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
    Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>, 
    Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
    Youngjun Park <youngjun.park@lge.com>, 
    "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
    Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
    Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
    Kiryl Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>, 
    Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
    Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
    Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, 
    Jann Horn <jannh@google.com>, Rik van Riel <riel@surriel.com>, 
    Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH 09/17] MAINTAINERS: remove inactive slab reviewers
In-Reply-To: <20261201-cleanup-inactive-mm-maintainers-v1-9-a20c7610600e@kernel.org>
Message-ID: <971d25c6-b398-3f63-1306-3525c38da7ad@google.com>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org> <20261201-cleanup-inactive-mm-maintainers-v1-9-a20c7610600e@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Tue, 1 Dec 2026, Lorenzo Stoakes (ARM) wrote:

> Over the past 12 months 333 series touched the slab entry, drawing 1,487
> replies.
> 
> Roman Gushchin - 2 replies.
> Christoph Lameter - 7 replies.
> David Rientjes - 5 replies.
> 
> Remove all three as reviewers.
> 
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
>  MAINTAINERS | 3 ---
>  1 file changed, 3 deletions(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index a4843d383a39..739c3c142c63 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -17844,9 +17844,6 @@ MEMORY MANAGEMENT - SLAB ALLOCATOR
>  M:	Vlastimil Babka <vbabka@kernel.org>
>  M:	Harry Yoo <harry@kernel.org>
>  R:	Hao Li <hao.li@linux.dev>
> -R:	Christoph Lameter <cl@gentwo.org>
> -R:	David Rientjes <rientjes@google.com>
> -R:	Roman Gushchin <roman.gushchin@linux.dev>
>  L:	linux-mm@kvack.org
>  S:	Maintained
>  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/slab.git slab/for-next
> 

I wish there was more time in the day :)

Acked-by: David Rientjes <rientjes@google.com>
