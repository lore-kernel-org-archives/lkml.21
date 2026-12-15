Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361280;
	b=YTzDH7LcAZyppscVKiabSKBZ+LSsUUT1wGvTUc+erorbY6cqTbkCyW0YLescGW3cQbim
	 yrfygkVsuqaCJTzS63GBG80N2/h3M3VRgxNT4u+QyFwjefOdmv6xI5DCm7K3HH+DXte0a
	 ZTD3PKY0BNQxydXySjqlzmSK2TNvjh9O5YoAGRYNRWMP1RTfn/sZpPKSxBXS3I6KmEpy0
	 tZnm90UKVmG6bA2W8eNUm0mztO90f+nCBO4Ck2jfA3BofiIVgencb9IB88iZBHG8cKq40
	 xiPbHevqkPL4uQxMYP/6FH1UQ47CGyD44NaCNfUzCLXecyLH08uRzK+EqZly17C6PvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361280;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=wVhz3Aq6gnEGxRZ5qM02eSrLPvuOG4lPE8lE1ENd8dY=;
	b=cIMO2QN2qQkB7WUpjDxQTsqq7eBPwII6eDPJPSS26Ge0ar9NY+ywNLZyqdUmPY9CV/YP
	 MB9PIIdTGeF/hNQRD2LaBin0KcFEdZNDT9qXJS/Yu/ORo6+yvfvpeFXWJS3z3+j47QM8E
	 SaJn+csZe5hLN04rZbHgGJ6HyaITa4dpY13AQ26ma2OvTAWHRs/KNF99b3RWj2AoJTVsS
	 5FO6FCxhpx+dyZx8Z6d7KNoBTvZrw1gxyppwvEE8itx/Xd/TVbpXdzI5ylbjlKfiJa2BH
	 FSia/DjDTFAlLXkoUVNCkfb70IMoqQlnK2LgZenKA3FbIuWGxlVXpaTFVtQ4IG0sceA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=meIwqWEI;
	arc=none smtp.remote-ip=185.70.43.96
Received: from mail-4396.protonmail.ch (mail-4396.protonmail.ch [185.70.43.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0255B606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0255B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=meIwqWEI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1797361265; x=1797620465;
	bh=wVhz3Aq6gnEGxRZ5qM02eSrLPvuOG4lPE8lE1ENd8dY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=meIwqWEIYNLGRLQSwvlQ7bCNWjQzJENZc2b+KijvewAqL0jsE9oC2iDHoaSJCyVo6
	 RsZ/x1aazVILcfrx/lnLkHoT8JB9iN58fJvBRvIfNh3poiKET3hVqvQs4xRU90s7ea
	 jBJvduy14NrLbexQR4UkpSOul3x/eOOhsvBf3IotAqR5/jcDSBhm0T1Oxc/HfWLowe
	 kFxx14wuCEfB3Vi+h589BGNYfnk7DErXzmjHEH+5t4T/WRcmwjtIHyTh/KiZLGdxaD
	 6UqytWB35BPQnG3mZkRKtbNtwmZYJHtfwe5aqraEJbaDObjr2vWC7fBsBAabk0GcBL
	 ypE5puxoP8PrA==
Date: Tue, 15 Dec 2026 19:00:58 +0000
To: Jens Axboe <axboe@kernel.dk>
From: Yun Wang <arsenova@a7snv.com>
Cc: asml.silence@gmail.com, haoxu@linux.alibaba.com, anuj20.g@samsung.com, mengmeng.zhao@linux.dev, io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] io_uring/rw: bound the -EAGAIN/-EOPNOTSUPP reissue
Message-ID: <P0tZT1uv6yarVJx2VUdPLSnw2NiQ9TdGksXYX-N7ZZHVQ64pr9A4mSKPNX68gBvoCqJobeOYYn_RjXBSkMie6vlIj2Jneo74Dkm0wqoQPWw=@a7snv.com>
In-Reply-To: <99cd1190-9899-46d1-89eb-caa0486f9d28@kernel.dk>
References: <20261215180229.100214-1-arsenova@a7snv.com> <99cd1190-9899-46d1-89eb-caa0486f9d28@kernel.dk>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: dc177705035eab3b9ff3aacaf27a39ef4631b83e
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

On Wednesday, December 16th, 2026 at 2:20 AM, Jens Axboe <axboe@kernel.dk> =
wrote:
> Swapping them when you apply avoids that, with no respin needed.

Agreed, 2/2 should go first. With only 1/2 applied, a completion that
runs in the io-wq worker regresses from one attempt to a loop. I missed
that case in my testing, and can reproduce it here with fuse-reissue.c.

Please swap them when applying.

Thanks,
Yun
