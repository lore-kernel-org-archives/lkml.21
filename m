Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798363245;
	b=r1/JdO547qQJ020AsG9GzKKDIcgLkmjI0bZ5lt5pdLKnqVpmebj3M/qHIK0mgj2KkEl0
	 yt7feq2Ko9clCU17NJJARslx9/Vugwg9VUTmlxQpMheWzenaIdsKvALe2+0pif6rVfhGY
	 eeDNBfxQ9ADM/sLkutQ7Mmsl2lCpJ2RxmBJ42GYQGNCpBhx3JyUFbUBtg3W8G6QtNvx3a
	 oR1XsanvD9KfkWAJ9ZRkFrCBvbb3wgioePmNWUQKmYFZZp8MoKLA3c6xbbRy//BVG22G2
	 ZlcDtStAmb7X7XY1rzaaDd7VzNxxmOBVtxrkAb1UXe3h6hDbBYtklLe4crgYTZISmrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798363245;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=f2dxarkZjLT0+ql72ii8046TQt/qIaQ/n1Ln/eBDCAs=;
	b=YWxJHcp3Wp4fN3ft9UqbTpLv0MLz65EhSi5TxO3v/w93XSRg/RmxHD4hwZB9qhtJxCMn
	 JlmMerDTzHaz9dcftjEl9Ynso5yFeDATfm95jja5EaYE+/6bNq3KVsh5//CLtq0DvzpsX
	 v/voT3VJ+Mq5+YNJM0vVVwivJoJLZFBLHh+kV5i4eWHUqHFx+zio3VOlrrxWmyGUKiwTu
	 45Uz7TzYzzV7ec8fJhYxXDcUCym3ZPJm4SenW1gwLNJ3cP/Iaq8Dgy9pSvKRaRPHoK+oI
	 cbMrmvbFrpCNyhN8iYu+qZXmhX4PEW7++FDIbu2YOlBfjMGpd0sW8Vy759DtP7zbHZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="SIe/R7jD";
	arc=none smtp.remote-ip=91.218.175.117
Received: from out-117.mta0.migadu.com (out-117.mta0.migadu.com [91.218.175.117])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A19DA606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 09:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A19DA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SIe/R7jD
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=f2dxarkZjLT0+ql72ii8046TQt/qIaQ/n1Ln/eBDCAs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798363241; v=1; x=1798968041;
 b=SIe/R7jDN5aAsyj3UbH81I5mUlJ68OtChx4rsYnWy+SDYw0qhC/HVFOn3+ysAolMIXWJQhc3
 vnwi5Ylor6mo65TCJnT0rinfQUNt5cPEInT8kEstGODYSnCV0a444TyIDRPODhpks6tTRlFMing
 ravUMsRUHjIny9TVnV0kOVWo=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 49a7282cd56b4e47;
	Sun, 27 Dec 2026 09:20:41 +0000
X-Mizu-Trace-ID: 49a7282cd56b4e47
X-Migadu-Flow: FLOW_OUT
Message-ID: <2329eb65-cf9c-4f95-9479-1c585d275853@linux.dev>
Date: Sun, 27 Dec 2026 10:14:32 +0100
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
Subject: Re: [PATCH v3 02/11] soundwire: amd: add ACP7B/7E/7F hardware backend
To: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>, vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com, Sunil-kumar.Dommati@amd.com,
 venkataprasad.potturu@amd.com, Syed.SabaKareem@amd.com,
 Mario.Limonciello@amd.com, Poojitha.N@amd.com, deep.harsora@dell.com,
 Richard.Gong@amd.com, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261217111601.3595292-1-Vijendar.Mukunda@amd.com>
 <20261217111601.3595292-3-Vijendar.Mukunda@amd.com>
 <88d88cfe-b4e4-495b-b5f4-70c1f10ae0cb@linux.dev>
 <6f24dd28-f335-47ba-a399-77cb459ff998@amd.com>
 <22f9454e-959c-4495-a038-83de5606ef2d@linux.dev>
 <100b4157-fa4d-457c-b977-033a0846b3b4@amd.com>
Content-Language: en-US
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
In-Reply-To: <100b4157-fa4d-457c-b977-033a0846b3b4@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


> The concern is a specific corner case: clock scaling with a fixed
> frame shape, where only the clock frequency changes (for example,
> frame fixed at 64x8, clock 3.072 MHz to 6.144 MHz). If the new
> stream's DMA starts before the bank switch commits, bus clash
> errors are reported, and the bitslot overlap between the new
> stream and the existing stream causes the existing stream's audio
> data to get corrupted. When the new stream is closed, the
> existing stream audio is restored cleanly.

Humm, does anyone actually care about this corner case? It's allowed by
the SoundWire spec, but it makes more sense to keep the frame *rate*
constant rather than to keep the frame *shape* constant. It's also a lot
more intuitive, i.e. when you increase the bus clock by 2x you make the
frame 2x larger by doubling the number of columns (except for the 12MHz
case).

