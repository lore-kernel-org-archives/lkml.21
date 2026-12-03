Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796329016;
	b=EyHXBnD/DMIOmvPMJgMHbTX03XFQenQIAIV+dv8QrpUvavUGs7fvCMiW6VcPpqQP77L5
	 QbkWBu+exoeBisW3OCcP8+UWiWSmbd9+Mn4NUIqVLUwmvZY3jXf4KsNVHZaruaHqZ1kiK
	 TBBCY2cycH3As/FMWLnTGV119nl8kznW+WWezjs+4vCGciRlOEuuQ6MivN4mYj28pQ1Vk
	 K3SHfmHceF7x2CjfNe6Oxl8L65bZ1LgOfm0j3pup6ibOEG+vVdygjKHWiMpB26jJCPLTG
	 IwtHQpWcyArfPqU3u9wuy7mZz+FdVcCDLBi9Hr4ZE6YzWUa0By6rvqqCBHvJaiB12HQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796329016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RJnEl9DzSJLe6A4Woyg1IDfFFTF8ShxVkN2Px0ZEoBs=;
	b=R4GQAjd0o3jls3ZDSBghMoJTaR049WZ2WCBkPK22KpXJ8CXqK1MY299N3Qph+EQ/aPu5
	 2P2/DJXVdtrz8d35ETdbXKWvz+/IONLk07coG5pdXLCUN+mvBS3ca0qSCVhcUm+MFDgLJ
	 /vEp06JXTVyA+ZlkyULZgF+xUVQ4Io9KUL780+BtH1hWa1V9JPDi83YzSJj8KaAbn6aDm
	 gsRfqBZzJqd1O3XHGJB37X9BPENVKPjfLoqMJR9bdLxEchIOqqbm66D85E5fwXnBLEcC8
	 6RZ/uV6iQOz2LMc8Hs6MdodKMMiioY6xRXvWo+SCAeq++ugJjyvcF8bU4USwgC5Al6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Jd8clyyB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F512606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 20:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F512606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Jd8clyyB
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f048bc09d7so22175ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 12:16:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796329015; cv=none;
        d=google.com; s=arc-20260327;
        b=ejKhgI3Q+9Ohulz1EgKwOjYNkBjM5wXRjSxm0PLBUADV9GhLnqTc1EnAxz8Z4JbWT6
         BTpLILp6tA7tVR1NYPq54Zry0fOhMhiXdfnN55SARRv9mHIGh9wQinfCJiK/t33OXv77
         ag7v5ZVRXrn3gF5YGys8gpyQpim2NzdjIo4x8tNBxrmzrUDHESpMADrZmbp0m1e9RRSg
         LQLj3qHNrpFIg4EJT3pk4s2Z3sgoXTmbq6skxtEkj5CNaSwxFTKQbzatWE+rCZoEXSR/
         /lwYRO3ZUuXGX4ghW93wUbTgTGnsYaZCID8noMqBgvMC4jXSkEKYxuijV9gTbclT0HoO
         nsEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RJnEl9DzSJLe6A4Woyg1IDfFFTF8ShxVkN2Px0ZEoBs=;
        fh=id2uOkeUweFHY4k0rak9v7cAyIZoondCVqQf4DcL7VM=;
        b=RRCz0Jd85FLQDMEcDaaHvnJCAH//craAkSf+foA/IWI+SDJO2k7zF6nK2v5qvoT1tB
         JXI01M5zEbiLHMpWstzWvq71NoLXjHqtc5L8U3CEJPV0vvonjhev/q05G3BpHOzP7RM3
         rMqRHpXj0vPvF1xZkdGypoc0w23xKIuXxOKxNyYbVhP6YBEyjrzDzKojEP5dZPDxgKFQ
         ZQTLwdnS4/u+73/C2MTSKanC+7AryEu5wnXSGzYjitlCc00eLW6/BPa4kps6ncnDIZBJ
         Y+8q7Ze0bizzjVvBJY0X4A+KcdVC6kg/GphHPG0keXAqtvpjQD19MpT0YzYdOkvyLkeg
         qopg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796329015; x=1796933815; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RJnEl9DzSJLe6A4Woyg1IDfFFTF8ShxVkN2Px0ZEoBs=;
        b=Jd8clyyB+vkK6i6rfd8ouaTcuVRw5DaoBPNmnpDHhk/1pcRiZMLcMSPDZ2PVwAeXiz
         WtxatFXRDlufw5r8IHJ10RTWzvXxLmCDGVw/ofp8Ag/j1DZFJ8ye8HXj+sNGEb/6E7qm
         QqaLvKyYbNF4G46vCnJW0qRQ9KS9j2K+2izgnPpsh6y3V26y4AIXn/58zXhSEik1h27B
         /cT24TTNgibSvVXQZPgc7LDTTC0cfDebMW2JINVDjvYqwtVzqIVDtDQojrnUpANDJEt9
         LHuqhifSoZ9G5czNv5UBxYbMtnpwgtC0icV37UHiX3LIzIIStjCgFMA6JuxXsJAX0Le5
         BxLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796329015; x=1796933815;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RJnEl9DzSJLe6A4Woyg1IDfFFTF8ShxVkN2Px0ZEoBs=;
        b=E7Nz7QFZ2FaUHqXiAxxJeiR1YcaIqFraLOIoKh+aGcoaObvSSDHAJfYreWiyMlivUU
         LmnQ7OEOWD7Ksi6Oxe7bd2z7q8hAGG3dzSTE+kmt4KeyfSyXt/yRGSJgwJF5qQ3yKFPQ
         PdZ8NBKv05/q+a0mTPtHlO+Tx/DklxXD5/tcx4scetZ1ZiLzOmz4vxdRypAuHx4tGF0/
         QvSNEPWDDgojHLfkIjh+uIlQ7qlDv0ejygL5ln5OH0ofwGYNhhye623yrsYeXDmJ28uE
         U7cy157lyXpXcXBHNJd5T4htLOWxXZbdkV3Ee33/Si7xj+obntrnOEXOeMPteUcdanKY
         43IA==
X-Forwarded-Encrypted: i=1; AL+hErFNoNMGdQpzgwGAx3Fuw0THcI6v5rek+xa6hZsCbLfpYT0EIOgX4Bb31xivJYiNnAwdFBQbWwjFMlkS3rk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ns855rebRvBswTytiJHrYzBdC7JAEEzRxkvAGIEQWmYUPwRgA
	FOi5j507JtXw1KmEthn+XIoGlh2kIDro9JCwYOcT+VltQ0+agmGN/NuwNpoxalm/uCU0SCNOeeB
	wPna7OaMyGwfuVrnjCmN1WR9jmTFtUN9GzNS9yhnC
X-Gm-Gg: AZFdTZd6p5K/++AAKMzMmYdsbvAHXt7pICNV+iy9pp6hxdS/tY9RpZEexMYNyEzwIRA
	LmJCmXk8dk9Y3kcTwEf1dT3e+kvtR3qKU3heECeub/+nTvZKBP2X54ehIB6MNUKivrVvUyQl0c5
	fA5zBGhdogAr8yVRfwuIAXCk0raN6Ct5qKksvbQjxzQkg+rzoSbwDgH7+VIH7k5J6SktH5DOzIx
	GoA50MNZz38ZsTewzx+LfU5hwHRC3wy5kys1owigwj1YjeoW8yaX6KwUB0c+kVlcoVuKzBLcDhv
	acimjrt0S0yAHiuTArXRus3+rq78B+OsZIP7fMkLnHU+4sBBt6nFX4YuhbDox7TEE/iklDrnazc
	jDtLwbYF52tKGrgfnh1Y+x7Dcj0cX4v4gZkYo1+3OBlBHpMH4TdAkCUeCVfdMcyKNFqo8ERQl9J
	4PH3oHwssimpyXGhJPVlVrV0g=
X-Received: by 2002:a17:902:cccd:b0:2ea:1fa0:8068 with SMTP id
 d9443c01a7336-2f1b50cbe78mr984825ad.16.1796329014848; Thu, 03 Dec 2026
 12:16:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-14-a20c7610600e@kernel.org>
In-Reply-To: <20261201-cleanup-inactive-mm-maintainers-v1-14-a20c7610600e@kernel.org>
From: Jann Horn <jannh@google.com>
Date: Thu, 3 Dec 2026 21:16:17 +0100
X-Gm-Features: Aa3M54rva2lc-9Ykp9bMH9fBpdNbtsdXoPUVkLWk-47GZw78uHn44nLeobhIwHo
Message-ID: <CAG48ez3qEm6Rsj-=nV0nWACVsaYvpeFxcWvtjW2nNcYTmd18gw@mail.gmail.com>
Subject: Re: [PATCH 14/17] MAINTAINERS: remove inactive VMA reviewers
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Miaohe Lin <linmiaohe@huawei.com>, 
	Naoya Horiguchi <nao.horiguchi@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Alexander Graf <graf@amazon.com>, David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>, 
	Peter Xu <peterx@redhat.com>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Kairui Song <kasong@tencent.com>, 
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Michal Hocko <mhocko@kernel.org>, 
	David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, 
	Muchun Song <muchun.song@linux.dev>, Suren Baghdasaryan <surenb@google.com>, 
	Pedro Falcato <pfalcato@suse.de>, Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 8:02=E2=80=AFPM Lorenzo Stoakes (ARM) <ljs@kernel.or=
g> wrote:
> Over the past 12 months 526 series touched the VMA entry, drawing 2,558
> replies (342 series, 1,675 replies over the past 6 months).
>
> Shakeel Butt - 12 replies, 1 over the past 6 months.
> Jann Horn - 10 replies, 4 over the past 6 months.

True, I haven't looked at MM patches recently, feel free to remove me
from VMA and rmap.
