Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657805;
	b=0x9avs/Kw+4b3Ee/jy8z2Ao4D9FJ7C8vDWau4HFdhWgszuTobtUi2wPH836uak6hQ5kQ
	 fRKIaIEjGHwRrXjxIr41XEIBz3F4blby3SFCxTW7nM2k+bVbZi8uzD6QKYJGGvf/VMe5m
	 Vcsb4ZavmI70zMYFOWVJH/i6df8YeTloG+dV2U4MdgZUKJjRuh2IsAiZx0KahxuP38QN5
	 h/eIOApnK/MnhGdJC20H/JNf5404dj2LlNLRTp3I7qSGMIlKefnwIYiOyYbmS6dHr+DaG
	 Vv0QgZ6VRpaSHAamAhdhu7e4Nts+5YJcPbnRdNnsgM28O4pIBmpFtWytyPgbEyeeuaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References:
	 MIME-Version:Content-Type;
	bh=zPr7T0qpz59lGSckzsoJuGtkdvOnNeNzbvC2YQ2l2ys=;
	b=pfPjubBK6xbwDoSXSRTltO8/ILkLYKyixmNs+OjSXK51jjteABUcQdXuo1LbkJQQ5RHR
	 s3O0ZBT5KKaKQCbn/kdPIXmdbIXskceNvY0nIHfhldKmgBgkRVQ1lV2M01Y9VybFOR5VZ
	 4YW8XbsjmZATv8EJ2h5Z5oV5W3cm96q2xhe+mLZ/NNduFfVLfykSju36ZqOLqfM+To/ho
	 YzscwO1R5tfwM6svFP/CHITCejxFV/Gfi3zyFVOln0d58LVia9F9T2NYwxhsj8pdpDSx2
	 X1Lbf+HmLwjrMDL4mmUps1gY6HZBvfUSJVRXVKrCSAhG/Tor4vDmZD3MZt1YuUxB5KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UGZ9C6OS;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C4EB606A32D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:36:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C4EB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UGZ9C6OS
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38190551625so4508753eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:36:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796657802; x=1797262602; darn=vger.kernel.org;
        h=content-type:mime-version:references:message-id:date:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zPr7T0qpz59lGSckzsoJuGtkdvOnNeNzbvC2YQ2l2ys=;
        b=UGZ9C6OSCw7texUg8QiU66B4jN9699Pd/2kWI85zOa29qvsvca+ZrzDPO+GHs793UL
         j2c19SRNEhaeR7j/jAENBK3rBuHGS5Q8O2+5QOhTDJuIz0YDd9fEahGQ6z5AAPgBhekG
         JCQ6pouWOJSACER/fOWCxT6wcphoMIGUuU5h1ZOACHZ5CMYZZEpwOjBqPsoPnmGNLZ0U
         F0r+tc8TjfERsdy1pgi0Eao7bdxJoCd3glP2y8tCdo7+LGeq9fxG+2DR+GufSbHQ7My8
         m2Si5SCCRu9WK533LD8MbHxRREzdK+BVgEVRgPD1jsa0l3VwNNk8gOvRFqye2cUJ/005
         K3wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657802; x=1797262602;
        h=content-type:mime-version:references:message-id:date:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zPr7T0qpz59lGSckzsoJuGtkdvOnNeNzbvC2YQ2l2ys=;
        b=E2UO6Q1QhEiz1jP8m8qqvWTopvZNHIpEQTvknUv3J8jbWgiMdVaIluMK0W2O30SWv6
         T0cl9MNwKRVAl+wmD1E2Cdn/Py0QXsoU7n3BZvR/qAKUyaEnp/L9JhzBw9XxDT7y0Vth
         6ZizcH2Nraa1PrmOLByccRM0ZswVsLL5Hy+pFido0CHbM5vDrZHfwHi9JFT+QAFwpIxQ
         +YtIgoTIeXe6wVPSEJRs6BXYiB9nqHXhRZkUpZlc9iX+pKRecSCbmd8cQ9j0m77yL05d
         ZrTK4QOxlJo44dY0eOjSjkxkbc0SyFz1S7KiFYcqa8sCdq3e5hKCpK8VW1f98YYIJGFv
         UErg==
X-Forwarded-Encrypted: i=1; AL+hErGJWaYFuVMo9EjO+R510DPjvU6tva9F0l4QMFY5AigHExuvWElrApjTwKabvnT/vsJkNVXwHH5+msuymBc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjub5ELQnU6tpto0nPk+k7qMDUs15tYsZmxAZw42GnxGy4YYny
	0wrjDZL7sGSFua1kLoFienSZJKB5kK/loxTEOwXN2Rf2B2oMGKbaVfMM
X-Gm-Gg: AZFdTZdqaHhIv4byTDAo8IPIdEVHTP5vCdxRjkn5f4NrLECd6yT6W7mvR6vRkjpGOHY
	HwUVvhLcSgXPmN5Vj+cOB6OVvu1rRdrUWt6H3AYYIhbuxmfWjz42O9D+/c/FsTk1kwN2ruto4oH
	DZTyQpEc/C/bWgm1WkHdiNsQmZFtOezlkmVWlRwdsg2380IXqHVAjolgYHcvbi9gwjTvNsRVNPF
	ZSwsE6EmLrEU+CJxENA3WCxz6fkQeHISfLzz+W9nv9UKLXTGGzSy5CTwuDdKTHCsbsbKxlvUpHy
	O/Hjva9/LGVFmnfPqQ6WTiGPn8gmYOdbE8RgiDuQr3t6WWaIvKQmJH8D9grJZ0qXVbf9SBUsHU9
	OKucdwkR0d6IwwiCFnJ9O7cmA18BBDUP8xrPt90fwlw6v8DKPibp0Be8M6I84PgmI355W58iO0m
	90sLArnAZY0r5o/pKjD2m9+nX8/U21R1dcpWLw4r9XTedJRj3hL4PSSigVQpcQEvBGogJmc8IwF
	4q+0HWWXFSTqwek6b5IolIA2Xyq5Z+eyzVQp7VqJQcF/0XQRDEe285rJOq37NU+glK5ySkkOY6F
	xPZIps2L+otwWVAzTvdWdMwcAzg=
X-Received: by 2002:a05:693c:62cf:b0:387:465a:8e77 with SMTP id 5a478bee46e88-3875218dc24mr10834863eec.16.1796657802232;
        Mon, 07 Dec 2026 07:36:42 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm71205748eec.18.2026.12.07.07.36.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:36:41 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Hongfu Li <lihongfu@kylinos.cn>, Jinmeng Zhou <jinmengzhou22@gmail.com>, 
	Mina Almasry <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>, 
	Naoya Horiguchi <nao.horiguchi@gmail.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Mel Gorman <mgorman@suse.de>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Dave Airlie <airlied@redhat.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Andy Whitcroft <apw@canonical.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>, 
	Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Guillaume Morin <guillaume@morinfr.org>, Yang Shi <shy828301@gmail.com>, 
	James Houghton <jthoughton@google.com>, Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Peter Xu <peterx@redhat.com>, Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>, 
	Christian Brauner <brauner@kernel.org>, "Steven Rostedt (Google)" <rostedt@goodmis.org>, 
	Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Matthew Brost <matthew.brost@intel.com>, 
	Byungchul Park <byungchul@sk.com>, Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>, 
	David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>, 
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org, Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>, Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>, Sashiko <sashiko-bot@kernel.org>, "David Hildenbrand (Arm)" <david@kernel.org>, linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH v2 11/35] mm/hugetlb_cma: reset hugetlb_cma_size if the arch doesn't support it
In-Reply-To: <20261203-hugetlb_fixes_2-v2-11-9bbeabb555d2@kernel.org>
Date: Mon, 07 Dec 2026 20:53:27 +0530
Message-ID: <se09unbk.ritesh.list@gmail.com>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org> <20261203-hugetlb_fixes_2-v2-11-9bbeabb555d2@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain


++linuxppc-dev
  ...will help if affected arch mailing lists are also put in cc please.

"David Hildenbrand (Arm)" <david@kernel.org> writes:

> With hugetlb_cma=, hugetlb_cma_reserve() reserves CMA areas for gigantic
> huge pages. If it ends up not reserving anything, it sets
> hugetlb_cma_size to 0, as it is the signal to the rest of hugetlb that
> the hugetlb CMA area exists.
>
> However, if the architecture does not support hugetlb CMA,
> hugetlb_cma_reserve() only warns and returns, but leaves
> hugetlb_cma_size as set by the command line.
>
> Consequently, we skip the boot-time allocation of gigantic huge pages,
> which matters on architectures where gigantic huge pages are allocated at
> boot, like powerpc with the hash MMU in an LPAR, where the firmware
> provides 16G pages. Further, we disable demotion of small huge pages and
> don't clear hugetlb_cma_only, so gigantic huge pages cannot be allocated
> at all.
>
> This only affects architectures with gigantic huge pages but without
> hugetlb CMA support, such as sparc64, sh, or powerpc with the hash MMU in
> an LPAR.
>
> The fix is trivial, so let's just reset hugetlb_cma_size like we do on
> the other paths that don't reserve anything.
>
> This has low urgency, as it requires passing hugetlb_cma= on one of these
> architectures. No need to CC stable.
>
> Fixes: dbda8feadfa4 ("mm/hugetlb: avoid hardcoding while checking if cma is enabled")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Thanks! That explaination make sense.
For Hash on LPAR the gigantic hugepages comes from firmware & DT.
So, if someone passes hugetlb_cma= there, then we should ensure that if
arch doesn't support it, we reset hugetlb_cma=0, otherwise the boot-time
allocations of gigantic hugepages on that platform gets skipped.

Feel free to add:
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>


