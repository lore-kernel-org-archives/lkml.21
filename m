Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142161;
	b=AjeOTIENOw2LbYYtjchQNYP4RnbXzyk9Wxzb9PwvrydkShdEGtAfZn+TpjYxY419gtWn
	 bRlVEChas1fntjCF0poG1OLEo/uE51DksVMmAK19YwP8ZsyLyzCAG5juQRyHAsuaDJ6iR
	 KK2Kj/8ohpNO1gTqdX2Kxpb1l6BCMNO5u6Oy/ne5BY0v3iBtyH4yjIOXPPtM8rNoB/QOv
	 nvbF+eggjmalSltZNJWFZETN1H9+qRl9XgC6Iz277RiAZHoICoWvIno+5+HwhInuom1M9
	 K2jhw0LsaEwCyFAg6dV9g8yWEY3LCO0bI0ORc6IOUxzBc9a4eOL2zDqM6sSXQY0+m2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=9inSyKrwlSVKzVmiPk2E7Zi2MK7JJbJKuOG2iZnuFwc=;
	b=3+Ol85HgXw8P39brANKx8TRceidjoYhvmVI2bUQ2cNmNxi3NFtIiUOmEeaeQFdJZrc+9
	 Sd9BNpDPkGtaMYkZFHusN7MO13uoxABu9M6hOH+DstxFHyBx+9ZOOgSGNVCMmx7O56R6a
	 qr6l0LMal5tOqssDYqpkzvFLV2YgE7/iwFBs352b6otf7uBddUguGeMwvpVV35XTfLYFP
	 BWQ3HPF14jQ5Vds6GB3xnVQYEmlrSi+gtVdS5gBTxEjIT2DwGsW0nKnoH+yXiZ/sPOSKu
	 y/L+2wgy8dzcb3wZ3+8sM1mDna+EReydwQmiPnZTME61ZymkXOtdNkdETwyMBRHR0fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=BPvyJ6Tg;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C77D8606A684
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:22:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C77D8606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=BPvyJ6Tg
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55d03bfd477so133395431cf.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:22:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796142160; x=1796746960; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9inSyKrwlSVKzVmiPk2E7Zi2MK7JJbJKuOG2iZnuFwc=;
        b=BPvyJ6TgS0isuxdgR8xQSSW3wZgCDA+5Khoe6am8U6M/GEfVHJpNWOBEum3t3gMdLK
         sLQJUeRfbR362UIez0eMNZ0OuPepLyQmsGRbG7MmTa8cL6qoIBk5I7T09tr4ywP376Su
         Bwn/Y+AyZh1DEmEKQtm6+Z1xIBeYEHdhs2BURNfwKmzjkynrBK8Dc0qMV2mVfrp1K2hK
         KtCt2DENipg5VdBlib30boxSswYCH7jJYwtXTbv7MZkX8Rf+nQZEtHhy2lx8nXi0xGKL
         GbvS5AUGs3if7jEv01z/IkirQQuXXrFZf1XFpWjJKdrsHAy/eldRz7gIktZE/QB168UI
         Pa2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796142160; x=1796746960;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9inSyKrwlSVKzVmiPk2E7Zi2MK7JJbJKuOG2iZnuFwc=;
        b=leZQmDGgTseimS1QnyjOKu8PUg23+ll2uWmh6rMIRFjqb6VnXn3gxvMDYKuU4aM8KT
         uT3jg5B7xsMxqAkfpSZKQsCtGz8nlqT5CXtZhLqCB9/UieK2cJ5vSn93Cw3vig2LigrP
         bIvXo7HvSUWUemKxiJiVlq3RdAJzZFnjJcPRlsHhw+FgGOXIcg4QHKzH6Tw1/aE0X2yr
         HOpNbDUNTdgDxpjcIw7lxvsemb3ipPsTC3vD8n3jVT04c8JC2/LfC8ZEzC9U1uj8HSbf
         8Zn/zPq1wVtKOh3zL6CtC2VwcdPX7Qz4i9PE4In835sXDqsZ8LeA8QhRJ+kpIuEu0fGG
         /gvw==
X-Forwarded-Encrypted: i=1; AL+hErF9e5qUJjoK8wJCfqoNhijqDxDE3ojwWTKkKBI8fnNAhr27W1/8MkhN2KJRa/6H8HYzsCd9R5W9R3KvDaI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/q3qZK+fd0aqLXRUSmvGh1WGQLRVhxext3QZN3a0B9YLjW6I0X
	gOsJIj7uveTrPHNtLkYUdsz/3HqNRSeZuNL2ykna0ORFO/Kt69zyeGxQzhef8HmB6Ms=
X-Gm-Gg: AZFdTZeoN+N0C0USL1lFW+4bfsRP9/FiUnXfCuBoQAQMHTE4i1XmYfSICSaCQzWBtgz
	QrnmNVw4EjJ+V+FPwLYBY6EqTewyTvPrElhofXZqm1bUgKxfWPyeInfB5w7sdmRU4NZEVoCXqnn
	YB/GgR2bC65zBhO63FId5sFkHsGlMMtgSaCHjAgW7ER/6ExQOYEopURhvpAIOgHZrR+ulqRcGJl
	VdorgKruUi2vQMHp8U/bLf6wQPw6Ws+Ic5Fjbsr3WyvhEmmRJt+Tudd9mnGSUlbPB4barVZh7JA
	3/qs+2WWgVLA1GakZs1DK9IIGujfiM+r/A4E55szpq7krRtL/9jyur5k51XDN8TF/FEHhskF50G
	A0XrilKP1aj/dBfrIcUnSwtl26ceG/eEi1XX4VWaSYccLtgtmzddw3karHFgwlm/1NYw+ITdysU
	IUW6hjrKT0eqLr30x2m2eh37WeOI0BfINbWxHTSkWY1CZHmIa7a1CX7DeOZ8WuykzfSXAhpTY2o
	NmmQw9grJ9oz/McK0uXI2nkitSM0f7X43rWZHKMG2oZpMk+3a3JT/FikD/cDeJHfEelgRh+ubC2
	tzyrzYa4+C23VnSclXc/gtvLgQ==
X-Received: by 2002:ac8:5a46:0:b0:533:2ef6:d98a with SMTP id d75a77b69052e-55d76a518c8mr735735561cf.29.1796142159801;
        Tue, 01 Dec 2026 08:22:39 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7884c35dsm309236071cf.16.2026.12.01.08.22.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:22:39 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xYQco-000000019hR-2jDf;
	Tue, 01 Dec 2026 12:22:38 -0400
Date: Tue, 1 Dec 2026 12:22:38 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>
Cc: Alistair Popple <apopple@nvidia.com>, Dave Airlie <airlied@gmail.com>,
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
Message-ID: <20261201162238.GJ1856591@ziepe.ca>
References: <CAPM=9txheaE3=fp7=n4fYh-xshxOm+Tv=eQn9wvHVAc-b1JKDQ@mail.gmail.com>
 <79d62f9a-cea8-4149-a673-7ef86942410d@amd.com>
 <20261127125753.GS246011@ziepe.ca>
 <eae24bcc-5d49-4f7a-a66b-164e8ff73bdd@amd.com>
 <aw1S9_aGYflXPzjU@nvdebian.thelocal>
 <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
 <aw5yDFk2u_bzMZD8@nvdebian.thelocal>
 <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>

On Tue, Dec 01, 2026 at 02:24:49PM +0100, Christian König wrote:

> First of all a physical address is only what the CPU can see, but
> there are a lot of use cases where you need to access resources the
> CPU can't reach. For example hidden device memory or even system
> memory where the CPU intentionally has no address for because of
> digital rights management reasons etc... Taking a look at all the
> use cases I have seen I would say that DMA-buf actually contains
> more non CPU accessible resources than CPU accessible ones.

I think these cases are the private interconnect like "XGMI,
GDS/GWS/OA, I2C, I2S" you mentioned.

It is really clear any solution needs something for DMA API users that
must be phys_addr_t based, and something to negotiate the universe of
botique interconnects that cannot use the DMA API.

Jason
