Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498732;
	b=O+5uyyyo5sYsSIy33Zd7DeK5zJX204Q9dYkQTytx5r/KH8aYGBbKFJ1lF8R/K3orODT0
	 X43unYk9hW/pZ0sp2ajn1bphko1+wI3GLAY9RL5At4IyYJIHj3kGrlN8sj9xGKyujXHVg
	 waRItCw4tRAPcpGefsQ8pd9zPp1dSxpU8Jr8aa5jOtNg9HkUeQGxkDPEEPLuVH2aNuGc6
	 jKKDiv9VkxPxjYxlcDBl4McGdL/yBK4fTIbD/oPrzKgIL22kzEdf9nwMdqCRAkzrHBbMf
	 STLr/XKB4Cbn6P5h0qt5Gt3f4vLhUt6Z5WThroam/bSp2PNnUOWbapocaXs8rWpLEzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498732;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=qqSp4Nip6+8A+0Ht0y0cHK4BQTA4p13sPDoOu6GoedY=;
	b=QcJvlYjlw66/2ES4J4DyCwIwWkDTTV62yfbvYJrTsPU2y3ysATmFscMHnXUPvRswD1NC
	 vShW9iAMuLmP0yTnL3+0D4n7XGyDeL5j1Mdu7pK0qB5wD8p2Bxgz+QiHFlRceHlleA54K
	 9fEEJT3ST3mRvh5SZsqLP86JbdlxhAdGU4mltuUUnPoKBigFukcMoBrjhnpu24TovlT7/
	 tXXrSTe5dJfli7hGKRArle8FPHtL/u34Z5q2PcnDS5Yt+5Hm7AptOFGN4z+bDG6rIIyj3
	 VJRO2DyCWg1XR62PuZ9g+GQIgN0hoTaYS1/e2T2QLZv/b9baZYAMqBg9aJrVv9zkeJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=NpalTmKs;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D08E606A335;
	Mon, 28 Dec 2026 22:58:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=NpalTmKs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=qqSp4Nip6+8A+0Ht0y0cHK4BQTA4p13sPDoOu6GoedY=;
	t=1798498732; x=1799708332; b=NpalTmKsjRKVYBWIfbzmzV1Om14fK4B62GrnpM71oam0AK2
	njsZcw/I7QTmQ+hF7Z5nC3lyHklzMRkpe5sklOr+h59oXj2XaidLhk0xkCQQZbzKGSX09n8riqe8Y
	Y4PjBHPh4vPWSLjWPDwddzeKBH6DXsyUlwMJt6qBg3w6cMMmBIPi5d0sNDSJJQn0dshhNZyoR7nty
	LGwg/Gm7GK0/gifwBvo0CDURKlPT9CtP4/0pUbhw+LWsjk967gwEobFWD+oZz+DbPJcSibKG30frS
	f8sdCLnXmEFzWDF4VWLfuhDmKugVAAB1pZL4cIGbbGsJG41rjQQLjxTfFwj9tFOg==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiJg0-0000000FnVN-2KQY;
	Mon, 28 Dec 2026 23:58:48 +0100
Message-ID: <9966d06bbe12c53f8b0a25d26db9649989db37a5.camel@sipsolutions.net>
Subject: Re: [PATCH wireless-next v5 16/19] wifi: mac80211: handle UHR Link
 Reconfiguration frame
From: Johannes Berg <johannes@sipsolutions.net>
To: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 28 Dec 2026 23:58:47 +0100
In-Reply-To: <20261202-smd-v5-16-1b020be65c7c@oss.qualcomm.com> (sfid-20261202_112928_475178_CD073B57)
References: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
	 <20261202-smd-v5-16-1b020be65c7c@oss.qualcomm.com>
	 (sfid-20261202_112928_475178_CD073B57)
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

On Wed, 2026-12-02 at 15:58 +0530, Pooventhiran G wrote:
>=20
> +static void
> +ieee80211_rx_h_userspace_mgmt_st_req_frame(struct cfg80211_rx_info *info=
,
> +					   struct ieee80211_rx_data *rx)
> +{
> +	struct ieee80211_mgmt *mgmt =3D (void *)info->buf;
> +	u8 type;
> +
> +	if (!rx->st_ctx)
> +		return;
> +
> +	type =3D mgmt->u.action.uhr_link_reconf_req.type;
> +
> +	info->st_info.type =3D type;

This is confusing, you defined a separate enum (nl80211_st_ctx_type) for
this. If you're going to use the spec values then don't define a new
enum, and if you want them identical put a BUILD_BUG_ON somewhere?

> +	rx.st_ctx =3D st_ctx;
> +
> +	if (WARN_ONCE((status->flag & RX_FLAG_8023) && rx.st_ctx,
> +		      "802.3 packet but with IEEE P802.11bn ST context"))
> +		goto drop;

"P802.11bn" will be strange in a few months time ...

Also, that drop goes over kcov_remote_stop().

johannes
