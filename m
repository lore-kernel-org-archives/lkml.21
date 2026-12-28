Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798500873;
	b=N9Yek40MyeCSDYhd7lSwh1+fhpouGwIqz6xGHUVzJlZvjrGZqws8B4+FyCcx9Aj4Ww2y
	 PYtUK+pu9nN+RRzfS+DTclUukF5ASi8zTXEGYv1N300AjJlEZgvuK2uScVgR0f4vGVzlO
	 nq3wpTgeE/1GjnzB1vXpteiosrW0POJqtuGIBJrnTm2aG8KIfcG8jqooydIEOcwLVswdT
	 nIuAnx9L4wJvk/GJRva0Jg7+Zx80GCNdvgFDxQxR/hVw1QUyJkmsytXAdlV8GEpHNLopQ
	 2hqKtZo7JuuOY5j5tWJLYLmO93v0/GZCVmERoeIUViBds4uC6J9PNQrsz0yl+k+QYRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500873;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=w1WflQL+DRhWuQYM37KgtfK+WTr1ENB+qObBdZb1keM=;
	b=o98JmGE43ZxLrU0geXpuKqtETFXt+j3JJpWYjQNg0PtwidHltnRfNbBJMjVVkQaon36M
	 nXJz9IC4ai4p9xtH3gNFr78SNiHiYQjjC8zSMDGbdMTlhUrQ5fMLJvw4+jCt3SpYhJ8aM
	 wmDVTgD3bE5jozXE7a1wHGle6LcWcR3OXl3tjfql1uyVrUb6PGNxRyQC6nHYfrRvBOnIj
	 DpmKV0xIKOIJsvwaibFzOpDU2ZtXXgOzDzqNZEQANU9j6WizwglewZi2yOWUbHCMv4epO
	 bmUz9wRVNpmeIYYLBbEWC01uDDhLaf5Yw+JqVLyIuP1p50UE7js/m/ri1eBc5qs/eQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=AKTfXj06;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48E05606A31F;
	Mon, 28 Dec 2026 23:34:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=AKTfXj06
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=w1WflQL+DRhWuQYM37KgtfK+WTr1ENB+qObBdZb1keM=;
	t=1798500873; x=1799710473; b=AKTfXj06Kw1oWEKgsTGtwHucv3KTHKTMlLDdYwRLb7MQV1e
	KKZlUX7cQBEh9Yho7on7cmz1vb3p3wh5kFYztuMoVjLTH6w6SLlHEy4KnOcROb1f7bXAouP3+ytv6
	8Bw/XlRE+clK8k3bS1tFstH/82433Auixn7nWtZPn2kZ5zCzthDyZWHsB1r91uwD8thNAyxHdyITc
	9Mu0EO24u/RxLHXBI05Q3Zx1zRBd1CodRMktfsN8ts+Q6B/27tGiPohKI4ZjVA6d0Uvytdw5wziSo
	hLm3Z7XyMVZ0g1TE+jJDpvqvYn1xv5RibTUSha5yf7zSRPOsa2ijODPWDpHrJL9Q==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiKEX-0000000G3Hc-3nMM;
	Tue, 29 Dec 2026 00:34:30 +0100
Message-ID: <4dbcbc764f41b0bbe2b53a0ff05bdc674d951636.camel@sipsolutions.net>
Subject: Re: [PATCH wireless-next v5 17/19] wifi: mac80211: add mac80211
 support to handle NL80211_CMD_SET_ST_CTX
From: Johannes Berg <johannes@sipsolutions.net>
To: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Tue, 29 Dec 2026 00:34:28 +0100
In-Reply-To: <20261202-smd-v5-17-1b020be65c7c@oss.qualcomm.com>
References: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
	 <20261202-smd-v5-17-1b020be65c7c@oss.qualcomm.com>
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
> +static int ieee80211_set_st_ctx(struct wiphy *wiphy, struct wireless_dev=
 *wdev,
> +				const u8 *addr,
> +				struct cfg80211_smd_transition_info *st_info)
> +{
> +	struct ieee80211_local *local =3D wiphy_priv(wiphy);
> +	struct ieee80211_sub_if_data *sdata;
> +	struct sta_info *sta;
> +
> +	lockdep_assert_wiphy(wiphy);
> +
> +	sdata =3D IEEE80211_WDEV_TO_SUB_IF(wdev);
> +
> +	if (sdata->vif.type !=3D NL80211_IFTYPE_AP &&
> +	    sdata->vif.type !=3D NL80211_IFTYPE_AP_VLAN)
> +		return -EOPNOTSUPP;
> +
> +	sta =3D sta_info_get_bss(sdata, addr);
> +	if (!sta)
> +		return -ENOENT;
> +	if (!sta->sta.smd_sta ||
> +	    sta->st_state !=3D IEEE80211_STA_ST_PREPARED)
> +		return -EINVAL;
> +
> +	if (!wiphy_dereference(wiphy, sta->ptk[sta->ptk_idx]))
> +		return -EINVAL;

I'm not really sure I understand this check - on the one hand, you have
these validity flags for "do I have PNs" but then on the other you're
requiring a key anyway? I mean, clearly you _have_ to have a key for
(standard) ST, but why does this check apply? How could the station even
get to the right state without a key? And if we're not using this check
for anything, why have it? The driver's probably need to access
something else anyway, they don't even have that specific key pointer
available to them?

If you had some other code - see my other email - that actually
populated some info like the PN from this then it'd make more sense, but
then probably introduce the check with the other code?

johannes
