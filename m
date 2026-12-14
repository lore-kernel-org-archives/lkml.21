Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287964;
	b=jvSBRoQKt1w8+Np4MuiHnKxtOEI2PGlcEbsqXbRZkM8ej9p0gcxu+gUPKtRpKN86hPM2
	 3RA65WuoEdKlciRnAmOp34a3DzURGizJbcYnuAm4EitHggnDgbFi+AYS+l4YTUVpq904X
	 ndZv0egrGdvoynxTBj+almSI1L3LVHEXvPl3ppe4uOjB5iAvo/TdUfwl61o5JyjTQvanH
	 OzvJ9w3CWJ3q5fD0l4PJR0qXQz8HhXre5IPYC1GNuKATBbMDjc6LbVGQaxf8IkGRQ+Wqq
	 iJOnf4rMtOV6g0bEPZQGr1PRZhH3miZ/53lQI8ihrFaXcg6eTlpyYNX0G1zMweJ1EMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287964;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=KS3YigWkoCF+z815FM7MKGpG/JtyFkTCnNNZ2k/X75I=;
	b=4PEc9QM5uW2GhdBr1PeJvmBd6UgrHBTiwlrE+crZla9rCtCCe71UWdQCPWxjHrVUN+Ur
	 jxC8dsW2APDHdbrORHnMM0zDCJMSynI0PpzH7BXxmxx1pDbtgVdaBYJDHGPe8GkhCC0+1
	 B+gCfX7fCaKqiiW+nrp0pBLNZ5N5TwP3b7eupqagV3x/FdO+pXHbDwCmQafts6G5d0trJ
	 qxFRxr7m6JLiCv0GGadOdaPvE0OYOKHtIv98DDedx1t1gIklWgssFHjvAY5GrBLi9allS
	 PZdugj9qyg7mJCaDabcF7JutFG73V1kOXL8sPnjYhCB5dJ9SR0xkaRWcKBorrO/UnLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bIIVgEdt;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4682606A31D;
	Mon, 14 Dec 2026 22:39:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4682606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bIIVgEdt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Sender:Reply-To:Content-ID:Content-Description;
	bh=KS3YigWkoCF+z815FM7MKGpG/JtyFkTCnNNZ2k/X75I=; b=bIIVgEdtBs9ltd0FsDaWfUXTXc
	rppDvjK2nisccNuCcjJSy5XmJPSX9v9q7kJZeZreMtPFo2sTVhJuiI84pdVH0mZp539ffnl9laVq0
	jUHR2xF+E39zaBdBBoQ8OEu0KqlODnuRgErfB+s3oV/zQkw7So/hcVkUYGHgBKZq0jbBY4iQ4vckU
	R67dw2oIojWjrz+3M64+D6wZfAbZ+LOQq2RVnNlGj6gL79fdoefe1PLLUAJpXsNdOXWD61uWdk4d+
	IPIxBebFLjw2Zxm57zbhr+Ea+u3SP6jCVVYh6asE5AnxsHAi4lNWWU4kkH/KgoYTn52YXKz2joqqr
	dvrUCMOQ==;
Received: from [50.53.43.113] (helo=[192.168.254.34])
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEhX-000000094y8-18Gk;
	Mon, 14 Dec 2026 22:39:23 +0000
Message-ID: <83487d20-a41f-4cf3-9023-faabfa92bb80@infradead.org>
Date: Mon, 14 Dec 2026 14:39:22 -0800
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
Subject: Re: linux-next: Tree for Dec 14 (platform/x86/intel/pmt)
To: Mark Brown <broonie@kernel.org>,
 Linux Next Mailing List <linux-next@vger.kernel.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
 "David E. Box" <david.e.box@linux.intel.com>,
 "Michael J. Ruhl" <michael.j.ruhl@intel.com>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
References: <ayBCKDK8EoDqsu4f@sirena.org.uk>
Content-Language: en-US
From: Randy Dunlap <rdunlap@infradead.org>
In-Reply-To: <ayBCKDK8EoDqsu4f@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/14/26 11:23 AM, Mark Brown wrote:
> Hi all,
> 

New warning in docs build:

WARNING: /sys/class/intel_pmt/crashlog<x> is defined 2 times at Documentation/ABI/testing/sysfs-class-intel_pmt: lines 56, 69

Docs build does not expect this.
Is it expected by the developer(s)?

Should the older entry be removed?

thanks.
-- 
~Randy

