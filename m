Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827782;
	b=JOYfFsj0+Mc2r22nE/f7PkC2Zy1PEiY7Ra1TPX2/6vfB4kSQxNhtwrD7yVrlrhsG7VxT
	 yKyVzXuYclT9qnYM4cG2DjhVxVSNENksPXbWIEqubMILgaaGEkVeoefSMumHv5W1zSa1x
	 uXePU7n4/rY4vhtoeafn3T/YOIwS0dygbYtGcZJxcheZX8Z+j25jIASBeEpJ0LrOI7/+W
	 gKatL+FKTrWLp28wAsblat0LDV9Jj7c5n6bb/ZNTsjFanSnEajBNjpErD9TiRTAhgzoKt
	 GXvd9/idCVvVoVAtuCNX/gK10jVor1X9jZXMZlidlcnACEIuF+bcmBYOLOeMtNSjIpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=V2cnjaWcxYm6KG2QlZT7fFHWDO/aT1cW6tBqZ9dqrC4=;
	b=Qt3gLp/BZtHrTzu88Za/9ImGDw70YWuB96/7lEv4Xbr1mjPXRr51V3qn+9ZL8qKk72Cw
	 MFUmZzwDhZNYlwE/pqjrmyRXyK10bUOCDuz9uVmOQ8qqiuMGu0sTR9ph3Lox+tV0/PLvg
	 k/FmPOqvzNPdZiprYAa6c5Woi+Xx1NCRg+4oa5tTT/VsKfkGNuuu8Zx7CeepEUhehxRWE
	 lS981wvoZcUHBzYWjbv9WBCfiHgpI/m6Mr2JrTUHZq5j+rT0RDid9lQgdOy8MZzzp/M1L
	 Z7xRy5Ar1YWREUPmPyePtVvw5WkDqrxGAYXT0/29pOYLkjWf4u9+mHMmmRCAzFTFVnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=UcO7ohqj;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 383A0606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:49:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 383A0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=UcO7ohqj
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55e5a699464so10054181cf.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:49:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796827781; x=1797432581; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V2cnjaWcxYm6KG2QlZT7fFHWDO/aT1cW6tBqZ9dqrC4=;
        b=UcO7ohqjPK+h+9HED3txEi1DuKmGWh8aZJhNRSAhk438pAEy/d+gd8awEDc/Y1HBOB
         TxBfycN3liKRmNJNlMEDEwlc9UhW8mwNgVvbB3CTWz/dkj7a3fAxryd68WgehiA+8h31
         A0ahWXLNBybmF1+CUoV4qsBqlJXXI1tSsFSJZq35ARJ+GkQoFO5eRWKjibS4c4czSuw8
         Vtxj+q5aSZ+vxwWmeuzLZOdq3pZ0vX5d4PtjdgBxWThxCcGZaE058YDXe324dTw3dBF4
         5tkeu7uSGBUndg0odpIocZ9bFaGrO/fGQaWH3TQm5UpS4MLZszsGuMUnAPhncV/ml/Vd
         bZtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827781; x=1797432581;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V2cnjaWcxYm6KG2QlZT7fFHWDO/aT1cW6tBqZ9dqrC4=;
        b=iXD2Yl9mm0tU+mgia1p+JJp8F4rTHTemQOJQgdwTW2RV0/XAvxLthZCHxB9o5ZPcMA
         bTKmRuqs4sf7p8ziU2q3oJIlpZ77XfdkuIdpQ+D6677e4g2KdyvsAU/u0ajZRAbMuUwP
         wt9ijG/6mi/Xw+xPPQbINTeLkvOrCt/rihKDt8g5Orwq7kEls7olF0k9v86htdIvLGmG
         JLeTn7suWNz1zQ1qibpZbqipmd84xlEB6tewik8WawQZpXqiwlobIAUlQtU8cugV0dyk
         qzs9Pt8HhnJbK0jf7kodKsSCKcpczZDtX0ZNJAthXHOT3tq5tSK+yPFATNQUeGhmtJTc
         KyTQ==
X-Forwarded-Encrypted: i=1; AL+hErHg0xPLAJ01oHx51A2q7x+Dk7hL2VycXXeUkYan3c2oHfdkdbpuAkFkEyOwsdXU06AEca1LlPHluNK/EKQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9pniYa3ujFWJoH/P7U89lfDTstjqWKaNCy0rQB+ht2ek4lt/P0
	9h4qk9uk7PYMq+hsM/iyqexl/Qq3QvO1taCah4ZhiXc1LucleeqpGt0nzOn1GueJEYE=
X-Gm-Gg: AZFdTZcE1eFMdjtqwjfn1YyUjSFelcf/BSFMBY+DZaXpRiZeCLmoJ5Mq/bacegbkYIB
	7MxZydAgKmG7GUnn4CQ6THlRLsYbm1+0nH7+amkNzk2anC/4qqv3HjJTRNi+sqjSicYVDEO31WU
	pRXLwEJRPYRcwQaYNTtb44U6OU5mRxfsk4XtnYPWZIRKtQD7iFFA1wdXbyA4VGF2YfVya7CDCU+
	jM/PjLgjiQMY4j2XgEArl4d+gv10FJn76B+FxO5YUVD5zyAqNbtam3+cEGVWGYUathGYiwUJw3n
	qrhgkx+JqyE+mBarc0BJwvjXCdp0jlRJnLcBy14LgUlfc/Yhvvm7GAsbQbRGbcU0slQuxDfVhgx
	kySfhPzf2JXW1081Hfn4YKIUReVDdYhdHqNaGRNUggCoWrPpLTxyJmm+RyGtqWYx5x0FNMMce1E
	49vP2/U1ybjhDxeklQRlAPtwVVw6ToeJmrbBQtiOxdt3Z3SNaG083CVeINi+3rCNorA4KeKJ3cN
	uHWxXCjbVzhf3DOeJg8TiuUJMRg0iTECqM29Iwbm77+SVhuC8xb22dYqfaaTFsEu3Cm7WbHhNYp
	FCITlmgQ/jXCaHW7NlmNNcPzCOZrxSiUGvr2/nCD3kl0btytJl9RLNZVzC1d3U8uUIBP70Ui7Ao
	GlG3YjIKd
X-Received: by 2002:ac8:5d4d:0:b0:55d:bcec:fd23 with SMTP id d75a77b69052e-55e7d93f207mr40535451cf.10.1796827780990;
        Wed, 09 Dec 2026 06:49:40 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c4a1a34sm22899731cf.24.2026.12.09.06.49.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:49:40 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbIzD-000000074Sd-20Yf;
	Wed, 09 Dec 2026 10:49:39 -0400
Date: Wed, 9 Dec 2026 10:49:39 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Pranjal Shrivastava <praan@google.com>
Cc: Mostafa Saleh <smostafa@google.com>, Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Daniel Mentz <danielmentz@google.com>,
	Samiullah Khawaja <skhawaja@google.com>,
	Logan Odell <loganodell@google.com>, iommu@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/5] iommupt: Introduce IO page table shrinker
Message-ID: <20261209144939.GD1074888@ziepe.ca>
References: <20261001230219.818128-1-praan@google.com>
 <20261002150844.GC3481470@ziepe.ca>
 <asMuigioXmHZmjO2@google.com>
 <avG97sxE2NFZFtvE@google.com>
 <20261109145250.GO663069@ziepe.ca>
 <aw2Xw-YHULUaP3Iy@google.com>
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
In-Reply-To: <aw2Xw-YHULUaP3Iy@google.com>

On Mon, Nov 30, 2026 at 03:35:31PM +0000, Pranjal Shrivastava wrote:
> On Mon, Nov 09, 2026 at 10:52:50AM -0400, Jason Gunthorpe wrote:
> > On Mon, Nov 09, 2026 at 12:34:54PM +0000, Mostafa Saleh wrote:
> > 
> > > I believe there is a value in supporting other users beyond IOMMUFD/VFIO
> > > (eg. DMA domains) or even outside of iommupt, I haven't investigated this,
> > > but it's worth looking into either integrating the "iommupt clean(gap)"
> > > idea in the IOVA allocator or more generally rely on refcounting +
> > > shrinker (or other method).
> > 
> > The main point is to avoid the refcounting because that is going to be a
> > perf negative for everyone..
> > 
> 
> IIUC, we are also wanting to avoid refcounting for observability, right?

Yes, I think we can lock and count just fine for that purpose. A new
iommufd ioctl to query what is under an IOVA range would be
appropriate.

We don't need to maintain live counters, IMHO.

Jason
