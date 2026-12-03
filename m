Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796283119;
	b=2b+3GYkO08V179AgUTYGDXFGBfpCy+h34CiaBfsC6T57aNeVIB4HmrDC+CqttJyZj6B0
	 tK0YfTIanB0Tci7frRDYa6bi0aq9gOwzDO5fJgDE4ULx+GUoGPPUX4xvo0ss30k9UWo+n
	 9qREOPYualXGUVTKQ0AJbQu8OTr4T5xLUVh20wdcbIvVwlR+5Q2mC2mQ9NhB/AtTUfFd5
	 R9ZKwZiCgWdlk6QaMyNAmTk9C1N6nKi6XmYHa0QSMHy17gbAvcqY64cY6NuHAKz+Zq2vL
	 x4yXCUlYL8F00wBJGCAAFLxnEzlx79x/QHj+pIts5rtPJt4FBkuSVZokv2p+nGous6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283119;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lHuXjtnGIwA8Zzr3bT7RPQh03xIe4TvMRJ0gk9Qtcas=;
	b=sjuyz/OSDQwQSRelfIjdL0QqnUzewo/Rwu6Qc3TMDPwwZNfdvypqypXzZRfXVM/Smtl9
	 pEWZjGOZuC7UYJYYfRgwiGqX0gTKzOG5lEatmSHcyk5w2qWKuJ2Q4jqm8RcF+vHQYNc6O
	 TKtjP4/TmuVb/uaMdNKP3b8h5+q6dlPHEXc8QnzeNZoLpXAndAs31cpMPuvNxy6ZFnLhY
	 ueyDBZjiNbyisBdhHlNBVSVJlzZXVoWwdiLDZyHDNlQ2Xx4Lr1MTKVgEV/XmluJKMPIMl
	 suBI5Xt3mLkE1DVZ3C50ND7WT/JI2ad5wHf2+wCUR6+cPONqVn3o3Z4j6iOZAQbne6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E5DAF606A32F;
	Thu,  3 Dec 2026 07:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5DAF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 3F4B3245923;
	Thu,  3 Dec 2026 08:31:57 +0100 (CET)
Date: Thu, 3 Dec 2026 08:31:56 +0100
From: "Joerg Roedel (AMD)" <joro@8bytes.org>
To: Koichiro Den <den@valinux.co.jp>
Cc: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	Magnus Damm <damm+renesas@opensource.se>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Geert Uytterhoeven <geert+renesas@glider.be>, 
	Marek Vasut <marek.vasut@mailbox.org>, Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, 
	iommu@lists.linux.dev, linux-renesas-soc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] iommu/ipmmu-vmsa: Keep shared micro-TLBs enabled
 while in use
Message-ID: <axEa4E-P_C9S6zkj@8bytes.org>
References: <20261105024910.1879230-1-den@valinux.co.jp>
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
In-Reply-To: <20261105024910.1879230-1-den@valinux.co.jp>

Applied, thanks.
