Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796321531;
	b=bof9r9uxADmrrX9RvRwVJ/W6uVjNi9iWR7wuZzT1VjGs9/YeCigL8s0MpXqM2U06EqVO
	 4pW6bsFnocNOWaUD6QgiwqUgSKoyA7KDOeHPcdXfjwW1CLog9O/ahJGsCwu0k8r8Vs5gA
	 GcIKkxSmP4zeazrxgNe0uE8+3MgruKXQlEHh1MZ/U4gDn9LZLUULycjvJPSP7btqROMkS
	 8bgp0eI3mHg29CDamKtoJlCq3q6ofbgdimqPHEJo6cWf9SugVTP/nvJ5Y6IFK5v/3UKCa
	 IxaZJ0Lodzryg4FOKmaNPWPrfzY8yG9VzbFtYnAll6PlWgrusEy0qHzoaEggZab4B/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321531;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=kxatHbqi4VA3jPmonTDV53C72xwBVZ4X+0rY+oOec6g=;
	b=cN0EpTLOOaKqAVIMB4ShMldJCoLZzKgmjuyauMfK08+9h6AKuPx8lUSjeWFYg4t49aUs
	 vB4h5lhQfAwLX9jpIdd7MJVc5fjt3KzXRmmMAHIBV0wqaEytUw8dnf3j3Qy78YOWbgqvb
	 t/hEFpXQagKMNoM7+jOoFce1zA1OdXzt2Dv5nEPXlYFDkxdSt1m4omjSwdTxzjuoLcnxD
	 XDJVP5YTkIbYnlsxgD8S03O7WurjmxTcD+lgamNtMayqBCuI3iIbZG7YeKThaw5sjT/nL
	 2aZnKXWB3hG517j6Mi/MclW5GmJBhcMVf1BXAn2bJcsoCapiItc+UqQKki3rFaYo9bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=QEfI2K7x;
	arc=none smtp.remote-ip=109.224.244.18
Received: from mail-24418.protonmail.ch (mail-24418.protonmail.ch [109.224.244.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D0E2606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:12:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D0E2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=QEfI2K7x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796321528; x=1796580728;
	bh=kxatHbqi4VA3jPmonTDV53C72xwBVZ4X+0rY+oOec6g=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=QEfI2K7xnP8vFLy886sYOgQSvfRNm9ttot2/Y3hp4+MxbT3GPMFYSSqEP0IKtWdD5
	 bwAvz8OrTKJPOYmi3NWClKf8rIazgdyEX7XOBERSq9qTBA8vHC6XXU9oU46DVjAzQ2
	 dMeDL6U82hS8/C50ITdc17HcFGGM9YM2s9d2JzYOqw41OZxuOBCdQf6YSL/znyWlBk
	 FgPzm4DJhj6yaBPykok8io0J227iBysI3TiePk8TvrMA1V6R/ugGvS+mb1hGn+wEIP
	 4Mc5foaaK5ZugnPxRHuk8mIaJTR2P0hUyd1KPjO6Gqy7m3oxdf2EuGzvjHdx4n4fMO
	 5z5tpAoEZbNcg==
Date: Thu, 03 Dec 2026 18:12:05 +0000
To: Mike Rapoport <rppt@kernel.org>
From: Norman Herms <dockseed@proton.me>
Cc: "linux-mm@kvack.org" <linux-mm@kvack.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: mm/memtest: the reserved-region array is reallocated inside the range under test
Message-ID: <ClIV_V3fgmi-5fEYDiyiTc_QLW7mIRaISPxuLHEBeT8M30hPPPO_JEXO5a6RxXe6WVZBiUgfu6wxMjEuVhObjvMzKt8lZYZ7rAtd4B7P3TI=@proton.me>
In-Reply-To: <aw_GtjrB-RI3iZY_@kernel.org>
References: <vMVJLf0yL6RHmJWxcxQ7lNvjqBtYE1RxWk6wBUnmhLH5gDbJc1d_b0q5AA6Nz6VJcnNkIw8gStVV925IyeYEvNYiiIChUiaYhMRao8V8zps=@proton.me> <aw_GtjrB-RI3iZY_@kernel.org>
Feedback-ID: 144388465:user:proton
X-Pm-Message-ID: e473f4c9459f8d67255e7b124d1f37eef5792271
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

Hi Mike,

On Wed, Dec 02, 2026 at 09:20:22AM +0200, Mike Rapoport wrote:
> Unfortunately neither of those solve the general case :(

Agreed. One correction to my report: the extra region reserved as bad
at the top of RAM matches the previous array that
memblock_double_array() freed, not the live one (measured again on
6.18.66 without CONFIG_EFI; our 7.3.7 kernel with EFI, 641 static
entries on arm64, did not double). If you ever want a memtest or
memblock change tested on DRAM that really fails, I can run it.

Measured on my board by AI agents, analysis with an AI assistant.

Norman
