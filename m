Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.79.88.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351225;
	b=ZMmg6Rul6U65m5B2oYS0ShXo2ftT4nU2jJC5zX58w6jfrHj1X1BNhQwhFRUWb/beAd7W
	 tnBMHXOmzXk0RX+pOcMv7mRfumcQtpHDlAiI7H9n2YpxGpn8T7msSblZfZx2sa2doxH21
	 wAtzGV3syuptKqgs3i/98fVc0Nqo5qMGk5Z5YpD8PtkFpIaR75uI9smbxK6+GkqCSk07N
	 zo2H/oGzGoyxvVVnjHlbef619V54rwynjA+QPaC9Hgo0/k0J+wU2OEY4INZ6/WMgLue6E
	 uHP57Fyw6Qqgf/hyp9KnVss8RCL0qUyEgAGngFrmx9uwNK1C6aaJuEnDjbR+u78638Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351225;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=thEtJYN1OlmSbmKaUyvZ7oRLZ4omVQSNrB867DptlTA=;
	b=kkqgTSO930ooHP54PVQUbhvwl/B5vlurQAoEWi03uOIjxPAJGOH3/jDZ8mEntvADOTbe
	 u4MMZZ+DX4K1ReObVlpzjeOX3/2sGcwvNwopMwVanDFp4IhbcI0vECt9ufxqFtTEHEFAM
	 cTFSqt5UVZGyFlkQ8DYClf21r141nkozpUuImdY+8RKAoPrkqHaa8pPb6EUxHcuqj66aT
	 tgQt0Mw6Wu6DKZebLVm0rBvjWO1mTOhPEHAoR3IYjKb/6pbrnsKayseb9RM1so7PQdqLa
	 oNx8Hlj/Ch0muLfZiHq29ixvQUDn+FwA5o2+fcKneKnkVvlr5C9C4vNJ3D8yfhcDLpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lwn.net;
	spf=pass smtp.mailfrom=lwn.net;
	dkim=pass header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b="XcJC/8vL";
	arc=none smtp.remote-ip=45.79.88.28
Received: from ms.lwn.net (ms.lwn.net [45.79.88.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B824606A339;
	Tue, 15 Dec 2026 16:13:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B824606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lwn.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=XcJC/8vL
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net 12F244065D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
	t=1797351218; bh=thEtJYN1OlmSbmKaUyvZ7oRLZ4omVQSNrB867DptlTA=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=XcJC/8vLm0SHv+RqDKnbAczNmzk5DIi/l8DB/oGKr/mnatAOx8ufJYajVnUXKuOXD
	 Mz/h+nNAHlZa6tDmn2M0DU4E/6IRKL+MjQVBG90zs3y8uRWgSqILE7HIqss7GQi6Fq
	 lBKShNe9sXzLW3aBLrJYriP0NgvFVFw0YWs+ecw+tcKO/Rpd8n/v3JDP06uC662cB/
	 b248shmFpZ9UslzC54587bwUNRtSZrgVVe3bOSFtBhyc0XNMAWzui44d6Ni9YSQtUB
	 1szvRXFMN8tzhyGkmvlxdyMKCwc9sbkOSlt1p6iVEwCoIwDpM+KQ+tk2zxDmJcJRkU
	 q0y/LrH/Y/2vw==
Received: from localhost (unknown [67.162.132.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by ms.lwn.net (Postfix) with ESMTPSA id 12F244065D;
	Tue, 15 Dec 2026 16:13:38 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: Weijie Yuan <wy@wyuan.org>
Cc: Chen-Yu Yeh <chenyou910331@gmail.com>, alexs@kernel.org,
 dzm91@hust.edu.cn, si.yanteng@linux.dev, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 00/13] docs/zh_TW: process: add translations of 13
 documents
In-Reply-To: <ayDeuerOiK5MDg8x@wyuan.org>
References: <20261123110637.172045-1-chenyou910331@gmail.com>
 <axFX9FWlnpyuoXUd@wyuan.org> <ax93PbuIcWfS9Y0C@wyuan.org>
 <87pkv3x3ew.fsf@trenco.lwn.net> <ayDeuerOiK5MDg8x@wyuan.org>
Date: Tue, 15 Dec 2026 09:13:37 -0700
Message-ID: <87cxr2v7wu.fsf@trenco.lwn.net>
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

> On Mon, Dec 14, 2026 at 08:55:35AM -0700, Jonathan Corbet wrote:
>> Weijie Yuan <wy@wyuan.org> writes:
>> 
>> > If nothing else happens, I will send the merged version of these two
>> > series to Jon by Wednesday at the latest, to avoid getting too close to
>> > the merge window.
>> 
>> It's already too close to the merge window, really; I've already
>> settled docs-next for this cycle.  
>
> Sorry, I was being very unreasonable. I've noticed days ago that
> docs-next is already frozen, so I definitely should not try to do
> something before final release. I must have been out of my mind,
> sorry.

Please - no need to be so hard on yourself!  You've been doing great
work pulling this community together, and it is much appreciated.  We
can work out the details :)

Thanks,

jon
