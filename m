Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796097955;
	b=rz6wEcXW6uDxgG3UO9i4lDmnW7bKcUHQ+OWupDw6qH5q95SHf2YC74q8batT07d9cD8a
	 umt0xcSXgvbMKj+AnpeJuLI1M7zVEyJgG9Gm3vy4t3h3GVniAG7uJGEK7Cnmr+2Scg1yo
	 JznyOa4doPeLM/upaucMbtheN2549Z8khDVn0o3/RdZwC065fqZfiTvGIEZLYXJbONuI3
	 cL4HSuk0uKezyvrpA2dQZy9+EVOXv0Gw1MkpHs22MSEs8tjvg225/Qgmmv8b3JSS7CLl2
	 x+VaaX4Ou9GTGD9OZ7JPaVqokNJ9PaaGj+ozgN5Nf8BMOBHiNJDNwUx5dcpGn5Ho80g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796097955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=uRwI8wJfDpRdD+Mbk6LcTunwcJgGZCgxCWQ7WSvPYMA=;
	b=dcAs0cfrWCfBywpkrjVzl7X7JEZfyMCP/5Bd33oqB1gsMYonOsfHVEvrKXb1CEywqo69
	 HDZud4mX9IDGACQCzD5D8+fE6/Qf7MtNgFvSiEERwvjhZQzhR6cjdqLeAk2gOYt1w95dk
	 JQDr/dxmkp9/m3rZxCH559U2X70T5Kl0FrB8sjBb7ZMFvDSimJTKiff29RcIqufv37/97
	 IC2WV+IQ7C35WBvRR8/7CNDfgb2mz2nXSoFA/G3oZf0sOjKylt9SMXU+0Jal0VhJG2wyM
	 v7Cz5uEqMGBt+jgehNs9WYBsRNDOuQVg/zHDJrTXwV8KHoMJZesWT8+sIKxWLz6wTNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=moIeUUMi;
	arc=fail smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBECA606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 04:05:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBECA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=moIeUUMi
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5495d549924so118199621cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:05:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796097954; cv=none;
        d=google.com; s=arc-20260327;
        b=HJacbcDXKRF4SfMSWoHfoYqb9E+kAOhyDlGB3dLrLkxxSkKJ1kZFeNG8zvuuVgPtm2
         BHdkVXbh7mblvsVGONXuK7OT7Hq230R08zszPikz+WViLobwDs0N0t6uVZq0gbaVEBPk
         J67zaDWhBGK1l7vX8RRr02k355ZkYwcG19bABpIy4EUOoGSR1Kb5LhA2CsHo2lAsURjZ
         ib+oH9kMleRD+7iIGBhyLZM4huq5UsQo2Shs+gQ/fEw7Bp0SjTHgmWrMmpbQSY9cnr9d
         WHanaUTt31CCZ6Pv4Qb+x4PJAIvyMIURVJP7eIxZq0dqEZqSQxeW6d+VVxg2BPUH2SdK
         DIeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=uRwI8wJfDpRdD+Mbk6LcTunwcJgGZCgxCWQ7WSvPYMA=;
        fh=LJI9a6cCbcAkZcoW/kSN2aGB3KdbbO8RuCHkmiq13EM=;
        b=shbKjkmhA7Y65ymFH0JUWaDyIVf7QiEssbJ/Y7AM5XCqzsZvgOMb+bbR/+hN6nDEfr
         XdpcEJqjMWYk/VVbzlz+CzYMn2Mhhi8D7ZIbonyd3IEbPQDyQxQleRASuKtPfsFejc3A
         6Uj4qoymoBRXToFlSqHZSP+6x36D/h5/cH2OiG0JMU9F0dJf8iAQJhD6cYD0ZqvfJaax
         jKcaT9Os169kOgdLQ1cOGn1ohmhA3nDZLfOQTaoatgLgWbizLPbP5RSUzz2qJcxk+GsK
         QkMC9MrRSkcSsfdAY3z1svvSRZHOA14qcZVxSgO2gHJ1XKgdiu4IP3yLLg9VcAX43KGC
         k9bA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796097954; x=1796702754; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uRwI8wJfDpRdD+Mbk6LcTunwcJgGZCgxCWQ7WSvPYMA=;
        b=moIeUUMi8J1+INo1ci0FZG8LJhDS70mxviSvprxOEhV5uZF0FkzlSgKSewICzQGCRd
         VVj+oBVO11eFFtW+GubJcrpjPXUir7JAyK6EWU07amfuG/MSvuOCJBmzuoDTKErfcz//
         Ox6v0gSJ+pVesUaS6nFt5o06+EXYu8y1DB0CncyEcTCs00wBN0nZ9lEo17x3OepHqteB
         gJtVNiLojUHDiWdVVFLkT+Lfm8yWavNvPwSTZeehSmzzmITrhdm94D0DAGQrM6kQ4LxF
         r9B4zYoSyeDJSpjKXfwSCXmSeXdv5z1mhwMrCGBUCj2oufZGXe/q5fcfQiQGz1jlo/Do
         FqSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796097954; x=1796702754;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uRwI8wJfDpRdD+Mbk6LcTunwcJgGZCgxCWQ7WSvPYMA=;
        b=pVr1Mt1ajsyBrpzRXF6n2ppZPddNbBnc79M9X9OhxOAkdOFTQtVe8ujv6DySgb9yiG
         0mTxbqfU3fPw6OEMm8nSkllHpovmRQDaS0bYHYY+ieNOHAKDp0hxpSON/3N1DEe0dSd0
         uCyriTMaOxzOTXMbADqcM0B9ox5L2f0QYLnhG3nOJQNmAw2ia6Tdr30QCsSYpFROkcYk
         pwrtmrBTDV1HEXlF9uyLHQ6aXxu+tv9DdVtlkrrLqdQ6KMnQAu/c7A2/wqUXtZEYgcGR
         TQMdQYmIs/LIPXD0tFy8X4WdGnZRrmHCY9PI03k9+bJcah4r2xjbiNCKuIfA7dqe28fi
         unfg==
X-Forwarded-Encrypted: i=1; AL+hErGrVzl+CcR36y49JgykQqloCtkL6x0wTA/cN5NWHml5X3cG3tff8P3kFEY6R62RMBbRmj/CrHgrLwrl72Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z9AHUtVjXx1qf4Wpqt3AkCJJBrauKAfSr3OOWeWI4p1OYwN38EQ
	8S+szIhF9NPSw+rdeBs8jhI3YYGykVBtclNfLgmTOxYwRaHokHzKSI12Qr8hP6HpDIxjhHy+QXP
	3n1sfEU+t5RF6OUxAJ159mfXvZHZ/xpY=
X-Gm-Gg: AZFdTZflAwcyx92+QezS/4MNI7rzw87+4vMExiqXzpXC3XQvhbnbl7LVhgyGopQjJw6
	DXTM7jhvzj8fPqtoWa0aNR50koMdNAKvYce++64Ywa13/Hg3EzWVQLBkXCupa57fVNH0kBzMuCm
	Hr7fEhqMWTMMimzDe+vKIYqJiXMrnqSBk9bgKNN6nuq1WyEABsktULWlr3tJ28CBLj3aj122W/O
	rZgLziDzKO/boX7pn4EJlB9/k7yIUn7ADpKvrm+VgEvxeLozFzY8KyJDdQuDbrAfZqODETrks6X
	MCt3DLATFAqa/kvfaliL/QAMtr06mCAdtEJgedPc8Y8vpO1VKGxJDdgv8vwOf08vDINDZ9dUPv3
	i9djOXaHdco5AEw0UtTYtuHpCQLcMUBwcOluhOI0dlYoPL6YKb+Z4R279jHS3sgMRjJ+p8oE5tU
	N/aL96qs46XbnWrw+vFo03p9UEuBMEOBC+FKut2BvyVTg=
X-Received: by 2002:ac8:5d09:0:b0:536:8f5a:64a with SMTP id
 d75a77b69052e-55d76a75b90mr682137301cf.63.1796097953659; Mon, 30 Nov 2026
 20:05:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120-dma_mapping_type_v4-v3-3-c0183a409bdf@nvidia.com>
 <ad46d60a-189d-4dd5-9ad8-ecfd3c90f9d9@amd.com> <20261123165716.GM179082@ziepe.ca>
 <7ac7edd0-5c38-440a-b26a-21bcbb6f4702@amd.com> <awT8prWsj11TBdmP@nvdebian.thelocal>
 <63eb7b6e-e0a8-4443-a434-0301ed59beae@amd.com> <CAPM=9txheaE3=fp7=n4fYh-xshxOm+Tv=eQn9wvHVAc-b1JKDQ@mail.gmail.com>
 <79d62f9a-cea8-4149-a673-7ef86942410d@amd.com> <20261127125753.GS246011@ziepe.ca>
 <eae24bcc-5d49-4f7a-a66b-164e8ff73bdd@amd.com> <aw1S9_aGYflXPzjU@nvdebian.thelocal>
In-Reply-To: <aw1S9_aGYflXPzjU@nvdebian.thelocal>
From: Dave Airlie <airlied@gmail.com>
Date: Tue, 1 Dec 2026 14:05:40 +1000
X-Gm-Features: Aa3M54o-bpGWoABen3axD2pNW-sj4XReU30jcIVFfDxKi4ZFUmwsn4f55BVrQiM
Message-ID: <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
Subject: Re: [PATCH v3 03/24] dma-buf: Add the SGT DMA mapping type
To: Alistair Popple <apopple@nvidia.com>
Cc: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Sumit Semwal <sumit.semwal@linaro.org>, 
	=?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
	Simona Vetter <simona.vetter@ffwll.ch>, Matthew Brost <matthew.brost@intel.com>, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Dongwon Kim <dongwon.kim@intel.com>, 
	Kevin Tian <kevin.tian@intel.com>, Xu Yilun <yilun.xu@linux.intel.com>, 
	Karl Mehltretter <kmehltretter@gmail.com>, Baolu Lu <baolu.lu@linux.intel.com>, 
	Felix Kuehling <felix.kuehling@amd.com>, Alex Deucher <alexander.deucher@amd.com>, 
	linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	intel-xe@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
	linux-rdma@vger.kernel.org, iommu@lists.linux.dev, 
	Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>, 
	Sagi Grimberg <sagi@grimberg.me>, linux-nvme@lists.infradead.org, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Mina Almasry <almasrymina@google.com>, netdev@vger.kernel.org, 
	Alexey Kardashevskiy <aik@amd.com>, zhipingz@meta.com, treding@nvidia.com, jhubbard@nvidia.com, 
	chaitanyak@nvidia.com, Leon Romanovsky <leon@kernel.org>
Content-Type: text/plain; charset="UTF-8"

> The problem is I can't figure out how to build that low level API.
>
> The current low level DMA API can't correctly handle PCIe P2P, or IOMMUFD, or
> the KVM/confidential compute use-cases (I'm less familiar with those). It can
> only handle creating a DMA mapping for system memory for a specific importing
> device.
>
> So I assume you are talking about some new API. Following Dave's lead lets call
> that shared_buf_map(). That would need to take some importing device context
> so that it could dispatch to the correct mapping code and a list of physical
> locations the exporter needs mapped.
>
> At a high level something like:
>
> struct dma_addr_list *shared_buf_map(import_context, location_list);
>
> Where the import_context is some importer specific struct opaque to the exporter
> and the location list is a list of either PCIe MMIO or system RAM physical
> addresses.
>
> Every exporter ->map_dma_buf() should call shared_buf_map() instead of
> open-coding their own mapping code, as I think we all agree we don't want that
> open-coded.
>
> Placement selection can be dealt with as a separate topic, so setting that
> aside means passing in the same location list regardless of importing device.
> shared_buf_map() then has to dispatch to the correct mapping generation code -
> either DMA API, PCIe peer-to-peer API, IOMMUFD API, KVM API or maybe some other
> importing device/driver specific API.
>
> I could see how that could be made to work, but it seems more complex than
> a dma_buf exporter op that returns a list of physical locations and a helper
> library that importers call to do the mapping into whatever importer specific
> context is needed. Instead you would have to add importer specific callbacks
> that the shared_buf_map code could call along with plumbing the importer context
> through.

This is where I got to thinking it might end up, not that we have an
export function that actually exports anything, but merely advertises
this provider has an object with this fd and it can export it in these
ways.

Then on import we'd have to go into the exporter and setup the object
that gets shared between that specific importer/exporter combination
and not always have a singular export, but one per import, that I
suppose could be refcounted per export if lots of importers wanted the
same thing.

Now maybe we can't call this dma-buf, but I think dma-buf is a subset of this.

Dave.
