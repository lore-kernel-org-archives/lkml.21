Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720952;
	b=fSiF3mOTr+NMY3UKsysIC/NFBzJoUUKmPxSvlGLY1z55e6gJNe8zH/WfXuCip/IZtH5p
	 fnKUdzmrQQMYctlPBFC76sZJd6AiNjWmySHwMzcCmky0ApGIFLbtvrkv3RRGie41CqpCS
	 hyAQiS/mn8r5lfpJg2yLorWR3+hyyFtcb6FzGYcV8CLVkMJAUrDvO1JStzUHvR3bvmRXq
	 J01oKOY04m74yV64Mkbq8yv4ptdCHPB40m0LmssPBrLxnYcJ6EzDIWT95aUCrfD7gOM9j
	 tXsiEngtvoEC5rc2Cg+xmatAFT18J1B/57FuWOxAXicZ9WYLJWZaNCcyS5GlsHuXi+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720952;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=3nJm5lDRjBo2/Ht6ZJDU5qfZ4PXDX6nbRUWdYmjPu477enqLZmitPL9iuNCeHJKhQXLG
	 XasxKuQQWqf08b8ZnF4LxO+4IjtxlAGsU+hAXbl9ag7TNH+f4aKq4DPB/HirBDHPaB0km
	 XEXIqrSfqak7AB7DkIO0dcdRCOMtu9wV2FJRWT7Qq3kkOQfRlVnnRQvaqmkfTIv5GIeMg
	 K3n0/wL7T3sYp6z9+8E2hCQfGdRyHIVkyCCOHebhJOkuFijxrjXlz7WpNrTuQP6QKzD14
	 OCR/7ilEvtyox7m+6p1WfguuABlLncXOVxu3408JDG4pHVScnjY7ouFwOd+2qdI80TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E51B606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:09:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E51B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id A261368CFE; Tue,  8 Dec 2026 10:09:07 +0100 (CET)
Date: Tue, 8 Dec 2026 10:09:07 +0100
From: Christoph Hellwig <hch@lst.de>
To: Li Youhong <dayou5941@163.com>
Cc: kbusch@kernel.org, axboe@kernel.dk, hch@lst.de, sagi@grimberg.me,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>
Subject: Re: [PATCH v2] nvme: round physical block size down to a power of
 two
Message-ID: <20261208090907.GA567@lst.de>
References: <20261207094206.3060084-1-dayou5941@163.com>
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
In-Reply-To: <20261207094206.3060084-1-dayou5941@163.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

