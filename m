Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798285612;
	b=E//YKvJqn4LdmZYHa3/Q5ZZn63F95Io8ViusfCS1U66cALD4cSzKb+c+1r3tU7avjWNk
	 Gn109ZcXpY+Dd2zW4MBeh63DhEoq7DC3bdPBL/t0u2s57FPrQVxvAsvTX042TUi+kU2jF
	 yzqt5VgnmXe/iHisn0AJE2ysDBqYhWmvVIvN+kucb6yzmm8ceEzCs5lMlyxZ9NhxQA32N
	 NOoOVrrik4k0c2oyej5t+ZPI0Ch0hCdUePhuUrmiDosJeTqXOnV89J7u7pl6vhvTrEn+q
	 j0lFWOtnmRs5VTuorgxJrncy5FEU8xGuzKugZ19rm8LHW+vAnoasDbg1NnqW4TXQp6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285612;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=wSHzLnvB2poNj3Rl7ViAymnT8vO0h9ANToSxQCC0H4o=;
	b=ZZ78vpEEhMBWUs5CQdy/fYIia71AxiF/hsO8zioJV54Nei4buz3DE/njmjFnIiMu3pBk
	 H1O9IhOUEEUIx1lGY9D4ma77HvOo6U67CzQnNqBDA9p3dn+H66VVPThEqJ7vohjoqXssI
	 mhjdvArqmFP4InRU+nMWYWYMcHuE0hcSOHSpBpz2bblT2UhtwPl58L3sHOHXrLby+rbmO
	 8YkNxole+xbatIpzcxujrtyIgNsMqSPiAi84ygcXnH4zUTb9e0c5myuBrtzOKYlXSANcB
	 kenDWietCwVmsE67UX8H7xk7dzJ6vy9uVc88ojIilYVs87Kp++2I2DxSD7O+wskrqXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=CEc02k+U;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04630606A320;
	Sat, 26 Dec 2026 11:46:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=CEc02k+U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=wSHzLnvB2poNj3Rl7ViAymnT8vO0h9ANToSxQCC0H4o=;
	t=1798285610; x=1799495210; b=CEc02k+UaVmF+qf8PLjRNn3fDJpPwNNrVg+Qqg3ZraM/wCm
	pUrGJG2B/Cy00WivQqHIzHl53bDfhLiBCm4cVdP52Yz4qeIETJWCNPKgIWQqUWwxWLt1UuwJcfW+M
	K5k3dO0363Wp6PbwuVShBzhUGp0wQDNfUJie2OqKQtGaIFHYbnpibqrOcgL7dTyj6K7gKQZxonZKW
	PIoZSrY9BkpTWCsJ7uFHN6U6Gq/tnNMKJ/Ma1uhfvHVLQfOlN8BFiqWjrXwpopRnz+5Wfld61QWb/
	vm2+iQmbLWjfHDdLPE9Erjun4e4jZbcoIv02mRZB20+iaosBVfAIx/3VaX6MMMPQ==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xhQEU-00000001aUc-0umV;
	Sat, 26 Dec 2026 12:46:42 +0100
Message-ID: <931b5ce521a66cba16663962e7d1f33e43642fbb.camel@sipsolutions.net>
Subject: Re: [PATCH] .get_maintainer.ignore: Add Wey-Yi Guy
From: Johannes Berg <johannes@sipsolutions.net>
To: Paul Menzel <pmenzel@molgen.mpg.de>, akpm@linux-foundation.org
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sat, 26 Dec 2026 12:46:41 +0100
In-Reply-To: <20261225225238.344769-2-pmenzel@molgen.mpg.de>
References: <20261225225238.344769-2-pmenzel@molgen.mpg.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-malware-bazaar: not-scanned

On Fri, 2026-12-25 at 23:52 +0100, Paul Menzel wrote:
> Wey-Yi was removed as iwlwifi maintainer in commit 6161b02b934b
> ("iwlwifi: list Emmanuel in maintainers file") in 2013, having moved on,
> and the Intel address no longer works. But Wey-Yi signed off almost 1500
> wireless commits, so get_maintainer.pl still suggests the address, for
> example, for patches with a Fixes: tag referencing one of them.
>=20
> No replacement address is known, so an entry in .mailmap is not possible.

Yeah, haven't talked to her in a while, but she hasn't been at Intel for
a while and not involved with wireless for much longer.

Arguably, get_maintainer.pl should just stop suggesting people after a
decade or so ...

johannes
