Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380817;
	b=ouZV8IKqlV6JHN5PObcxUMkcQyZYtibFQHRHDojkk3V2ZvorkGazwNPnbis3f3V0tUUe
	 KQkMcFqU3/MrgeTb/pKnmGXRmjQTM3CkDxA8NBlTCYjbHt64ILpgC8bVRhajUE1rjvCux
	 SW5dwXAK10XZtJLDcL4S0nd9IGuhIG6WmkYHZCEJxyooIFcxIjPOvoXiOTEJ47APLfNji
	 BHsuSvcoN3zuScWeePXT6xyPbjl3IMH36hq7e32hL+7tftZSHdLskWv3VPXSQiAF0D74z
	 q4hmjGtQsvXyob/GQwUvXHe/cGlW7S7whPu6SHaeINptK/b3if39+HkSoSJOEl4r7tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=LBTPCWY94ekKojys6CuwHtyq1KmsWynkLjZMa8Jy1dw=;
	b=Fhx1i54G23e/btKUqBHuTLvxLwTsfyxICgy2bA0doIp3hLEIcUsnQdD81BrbtHYU1CfH
	 PRYF2f/9idOLGuN4J7qQCfEDXiyzqA6ti1LKsP0/wkvnFf7J0qVZ5DDVHtf9RcqSuOtKG
	 QMTZQN2vuDjJe++NnquOttNzH7Z3O2db11N+QG8uqMHOaTfZ6jL5glj7br5CD+g325/Ec
	 ei8cpqijyryhpYb695UiZWFOIf+uQBTBrHXGSxJm1PFpoXQPxJxzjxB1xFej8DAUAT50e
	 4Tm0QOpXXgWCk6RXmHRUvXjsu+z6wuTLso/d0eRwdPX1sUMuC8abl4Eaz4iqI/K4ZeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYjwjuk5;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3C7A606A337
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:40:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3C7A606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYjwjuk5
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so713467f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 02:40:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380815; x=1796985615; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LBTPCWY94ekKojys6CuwHtyq1KmsWynkLjZMa8Jy1dw=;
        b=RYjwjuk5H+wEqhweZ+dALeJNuDuW9NNRUINH4g1+eg6u6PJFhi3TojW4rBJx3eupmg
         NAPpVBCXaoBw8CnJkG8tZbC+d7WtdQyOLdnLuLoF+7FEZdsrfzEh67XBPj/sBOZw+1ty
         vjIS5XnL+wWJ1RtHfy64SBR1xtY+iqKwGg51QyrzAFTI5cvaR+zRqFrQEDvQyjNm/7QH
         0H/m2eSbeQY8gSpj3kWK1KNJz5JmA6XR9KswciGxtdcvDPcxMsFbhXB4zf8XJsh6yglG
         fIGYQf+lh464Ax+GQE3nIg6g7AS5AoehcHeoQQMt2qCVd2bhA2u2ehlioTe6sWSVAJWa
         VEqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380815; x=1796985615;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LBTPCWY94ekKojys6CuwHtyq1KmsWynkLjZMa8Jy1dw=;
        b=fOnDz0RSVI8La0hYRhvs2ySlnjq+sjY/TCYk97b/In7lLFEAapx2CnX8EfRWCFB3Q+
         nvRDnwZb2onlV5KrLoF3dp5bciBNU42GzK6ZmAlZtwi1yhGBSpuNMDWwDF8xz7GBsl7D
         IBgOXL9v/2KWJ8P42P7cNnILrTWMRP1NhzqD+HY6MFWkxoegRsWV81mqJ/5TW+1jsepz
         O0McqU+1NPbMDkRssRG0Dvr1sRIhg02MGA2LooK7Y3PvGTDK86Ly6fypQUMnqcUbZ/Pe
         2Y0ZlwWJX5Ib9m4VOXDDGJZsn8NJATGWnLvamMJWIdk2od0Zhic4vhrK19mZRwyD6io5
         0RHQ==
X-Forwarded-Encrypted: i=1; AL+hErGfNJpeLRsrdtpuOcytjamu9xIJ+SdO0hw55C5iLYBe5ecefe7QRaqk3zKdcR5iKWRU9d2vkTlbDvZRPys=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tOc79lHDAxNCOWPFXHpX+OHTdHvk8+vZ3tPdpFwQoGf33Qki8
	xUzQ3Gczwi2OrmeegljQ8H8W2YVuj5SBNty3VqCRlDFCNmi9CexwvdIE
X-Gm-Gg: AZFdTZd2q5uZ/TR7+YfYQTt7d5VjaHg1IuLT6i9bulrIv25SYwPCHFt2t8Bn3Byvfsm
	CsGR8Sqkax2c2ckQwSyWP3F7iJBa5AEL8VIhvS4qdGoyr7Qeia6FtKpCYP+L2yRmGnObkEC26Sn
	g2hyjyEVV29Z1GiHFbLvE24kwLpwda6lEOwg1OwIkFRfdUAxQUTCVhdagj8NQwjGeHhWXz9DanH
	w3F3UlzN092tz7on9T6rw1Dk/SLZbDj+Cvn0fbkQcwXpzjTSFW5z+DAlZNbMGRvUiXtx2K8W3uL
	57VbT3fQWdolPK8fXXRSTgRgHu+6Bi6f1JKBqQAts5TuWS/d1XAJRFo8hCxPcEio4t4IeDUNu2C
	5Z0/HU5kJTVqAbqgR5dmUqAK8yHkkcVOjGV5LnKb+M4/O/449oUaCQr39KODRkKCY6MMyD3tX7A
	4UuQ1SFRVc34+fbLn+hCVE7LWpxsTLTQ7z+bt8h0J7k13DqjRkFcq6NdXVkQ+levbtAzfxG//lQ
	9fZ3NO+CvyD7WHUx2QZO5/Yyc22zLQlJM9IPZAzYPXlyM05edUs2nl7PM4zfAk7FuxuaxowJDlD
	GkAgPoFG4cAl7p7JmTpEqVAkP8KfR1yoHkKh6H9diB/2/5vsDe1P3Zs=
X-Received: by 2002:a05:6000:61e:b0:493:8847:841b with SMTP id ffacd0b85a97d-4d1e8db7bafmr2818374f8f.19.1796380814929;
        Fri, 04 Dec 2026 02:40:14 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d2f5494205sm1058068f8f.6.2026.12.04.02.40.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 02:40:14 -0800 (PST)
Message-ID: <b51445b1-c983-4de1-9c84-e97b8bcc913a@gmail.com>
Date: Fri, 4 Dec 2026 11:40:10 +0100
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
Subject: Re: [PATCH v2 08/35] mm/memfd: mark new hugetlb folios migratable
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>, Mina Almasry
 <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Dave Airlie <airlied@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Andy Whitcroft <apw@canonical.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>,
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Shakeel Butt
 <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>,
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>,
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Axel Rasmussen
 <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>,
 Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Christian Brauner <brauner@kernel.org>,
 "Steven Rostedt (Google)" <rostedt@goodmis.org>,
 Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>,
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>,
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org,
 Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>,
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>,
 stable@vger.kernel.org
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-8-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-8-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> memfd_alloc_folio() adds a new hugetlb folio to the page cache, but
> never sets it migratable, unlike hugetlb_no_page() and
> hugetlbfs_fallocate().
> 
> Later faults will find it as an existing folio and never set the
> migratable flag.
> 
> Such a folio can never be isolated for migration, even once it is no
> longer pinned, which breaks memory offlining, alloc_contig_range() and
> memory failure handling.
> 
> Let's fix it by setting the new folio migratable after adding it to the
> page cache, like hugetlbfs_fallocate() already does.
> 
> This has low urgency.
> 
> Fixes: 89c1905d9c14 ("mm/gup: introduce memfd_pin_folios() for pinning memfd folios")
> Cc: stable@vger.kernel.org
> Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Reviewed-by: Oscar Salvador (SUSE) <osalvador@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
