Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389277;
	b=Uy1X+EwGOd8G6b4Ktbjb42X+gU7u6NYZUDeYqooYBCiRYd61n1yNu9H2DhAxcORZ2BhG
	 WAgSmzlcoKmWGNa/VefaV98ZJT+C+zNqxoOMLVK2Zn0NbikB4CV2lVC41MjRpqm9imCIl
	 wJ/ZltkQRL+ggVYYiULM2wB0ZynGiTnNkX6OHfKkr+LQy72pJthtU+F5UyJkAgIqYijIn
	 uNmS3y9H39UFocHG95v00A6Y22xTI4sgXDxZ2zDJT7BmbZtZIRu1R2lltH31fhyujDO1T
	 drxWe9mq8Q3GycyTRf2iyr3byl/oR+rzqqKnEtkZGKwfBNbS2wcxAoIF+i+UljvIxDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=yd5PEakJaClM1sJLupQknvybx5XemHEAS/Az6KdGVKM=;
	b=eKyMFGTCdgsMAxqy146r2bHkaM4dxTQiivSF8PESVkZFtEnqg/7UZ2R9ZfPaXOLNyUgo
	 3cvs6wP4zz92ye7MWGH8wC60b+1PYzA/ivua3FnDJ8jVLbYHcaPERi40am3jkWpVCS/Ff
	 cjCMBlgYl91Zq040Y2oKEpWrvLBWgZJ9O4/Gku30jMR3wBesDTqtDjAykaHAkfZys+5sP
	 EtJ2wXZxH/HdXYg334YsCjUZXKsv3qlWtGkMldVkchHaq185azUjVi+V1kmliodB/QiUh
	 1+GnImKK49RzoHYfQrv9dYK3+oPzAz4t0PpmwKy/LxPkxLep3GQrlxMG4r9vhuyeECA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=Ir3UlkEf;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8903D606A337
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 13:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8903D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=Ir3UlkEf
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38699cf08dfso1113696eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 05:01:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796389277; x=1796994077; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yd5PEakJaClM1sJLupQknvybx5XemHEAS/Az6KdGVKM=;
        b=Ir3UlkEfUld+ZY8zxlPG2rBAI/GHT57IHc2ZDTzlM+QfSG9vnqaSIU2UxVrG9IijJE
         mgc1iqjH5gMjXMD2jAbEZtdaiFzfUPJDX25DFE9x//63FcI3qSvySpkXz0qlNiUIQF0v
         ttIV0q/UJDvr7hWhrfby+WBbkf6zhR+QzdguyeJ8kDuUbNfAjG+iV5PxVYf9k5ziZxyh
         ccyFc2K8vh6YXj7HJHysuLDe+Hk0jb6r39QYfme9udFAFh0xy8FLhJh9GYQfKkONhPKb
         F7vdOVCv99OLEjJ1iu6mswe8JWjs1ZdIo4rQprALQxh+LlwmLHf5Fp6RVCK9lUXUKtjC
         BHmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796389277; x=1796994077;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yd5PEakJaClM1sJLupQknvybx5XemHEAS/Az6KdGVKM=;
        b=hceU8qciky0cVQUd++KzZmq3BUUGYiBs+7V+pqWC9e/opUm2/ti3qywy7DgVVUhpBd
         H3/RrE0kisKCblfmRAy1C56STcyqLa15dQMu7XKfk8HjMa94ZXgdMs5w45vDRGjPOG+m
         4b39wzYkAKpk2qvcJ0sePybPLUUzPDD6hh02IXAgJcar2VQllXOPN0cZW5Oo6AaDSIsw
         zlSgI9nnulmGHJep8N2hyKFSIpPpwI67MlQ1D12kVezP8IqZYX5Utu1SIBYj2mm03c0K
         BgQJwqC4JoQovferjiPNgi+7+ssguaJWkOiTSUdJn22mgub+cHfgfYLNas3TDzTjZnD9
         I07Q==
X-Forwarded-Encrypted: i=1; AL+hErFtKt/LQT/ARDHHE78euPHTTVrecGd1ptOinncY2J9SOvJy3K3wLbq9J1HKXtahU2nnXFHhSRvf+pxpX9s=@vger.kernel.org
X-Gm-Message-State: APuU4Z/nLheElGzhzL94EqocLEp43i+Wjo8DmcdG8lrv6TDw88JarJOX
	FGoiWMs6A7rXJEzdSOS83sxTqST2VZqvgL/G1K1+YP/sk9J67Sxh23AEma4H1TToFiw=
X-Gm-Gg: AZFdTZdzNnfirPdJiXowpJgVUW1EK/zjeLpnyarnemXzBW7cr9t04DvU7BkCeTBxSIO
	RxLx2xQvByyt3aTr/oDQNe+TeCR74m4zupSiXu2a9BM/dG7Z21qT+54V+FIyCGyeOYlgve8cK+A
	6RXSvrW1df5+eR+Zkdt3B73m77l4eNmByCPG5ozJ9pHxLV3PY6phkZIPjQO6VsRCtGV0Lx3g4Yk
	PX54bMA988/L9zLHZ2rJUdzrVAvBVQePbzVKvV8r4lC1PGg7A9VXR3kWr7qUi8mBa4IsAa8oEoj
	btaA4v368ia0m5GGBY7fQ3HQDqBnl0J2BADQriQltuw0IFy7++yTEAn49eb8uRhz0JKJA0RSXi3
	E5FL1H9Q2uzmqot/MaH1JtIMTp7EFF8ETD8jeys1RivSQfAOAnwWbXJ1oIxaaICpRcvw9AEKGkX
	BkuOC53eYmtnu30cjeq0ZZ3OylVGpeWIouOHLO2iV6/nKmB3TI3APcypKxsqNNnT6alnAICUJsF
	oGf0YAEoVLV+oYFNN5UNK1qCcyQ6xnnhZSUrDam7+d2bYzp8rDtMUjK0M82NtqID1bcG+3EfNqa
	QZM=
X-Received: by 2002:a05:7301:1a11:b0:386:9ef2:8e01 with SMTP id 5a478bee46e88-38751e585ddmr1912937eec.0.1796389276099;
        Fri, 04 Dec 2026 05:01:16 -0800 (PST)
Received: from ziepe.ca ([140.209.225.78])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm8031675eec.20.2026.12.04.05.01.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:01:15 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xZSuY-00000009FUI-1gIH;
	Fri, 04 Dec 2026 09:01:14 -0400
Date: Fri, 4 Dec 2026 09:01:14 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>
Cc: Matthew Brost <matthew.brost@intel.com>,
	Alistair Popple <apopple@nvidia.com>,
	Dave Airlie <airlied@gmail.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Thomas =?utf-8?Q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Simona Vetter <simona.vetter@ffwll.ch>,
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
Message-ID: <20261204130114.GI1074888@ziepe.ca>
References: <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
 <20261202013043.GC351887@ziepe.ca>
 <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>
 <aw-FM7FiJvl3R0El@nvdebian.thelocal>
 <20261202132810.GE351887@ziepe.ca>
 <bc502015-2ed3-4093-b52f-d16973cd53fa@amd.com>
 <axKDZhWtBYRzXJ1P@gsse-cloud1.jf.intel.com>
 <c9fbf0f7-bc4b-44ed-a1dd-093f43bf1f70@amd.com>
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
In-Reply-To: <c9fbf0f7-bc4b-44ed-a1dd-093f43bf1f70@amd.com>

On Fri, Dec 04, 2026 at 11:29:13AM +0100, Christian König wrote:

> In the meantime we had a call with a couple of people and that
> helped quite a bit to exchange the different views.

Personally I hope we are close to a breakthrough, everyone has put in
a lot of effort to understand each position in this last few weeks, so
thanks to all for that

Waiting to hear the readout from the call..

Jason
