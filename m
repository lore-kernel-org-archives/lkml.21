Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796968974;
	b=Dfzz5tL1/cJ0UlLS+qezZmxeCDFKx/7kHgsONWOEHYwcQuCIn73GNNe7XGn+Nhkg5LK5
	 fl0hA4WAw/Kib+G5nlq6jJfe7VRU3+YwPwuSbPx7rlKRvidjmuL8MLRPRM2eox7MwJNoC
	 oxEHVvFA3SGclSLgbssCNGeOAMCgTMH/K1FsVXuvv8Nup7GEKKkzASHvP6GXDsDJb6QN5
	 z+kH4TnSpVkAAyZbiGxQHPcXqvuz0YD45a4p2MYiqq+5vfRK87USHc2b2Uw79USw+Ul7Y
	 mMvGC9RHQcQlO+Xa8APFlAV590haEVmEtQS/2sStVdY0bcl0sUiEyMyHYjSBcj8cIUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796968974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=sGcCbmSS8k1aZ/eRDZ70wQJ2tudweivXa/7Rt4DjjeU=;
	b=Yd3ivOhY1/UKHHQudiLtjSPMe4k2s1XYpQprjOB/YDiYrYG4MVvZPk+hb2fR8UPIk/5E
	 VpjTsaWUClJ7OuBOFYUUHwkxOlZB/mf3ZFUyJBtz4/w4ZjQez+Oh3BNUXDtO2a60YLUAD
	 4lYvBIV0CHm/LYv7nSGZUpBjABmNWRfs10lRtSa+AT/PtXOIPK9/D5OBVBACOk9dWQs5V
	 cYF+40/Lx8tQHNXj0kAHa/T+8E12oLpJ1A1bSs6/Y0xeNnQgsuHjfQkYGoEyl6XSzvfiu
	 NOtVKTlopk+V1xtRgFaO0gemnF4ECqVey6wGu84P2G7v8AFvY2O0fScOInS+jEsH0ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=osandov.com;
	spf=none smtp.mailfrom=osandov.com;
	dkim=pass header.d=osandov-com.20260707.gappssmtp.com header.i=@osandov-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="kBLEr/tC";
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B18DA606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:02:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B18DA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=osandov.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=osandov.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osandov-com.20260707.gappssmtp.com header.i=@osandov-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kBLEr/tC
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b5912156e9so67498a91.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:02:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=osandov-com.20260707.gappssmtp.com; s=20260707; t=1796968973; x=1797573773; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sGcCbmSS8k1aZ/eRDZ70wQJ2tudweivXa/7Rt4DjjeU=;
        b=kBLEr/tCRq8KbrMf7Qg98SkODCr9cSzxJDULjUzod4WPT43wJcPsDrFc+Qgc3ZyyZn
         jISiEfcDy64Fzl/i/CMMWF1UOaneiHQUAlOx4oEYuy+u//mOU9ecKbHcKME5z6zv/AFS
         i2U0BoW/Rx24htXuB446OkTCZz9Xg1wzKAv9HoE5wQ9SQB+vg7qTmCNvgytLfMK8LHbQ
         qhparFtDYvjB6FTEWSmF7regSnX24PzWcOmNfbo8FN/qL7N0SZcN6DCWbj5eFD8kufDj
         qlK1tsD0HoMX4sEu7fUFLL4MOu1QpfBTNXg4ieEuplb5wZ/AZIq1LcBPq+llTqpAr313
         NcVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796968973; x=1797573773;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sGcCbmSS8k1aZ/eRDZ70wQJ2tudweivXa/7Rt4DjjeU=;
        b=yf01nOwxObLumGGGnvOedmx+gbSfr0YsmZzKW1J//P3wac4sxEqr4jhRmO9LMA/dGG
         ytMU+8QP6QpPUArjTLLTFxsgG9fQO0Kr+vpSOHn/k1Iji/LKyKx9GUsN4zbd0C+OLnr7
         CjsLSLvcjxdYIw+yxkn4k4Ta2tV6+Ew+pxTec4mmN5scVAYUVfaY1zd9QJLT/h6UyTIE
         ayXLTG05PBI9bftWqDEInfwODisjmJs0QS+YRPtMDmhQpmFTzaO+F66y8k7srsABQ+aa
         YCAex8z/Q+G7bpKml21Q0+UFz7TXSA38kzn6/Iqq91d6SjHpNhe7WgB1xVE5HwgpYImX
         Q+5A==
X-Forwarded-Encrypted: i=1; AL+hErHw9PEyC8HfLQ7kiTBVutsOuo9ZcjkXgKgOnrCgg7vV812JCsrNP0MLA8uNwvMa8hQSz2O7zhQowgtRlJw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhu3t6159cW43yWiMBZMfhEJ2ca7aEZvabJUvP5wHuz5Xg1bj3
	CAT6vNanZDNTemsb+9sql9HNC8phA3EcLks6bM4FO6u9+vGlNVrOZEEx6TZFK6OpR6A=
X-Gm-Gg: AZFdTZcDbAHDW45pliFUqCxwswOMd62ytso0C/iSeah90tOpAK0CF9JFH2IsIWRUFl9
	HSD7V9/PckF7qoEu9EWQPed5Huu0FHyIGZbfUZ+pSNMn7D6QNAfcwaOBzvs/aqfgGioqUa9Xpev
	w7WT9Oibmf/r8j/29H+WxgkBD2Fpv2KSKTt7NwnMy/yKUD0STxp+0XdFK3oZXgE9CYfXbKUaoSt
	wUtXyad8xmHD0NpqrwcO0yVT0tsg3irjqebq6mfICJBI+yftt7lUZMx8n2aqUEtF5rGI7hBLY+X
	jppWQh0RAJ4h6Pe3o0AlYUc+UxoS2/1M+YPaKwsL3PxUCH0hLYaoYS1iAxJCf6LmiRkh9Pt3Ff8
	E/33WJM5cOYYdkD5k8EISnwIOyWZhgDnfGvmy4PoW7Vyu4xXDks2iOLzRMt45Lg8WhITC5d9Yh6
	oTqKQ8nSw80499PNwqdyjegob29ldL7Hj7XLkYViOmb51Nz8d8hoplrsPhvCtk36x2Wg0eiqcqJ
	o7hrQ6qaaKHvlUjM6PNmHCC1/49Zcmc0bpVYofFrY7QvLmSxByGmlWFnBDn80h7FJMKQQ2VzzuF
	VrL/EZ03jEB7X0J7FdfDcqmDRgSU1tgdgfFH455xi7M89Izgxcv2V/EGhvYJjkdt+4nL8P8seU6
	amIEvkd+MRE4acsXT4DEJnGIAxMEoe2G+HqP4KzzBNi7Z9bTtedTNEnr4n+X7ag==
X-Received: by 2002:a17:90b:1c02:b0:3b3:cb03:8740 with SMTP id 98e67ed59e1d1-3b8ba9b66b2mr2177250a91.5.1796968973126;
        Thu, 10 Dec 2026 22:02:53 -0800 (PST)
Received: from os-N5J97HY9XQ.tail2dda0.ts.net (c-67-185-21-237.hsd1.wa.comcast.net. [67.185.21.237])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf08f04asm1659513a91.12.2026.12.10.22.02.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:02:52 -0800 (PST)
Date: Thu, 10 Dec 2026 22:02:51 -0800
From: Omar Sandoval <osandov@osandov.com>
To: Aveline Noir <jm5905938@gmail.com>
Cc: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Ackerley Tng <ackerleytng@google.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Zhao Li <enderaoelyther@gmail.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	linux-debuggers@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org, Michal Hocko <mhocko@suse.com>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>, Mike Rapoport <rppt@kernel.org>,
	sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev,
	Usama Arif <usama.arif@linux.dev>, ye.liu@linux.dev,
	Jinmeng Zhou <zhoujinmeng@bytedance.com>
Subject: Re: [PATCH v3] tools/mm: add a drgn script to show HugeTLB
 reservations
Message-ID: <axuSC88jPO60EwR1@os-N5J97HY9XQ.tail2dda0.ts.net>
References: <20261210-hugetlb-resv-drgn-v3-1-01d0c5d08766@gmail.com>
 <0b6577eb-f9cd-4494-8168-07252ad24c21@kernel.org>
 <179687823067.2.17019287329055344427.b4-reply@b4>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179687823067.2.17019287329055344427.b4-reply@b4>

On Thu, Dec 10, 2026 at 03:50:30PM +1100, Aveline Noir wrote:
> Hi Vlastimil,
> 
> On Wed, 09 Dec 2026 20:10:28 +0100 Vlastimil Babka (SUSE) wrote:
> 
> > The "below its minimum" part was a kernel bug, not a normal state, right?
> 
> Right.
> 
> > Will it be still useful in practice now that the bug has been fixed?
> 
> I think so. Even when the count is right, it might be still handy to be
> able to tell which file or private mapping is holding the reservation.
> 
> > Which I'd say makes it a better fit for drng contrib directory, as we
> > discussed on v1?
> 
> That's the part I'm still unsure about... If only a handful of HugeTLB
> developers would use it, IMHO maybe it won't be a good fit for drgn too.

The bar for drgn's contrib directory is "it is relevant to drgn" and "it
has a short comment describing what it is, plus the mandatory
copyright/license stuff". So the considerations about how widely
applicable a script is aren't necessary there.

Thanks,
Omar
