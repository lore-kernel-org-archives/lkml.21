Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389211;
	b=gVX6nOH7R8LFhTN7SnmEA1uQSYHMxtiebSJVs+G3dL+VOdaNT3WjXk19vUIqYLukJIqq
	 2k1GsbHtsQjZBdcfLnSwAO+nwbZ0dstKpVYwkkA2BdI6ocRqX8+Eggaq3l1GG7j8+JGoU
	 ikgn6RtSvRWEMF5RsJGt9hAIT8/uWXVyRhws5/LLrP5uP0Q3PLKnp/1hYA+nsvSOMww2Y
	 2mVppW1H5BTF8dbdS/FcrWU0vCLURZUNdRItw5Vcyi/sX1xPZ+C1ILArRXqgLQMFdZP6+
	 mi5QfaQmlNGrb3yzJLzQ9es2npcrGeC1vGoYSbyQ3oU/p24rku7vn5rpvEbvPu5+JJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=J9yIobABxybaDA0tbm7o4X5wztbwv4p/JcnrWQh58Dk=;
	b=gTBeSj1QgLk1B5NwoBQnzz8hFRCpdZKICAgD7jz/ZfCUe/KN3OTlRx6V5gcmNflPxH+U
	 YvmFtCQtqoqkYLwUISSrmHxLq6csvXs5B7LNDnS7vUrzOTvoxvG/3NrgMoQCF1mlSxohu
	 RKpzl46uMwQh1viu24DLClnPwGm9zaJCiVSPJpPNrnoTZ4uNQgGzIS5+9TwpBFb48aVwf
	 w90EMGDkRgW5LJJb4rObMZmuPFaJhfNkNPX96WTh4ZTlo42PLbKf4O4/QgyVUg0NGLngb
	 Sbt1JyRKTeUmwuS7mI1SmYGvSRlskE9Qf9uYlRVXhIRgy5AhIMDyXDlzYewIHjv1ueQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=DpVwrkaD;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F2F2606A332
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 13:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F2F2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=DpVwrkaD
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so943108c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 05:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796389210; x=1796994010; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J9yIobABxybaDA0tbm7o4X5wztbwv4p/JcnrWQh58Dk=;
        b=DpVwrkaD1xrolk+S4OTQTOJSjpiLCpM5go/SEyzpYG+RKPWGEaZOa5EUtKHEkhfQTD
         z7XMju1sV6ibjdaX4uhJhJq1OUJek9RN7g52h0BPjy3MvoiwiTdhZrfFV3i4XDArAX7T
         6MYfRLaaucuBpHwVsVOEnkotO5OKb4kEgvh3musAey/vh5GeEq1hDRZy1zMG4imRozPi
         A7bfmTXAFTS0xtnEcZBwHwNdbHamef9dqncv6yCkB9UGRMV6W/y0zTZj3uXOzxR3nBUy
         8wn0z49oEJm9+/4i79i/4GChj3szTAGKSd6AnW4N/O4jM7Xh479vzMQHMm7IhKqba8kJ
         AMKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796389210; x=1796994010;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J9yIobABxybaDA0tbm7o4X5wztbwv4p/JcnrWQh58Dk=;
        b=AkvDaoL7lMGLyYPm0l06P9lIvL3nsRhitarKQZmiiOvA+0jLmd6uCdW3HoH0afS1O4
         5uRXMUpA7dbH4nBSx+0Ld1pMwN9dQ/T7k5t9J2W0htjKwrHkC/MtOHE8+ixS8zzWwI7p
         IV+NG6SbekITFhLXSmczhgdfby/vy9NyhTrtFitu/CQ65Qs7yoz4778IjxMPcpOeAdqa
         LrGY/WLkZSM8DbuRUvKCnE/mh4ZMYwuDHcZEs05U6TCYnKs6K7NvAcD2QLfrMN8r7/mi
         SCTzsmwkz4ecGUw76zltojKexzQmv/F+opOpnOBBoAx/aXqt4S8MIzesqbAhdm3cMHYN
         jzYA==
X-Forwarded-Encrypted: i=1; AL+hErGHj3S7fmYNgy4mszp4nHiPllOzxLKECdgaeaYmkhfXfuR8CIBsYiBz98OFFl7Q85SoJ/uQR/X3t49SH7Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z+q8zERUKZOAP0cr7wVd8ZzXskOJDxpItUx51UzjYNRygg/hDCo
	wiP6+ij63B3uVsIfk4uuXKp6m8w188+/Ps7J8UzIpUgDwRfmbOjYZmBN8HbGcYP3lf8=
X-Gm-Gg: AZFdTZeyHWKoIhUoUBxN44FlU6KOBXWdV48s22ToEOJh2b9RBFaFhdUQ8eaArP5Mteo
	DBAP6uacfqhE+i9vI2Rspjb5YeB65Jk3HAry/C3dzUr33HCcTFwdmKII6ciMBxLfPZ0PXKg4jlA
	DfdlJbnTmtb5dgN3HRKgcuV/5n58+JUS3F4N6jC9r7LHTXmfwMD1qMf811uha1uU8NJrSwLbSrj
	NKEWw9U5WXg5RMAS5GKRnpRQ5fgbyt8wIGB9AH1VD8jmKk3vLXTbJgTQlK6KJa/ZcTyz/3cPxGV
	3HkXbpD0+QbQ415D/RQTu/wm0pZbGdKloKpg1hKYTjWIxB7kKfrSMNEgK9vWSSXzs3TsY8U9yc5
	bN8FtcT9YuL/w83qBjXJcy1w6fgcWCqK0t+Z5UO1usQkGdJDPL+FgD/ozdjDj3JS4nyUiYqZ2FU
	Dq8lQi3wI3Fgxp5kSOvEhrNv7WWyz4Yw/2HATE1HugGdai8fVW7HojbnL8PbymI7579qxyrJA7j
	uRkGLxwWzZ5Ix23B97Ad5pfSoenOFdFDSUjeXKztYwIXvHwaBkZkRQm2bfFh3n5gYQ3CcrcobRM
	xDw=
X-Received: by 2002:a05:7023:e4b:10b0:1b5:25e:958d with SMTP id a92af1059eb24-1b5d705e2d9mr1965389c88.5.1796389209725;
        Fri, 04 Dec 2026 05:00:09 -0800 (PST)
Received: from ziepe.ca ([140.209.225.78])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm9263297eec.14.2026.12.04.05.00.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:00:09 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xZStU-00000009FGT-0Sit;
	Fri, 04 Dec 2026 09:00:08 -0400
Date: Fri, 4 Dec 2026 09:00:08 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Alistair Popple <apopple@nvidia.com>
Cc: Dave Airlie <airlied@gmail.com>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Thomas =?utf-8?Q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Simona Vetter <simona.vetter@ffwll.ch>,
	Matthew Brost <matthew.brost@intel.com>,
	Vivek Kasireddy <vivek.kasireddy@intel.com>,
	Dongwon Kim <dongwon.kim@intel.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Xu Yilun <yilun.xu@linux.intel.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Baolu Lu <baolu.lu@linux.intel.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org, amd-gfx@lists.freedesktop.org,
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
	linux-rdma@vger.kernel.org, iommu@lists.linux.dev,
	Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	linux-nvme@lists.infradead.org,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Mina Almasry <almasrymina@google.com>, netdev@vger.kernel.org,
	Alexey Kardashevskiy <aik@amd.com>, zhipingz@meta.com,
	treding@nvidia.com, jhubbard@nvidia.com, chaitanyak@nvidia.com,
	Leon Romanovsky <leon@kernel.org>
Subject: Re: [PATCH v3 03/24] dma-buf: Add the SGT DMA mapping type
Message-ID: <20261204130008.GH1074888@ziepe.ca>
References: <aw5yDFk2u_bzMZD8@nvdebian.thelocal>
 <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
 <20261202013043.GC351887@ziepe.ca>
 <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>
 <aw-FM7FiJvl3R0El@nvdebian.thelocal>
 <CAPM=9tx41X+t4u1xPM6Z_EYg0DBRYXLB0Z5sZdi0LRPx1HMTCQ@mail.gmail.com>
 <axEBLdsRSxIauygL@nvdebian.thelocal>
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
In-Reply-To: <axEBLdsRSxIauygL@nvdebian.thelocal>

On Thu, Dec 03, 2026 at 05:33:54PM +1100, Alistair Popple wrote:
> > I can see this working for the common cross-device ones, but I'm not
> > really sure what to do about transport specific things like ualink or
> > protected VRAM. Since who would write/control the swiss piece of the
> > library in those cases?
> 
> That might come back to what Christian was suggesting earlier - separate those
> cases out and for them dma-buf for ualink/nvlink/XGMI is really just a way to
> hand some opaque data back to the importer.

They probably have to provide their own swiss library for their own
protocols.

A library for phys_addr_t, a library for ualink, etc.

They have different opaque types and there is clarity when they are
being used.

Jason
