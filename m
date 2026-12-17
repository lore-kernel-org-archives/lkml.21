Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532733;
	b=ZHOLVl6BnYaqya6Etr4mKCfDosTQPBuvzkcrQkvd5Q4n72P3Npz0nzOHYS6F7G2Rg45U
	 Af4iBr6wpzFbz9MaYvRaMamnFDY4x6vyiUwExmT//l6iKzXJl33vu6wauUXce7E4cr+7j
	 KyPPapWYDVcRVQ1xnYzcugfCBeG5AhOCOus9ioue8gE7pFl2kjGE57nrLqYaTWkeJCoc+
	 cEHaB3Dd43/h25nRrF3WTxpgpal+YVf52E9kmsFpft7MjayUigkCb8vHTu33ncB/soa9s
	 XVaod8btleGUFq4Kru6wifI2JBPAHiQB95motwZik99JK+YpzBHjQTNi8De65TXn3qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532733;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MYPrz08ltiMkKSsxTT+NFadbPZuOPx9nUhljBjAZgA4=;
	b=cKUbm6/S9tLAfXFXefPuBSUpryOX6ihy1l8rADR7FKAgNXPqjBZ4Yyw2hoJmcDdYWQ9k
	 8e0vzHINk4gJ4fYJtMsqA46gGLHYrX4fQ2G8lJydmaVjHF2bTKT+C9lAlYaGcN5JHk1Xe
	 Rg42ZDT94omi+uTwBa/vfeuuY9su1gs9L1GlHiIy781D3wWksMApj47yaxTGb6EZJNNRu
	 Rbz5lmX5roKrFRIGNLfmfc7SQ4LeGUD13j8aPGHAT/gQkafAYXv3zVmN2T9JiwqcmmHCn
	 7kt5MwqLU9m4lXPkcCgRRDsfiewyMt/ytkbDw4WXaXzzRyHxQH+F0/sSnAcf4q4dLZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3CD9F606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:38:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CD9F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p200300f6af176eecb558410b75dbdea2.dip0.t-ipconnect.de [IPv6:2003:f6:af17:6eec:b558:410b:75db:dea2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 8F45C1C7A6F;
	Thu, 17 Dec 2026 19:38:51 +0100 (CET)
Date: Thu, 17 Dec 2026 19:38:50 +0100
From: Joerg Roedel <joro@8bytes.org>
To: Lu Baolu <baolu.lu@linux.intel.com>
Cc: Peter Nouza <pe3cek@gmail.com>, Tobias Laas <tobias.laas@posteo.de>, 
	Laurence Oberman <loberman@redhat.com>, iommu@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3][PULL REQUEST] Intel IOMMU fixes for v7.5-rc1
Message-ID: <ayQsLtyd0l_o_Dxp@8bytes.org>
References: <20261216075524.2117895-1-baolu.lu@linux.intel.com>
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
In-Reply-To: <20261216075524.2117895-1-baolu.lu@linux.intel.com>

Applied, thanks Baolu.
