Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450504;
	b=d7d+4unt8v2gUycwBh/9xYrUHhcxovX+krN7nvrs3o+apEGF4if7MiIV1ZMJoICYOO0C
	 BiUjEHywOSAS2E5FLWDBwvbeGLK4172ix4yoFU637Ap7f/1DB/I9pGJlJdzPGHCmmVztT
	 +UaWDn8QiIHdRfL+p95F1/VtbGD2pVuefPZSzVd4dVvfkjsSBvD0v8nMtSU4P+OFE+iOI
	 w+mYiebE/9fbDjABMBZcf938kOi4HIQGnQ6xQaAFCC350idz1W0bh/rhiMN0LB8j+0tsw
	 cm3h1SHR4sx2Zfo55xFepjI4gqFyOxKbC1SKDlSBCz1iK2eIK51GXmhAG6QESaeQ11Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ErKe0OLMt2vbyr1lqqa9myZQp+bUyVHIyT8R2iIldtk=;
	b=R6JVWtmZ61UUPZhpmWhpHpjADOhWa6BAckFaRKgVVt35hpcCX45nohJ7w60GZ39yrYLA
	 1DSUdh7RX4hCR3tM5yxpCChl6/6LrAgoTY8rqgiLCvx+g4ftXYJE4MhjWNzUnHKXiNpgF
	 hCaIep2gkjq40QP8Ln9h+2EU2PlDBPtf/mkL8q5uKJwDwgPvCpnTgisChYb44B1A5lAfI
	 G9fwnywBWHZqz2oSXlOlODVl+qFMwnzyZZvj89ymzsmrxzR29vLmcVMFMDcwXxm3v6aAA
	 47L7fPAdOajBJS27OULwyJg8S3ykyoWuDuHTZwU7ZuSOAwV7n1RU073ptpofsib7FuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="ahLgI/ue";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16008606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16008606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ahLgI/ue
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1e18e2faso6225e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797450502; x=1798055302; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ErKe0OLMt2vbyr1lqqa9myZQp+bUyVHIyT8R2iIldtk=;
        b=ahLgI/ueBSKnxpnkuKm0YdDZ+KY8BQWEdUoZy6LCq0l+ARAWBZhBi8nOei305ejbf7
         63HsGX5aLEwqvO1vgyxEqomkSh2PdsoeIjhCqX7XbhFUvH17+6m3oRp64P91FayVIgvU
         OFyZCrMsaM1qbcJtGCxX8qLYtsCJ+7dd14RuIdHKre9o1ORiQRXXfG9R4bPT3S03TXlC
         rUp8qe/lK4ZzvpbJ45fbmG/Eln2QmzGJ/3W5R1gPni+UgY4oZ5q9OSjGFBr1rXIKZUkH
         xOCvtjVU6ycgiw86fpW6hzUC5Nky6dutDj9Un2QstBmEAti513VMoVO7iAHKhphTzX5g
         UTng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797450502; x=1798055302;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ErKe0OLMt2vbyr1lqqa9myZQp+bUyVHIyT8R2iIldtk=;
        b=Qg7r85KekHpWWlRXYZaHMr9suy6UEci7CdSzXDI2vFcOy6ANz6ZcHHmWu2sUrmaOgX
         0nNAml8yO/jrOqjWieyh4y7dgm7NlzF76P/tbqwTYQKCRScs2/Q+JPr/0JGNKfHqep0m
         03OazS2DgqoyRKkXEDNaj7S4vzBGbELcSmzdXXVpLBoOhaRLPvTXTzZbiKsRTEgdYpMI
         EdWh+Mj986ypMJVJ5syjwz8jjJDcbEo5Zd5AoP/CHMdX0dcipaCuIEMLOKuU4egPr3Db
         cEZlejmc7tgj5dKQR9o8lx3Ni+gpg2MT8JTo4XP3/Wq1kT2iU6dxhny/QlLELBmV2Bp7
         xDhg==
X-Forwarded-Encrypted: i=1; AL+hErFuuntHQoUbIXuTXAty2Bu0C7yjoCDugC/jO7wVRsS02y9hd6Sgn7pZI22XclESQcB0qiTqIYazdHyF4/A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPO6XMvCW3ribVXby3j5O6CGPZduZA5E4V6svtOjU54islOcSL
	i0vCENWxkb9n64rLHHKgB5cHzYQD3EbtEgmIA9qrpQpaTkoXwI9CFPiGd6ExNlnEyg==
X-Gm-Gg: AZFdTZdMI2z3wSyB88k45o9Hm5SjR8TR3EM+aC1nH+C+wWaJZRJbnPPqvk2Y6g1pdOe
	nFx/UaDode7HD3pruSRnuoaPva7QzZpmcBXLI5gbdVGc0So6ZeYoKiPElEgfhatZ6NDQ0dNodqz
	NNUV8EQUxuUc2Y/VAJhtH9h8M08M5187bhdTYx+Ilk8AH+k4sPacypl1stsDzs/TYZf5kO3cEXn
	mYWm93QCH7ednUjMgu5xmekS2/J1ovEoY7dQ59feh2AxobafFypZ5FvKQUmItK2dd6aayJzhf92
	9HuK98FPzyN1kbk1Nm5SyyDpmMWxCKQqR4N8jqwWFGhIv3chAxJ+NYJo4UwV++/O5KSRfY2UUAj
	cne+eFabplM/vWht+6XQ1pI3G7U6GL1BL09/I8R3O8ACq+IVYovhecVbYRclfT8dYN5tPXxlTD5
	JTn8Xo58GkK1bglfPG8MJK7eZv5Z4GcYY8/Q7aYmjgrAFPvgtWEWikXdmiweIECh34cFfS+cC/V
	kf+KYtM9HYBvk+n+X1BOplPAXUdbKJUE87a2zGaXmmckJiQ0NpbKvusb4/tARlDlbyGHAVvpiRN
	zVVvVv7y3FwkzW9HuosECG6YEW3l4Hr1faPnoRKfC49YuplWVmXH9HcZN+4CleEqG8t0S5NnZzd
	vhcDxq5tcgLrRq+oa
X-Received: by 2002:a05:600c:3e15:b0:4bd:7fd6:e242 with SMTP id 5b1f17b1804b1-4bd9a1ffa37mr39735e9.13.1797450501826;
        Wed, 16 Dec 2026 11:48:21 -0800 (PST)
Received: from google.com (250.192.189.35.bc.googleusercontent.com. [35.189.192.250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd934852a2sm37222885e9.2.2026.12.16.11.48.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:48:21 -0800 (PST)
Date: Wed, 16 Dec 2026 19:48:16 +0000
From: Mostafa Saleh <smostafa@google.com>
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Pranjal Shrivastava <praan@google.com>, Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Daniel Mentz <danielmentz@google.com>,
	Samiullah Khawaja <skhawaja@google.com>,
	Logan Odell <loganodell@google.com>, iommu@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/5] iommupt: Introduce IO page table shrinker
Message-ID: <ayLrAJhj2ox9qvj3@google.com>
References: <20261001230219.818128-1-praan@google.com>
 <20261002150844.GC3481470@ziepe.ca>
 <asMuigioXmHZmjO2@google.com>
 <avG97sxE2NFZFtvE@google.com>
 <20261109145250.GO663069@ziepe.ca>
 <aw2Xw-YHULUaP3Iy@google.com>
 <20261209144939.GD1074888@ziepe.ca>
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
In-Reply-To: <20261209144939.GD1074888@ziepe.ca>

On Wed, Dec 09, 2026 at 10:49:39AM -0400, Jason Gunthorpe wrote:
> On Mon, Nov 30, 2026 at 03:35:31PM +0000, Pranjal Shrivastava wrote:
> > On Mon, Nov 09, 2026 at 10:52:50AM -0400, Jason Gunthorpe wrote:
> > > On Mon, Nov 09, 2026 at 12:34:54PM +0000, Mostafa Saleh wrote:
> > > 
> > > > I believe there is a value in supporting other users beyond IOMMUFD/VFIO
> > > > (eg. DMA domains) or even outside of iommupt, I haven't investigated this,
> > > > but it's worth looking into either integrating the "iommupt clean(gap)"
> > > > idea in the IOVA allocator or more generally rely on refcounting +
> > > > shrinker (or other method).
> > > 
> > > The main point is to avoid the refcounting because that is going to be a
> > > perf negative for everyone..
> > > 
> > 
> > IIUC, we are also wanting to avoid refcounting for observability, right?
> 
> Yes, I think we can lock and count just fine for that purpose. A new
> iommufd ioctl to query what is under an IOVA range would be
> appropriate.
> 
> We don't need to maintain live counters, IMHO.
> 

I have been thinking about the way forward for the reclaim part for the
DMA(or IOMMU) API case as it is important for mobile, and locking +
IOCTLs wouldn't be re-used easily in that case.

So the path forward can be either:
1) Add a generic iommu_clean() helper, that can be called from the
   IOVA allocator (while trying to avoid the fast path free_iova_fast()) or
   unmanaged domains can do it themselves handling the locking.

2) Look more into refcounting, that can be gated by config/cmdline
   and/or certain DOMAIN types?

Jason, does any of those approaches make sense to start digging into?

And do we want to tie those together in one series or split them to
not block the IOMMUFD work, (maybe we need to make one depend on the
other)?

And who would look into the initial design for the DMA part?

I believe Daniel (in CC) also is looking into this at the moment.

Thanks,
Mostafa

> Jason
