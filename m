Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868230;
	b=NLdPnAr9Egnc6qVxjbdXLx5LqFQ/ep3LKKX0g9/kp2ajMnuzE/beS76JJIgJgA9tSr3P
	 CnT82Y/LHr1e99dnKMuv+2lMlrVHB+A3d1KAvMHLOT75mPt9fINgkbk7Ole3SfqU/ZJKi
	 nQEDgqzLJUMD/DHkxZcS0CRLlEX0sT7Qgsuksqak752IbJbFtAhx+X7CyApPyAqKHa3Ux
	 KGwLNneAPuELypxm92Xru5vgx72ZcBEweNhxcRjrSDrP7MwDJRDOJqi+QBLT3vLIk5eaU
	 0tYDDnPKRyumXTroWgDZ42F9DJiB9tNEYoRBr0ww3A11CT3k6+MEXerSkaBgLgEQNug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Fl6edl/uxLL/9RgZjv60W+zI0nJwrZtEpyuz+vgVpu0=;
	b=EDUm5LKF2GtalYHKj5OeDAWJOFe+c2Oi58Iifdj2JBDcjwJL8eTvGypRjcCKWup9hHl0
	 PwQFeZ4ZaIfTbkNATnLwfT/uTVXfte1Sjw42sbqjQfVDL8gDv0vD+XzdXDLhS9dHx2893
	 w8oZZ9LZLjNvigm+IIlLdZz+GanG6TlfZbdEpMzVuSnFEz6EqONCKimgxPt3M+L1jrdY3
	 iX9OW9P26wV021HZXheGPnX4QQMEGJJDwWsJKzIrIiTIEmQNSpeBCbiS8eh51zN/bi8SN
	 /Xssk/tNRsqbTLb69yRx+ERebQ3z00b179znp+tHXp381FQWB/rxZDQhxelHZXCD18w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=ATxcLhNr;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2955606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:50:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2955606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=ATxcLhNr
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55ece5e9717so3179451cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:50:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797868229; x=1798473029; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Fl6edl/uxLL/9RgZjv60W+zI0nJwrZtEpyuz+vgVpu0=;
        b=ATxcLhNrrWjHlK3m+SJFp/VA416qFHSL9LBl7fokHS6e3sX0BVeRQ4+BYPCSMckbhr
         3FeRGy/LVktD9uZszZJ+n9f+22IC7Kd7oViAVdRL/s7h7xJGBvteVp1OVwl03QiVzmwh
         b2w6jvMxPZF4hUTjH/S8DR8AiMR6Gv8DFVRT+NmzmqUkgC5GnogoDsHmq1zZSYTfLnOp
         pGiNYwWLUtaQnRr/BTRma8U+QfEkXQBuKlbx2HzRrpx00Qwi+bVPwNzip0JZ2OLVLzks
         7Q3X8wnxGYrUiXCSI3vWcIyVM3nWPD33GEvsnMXv2ASD49JM7+AHqYqCJ7W2caTdl8sh
         2mIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797868229; x=1798473029;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fl6edl/uxLL/9RgZjv60W+zI0nJwrZtEpyuz+vgVpu0=;
        b=ga4HPR+nbL6t6lqLmldT9L/Kqg6qpDdO832cwIx4vkUxYIqUZotQ354cb88tisWGGt
         UYYfkk7WyV6pU7GK4IqJZFnjBNMcGvTXme0dre3PElYxTz0nHmsONbzcmK35saJTadTH
         Z+i5Ujy/XV6UCwSItVqMcfKVBzS1WrC7UAUs40f1m8VyW5nLByCDFPTVNwu2ymQbiZA4
         TfMYhFMzQi0BxDJaJFiYzzxoWDzdco9gBnJQrAZKa+XcLUh35gNo38htswNbP5l1oLjb
         ex19Hd7dJGWGLkppTOrNp16Ejha9ljviDekV79ghq5jc5jVRNRe9tBgZTVIklaoHj6a1
         Vgow==
X-Forwarded-Encrypted: i=1; AL+hErH2L8eaqHyYlTP3QfAAUvJarGTZnnQM7wWMfXna6Ies0FGC1qeEWY1ZLuQ+tfPjQYEs7kP8tw+XXocdgS0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG98qTJ89XypT0c9x9i+5IgA0E1285DMp9SrGK5dLySHFp6uefF
	xBEq7+G0vFsU1Tkz2g+Wv2Dii0V4854SDPAEz9Q5v5i3jZa55JBm36gz8R0b+n3Amdo=
X-Gm-Gg: AZFdTZfCFNm9IQFb8bj7HCdGG3fRVg+7y2mSK0aWrVOr/PZr0RW0Yq8xEjC1fnGMS/u
	d1pvlSqYzMxXy1dEPNX9Te/3JhbNgZ/MmKNp0snRO6Bg0m41KtT8KhyngEnbS2nn98j5kMvq2HP
	L1HKkBoBLZLl1wZ1NrrX00GivxEiU3Vgk54k/jCdgzv3gKvcTnl/oWwWC4fSyrKk5J5M0OZKasJ
	mNHHfFjBQ3DP50A4DiZc75mXr26Xfpx7oFAqqW4mEYgewamzGIOxlArCLI/Kyn8nyooMZxq+XF7
	6uOM/MORN8rLXRyXoYLZaw2a7sM7pa4/2IOhYuTlRVilA6VXekqszv6pznssIi1D6AeBvP7Piou
	nQvBwg6kvwTosD9M8T4YHsmXwkR9ICP8cq8HOkGSnJBfh157n9mjt33zNTgDK0ao5qs4qhss5r5
	dFV8E+Ut1/ox1+8vYTCv7KwxQM9Gljuc/1Iai7QUnqDT9q+16B9HDrHAnqVXaqmYvYlnIWMmSkq
	2LtZHhRbesiQjWSrzJ9ddyI8teZXPSRjFQpYvUive6kHkG0bqOgS2y6++7WTQieeWkbShqS3emD
	Cun5hGXV9KHicszO8+Ky6CT6UocsYBw1YLT6wNXaVDM+mhSA67Vco/18tBYCJqgCI1nZ61zG28+
	sa5+BHeUQTqj1rDIX04T7PSuzdW4kRdE=
X-Received: by 2002:ac8:5dce:0:b0:560:25c4:4b33 with SMTP id d75a77b69052e-5608c93c112mr7561631cf.8.1797868228765;
        Mon, 21 Dec 2026 07:50:28 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92495da04ecsm14887426d6.26.2026.12.21.07.50.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:50:28 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xffed-00000000hN1-2nAe;
	Mon, 21 Dec 2026 11:50:27 -0400
Date: Mon, 21 Dec 2026 11:50:27 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Mostafa Saleh <smostafa@google.com>
Cc: Pranjal Shrivastava <praan@google.com>, Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Daniel Mentz <danielmentz@google.com>,
	Samiullah Khawaja <skhawaja@google.com>,
	Logan Odell <loganodell@google.com>, iommu@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/5] iommupt: Introduce IO page table shrinker
Message-ID: <20261221155027.GC134039@ziepe.ca>
References: <20261001230219.818128-1-praan@google.com>
 <20261002150844.GC3481470@ziepe.ca>
 <asMuigioXmHZmjO2@google.com>
 <avG97sxE2NFZFtvE@google.com>
 <20261109145250.GO663069@ziepe.ca>
 <aw2Xw-YHULUaP3Iy@google.com>
 <20261209144939.GD1074888@ziepe.ca>
 <ayLrAJhj2ox9qvj3@google.com>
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
In-Reply-To: <ayLrAJhj2ox9qvj3@google.com>

On Wed, Dec 16, 2026 at 07:48:16PM +0000, Mostafa Saleh wrote:
> On Wed, Dec 09, 2026 at 10:49:39AM -0400, Jason Gunthorpe wrote:
> > On Mon, Nov 30, 2026 at 03:35:31PM +0000, Pranjal Shrivastava wrote:
> > > On Mon, Nov 09, 2026 at 10:52:50AM -0400, Jason Gunthorpe wrote:
> > > > On Mon, Nov 09, 2026 at 12:34:54PM +0000, Mostafa Saleh wrote:
> > > > 
> > > > > I believe there is a value in supporting other users beyond IOMMUFD/VFIO
> > > > > (eg. DMA domains) or even outside of iommupt, I haven't investigated this,
> > > > > but it's worth looking into either integrating the "iommupt clean(gap)"
> > > > > idea in the IOVA allocator or more generally rely on refcounting +
> > > > > shrinker (or other method).
> > > > 
> > > > The main point is to avoid the refcounting because that is going to be a
> > > > perf negative for everyone..
> > > > 
> > > 
> > > IIUC, we are also wanting to avoid refcounting for observability, right?
> > 
> > Yes, I think we can lock and count just fine for that purpose. A new
> > iommufd ioctl to query what is under an IOVA range would be
> > appropriate.
> > 
> > We don't need to maintain live counters, IMHO.
> > 
> 
> I have been thinking about the way forward for the reclaim part for the
> DMA(or IOMMU) API case as it is important for mobile, and locking +
> IOCTLs wouldn't be re-used easily in that case.
> 
> So the path forward can be either:
> 1) Add a generic iommu_clean() helper, that can be called from the
>    IOVA allocator (while trying to avoid the fast path free_iova_fast()) or
>    unmanaged domains can do it themselves handling the locking.

This is what I was thinking, dma-iommu.c can lock its tree and clean
it the same way as iommufd can, it just keeps the locking of the
table in the caller which follows the general design of the
iommu_domain ops.

If the clean op is callable in an atomic context it should be pretty
easy to implement, though you need an algorithm to locate the gaps.

> And do we want to tie those together in one series or split them to
> not block the IOMMUFD work, (maybe we need to make one depend on the
> other)?

I would not try to do dma-iommu.c at the same time. Introduce things
in a way you can do it later

Jason
