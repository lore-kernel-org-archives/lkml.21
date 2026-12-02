Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238493;
	b=Ct5jRq+2yuzEYWaei8RngOtvOP22KQZ0322g/Ye8rANfKBZmYUdHoVDtQICwcZEGbQFA
	 z2MU5HRBQ+jI9m2ljOgvy//Mv/R4+FlVbHx4cLEl98MjlAEk6YOnJwwEQalztjV4AgMxB
	 3gYs4zBVwbEN7tBnNh5FHuiTnwpiRzD57kt75XiAsxWceAc6NIHCh0VnYyh0AmO+Ac8LH
	 Jac6KPNWhNqmdLT4IdnVI51oMLRCN5mrk8uhTuIcc9Gpe9p/6RrYKQengA9bMHtz+l7zy
	 /LB4yqT+NXn/fPYsjtwk4oxYKvJClWCnmPPQQT/8TVmA5Fw4cm9iddGXMEz27UiQuVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=0hmDxe+a4HWCEGn27L7lCI6H5Wuc7edq8Cp6KM/fwi0=;
	b=5YhViqyBG2gYotJqGEvPJVmnNQgSOeKbYARvAjEyTk0z+blrrBRB34KCE8KaZd0ihs3y
	 MT8Ym4VAbxWXFdisTdamJuIR0kvhsGDRhE7f1F7yr/xQ5tVwbEJnsX6w/D8Tzu4MxkBwO
	 eyvR9aiygK5RuRxC8ZnH10EefebFkdgSa0UYi1tNfhpFgsRybrhuij0gmDoc4/YMFNiih
	 QJQZCUkNfbUMbF44OPz0bzgCMQe1TU67pYLUBbutkUB4JhIUrGFfWZkJNfilQUHjv6xGx
	 WR3z+k2t1083Dd1qDu2pfYXckp07mWuT6hyAukvqyOmm7FF15852aXKJvd+zDiyGFmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WhydauIQ;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 937BE606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 19:08:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 937BE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WhydauIQ
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1ae7fc5681dso648c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 11:08:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796238492; x=1796843292; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0hmDxe+a4HWCEGn27L7lCI6H5Wuc7edq8Cp6KM/fwi0=;
        b=WhydauIQ5IVD54PZMk+v8VRcEHL1I/8SrmJMs5MCCIOHOUc7XIy+XfrhtbiNnhTg3c
         GjWnaeMAjHzDsViY/2rCIxnJqvwYP3mxLxuc1hcrvOYyQRXLXOLBCWkoo3EvQEKbfKu6
         hW1hVdu4/HiPSY4csR5eqKR6A/1laDkoZO/DOx5wkdSprWOGxGc8xupMHgCjQIU8Px2d
         C2yuKUKY59+bmi981GzEvMBf/9Wj1GcJPOOiAjvKlKw7nFF9IuHY/4NJV5Y2hVwuo7II
         4CEr79Cv6jYX5HYURHYHsAqsmxT9XOtjTyBm9+/JuENTDxRpjJxg6EmGC5Esg6WIjtYM
         vvMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796238492; x=1796843292;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0hmDxe+a4HWCEGn27L7lCI6H5Wuc7edq8Cp6KM/fwi0=;
        b=p/kLR8oC2U4L4OJCCBfe2t0PYYBkGQLbYu5Kf5H+932JZPyRRbB7KRu7v6ZtD6mOHm
         ElvPP4A6nZ8ATviJ4zFFcxHPjVu7L8I4tRxsVpiUXUvHozGaLSyrO0hhLhDm7bKVhwyR
         RzoJJnLM/jyhV0uOU0s59EkJDk11Uy5O30FerVeb4xepbaJNjWFC/9+cAt59e2lX1wEh
         kHhHncd14Z2I4+KF3R6MbMTgHKtu2o44EybqFoTvP/8sxC0xr4L92uKQ5N6hiYhSfNgV
         sKrEOVe44UfXexZP3yZdqubP9T0yfG+kxh0S4g9NLiJGHMI33wtX9j6Xmm3Y8ctmpvDc
         RwKg==
X-Forwarded-Encrypted: i=1; AL+hErHKRtaRoLaDVyPSn+zZrZHKSDNQPBUAn+bFJcsfEUTa1jsaLB7YjwVgsKlYcEDmW1QqA6JZMLaMnwI7uQo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9aYZT4kbRao8mdC0Qiyje69N045yNDIlR8qyhSupgHv7rVmxHv
	eERGAa8tf4BUQuCjtK/wJqkblCve0iYn945Z0UFL0dsDITPIHD5rtbfGp394JfJ8cw==
X-Gm-Gg: AZFdTZdZgdZ5gevPchQ8Fgkpf05DABy4vcR4j1NgpocN2Qy085TUHPeMWUj2aMDQJAk
	wc+efScc14/dPdiDwGyCP/xG+OukL3tSU6W2rQVgA6QyA4ed6ha5uia4yfvvZGW0pvzHDls6RiK
	d2jp52vVB5C2jdCC/7rtigbMjWz/6eH1aFjpqcZe/QmUfccRQgvk+F5oOusiHJ53Jg8yrW3TG96
	LKRg89JZE9grxueqjQDdf9FukHiIU8ZOjJGX0D8zHUyYvuSSegDEgVWNPw3vM+c8Rpe4StLuS/Q
	2UFxY4M1UfDcyy4T8fx+DV4x60tv4ttTKFiwR9PjtPFR2YTFtAoNosMJKZCWRgpz7hkg7jixDRt
	guES1t0q4LCww3z1OVLigVwq1FDN611lEt4WB2f8dTqeAhVJjB37R5sak/SGwiERKeIDApuE+Ib
	iFIuhcjRTVDYm7UuZhdL3bh9PxM5xVvNgfh3iojyyMqD540WVX0W94IGGxWavJWoQSNpQBEtBgH
	rHwic3iabWrop469lrXrfg1HZ89I7LZ5UR0l7SBJnqyLkjfchYl32HXk6+7YM3ai6JZMzatWYOu
	ReJIiqz3lp424rq9Klnm2O+XVAPM1nq1IlzXxqrgq4f44DnS0e4vo88SNWdGD8MoQuw=
X-Received: by 2002:a05:701b:221c:b0:15e:608d:75f8 with SMTP id a92af1059eb24-1b5ce3e1e21mr29234c88.3.1796238490763;
        Wed, 02 Dec 2026 11:08:10 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm207906509eec.3.2026.12.02.11.08.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:08:10 -0800 (PST)
Date: Wed, 2 Dec 2026 19:08:02 +0000
From: Pranjal Shrivastava <praan@google.com>
To: Samiullah Khawaja <skhawaja@google.com>
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
	Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	David Woodhouse <dwmw2@infradead.org>,
	Ankit Soni <Ankit.Soni@amd.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Alex Williamson <alex@shazbot.org>, Shuah Khan <shuah@kernel.org>,
	iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org, Pratyush Yadav <pratyush@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	David Matlack <dmatlack@google.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Vipin Sharma <vipinsh@google.com>,
	Nicolin Chen <nicolinc@nvidia.com>, John Starks <dev@jstarks.net>
Subject: Re: [PATCH v8 04/18] iommupt: Implement preserve/unpreserve/restore
 callbacks
Message-ID: <axBsknxoYx0KMLuG@google.com>
References: <20261123044949.3610702-1-skhawaja@google.com>
 <20261123044949.3610702-5-skhawaja@google.com>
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
In-Reply-To: <20261123044949.3610702-5-skhawaja@google.com>

On Mon, Nov 23, 2026 at 04:49:35AM +0000, Samiullah Khawaja wrote:
> Add iommupt ops for preservation, unpreservation and restoration of iommu
> page tables for liveupdate. Use the existing page walker to preserve the
> ioptdesc of the top_table and the lower tables.
> 
> Preserve top_level, VASZ and FEAT Sign Extended to restore the domain in
> the next kernel. On restore, the domain has only the preserved features
> enabled and all the other features are zeroed. This is ok since the
> restored domain is made immutable and can only be freed. A kunit test is
> added to verify that the IOMMU domain free can be done with trimmed
> features.
> 
> Signed-off-by: Samiullah Khawaja <skhawaja@google.com>
> Reviewed-by: Lu Baolu <baolu.lu@linux.intel.com>
> Reviewed-by: Ankit Soni <Ankit.Soni@amd.com>

Reviewed-by: Pranjal Shrivastava <praan@google.com>

Thanks,
Praan
