Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248508;
	b=owA8W+aghcmbUKqVeKLIGYyF3EOGAQUDftgr+N/M9l2aPUQQlrD6tWIxKCZL9tjGM9D7
	 KXQrbfP7ci5JMmjRcHqENM0Quyeu84N1kYJFnGdGS/2FEu5GAHqerDSBUT20YbPXODpJH
	 Rtl5Ttg313jAAnB8IbjmY5ev0s2lnituuHbBCXVonMQ2TDAvxbVJ0z81Ozxj502Ga/7JU
	 GB++YplycsqVprswdY66qDKkud5O7ZubG/jFRBs4hI8zdtVHTvaldAA8+6TqEz3xWpm3f
	 1Pu7n7XbzezGnTd1jONslkECwmd9ZSjem0Yc0bhAKVdCGdI03cZswfrrVRfmxXjMTPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248508;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=dcHWWyZSz8gMughP/JCOXdXHRKrfooYqLBI1otQlT/M=;
	b=Ukvt3wp6dbPSJX2Q3ze3y9SZq6OJnIiXIADO/AoR71EE6sXFihlmmQcDkpDe8fLH5q8O
	 4Rl9xQ4s2Bc07PIddgL+4v379EIutBdNs9CrprxrY21bnduG6dTuqTeSR0TKqmNpfZjIt
	 j5b1XgHK5Z5x4v/9ARpYO4pG1ar8yiuCxtILfO3UBu1xmyMMHCGu7MiDbRF5Ngw12A4Z2
	 IISU/QerCdHmxQ7/h922USV1vkNCAnU58MUfO3pZSCIp4WVSawegnBhVpZmHCNLCxaDKF
	 h3Q6M9crPmCjcZq4B9yDs6EgOo/IGjaOuRzBVCiyhaSg/lBMQuQxgVgScZwbVUCSIuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=pQnoaVqV;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4FC9606A32C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4FC9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=pQnoaVqV
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id D1553C01339;
	Wed,  2 Dec 2026 21:55:16 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 772E46075F;
	Wed,  2 Dec 2026 21:55:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7148811EA1DE3;
	Wed, 02 Dec 2026 22:54:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796248500; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=dcHWWyZSz8gMughP/JCOXdXHRKrfooYqLBI1otQlT/M=;
	b=pQnoaVqVY9nGEJMjzJVdT6s71ID1G+ljGHtfhDHtWkJ0kBlJ1QW0Xugc+FFxQABCW9FKom
	ZVVDsbdP+hvbnKa51FdcOKGwHKdlvKwEUdtx/gNcrNyfZkcudRCdbmcK6hMsDygv1lVXuB
	AvmdF0cclzcVlXS0a97IKMgpx7wv+TJ6gOIK7ZvW9avVcscjDvq5zfuvLt2OpgrHVZMOBa
	CeiWRo8EDvX+nSjl8WRMFFxPiKVFGLawDCimM2WAuQ+LN7LcSWOQuitXarqLSneWjN98a3
	J1cH4bo81gbTAJPxcL/JyxE+2Jdh5Q6sguniyCu76QaZ8emOsVOByCSCL2hs9Q==
Date: Wed, 2 Dec 2026 22:54:58 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Frank Li <Frank.Li@nxp.com>, Zhang Yuwei <zhangyuwei20@huawei.com>
Cc: linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org, chenjun102@huawei.com
Subject: Re: [PATCH] i3c: master: Skip IDR cleanup if bus ID allocation fails
Message-ID: <179624848856.684307.1781580049177782645.b4-ty@b4>
References: <20261116035317.132490-1-zhangyuwei20@huawei.com>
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
In-Reply-To: <20261116035317.132490-1-zhangyuwei20@huawei.com>
X-Last-TLS-Session-Version: TLSv1.3

On Mon, 16 Nov 2026 11:53:17 +0800, Zhang Yuwei wrote:
> Since commit 9d4f219807d5 ("i3c: fix refcount inconsistency in
> i3c_master_register"), an i3c_bus_init() failure is handled by dropping
> the initialized device reference. This invokes i3c_masterdev_release(),
> which unconditionally calls i3c_bus_cleanup().
> 
> However, i3c_bus_init() only assigns the bus ID after idr_alloc()
> succeeds. If the allocation fails, a zero-initialized controller retains
> a bus ID of zero, and i3c_bus_cleanup() removes ID zero from the IDR.
> If another bus owns that ID, its mapping is incorrectly removed, allowing
> the ID to be reused while that bus is still registered.
> 
> [...]

Applied, thanks!

[1/1] i3c: master: Skip IDR cleanup if bus ID allocation fails
      https://git.kernel.org/i3c/c/9ef8ebc89cb0

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
