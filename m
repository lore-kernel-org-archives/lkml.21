Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981508;
	b=g9VO6BfyuNCcevTpt+Ooqo2Bsjp7iyFRofe9tXN5wU6yymg7q3x8/6qWk6Ud1o3WMDXA
	 NvW5Z0YydlhlDHFSvi1f2tJk2/en/uiQ0uWA/5kHhxfzoJxy9clPO7WeePMU44RNbpdjT
	 N+aAmuc6exREg8XV3x2jRpLOIjAnjXZV3WoG1hRFwY1V+Uvv+0xciC7BFjudrQFVess/6
	 sfVpWC2Z4whjS/FL9Oz2RshW8v8aZ0Q2zIIcrzhzNYdeeCLmHoCw8/We4gOpK1H6l2O/Q
	 Z65lmFUvbXLNaX5FE11Qs2WW9QGaBh0lD0IP1MwWYoQgX0Bx0BrNx+2A6q68VGZhctQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981508;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:
	 Subject:To:CC:References:From:Message-ID:Date:User-Agent:MIME-Version:
	 In-Reply-To:Content-Type:Content-Language:Content-Transfer-Encoding:
	 X-Originating-IP:X-ClientProxiedBy;
	bh=BWPKJcfvXcWXIMOsl7hdw94aMjn7wPhGlVD+W8cuHx4=;
	b=H56RwqfvWgq9BnYp9N7U0TCrfTHlRMf5sjCZMYhfMrud/5Tm485ZtGY6e1in+WH5rU11
	 UhH40WXsyW9cazWdmOWNSB9rcgXm44iyXS2/vGrB9JZW6mJPMhi5ehOeDavHhSqKil9pI
	 Qtuh8D+6/TNYATeOhvykZ+Iag1wpwq8HIujWW/zgttEDKWGo0GaA5cWJrszwuB27+5KpO
	 hL+0ilN3egAiINehV2pUU34qzomauCF+DwMflL60TQNnNZaCNatLGeAcARdRCg8c8bZOy
	 kngTNEn9pv4HJIn7XCvyyaZXnExJ4paImpHAy1/zm0DpKeQClcKUL0lVtplHXUw8lBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=kCdp4aZb;
	arc=none smtp.remote-ip=113.46.200.220
Received: from canpmsgout05.his.huawei.com (canpmsgout05.his.huawei.com [113.46.200.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AEDC606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:31:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AEDC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=kCdp4aZb
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=BWPKJcfvXcWXIMOsl7hdw94aMjn7wPhGlVD+W8cuHx4=;
	b=kCdp4aZbPnUQCT5VY0EcyYrwAEn2sqw6kKLe1lbEoj4R/SVlkerwTaX7BGvD+VjpeLUA0MqjU
	ecGnsypAsrjYigG6nkD73aAnzQaSFsIr0KN3Ron15yzYHIDscIFC62OybukObMfyoXVFpws49vF
	ixUJyQMzWJgd7n9acNaWf0c=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jm46Y1pznz12LFf;
	Fri, 11 Dec 2026 17:29:57 +0800 (CST)
Received: from dggpemr500003.china.huawei.com (unknown [7.185.36.129])
	by mail.maildlp.com (Postfix) with ESMTPS id AB3714056E;
	Fri, 11 Dec 2026 17:31:37 +0800 (CST)
Received: from whupemq500014.china.huawei.com (7.152.184.187) by
 dggpemr500003.china.huawei.com (7.185.36.129) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 17:31:37 +0800
Received: from [10.174.178.219] (10.174.178.219) by
 whupemq500014.china.huawei.com (7.152.184.187) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 17:31:35 +0800
Subject: Re: [PATCH v2] KVM: arm64: gic-v5: Limit IRS_IDR2.ID_BITS to 16 bits
To: Fuad Tabba <fuad.tabba@linux.dev>
CC: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
	<kvmarm@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, Sascha Bischoff <sascha.bischoff@arm.com>,
	Joey Gouly <joey.gouly@arm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>, Catalin Marinas
	<catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Fuad Tabba
	<tabba@google.com>
References: <20261202100559.1607674-1-fuad.tabba@linux.dev>
From: Zenghui Yu <yuzenghui@huawei.com>
Message-ID: <7bde0fb2-5072-748e-20df-bfbf2f9ff17b@huawei.com>
Date: Fri, 11 Dec 2026 17:31:34 +0800
User-Agent: Mozilla/5.0 (Windows NT 10.0; WOW64; rv:68.0) Gecko/20100101
 Thunderbird/68.12.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261202100559.1607674-1-fuad.tabba@linux.dev>
Content-Type: text/plain; charset="utf-8"
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 whupemq500014.china.huawei.com (7.152.184.187)

On 2026/12/2 18:05, Fuad Tabba wrote:
> KVM limits a GICv5 guest to 16 ID bits, but a userspace write to
> IRS_IDR2 accepts an ID_BITS as large as the host IRS's. Without
> two-level IST support in the host IRS, KVM backs the guest's LPI IST
> with a single kzalloc(), which warns and fails once the IST is larger
> than KMALLOC_MAX_SIZE.
> 
> Reject more than 16 ID bits. Userspace writes to IRS_IDR2 are new in
> this cycle, so no release has them.
> 
> Fixes: 71091136d1452 ("KVM: arm64: gic-v5: Handle userspace accesses to IRS MMIO region")
> Suggested-by: Sascha Bischoff <sascha.bischoff@arm.com>
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>

Reviewed-by: Zenghui Yu <yuzenghui@huawei.com>

Thanks,
Zenghui
