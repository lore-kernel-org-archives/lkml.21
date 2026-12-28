Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798500513;
	b=hMEy+z9P8kaYF3m7awQxmAPAG8dsOo+hdcz2djMufetFwV2GaXXZq0ni7lI64blMwOyf
	 Ygn+beDEvWl8alIvysFTmF2RFOdV4uPFTLfD8B3Ir0wPvdduamPCX+BSKT5YU0PwP7izZ
	 Yej8aOZnPq3fhFDgOeRHpwBoq1BYcDvBCt2CSDfaZABlnuxF3th880yTEiaxzoxKIfGRi
	 holjqdE9FLga9XdZje2hGkQ/I2yX0rNKwB6mBE+V75UdaP3AQeUmeZhzK1U8Tgws4zlge
	 471YxRZNX5noE+nITKJ6DUEIxWM84B0azF5gld1ZZWD9gfbdGQgJYj8FaZOM9ziUtWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500513;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=x5Ys65EHvdFsvFjjMdUBujDc+8XR2k1FJaT9fM4k7ZI=;
	b=lliOve6KCVg5zgRP6mWbYL8LqsogqEVnLALTTlfZXG8/zge0gtpSlLS0ZcphT+UQL5kA
	 VzeZmJB427ldYhAjMhO8P7mZ2vfjHG3tyQ4b3ThdhF4gYf5cgo9GMS2oRBnwUFmMB6r4E
	 +M7X+2PUygES7yF2q0F8oI8vmyWN40QkHXqWgZKpn/vGMrTsosfheZpkSq/6wY7K9mB0j
	 qs2+DCepe7UXVLrXjAoDQeF4SZ2poaYx+xtBv7TVA2i3rkNg34CHVfzs1mFypqjV65lUD
	 CwPz+coz3f2W3954EwJbWtGwLHBrPLXe/fON39AxKPTWkoYrJ+BHn75L/pYOH9RHxiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=gO1J6+lu;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48D22606A31F;
	Mon, 28 Dec 2026 23:28:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=gO1J6+lu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=x5Ys65EHvdFsvFjjMdUBujDc+8XR2k1FJaT9fM4k7ZI=;
	t=1798500512; x=1799710112; b=gO1J6+lugXIe8lFZEl5xheitwSVuSPtpAyD8QLWOMOOkVDE
	YE3q1M7Lo5u+/DDPsraLgZ0DuMr/nSMAEpIgsQdEmP14GrpgWd2h5/payQPUe5q1UfiEDUgb/tzey
	pdU+zut3sZj2Y9+JIREnFuOlOubMKKlfImWO5pCymbpj9tbf2kBcoqCoZcRpXHneiNxDp2hL26n0P
	KaPLot64eOJLQU0rGnXuM0UIbatxWUkaTfEuL6w4omdgqxb1achfLF6Xs+MddDPDjaY6bkfDzTbBz
	678PcHmDxdeeCnAqV61L67v9r6NQZmc+WJMBgtSO7vQ+/wJDl2DACblL8+mXgW1g==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiK8j-0000000G0cg-2Mwh;
	Tue, 29 Dec 2026 00:28:29 +0100
Message-ID: <21fb49041b819fd707ed4acd7960e4ead0f27e4e.camel@sipsolutions.net>
Subject: Re: [PATCH wireless-next v5 10/19] wifi: nl80211/cfg80211: add
 support for querying ST context for target AP MLD
From: Johannes Berg <johannes@sipsolutions.net>
To: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Tue, 29 Dec 2026 00:28:28 +0100
In-Reply-To: <20261202-smd-v5-10-1b020be65c7c@oss.qualcomm.com>
References: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
	 <20261202-smd-v5-10-1b020be65c7c@oss.qualcomm.com>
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


> +	err =3D rdev_get_st_ctx(rdev, wdev, addr, type);
> +
> +	return err;

You don't need the err variable.

> +void
> +cfg80211_notify_get_st_ctx_done(struct wireless_dev *wdev,
> +				const u8 *sta_addr,
> +				struct cfg80211_smd_transition_info *st_info)
> +{

tracing too?

johannes
