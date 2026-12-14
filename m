Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797235395;
	b=RMM0sc9cTTFC7bR2KXhCQ9zDMN9EYyF/DITO8gHOupSOEV/999ZGpS06eeRrNmd4QKMI
	 eRTQN2cBifl+o1/VdzRFUc19UmVdoMvg5K1gm+64d4/OOgdzA+kOU6Wg2iXveJIAIPBSQ
	 hwwfgpLlC+fu/dG3Bju/M0bdV4X4cdHyNRzuUehC0MwBU+i5UkFlWzXGfAa/yNtLMoNr+
	 DDqT7BHHsi6ACMGbc5Ljkw7sRMp2vQfG8buHMlOVMHgqUpcb906SrMs8jh4NYpjXczEbV
	 zZK8tKY4iYLrqAepPoiP8guy11WdIsxTzRW1pjT6fdODvbnidqXQ/pqIsPHx9GsKcqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=W/7rmRyZYV57evKvpC5nxKT/1XQvt0JzeKwMBjN7+n0=;
	b=ar940q4nXSwkLiMjNte7RN+DkPws+ML2Prrd7vL2jT4ckVsn6fpHkku2X75C5vrG0SX4
	 LYhoN6ZheO0quIxnmmxKTjvnUA9P4W3SQqXDAW+gVVYSmxUYjFd0Ej8NIFfdIFu1rUd7r
	 Wlg42jiOLwBzyZPSQg+DIX9Q235WOnAQKF4Pk5bsr44nD5IM4vLrhr9g3z4qVP+1QCzwz
	 woS1pehenp+R2sD/iEEU0PnVpv0HqMbmxOgfRdbZzXBueB4ddCv0TcERoIPh85x8rpsxB
	 FhMgLxFgHofj1cWEUWLNU240AX58nGWNjNhhAXBf2hpz0BdHsrEAd3nA90A2heba/Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ql6oSF5k;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4648606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:03:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4648606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ql6oSF5k
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso309715e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:03:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797235393; x=1797840193; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W/7rmRyZYV57evKvpC5nxKT/1XQvt0JzeKwMBjN7+n0=;
        b=Ql6oSF5kFLac5Nv/HYKWYPMFIhWn2Ms7bGrFrsnE6hWTYvMbm3OrsQCvE6wXVfD/qP
         R/WePT5Zw+UHZX+ki0BIAOYw4EtDIdgagzygiqKpdOsZNUMMkO2GcZDXqncveUxjoZUs
         iWvZUfy5MYEsE4elq4XKQlQRGFfwU5h6tFOAiQpapKu/2N1o4E0V7iKP7fn3V7nGoY1X
         fYOfM1Jeq/PX+O5HoyIdFwZhJQE1r2yFwdTAYs1d4Kr0/n/RaVMvSE1wwcguwn0GQcun
         ERJvw409almO8vzhrl3LNtWlZR7MTnDxTLidSatd9XBaOjGW7GZIBML2XlPN8LBFiTtr
         hIeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797235393; x=1797840193;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W/7rmRyZYV57evKvpC5nxKT/1XQvt0JzeKwMBjN7+n0=;
        b=iyXJh3gRpYwuOHq63xG49UQhIE8Cpq3SFLSLPVpbXoUhAdoOlOMVEA3SDN3DsY6DTK
         ZbRry/9J4i6qHGNg2GBvpzHItF/OCDzT387OU94xyYTe0NFL/ik+vxY4eBocD9opiT0g
         BfRyZTdZq3Rgyo9kAfwIPZcxy7MkE5fmgA7JvwxwhiQiXj9W9l48ZvHa7/edn+mFPCg/
         D6E8FG6kpw1Kc/F0SALUsAHcn5ZhyE3OqjCZxFbTtLJL5/ij4LW/51B6aHPlg+3OBYpq
         bTY8OQviy83x1tbilEzB29Xv779mP3v/EfFtMlbHwBMrQ0TLNB/U/FCTRFgTil7E6prq
         EcBQ==
X-Forwarded-Encrypted: i=1; AL+hErFSiaiRlAG5vDdwUHKkhc5Mif2CiLni5smHJdcSoMvEqwPtGSc8GHLIBC1Qs7Ia4XCImD/FIxhCooUf7i4=@vger.kernel.org
X-Gm-Message-State: APuU4Z93aNYcf+mqf2DbDV0tFO0AwKVVXxfcQkSSL9QAvizzL3n7hdik
	zGDoDZdZjc/fwPUwKznZRXTxqC9WOKMVtj8iMHOzOa9mNbeJj54lKnN5
X-Gm-Gg: AZFdTZdOSk7Atoa4UFCakhGYkSu0MV9uVW2I1q5sD7rPR1yUoqdWn96lGWol5KtZfw/
	mCxp/Rz5wMX87Oakyp6vQK/GLO/DIgDWSpfjUFYpsfxPIaPQ1tDV0w5ecX38h77wUl/uBKKYdJO
	UOOCXIb+2UigdewWc8Ohv6Jv+V57E3cK0SEX5QvHC2ihDySaI/Dhs84eAfMGbAGgEI5xpkNdZgl
	RztGTi0qmeFHTuDlPAYBa9Ci1ODo38NM3GgE/1KYWHQ++V5Gri8pVYATCbss99EbZZgEiJZ4z/a
	S01zGhktwM142U1mttVoAHMoZFSneOGG0dsdCmQkeRkUikwkRxFiUAz9kzE2VjClfrXbPqO/iza
	qe6C9Bv9RuF7wJbIetWSiz/k+Nj9zERrHJxMcKwapvXIuMqvhiRM7JACEW4gCc52DZCA+Z+CAoe
	6PglXSeax6HMZTzs3uQmdzqPZPjEu6rE8LOhWfvIlSkOl0/xBFzQAZ/bFp9y4vsEAXl7AkhfDs2
	m6/J6tCI3etGR1wdm9cM4nNiNmo4rFd3IhSbWHngbNf4jpvlk8xLpALPsgOK+RKdFjcL5v+VwKS
	1idq6QFrHt7L53IQrfJQ8Df/VdODqX7EI2Zs1oW8/YrDAleAmXFidhzY
X-Received: by 2002:a05:600c:8b04:b0:4bc:1be9:99bc with SMTP id 5b1f17b1804b1-4bc31c2b332mr132219765e9.12.1797235392968;
        Mon, 14 Dec 2026 00:03:12 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd84d3c197sm29913595e9.9.2026.12.14.00.03.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 00:03:12 -0800 (PST)
Message-ID: <efeef8c6-e19e-4889-8904-ec86b1dd76c8@gmail.com>
Date: Mon, 14 Dec 2026 09:03:11 +0100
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
Subject: Re: [PATCH v3 2/2] mm/hugetlb: fix subpool usage leak on
 alloc_hugetlb_folio() failure
To: Aveline Noir <jm5905938@gmail.com>, Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@suse.de>, Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Usama Arif <usama.arif@linux.dev>,
 Karl Mehltretter <kmehltretter@gmail.com>,
 Ackerley Tng <ackerleytng@google.com>, Zhao Li <enderaoelyther@gmail.com>,
 Jinmeng Zhou <zhoujinmeng@bytedance.com>, Wupeng Ma <mawupeng1@huawei.com>,
 Lance Yang <lance.yang@linux.dev>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
 sashiko-reviews@lists.linux.dev
References: <20261214-mm-hugetlb-subpool-pending-v3-0-a44500af0852@gmail.com>
 <20261214-mm-hugetlb-subpool-pending-v3-2-a44500af0852@gmail.com>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261214-mm-hugetlb-subpool-pending-v3-2-a44500af0852@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/13/26 6:05 PM, Aveline Noir wrote:
> A failed hugetlb fault without a reservation permanently consumes part
> of the mount's size= limit. Repeated failures make the filesystem look
> full: statfs() reports fewer free blocks and later faults get SIGBUS
> even though no huge pages are in use. The subpool is never freed on
> unmount, so with min_size= its minimum reservations also stay in
> HugePages_Rsvd.
> 
> When the VMA has no reservation for the page, __alloc_hugetlb_folio()
> charges the subpool with hugepage_subpool_get_pages(spool, 1). If no
> subpool reservation was available (gbl_chg > 0) and the allocation
> fails, out_subpool_put leaves the charge in place, because it only
> handles gbl_chg == 0. The charge sits in pending_hpages on mounts with
> both size= and min_size=, and in used_hpages on size=-only mounts.
> 
> Move the rollback of failed global reservations in
> hugetlb_reserve_pages() into hugepage_subpool_unuse_pages() and use it
> for this case too. The charge did not consume rsv_hpages, so no global
> reservation has to be returned. Zhao Li posted a fix for size=-only
> mounts [1]. The min_size= case, which Karl reported [2], is fixed here
> as well.
> 
> Fixes: a833a693a490 ("mm: hugetlb: fix incorrect fallback for subpool")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/linux-mm/sashiko-outbox-266563@kernel.org/
> Link: https://lore.kernel.org/20260428113037.88766-2-enderaoelyther@gmail.com [1]
> Link: https://lore.kernel.org/20260923065714.20781-1-kmehltretter@gmail.com [2]
> Signed-off-by: Aveline Noir <jm5905938@gmail.com>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>


-- 
cheers,
jose a. p-a
