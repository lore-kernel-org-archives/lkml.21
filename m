Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798497815;
	b=ZO6KEnv2YY6ukZILT3KiFZtnfr+fP2k9OLJXVYEBgY/odYOuGpgKXQTE0lylNvzzLxj2
	 PQcP79lh0mJEqWjYIs+e0FqtnMvmHHkDNV6LxGBbkJNASo0KgdgZ/NIQFqo7fPyxCaySt
	 RTowRWzfaRQ5vrYOE5R/0wZwUBUn60sdyuXUclCyGSDWEJ0/GZ00tGDZtNrnYBH3pfAzR
	 +6lAOGLxhkRZ1Vb7/TNF2jOpkGFgumUjK2OofMJ8HrP5Gu/3oskQfNG+njefA4Mw+zWWR
	 EobkGU4HPvsJizvu8HrgVYAXas7fp0kkpGvyAqzadxgva6Fv5sdIy6V3VRhXX8DOWPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497815;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=6uc6L12r2T2bIuYfSPhAsVUsrcXCaLE9swK1AczL+TI=;
	b=fx2zxexLGsBH6AC1U8pNXQU/oVfj5+26f+5DEj6RpeZa6f2pPE4R3U+Bc66McmLzkJP2
	 bt589RYHFugpdvYfSiGgZFqU7Y0zqjdo5faYHTmateYwYDVuwdXhYR8Iim56sl/Wrq6Jj
	 wUTrzfgQbT7gaJzzh4b9IWgNyWlVrqejlD+RAeaeHITbOHbR00FxmzDnIpBHN20diMKFc
	 hi9HpePDC9O2etrr0lpdudeOXykg6yA6GwqYWyy3pCWHlCkvnuxZ4461u3FfIJeD1yKPE
	 4pD1Bun+BlSXM+y/PfiB8hkLttXrypsUuM48Nk17iWNIVqNHNxw6qz6KYpfWRL49Fvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=d6h3IaKx;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4607606A31F;
	Mon, 28 Dec 2026 22:43:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=d6h3IaKx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=6uc6L12r2T2bIuYfSPhAsVUsrcXCaLE9swK1AczL+TI=;
	t=1798497814; x=1799707414; b=d6h3IaKxvtemB+YU+hYpUaRz9sUAFrsNVMPGyCy6GEd0fiz
	lYK7OKbOSc6znPOdqgJf7JtK5Q87NbV7x05I5BDSR48I+hliPKs+p4JpymNDfSX/4nzGTTepIVhTS
	qF7FaSlLQTHkw0BLJWKIYpJ7jPCzYamRVlkymaTQkmLc0saFl1TksMUZy85t7vnODpmwe63ZxOoyA
	dqojk+hl79CmQB2GSENz/khUEu3ZoHZU9uDyhKNvxET2Vf84VOtOQLG2kFAbX7OIjZTjAIdo4OwoA
	c5BAZHcpURlPa0aUNmRecVLbbOuMVa+UYbOYEyYynpfV+3Fo9Aga+vRwtibO269Q==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiJRD-0000000FgsH-1yaC;
	Mon, 28 Dec 2026 23:43:31 +0100
Message-ID: <e2c6ab39dfdddda30123832b44d4909e2271760f.camel@sipsolutions.net>
Subject: Re: [PATCH wireless-next v5 14/19] wifi: mac80211: filter uplink
 and downlink frames based on ST states
From: Johannes Berg <johannes@sipsolutions.net>
To: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 28 Dec 2026 23:43:30 +0100
In-Reply-To: <322b610eb8969f61f4a78c0fb4a008321087c940.camel@sipsolutions.net>
References: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
		 <20261202-smd-v5-14-1b020be65c7c@oss.qualcomm.com>
	 <322b610eb8969f61f4a78c0fb4a008321087c940.camel@sipsolutions.net>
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

On Mon, 2026-12-28 at 23:42 +0100, Johannes Berg wrote:
> On Wed, 2026-12-02 at 15:58 +0530, Pooventhiran G wrote:
> >=20
> > Add the filters in both tx and rx handlers to implement the conditions
> > to avoid exchanging those frames while the station is transitioning
> > 'seamlessly' (state-4) to the target AP MLD. The unexpected frames will
> > cause out-of-state operations and leaks in the context transferred.
>=20
> Oh, also, fast-rx doesn't filter these? Not sure we strictly need to,
> but it's strange?

And I should finish the thought before emailing - what about 802.3
offload path?

If you really want the filter we should probably have it completely, if
not maybe we just add a note somewhere that we don't care?

johannes
