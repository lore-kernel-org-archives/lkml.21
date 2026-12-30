Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618227;
	b=nD+uvh2Kt1kA+bS0GZnWD/so3+SZhwRNsrQv0x5c42Ysyvu/TQJJ2DF4nOjcLL+gR43v
	 BcfWSflD25Ypz2qYAP9gc9gWRr1Tv4gt1GdSiRHMR3iCeijvUIcczdJguiFGG9yYeHq3a
	 Nwug0U+9vjd9/jcE8nQbprLFTP5bRaL8cCSdXvJ7/nTyFHD5fQ4Nsome6QO2xAYSF88Ov
	 UQxRWLgIZbWCTPwvklyMLuQ2nbPKY2HKpwxPp3B98y24ikxZrwEX3MRTfQ1Q/U3aVpOcD
	 VoNaq5pkajYpzD7EIHx3Nge0dyOQfQcNNVLKKUOOgbh6P/0D5QtLF071WpIM6e2GS9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618227;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=gUlSwV82F6CMlVybJEZKInaOcCY4kIH86GUsrtqFYF8=;
	b=JMbafRVtrMyPH/7DZURXw1UPGSkT01NKn5mnqzM2icUsWrth8T05y7zFQd9emitFLvn1
	 4bYTDqA0tO3VyRZz5dc67P3N1904udgDXnmI88iqewW0YMt/uB+wmev1Ljdmp6I3B7j9R
	 wjbRVaR5ngfg6mvOOf9qRUpqkHoVHY80to9/xRtTMyXeYWe7+MrIKE/A6//SchCxbZvo1
	 wGdYIp5WCq6pasvYFziw5+pNhbBxsPpKAtIyP0mU1nLR7ftut422G5mB63hS52Y4Skhwu
	 LRiUsfySmoCOgqifM2uEDZ+C+PWbzFEOtEtpfC0DhpTDengZ2EQ4KgT0y/7bo6s30bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eltavine.com;
	spf=pass smtp.mailfrom=eltavine.com;
	arc=none smtp.remote-ip=198.54.127.65
Received: from out-zbxj-a65.jellyfish.systems (out-zbxj-a65.jellyfish.systems [198.54.127.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8048606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:10:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8048606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=eltavine.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eltavine.com
Received: from localhost.localdomain (unknown [185.220.236.198])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA512)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jzjRj3FHVz2x9C;
	Wed, 30 Dec 2026 08:10:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eltavine.com;
	s=spacemail; t=1798618214;
	bh=gUlSwV82F6CMlVybJEZKInaOcCY4kIH86GUsrtqFYF8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=WQMffj3SfD6MvTpWMB4uC7C3faD8f69yaWAS3Jj8pCebC4Aaaq/yePv1ofw4A5TiZ
	 gCexD69FD1qpQBNuIbLj4Yurzfy7n4rys7VX+Fq+0zi6MhL3uAGhS/9jw1AZbDAhn9
	 hCp6WtPKR+9J6zFFDMPtmx+GesFtncvBXnor/eXb9hul3k376zEmgW1ap2OOYmyel5
	 VXS+S5a1Imux5heoAOYlpFVL9YutuzXm7Q0SC1qVRsCZO8Pa10ZbhsKtZodeS03F8J
	 SQTLXbFcUqdYQhEDqtkPSElaYqYjxYOE0e7MZYg+pHlSFApHzUnA7gKIb5nJtTpzdw
	 3cw9BKEtWag1w==
From: eltavine <me@eltavine.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Kevin Tian <kevin.tian@intel.com>,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] iommufd: Hold objects lock around iommufd_lock_obj() in unmap notify
Date: Wed, 30 Dec 2026 16:10:01 +0800
Message-ID: <179861789065.49394.1069518902594258177@eltavine.com>
In-Reply-To: <20261214031558.26563-1-me@eltavine.com>
References: <20261214031558.26563-1-me@eltavine.com>
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-Envelope-From: me@eltavine.com

Hi Jason and Kevin,

When you have time, could you review this change to unmap
notifications? I'd particularly appreciate your thoughts on the
order of the access list and object table locks.

Thanks,
eltavine
