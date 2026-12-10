Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913826;
	b=I1olVdFI5N27ggIPbDcL5MvtAA/hNsgpCPNV0767DZXbHo1oIHY93qoi9cdixYHloofs
	 UDNM10rZS4xWhV4OgBH6pa2R7hk304HctFwm8w6xNCsze33qA5BX5wSDvjv87g3vSyYSZ
	 eKAGH+Q2mNeORrLRFuDoyKJQgMulDoqsT2fzavKPMZhYlANmrRniuFuDL/EIWh9+o2zXs
	 uK20UbOc13iS6xkQnhaYoNdoKUjvf+cjqqKhcDP4KT5QIWl4PI6pxAAx+ZuLzSQRzhB+R
	 XpzBwL8IrARvR6Kq8/hTsEso1tGJFpjBUUin7raCExZLLm0UTljJ+PRhzcx/h+sdbug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913826;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=wJQ77bKqv6O7YIPl75gWLlzJr94CotXQ/KLi0Kfxzj4LnWufsZi1NM4o3Bs61KE5WgZt
	 BLZNBmcR6r1XtTalOM34DVqkk08UUYnJniOAW+bzcTM8sv8pOvicXxs4Qp9P1+MeWlyc5
	 xvNUjP195ybaf7bPilYH/v1oGWiQoTusq3vvZ30yfTjENuu243DcST6WRDjb5aK5BahpS
	 Xbt0fSzmG/Thzrn89247FUQ2J43cLuDb9PG9/RXSGdpMFrULs9fOnQSA6llaOVurDoSbz
	 rHDfxYyWqXNPV2yqMq4FoCQ5REkQ9fTDfl2wYbScJUyuAqF12o7uAC9LEPEz2j/XbLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23277606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:43:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23277606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id DA25A68D0D; Thu, 10 Dec 2026 15:43:34 +0100 (CET)
Date: Thu, 10 Dec 2026 15:43:34 +0100
From: Christoph Hellwig <hch@lst.de>
To: shao.mingyin@zte.com.cn
Cc: kbusch@kernel.org, axboe@kernel.dk, hch@lst.de, sagi@grimberg.me,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] nvmet: reject a short PR log page read without
 consuming the entry
Message-ID: <20261210144334.GA5839@lst.de>
References: <2026121020045001645aP2E9TMDXIRBK7EzwvE@zte.com.cn> <20261210200452368ERDZkjP421eSuk9-XMQ_c@zte.com.cn>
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
In-Reply-To: <20261210200452368ERDZkjP421eSuk9-XMQ_c@zte.com.cn>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

