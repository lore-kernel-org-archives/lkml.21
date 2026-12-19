Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693572;
	b=j2l/bx88g01LZ3yBAZivUnghczioIaXioVnzoOPgYyWBD4WypWOe0QYYY9eNSyljhqsQ
	 WBzL43F7AxiIUFXb19a/oyuXBDZ6P4Pu9VuKJPdQANUJJ9yXTgCGYqN7eOxtVD9iRmU98
	 CTQ21dJuyvuc8ilQMgCjU5SKe9wd/bsA9hcvLommoZoY/Kv8mfPHrbGpzu/slbFNn/j3k
	 uclfMQv0zAkrFptnvaZSQarYHiy0qkL9K8fg9E1DE/n9bCYSI81ZYAPyUCiGLRISf+l5C
	 P3IvKPtlpwUOybkFwGfB4l2jFay46RiEU1epo6qod8EhllZPTIdkV2CF9+0T1wQhZ8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693572;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:X-Clacks-Overhead:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=x3Mb2E71YdLFBxi5NF061Q1o51rNHV3CI3RtDWRWDZc=;
	b=wSFVq6hf2lo/815kmtmoj5hioo03OlzVuNgirWPHjiARe/AJwIES0PcD1N8kv4Le9m8r
	 Qf0ke783nX/A3T6eBAoxx4Kva8nbKAFt70I47uLY8XNMDHITrIKN3/fKrEmjBOWmUUISA
	 3+HAsXEWaK4hKtFwg7kPFakYXBVwjOESQduitUh+imictN0ubyqHNHHAQ1gvEM4X3YNtg
	 MPOuH6CKBcuqGeiyQvmBCZ3GOunKMxo6XopP4mbdZU0UKi3vJTChJzCmYUsc6yVnH9NLP
	 WADkANt/B9qvWzE6E1SeTCYr0VFxA75W4S2gLpoaHRsXFRGQDszO9jj8qcP2rRvulzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=CzQG9G4S;
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67849606A32F;
	Sat, 19 Dec 2026 15:19:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67849606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=CzQG9G4S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1797693570; bh=KsxwJWFWV28rMQRT7cQmYCPKH0jBrNAirvyjexnDw84=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=CzQG9G4SBFXFlxUMrh7KIve9/WDgSR8nlLuCosXtyHQ21QJxQrrRTrozACP1QsqzY
	 DgdOiB8mqexBoy7az9N6rM6eShuExzjLy6K5jurpnROVhi+7LtS0FDBbBsIjj8Uc3G
	 EAbqDK/1qEbKdiMlfXD8v5J8ktbxDeRV5952/NvDDcRcjLXDYWbihzSTrAwyw125k9
	 fLp6l58YQ35n3NOC39Yp27cIWtKglIE5exrkR6sD+bK4gn4xy8EBUyF5xkyZa1zO+N
	 W7qyniekCqPha9QhhlEQ7tOrGqHZKCh8Ao+wkcekxg5szsiqO8JlwzIXL5rtT6s7S9
	 eBi2Q31am+omw==
From: Toke =?utf-8?Q?H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
To: Benjamin Koerner <bk@simonwunderlich.de>, Felix Fietkau <nbd@nbd.name>,
 Lorenzo Bianconi <lorenzo@kernel.org>, Ryder Lee <ryder.lee@mediatek.com>,
 Shayne Chen <shayne.chen@mediatek.com>, Sean Wang
 <sean.wang@mediatek.com>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Jeff
 Johnson <jjohnson@kernel.org>, Loic Poulain
 <loic.poulain@oss.qualcomm.com>, Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 ath10k@lists.infradead.org, ath11k@lists.infradead.org,
 sw@simonwunderlich.de, se@simonwunderlich.de, Benjamin Koerner
 <bk@simonwunderlich.de>
Subject: Re: [PATCH mt76-next v3 1/2] wifi: make ath spectrum capture format
 reusable
In-Reply-To: <20261217-spectrum-scan-v3-1-b34bea961cd2@simonwunderlich.de>
References: <20261217-spectrum-scan-v3-0-b34bea961cd2@simonwunderlich.de>
 <20261217-spectrum-scan-v3-1-b34bea961cd2@simonwunderlich.de>
Date: Sat, 19 Dec 2026 16:19:29 +0100
X-Clacks-Overhead: GNU Terry Pratchett
Message-ID: <87a4m1cn7i.fsf@toke.dk>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Benjamin Koerner <bk@simonwunderlich.de> writes:

> To be able to reuse the TLV-based spectrum capture format used for the
> spectral scan feature of ath wifi driver family, move definitions to a
> common header file and replace ath-specific naming.
>
> Generated with following coccinelle semantic patch:
>
> 	@@
> 	@@
> 	- struct fft_sample_tlv
> 	+ struct spectrum_capture_tlv
> 	@@
> 	@@
> 	- enum ath_fft_sample_type
> 	+ enum spectrum_capture_type
>
> Moving the enum and struct definitions into their own header file was
> added on top manually.
>
> No functional changes.
>
> Signed-off-by: Benjamin Koerner <bk@simonwunderlich.de>

Acked-by: Toke H=C3=B8iland-J=C3=B8rgensen <toke@toke.dk>
