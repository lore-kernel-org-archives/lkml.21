Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.207.68.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618211;
	b=u9f5JzqMevtaI0PtqOIBT2Dw6z39gt4QF+DgSaLn+8DJrFEwy59XlB/Dw3kT8084rpWA
	 3BrquPyIJNw3WJaOKEMfkZ9KNhavWhrIRHrWX4Zju37pkAsHoBw0ilpmysnW2uYuSXrzo
	 WSsm67hYYI3Acb4XoeuTthqr2X/zSI2pbUQnXzUfcZPrsu0lFF0cssn6vhrPYAurIkFCd
	 l94m+CU+wPGaKoeyJV5jxLUOwWuwOmBRuNPHNpbTclGiNXrZs3+Z0KSMbVr3gG1WCrAuz
	 aY37uyzHOTCi9liJBxCAqV4F8PjvYUUguXlZch9DHe6x7RACe6bzpgZOGUGyulY3vTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618211;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=iSdNZKVGpEXA3wy2jGdObmi1ThNXdfsPqp3YV+WxXXA=;
	b=Fmb3Sd4CCD7ucOkb/unuHJlUFlVa3MFRTNu6MdgwYVWLTrHb4uPhTPf8mvdsGlDTD9Ab
	 +wCkaEcLKk2WYVGlJPWWKevyw33iDAF92nWzpQnYjMtnPP4XRqT+YeDmys9aJzhQPZL4i
	 xTrh/pdgJnf2lGraGHFVuHys7jcTohkN4InUGLC0Wg+HmYGt1rraniJrCXc6/oInblT56
	 6/dzZx/tcOFprIXq4Dop/FM6LTBPBE5fvvhk3ChtZt4iJJEQOCfFYJXjlzbdUGpz5Ypwb
	 KYGkSGNAF4p01bmaBKDIOqxAaRxc6mJvporKJ5cxxzyc1T8ImDR+jwbqyjN6thxaQmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eltavine.com;
	spf=pass smtp.mailfrom=eltavine.com;
	arc=none smtp.remote-ip=104.207.68.11
Received: from out-93wp-a11.jellyfish.systems (out-93wp-a11.jellyfish.systems [104.207.68.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A142E606A68A
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:10:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A142E606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=eltavine.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eltavine.com
Received: from localhost.localdomain (unknown [185.220.236.198])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA512)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jzjRR4LDtz8sWP;
	Wed, 30 Dec 2026 08:09:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eltavine.com;
	s=spacemail; t=1798618200;
	bh=iSdNZKVGpEXA3wy2jGdObmi1ThNXdfsPqp3YV+WxXXA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=vIP8pUYjiMp1LMNgDy5d7fleqOxusXRT7KCTmPUo3xAIxKKNA9fi7o7hpdin+U1dk
	 ZPXS3NmrQUAiGHvxxtizmqh/21OwxIIS6F7+yfiLr/nxZELvi3SkxE4NQRO4A+ydwd
	 aTPaDaYhjaoe3oYDPDpbVIoZlxkniEdpHnq8z3ZaaxsyYsJ7ERoSy/3+a4B74mrGjs
	 zT+OfkzNjZTBNUCkx3BUfggNPouUT8AJXhjz8xOzMukBkrZC0pjzZuRacVlXbFgZZv
	 PCQUZzf0yMs4dqyObN74/bDDb/X1IKzgaEaPi+ZYxiEDApl/Rf3A4Uv/7HrbixZ5d6
	 g3MUsbnYyt+3g==
From: eltavine <me@eltavine.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Kevin Tian <kevin.tian@intel.com>,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] iommufd: Use wake_up_all() for destroy_wait in iommufd_put_object()
Date: Wed, 30 Dec 2026 16:09:49 +0800
Message-ID: <179861789060.49394.18408061424480460261@eltavine.com>
In-Reply-To: <20261214031547.26538-1-me@eltavine.com>
References: <20261214031547.26538-1-me@eltavine.com>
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

I'm following up on the destroy_wait wakeup fix. Does using
wake_up_all() here look right to you? Please let me know if any
additional testing would help.

Thanks,
eltavine
