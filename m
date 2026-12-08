Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719376;
	b=2+ZiXSKEUlTtpSrGjttGmEJLT6l4//LefMbb+tqfowKtq+WzCSzywhZPAoCAcuE0CDHf
	 5lMNJDiYLthwskOUYawFEKoTYlbVUEYZWr66ON9fc0H8oK/p64Mg2noD8L/xZ9b2jas1J
	 4LXG9FyQ4Wyi0havEYY7JZBLv0FWRJqXlFKY64d0LgJ9GzURJt0aCanc5H50UrRDfiwHt
	 xoTn2KQ79RT9Kh7fPc9imsk7snY6PUsTD2Ahl+Unmd6qzk02dQhEDC5pfsr+OGU16Ac6v
	 Z/MS5JP8uZgeReE0kOgHhiPPOrGp4tS2GvGjRbqwv0ShB5pBwIisr7eSsQRz9shM7Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719376;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=BrFTXKFIclpHMY4CSrEa3uyu5f2lx0Fz9GPsMbiY6OE=;
	b=Z5mNMzP6vORnjtldEi+Fsud6eVS49RaSoiGAV7KmTOl4uou2vhd1VLVGu1I/7tC6Vm83
	 ZzC3HhnMatuU81Mh7pkdf/8xH7f+q03qesGLm9lMOt5N0b1KBqxuJPjcbCVKs9r6zKz8o
	 oG1Iq/8/8AWgLlrS7e+FNdMyCtndIqXUGTrujhPgW01A5D5CPXDTTDp1qK6YNL+U64FjT
	 dzt0BseYUmyOYuHQSF5qEiuO3Aa3/vgktcSHIDN5MVZ7OEZAtRgeBxVp4ipkun9r+gIpA
	 ntl2UhU3KpcjEUgM5B+NMy6tDm1LDRYwu1Jvlrkaf9XsLqtKpNLVCW8yDWkuONeje4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VnvUuC4K;
	arc=none smtp.remote-ip=91.218.175.27
Received: from mta0.migadu.com (out-27.mta0.migadu.com [91.218.175.27])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F76606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 08:42:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53F76606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VnvUuC4K
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=RmN76hfD+S4Sg064PBjcOqTYYeAIBkFXq3qaxjAaDNE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796719373; v=1; x=1797324173;
 b=VnvUuC4KVWZQJ5LlR4FLbsz4p2DuHkXZlQ5Jq69LdX8bHphQt9KQSTR/ipoSr3oZ+wUPihcE
 5td+Nh0sc7OFqMLVzM3yiB9HvYZlkl59AnhjfzPTuPz05uV/HDYir/puMPzJdETbEI+iLy7gPVf
 amZUzIkzxh1mmY+Cbz+vfrVM=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5bcc7edb5b15fb52;
	Tue, 08 Dec 2026 08:42:53 +0000
X-Mizu-Trace-ID: 5bcc7edb5b15fb52
X-Migadu-Flow: FLOW_OUT
Message-ID: <6ddd3312-bd09-4a9c-8797-e3cb47d82c6b@linux.dev>
Date: Tue, 8 Dec 2026 16:42:46 +0800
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
Subject: Re: [PATCH v2] irqchip/gic-v5: Replace the dead linear IST ID cap
 with a build-time check
To: Sascha Bischoff <sascha.bischoff@arm.com>
Cc: Marc Zyngier <maz@kernel.org>, Zenghui Yu <yuzenghui@huawei.com>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 lpieralisi@kernel.org, tglx@kernel.org, radu@rendec.net,
 wangzhigang17@huawei.com
References: <20261207081554.404-1-yuzenghui@huawei.com>
 <86h5gpwgtm.wl-maz@kernel.org>
 <6b898874-1707-4a6e-849b-791cd83648c0@linux.dev>
 <76cdf44c-48d3-4ec0-b018-edcb8e742f79@arm.com>
Content-Language: en-US
From: Zenghui Yu <zenghui.yu@linux.dev>
In-Reply-To: <76cdf44c-48d3-4ec0-b018-edcb8e742f79@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 4:33 PM, Sascha Bischoff wrote:
> Hi Zenghui,
> 
> On 07/12/2026 15:23, Zenghui Yu wrote:
> > Hi Marc,
> >
> > On 12/7/26 6:00 PM, Marc Zyngier wrote:
> > > [+ Sascha]
> > >
> > > On Mon, 07 Dec 2026 08:15:54 +0000,
> > > Zenghui Yu <yuzenghui@huawei.com> wrote:
> > > >
> > > > +static_assert(BIT(GICV5_IRS_LINEAR_MAX_ID_BITS + 2 +
> > > > +          GICV5_IRS_IST_CFGR_ISTSZ_MAX) <= KMALLOC_MAX_SIZE,
> > > > +          "GICv5 linear IST does not fit in KMALLOC_MAX_SIZE");
> > >
> > > I think a separate macro turning a GICV5_IRS_IST_CFGR_ISTSZ into a
> > > number of bits would be nice (every time I read this code I have to
> > > work out the meaning of the "+ 2"...).
> >
> > Seems that we can use the GICV5_ISTE_SIZE() and GICV5_LINEAR_IST_SIZE()
> > helpers in vgic-v5-tables.c for this purpose.
> 
> I think it makes sense to pull those out of the vgic-v5 code and into the shared arm-gic-v5.h header, if you don't mind?

This is exactly what I had in mind. Thanks for your suggestion!

> > > Other than this nitpicking, this look OK to me..
> 
> Same!

Thanks!

Zenghui
