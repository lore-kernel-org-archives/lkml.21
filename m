Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022199;
	b=F9ub9u16TnfMnJgdR5kT0bR7MQpXcyapfCJuArpFEU38D7kde0QlJE0g09UN8GhS0Ydq
	 IwNjvXoZswNgzsUC9murQmchZ2wRKqp6stJqWIr35FOaqIgKHgKb0pAipCrRCZ3wjtKGO
	 bXF3g/MkRGQKftUNGpNEhkGHhHnXUCo3TzZz9EJz9Q3BZqChPzCqSlyPl9oZ2c2oSpJLH
	 EkMIuXdNXjKN2rcJ/y+S3CJzuGyAtQSeTALbLqTjhlP6l8rMrpOedKPs3j/2kk/WecGGA
	 GCESVjTnmE9K3Zjycx4P/WWDMAiOIpxQgOLB9ATnnpQWKlymOqZwz4GaYACxzEen/Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022199;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=9vrT1CgSB+uKiY6exeNZUFIXCDYeP+rnBRbPDKHHVQ8=;
	b=NP4rp4MgRCo6koIJtWzPyomsw5q1pfv14FzP2A+/3+wBwlYQtV04wZqKIr6m/4Buyv0I
	 o9fDflWABpJA+VuibNOEmTpaMllAcoc5bBg7TRNkgmR3v4bxGhQvaHOBFrCalCPStF5Jx
	 1J1YRCKbtSeAtxreuAkuiQaW8h0AS7J4f4FNQOkrEd1zr3vCV825j08MxmJ34TjMskeXT
	 B9kIcjyRq+gjHUBEnN97fplSaE0/V+JjLX5zWBKVZfZUbVTac5EXu81TCkOSKnleCNNxG
	 tMkXKTE8/kng1DUtkLjqFy2glidJSkAJrSkQS8A9Fkwkr6p6ZMwowbNzdhYnlRBycOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TfGcpFvG;
	arc=none smtp.remote-ip=91.218.175.3
Received: from mta0.migadu.com (out-3.mta0.migadu.com [91.218.175.3])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB7C9606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 10:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB7C9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TfGcpFvG
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=yTTBDv5AzKxR0og6pxfepxmSQiUtoMVq14WLCpT10EU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798022195; v=1; x=1798626995;
 b=TfGcpFvGFy89huA2AWuIgIoXtwpH/ovaIP142s1zCiHr7WhGmbarEstlw5tztrDElz99m1Si
 DBOLoSZzq8l8aqgOF3pGbZNjpf7A48xryHbuEGkOjOm3QOukRdmoSRW9cW8kU9EvQMGzvG/oDsU
 yAHcFl3tl92hLsyp1uFDZxW8=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id acf477c08d35c907;
	Wed, 23 Dec 2026 10:36:35 +0000
X-Mizu-Trace-ID: acf477c08d35c907
X-Migadu-Flow: FLOW_OUT
Message-ID: <2147fefa-420f-41e8-b5fe-ccdee052f759@linux.dev>
Date: Wed, 23 Dec 2026 18:36:30 +0800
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
Cc: cui.tao@linux.dev, linux-kernel@vger.kernel.org, iommu@lists.linux.dev,
 loongarch@lists.linux.dev
Subject: Re: [PATCH 1/5] iommu/loongarch: Add IOMMU driver core
To: Bibo Mao <maobibo@loongson.cn>, Joerg Roedel <joro@8bytes.org>,
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
 Huacai Chen <chenhuacai@kernel.org>
References: <20261222120057.2134283-1-maobibo@loongson.cn>
 <20261222120057.2134283-2-maobibo@loongson.cn>
From: Tao Cui <cui.tao@linux.dev>
In-Reply-To: <20261222120057.2134283-2-maobibo@loongson.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, Bibo,

在 2026/12/22 20:00, Bibo Mao 写道:
> +static const struct pci_device_id loongson_iommu_pci_tbl[] = {
> +	{ PCI_DEVICE(0x14, 0x3c0f) },
> +	{ PCI_DEVICE(0x14, 0x7a1f) },
> +	{ 0, }
> +};
> +MODULE_DEVICE_TABLE(pci, loongson_iommu_pci_tbl);
A small nit. Perhaps we could use PCI_VENDOR_ID_LOONGSON
instead of 0x14 here, as in drivers/spi/spi-loongson-pci.c.

Thanks,
Tao

