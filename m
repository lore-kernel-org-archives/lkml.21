Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.238
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491523;
	b=bVEkkaeyj/GWt8uSiGNAELNLa67xCnMqm4NCYYNRY7HQJ6DZudc7V21d1p5TKKdtp5d/
	 BEksMa88tRKns9blsNuzUWVqBSSM/HHDMPZ17veFuYTjErVguRqV6KcxRN+FiXqhwMnnl
	 +a1DggCEO6I1eQySgSjZqSC097FAASYCz+bY4tZ9GkUIWhkj+kT/5grg2cIIzZUyo0U1y
	 5NHVIq15tPIfvEGe3uygkSkFRRE6D+VdjJ/gGdHDSw6PsZY4o8H8zfq7zoI7mTmiItmya
	 xfzZphzRlxdEwIVQb4BZoVaYa4EpnMM1tT3Uy0kHy1COvWDt3udFaavhMC9dbWdQ9gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491523;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:In-Reply-To:
	 References:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FJK95/tFyoizyMlVJyWVF1j0A9S+F8peAvfqNf6jMBc=;
	b=IyEPwD3TySnmyy0T31nvec39n/T6vZIcnNi8UxoUdk9RALslaCuN+ILDQvTVgGsDq7ma
	 a/9dZO1zAx+RRat68dmYucPiyOoqFou6JG5PrMyM4QjqxsHOzuOkh/ziP3BZRzqmqlgdh
	 QqqOanwvDTihcy11nPFr2MA/HziY35G3CYys3Q5mi7M1SZZ5j0l+9FtoCDXhKyAuYRKKs
	 kuBuc2hGOkm6c8v7TnZ8RoO91boUrItisTi/QjQgWbs4ti/nQcnONTVcti/j1r2wJTVy6
	 kxzpQRw9yivvu2lpb4Gjh3URh6eSzAX4gDayB9KG9y7b8+BCPMCTPAxnFd8kLO+Lb+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=I+f8xPMs;
	arc=none smtp.remote-ip=95.215.58.238
Received: from mta1.migadu.com (out-238.mta1.migadu.com [95.215.58.238])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6AF7606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 17:25:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6AF7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=I+f8xPMs
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=FJK95/tFyoizyMlVJyWVF1j0A9S+F8peAvfqNf6jMBc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796491520; v=1; x=1797096320;
 b=I+f8xPMslJhDd7hVaLQt4avpSTopt/zczfFRRcQofPNsBCin9KNrfLW/cX1c7CXkAtYj3cjI
 FHV5gzU2MguhXJU2gE/N8An8gNKueO+GvNGTAcXencmHmn/cbRDOL+5YbREoitKuoy8zyMjyhRy
 BmEE/saliVIGal81739t5Sco=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 831316b2336dfab0;
	Sat, 05 Dec 2026 17:25:16 +0000
X-Mizu-Trace-ID: 831316b2336dfab0
X-Migadu-Flow: FLOW_OUT
From: Igor Korotin <igor.korotin@linux.dev>
To: gregkh@linuxfoundation.org, rafael@kernel.org, dakr@kernel.org,
 johan@kernel.org, david.m.ertman@intel.com, iweiny@kernel.org,
 leon@kernel.org, ojeda@kernel.org, boqun@kernel.org, gary@garyguo.net,
 bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org,
 aliceryhl@google.com, tmgross@umich.edu, daniel.almeida@collabora.com,
 tamird@kernel.org, acourbot@nvidia.com, work@onurozkan.dev,
 bhelgaas@google.com, kwilczynski@kernel.org, markus.probst@posteo.de
Cc: driver-core@lists.linux.dev, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-pci@vger.kernel.org,
 linux-serial@vger.kernel.org, linux-usb@vger.kernel.org
Subject: Re: [PATCH 5/7] rust: i2c: remove the unbind() callback
In-Reply-To: <20261112005455.1224352-6-dakr@kernel.org>
References: <20261112005455.1224352-6-dakr@kernel.org>
Message-ID: <1796491510449.3251c715df864fa786afb370f6daac9a@linux.dev>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 05 Dec 2026 17:25:16 +0000

Acked-by: Igor Korotin <igor.korotin@linux.dev>

Igor
