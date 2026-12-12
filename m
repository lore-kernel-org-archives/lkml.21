Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797116134;
	b=BydT5ig0TtjW5hio1P/JYgrPzZcGKUGj75GwzSQf/ZERv4Nswr7KIvESAq4YTLvcRYGa
	 j76OdnDndRPKliRo6lBiJFfLhisZAmO2f5lfnUR54XnF+g2fDADh5WUDbr8qxF0BDTifw
	 OxFc0e2o/JBdpN9yd10vIKyQG8FiuXw+rHuqubMYcfRUfvEKuhFzr1xk6p3zG1G1ELZ3K
	 8pj7tWGKeft4NrOKo3kYL1oIb+oySl8k50BYsfcPtmB0IohKULGKr3tbWOoMepsYmM3ui
	 xo1KZyldrMBG68+yOk4sHiekPoFKDj2s7oiQ3pNGpmXnwVydpkxnUxQqu2fhffza4Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797116134;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=3OQlmAEAStJlyyhlRx/0hEQ74HzXNsYOTX98V3h08Iw=;
	b=MaWMr4ZH4oG4AjTzE+oxLzcoIytPdN/vxXxJI85K6ZDocUINJCyx6H739vE8zyauJLDS
	 DNo7+o93Jo35ROcQrTvgG1R7PqI75usl7zcvN/jf5JKexZH9Pkub6SvO6WuJumsOmK4uW
	 kPIphwzisaGBuWbOzY4J0K8TdHNKQ6u1TE8UtTrj+o19WsvdNvqWaBU029QY36hyyND15
	 S3jiFCh1hVxtltfOK2EsU2fIBVhqcuPJjdbXwyA196gjZeryi/TIv0EJLzuIwjsgR8SoK
	 /x9F3EDXK97bSeH+2MHmp5WU937P7MoGKDUgciiCrxfWMFO+Ryzdsyk81CK6Bda+lLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=E1n5mQYM;
	arc=none smtp.remote-ip=79.135.106.31
Received: from mail-10631.protonmail.ch (mail-10631.protonmail.ch [79.135.106.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D891606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:55:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D891606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=E1n5mQYM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797116131; x=1797375331;
	bh=3OQlmAEAStJlyyhlRx/0hEQ74HzXNsYOTX98V3h08Iw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=E1n5mQYM/VLpbYwv5jJMYTYNCxUSlLLYBMgmpXTyPxENOEsEMjL9+ueA8dT9Su+1J
	 CFvYGPoruQitN4ngSq6m4Nf4OnfzoWCcYoUfRqVhUjGUg/iL2Q+7U3yq6aQOrwxtSe
	 /N0GuwtUiGb62Z1+UmoGzQko0bhVdzqVYK5FTNZTYVBx7Ob0W+Y2NrlOkVat13aFfb
	 4KXCSxqa90PeD0w4dAWjz9CBe48WMd70w805tXXq7W5qFQ9ZLg4ZTCELqTOONs6Qqt
	 SCtMfRpt8mnfRp3/3meeciLTF8KQ3qDLWv4K1SlIx2dCih7rFJlqFfozPujx+rNGMb
	 daDCUs2UIlo5w==
Date: Sat, 12 Dec 2026 22:55:23 +0000
To: Dust Li <dust.li@linux.alibaba.com>
From: Bryam Vargas <hexlabsecurity@proton.me>
Cc: Mahanta Jambigi <mjambigi@linux.ibm.com>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, "D . Wythe" <alibuda@linux.alibaba.com>, Sidraya Jayagond <sidraya@linux.ibm.com>, Ursula Braun <ubraun@linux.ibm.com>, Wenjia Zhang <wenjia@linux.ibm.com>, Stefan Raspl <raspl@linux.ibm.com>, linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org, Wen Gu <guwen@linux.alibaba.com>, Tony Lu <tonylu@linux.alibaba.com>, Simon Horman <horms@kernel.org>, Guangguan Wang <guangguan.wang@linux.alibaba.com>, linux-rdma@vger.kernel.org, netdev@vger.kernel.org, Hidayath Khan <hidayath@linux.ibm.com>
Subject: Re: [PATCH net v9 1/6] net/smc: bound the wire-controlled producer cursor to the RMB
Message-ID: <20261212225513.1457491-1-hexlabsecurity@proton.me>
In-Reply-To: <axjXfPBLPy2U_grG@linux.alibaba.com>
References: <20261112-b4-disp-0287c16e-v9-0-e5e8fa688177@proton.me> <20261112-b4-disp-0287c16e-v9-1-e5e8fa688177@proton.me> <axjXfPBLPy2U_grG@linux.alibaba.com>
Feedback-ID: 199661219:user:proton
X-Pm-Message-ID: da43f83242d653a3e477dcd08983df9fe6992a0f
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

On Wed, 9 Dec 2026 12:22:20 +0800, Dust Li wrote:
> This has been stalled for a while, can you send this patch as a standalon=
e
> one instead of part of patchset?

Done. It's on the list as "[PATCH net] net/smc: bound the
wire-controlled producer cursor to the RMB": the same patch on the
current net. I kept your Reviewed-by and Sidraya's.

Thanks,
Bryam

