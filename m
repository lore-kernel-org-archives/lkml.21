Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797482896;
	b=G4A6p290bejsiiKbJ4QU9POltM1ud24E2MeZqEq/Rni5HlR0e6B1miKPKa4hvvAtOlvS
	 t7REOvMsfc8VuDrT5nbL/XgOVp/+oNBihC5jw7gPdPXqUkIOrjFQSoRdgypsL3azUOwjG
	 DoFeNZYoAAkOWTBX2lSNDUa8r47ID9tZ0N/QQiEn/JYrpxpXo7a0v76i1m8yhWdIq+UXW
	 s4j8IIsWffFjS/xSnGE3t4owRFeE4ECurfokk0JOY2koDYWRunjA3OqPSINd0yynphVwe
	 KIfNRlRWjVS0Mh/EWRObx48WEkxQMPv0ywteZoOfkKKEbo6id0WYZRvEKymiWeroVmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482896;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=zEMwtffezagExRpG7o4P4PbC/apy5SvYfR01wkK13/Q=;
	b=FQCTnXAZWspyc6e3ZDMwuMrqnhQ7rIbk0d7s8d3YdKu4bNJvHsbdXbdWV93NA3j3tKc7
	 GC53uWsrKB6WXANBMm3k1x850FpBKD8H9baRcePYm0GISfzB1+lcHtXoScs6DHn0vNFxl
	 T5XDHSEs3caP4hfdeXIx5SUOOBof1eXANC5zPGttx2jbRK87qtXonKv0jEZ/fXdv/7inM
	 L87fwGmWkWo4sJm+A9APb7wHlMLMCXrMWO/Q8/2cxHOp1gtpqK+d3IZI0adVIAKeCndJL
	 EYBMA5NHfdy2HvrH06uIHvdNcxWk6gnmd0En1BtTjjg4resNEqhpAoCoGBmwknaj/TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iv9GqzPh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBFDC606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:48:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iv9GqzPh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 040DC1F00936;
	Thu, 17 Dec 2026 04:48:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797482896;
	bh=zEMwtffezagExRpG7o4P4PbC/apy5SvYfR01wkK13/Q=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=iv9GqzPhwF1snK/5+KVUorL4i6bnQK9IkbCioIW0/xlIEF8ldkrEXhWfuseFKkXg8
	 pumYvGm0Gs4gDBbZIWxbreS98MGMDz85dt3Cuti7RftMjYX9/EcoyxQEmKai997t0x
	 rvtdQ80liFVv/+fzG1HBYSBGWhJfWQPbP8Ihx5pL1ZDdIPkgmWD8ov/qzRBgc1DBHX
	 JZ1bNTIcOTU4FOryjpCnJF2MMIDB2bekZ6MeWYUsnerKz9NoRmtLZJue88mGut6pa4
	 RXUfuma/3ds2DYUeG8Shs1Siq9qHmGhny0qnZjsOO9h6QRsVX9zWOFXqufyk4s2ZMl
	 kXKgBOMT4TCfQ==
Message-ID: <8b117275-ee9f-4acb-a05e-2bcb3f16812d@kernel.org>
Date: Thu, 17 Dec 2026 13:48:12 +0900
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
Subject: Re: [PATCH] nvmet: pci-epf: complete commands on the SQ's bound CQ
To: Andrew Stellman <bugs@stellman-greene.com>, Christoph Hellwig
 <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261216151916.84147-1-bugs@stellman-greene.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261216151916.84147-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 00:19, Andrew Stellman wrote:
> From: Andrew Stellman <astellman@stellman-greene.com>
> 
> The endpoint records which CQ an SQ is bound to but uses the SQ ID to
> select the CQ when allocating an IOD. If SQ 2 is bound to CQ 1, the IOD
> ends up on CQ 2 instead of CQ 1. Use the CQ bound to the SQ when
> allocating the IOD.
> 
> The issue was found by Claude Opus 5.5 running Quality Playbook, an
> LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.
> 
> Fixes: 94ee8708c91f ("nvmet: support completion queue sharing")
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
> ---
> Tested only with pci-epf.c compiled into a userspace test on mainline
> 368c8aaaef5e; no PCI endpoint hardware.
> 
> A reproducer is available on request.
> 
>  drivers/nvme/target/pci-epf.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/nvme/target/pci-epf.c b/drivers/nvme/target/pci-epf.c
> index 4199fead04ff..d9f502c00e95 100644
> --- a/drivers/nvme/target/pci-epf.c
> +++ b/drivers/nvme/target/pci-epf.c
> @@ -664,7 +664,8 @@ nvmet_pci_epf_alloc_iod(struct nvmet_pci_epf_queue *sq)
>  	iod->req.port = ctrl->port;
>  	iod->ctrl = ctrl;
>  	iod->sq = sq;
> -	iod->cq = &ctrl->cq[sq->qid];
> +	iod->cq = container_of(sq->nvme_sq.cq, struct nvmet_pci_epf_queue,
> +			       nvme_cq);

Good catch, but:

	iod->cq = &ctrl->cq[sq->nvme_sq->cq->qid];

is a little easier to understand, no?

>  	INIT_LIST_HEAD(&iod->link);
>  	iod->dma_dir = DMA_NONE;
>  	INIT_WORK(&iod->work, nvmet_pci_epf_exec_iod_work);


-- 
Damien Le Moal
Western Digital Research
