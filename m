Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.79.88.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795972127;
	b=Y6CsqYbLKo5GXbh71ZjmlLCumf2t3/5H8wZRKYbvI8pfsEiiX3uQcZDlc7eXbvGZTMsW
	 zfG2DhnzRE/aeMNp6ox40xXhomAV/NU53o05aTjOzmfAnVFm1O3XIPfaHfyEiGXvd0AgK
	 gFKnmbeq2+o7BQd6Xc0qU2936k0f+N/S5HCDCY+8NGUKgmX4HsltsTpTbSvZkmI8OYVAs
	 x53vXKoQy/entIM+68p+KGVAtaf4Zg47PEHaP8aQ4Omw74ozrw/ET8e9zEEh6JcInkhlD
	 YqL9nRMRDks27uWMiAumLINhQ/wNKOkqXyJ3c0jIZRexV/zGsGdMSC/OIbMtY4Q5UpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795972127;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=8iokAkutejR4WSjdbzZ40MiR85EduwVQWWjZ5gzDrkM=;
	b=wUqf71Qu54xaI1YnN3iB9jaUAzdtRHkDBTkctD9SbYFXh2KrLI0I9c9nNne8KqQQALhV
	 8NZneqMcoBrhyockVQHSM2PBO9FneUob0jb7dv4r2/sntApseAtIli7t+y7x9i88jmomA
	 Xlh4AkdgXPR3FYU18IBBXLK7xTCeGPD7JmHE3USS+7j6TI1859yoi6G73bJ+7pDbxU9ho
	 lai/jQDYusQPKMopu2JM+/RiLeH9U43SRINeXukZAQ5K/TA/jDlujRigNSsPJvq06aPCy
	 1bOkCyhj1Mp9YI5eHX59q/YKszVTogkDsEAT7wVKoxEj7Eb0Ldxq/DslW+RSp1Fjz1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lwn.net;
	spf=pass smtp.mailfrom=lwn.net;
	dkim=pass header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=ZR6vrmbM;
	arc=none smtp.remote-ip=45.79.88.28
Received: from ms.lwn.net (ms.lwn.net [45.79.88.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BD98606A325;
	Sun, 29 Nov 2026 17:08:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BD98606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lwn.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=ZR6vrmbM
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net 02CA1410B2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
	t=1795972126; bh=8iokAkutejR4WSjdbzZ40MiR85EduwVQWWjZ5gzDrkM=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=ZR6vrmbMw8xyB7Zhwxrd8Fy3DLqHiWRJOBbl74ClS6wEsIk7Lm99KASILSo17lzKB
	 cTN1hnnKiTFcU35FfXz1aPx988Y57yYmhkns1hI5Vwub4mLoSqSWh/VA/2X1BFqprm
	 0uaaiinErFk2xMzt79LTDRJMTeUJyWzcaIILusd9OPQwMkfPa6fnNgkSgGz621ETDF
	 +Remwf4xqoHnP3QlT/4F8R1AO+ZHBn5RKwHF2V7UMo+esIAdIWr2oB7+cW2WEBcS7d
	 pC4jXsu20B4+0V3XM4s8Te5GsPIONWTQkLSRa8ure9oHaTQXW0ZBgw7KBxEF0lofaW
	 Pxis/MRAbZLSQ==
Received: from localhost (unknown [IPv6:2601:280:4600:9f::1fe])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by ms.lwn.net (Postfix) with ESMTPSA id 02CA1410B2;
	Sun, 29 Nov 2026 17:08:45 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: Weijie Yuan <wy@wyuan.org>
Cc: Daniel Pereira <danielmaraboo@gmail.com>, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Alex
 Shi <alexs@kernel.org>, Yanteng Si <si.yanteng@linux.dev>, Dongliang Mu
 <dzm91@hust.edu.cn>, Chen-Yu Yeh <chenyou910331@gmail.com>, Federico Vaga
 <federico.vaga@vaga.pv.it>, Akira Yokosawa <akiyks@gmail.com>, Carlos
 Bilbao <carlos.bilbao@kernel.org>, Jani Nikula
 <jani.nikula@linux.intel.com>, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] docs: doc-guide: add a guide for translators
In-Reply-To: <awvfz5mt248Tu8x-@wyuan.org>
References: <20261119041009.63651-1-danielmaraboo@gmail.com>
 <20261119041009.63651-2-danielmaraboo@gmail.com>
 <awrmgxPwwPICvTVG@wyuan.org> <87pkvok34q.fsf@trenco.lwn.net>
 <awvfz5mt248Tu8x-@wyuan.org>
Date: Sun, 29 Nov 2026 10:08:45 -0700
Message-ID: <87h5gzk1k2.fsf@trenco.lwn.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Weijie Yuan <wy@wyuan.org> writes:

> P.S. I saw that you were in the hospital. Hope you're feeling better
> now! :-)

Thanks.

I'm back home and slowly working my way back up to full functionality;
some things will still be slow.

jon
