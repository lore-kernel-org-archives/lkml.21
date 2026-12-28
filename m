Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798501018;
	b=sqar+9plcR6DYeudkhq6217WHxkXPPw1aoK6xJNL5ikHZO9Aygfic8cUOlsq3jFUA5WL
	 gBz1Rw0OzcEMAZqueal6ck68Ku10QLjvG/BuZ5VH7KbwCc14NSINdJ2KTCN4U/Ycsi7VT
	 /ZMnCK6CNTfCAUSUXsXyrAk3KhtikmR8cmfRIZ/kvqvcmGhacBLdReUcLN56c1odAMea3
	 ddHjfPfq90Dw7M33QrLciwHChvFt4+KUOBoWdL+0/ozYBmijC8XXW0HeJnNWjZV0bGoLs
	 RKySs4RPhQv9HRwOimaX6zCchTah9N/TluMBJrtc66mA6wIeigA0lsbmCps4VmQE8UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798501018;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=D38o3SBIPr/Dn9Nattgp/2AxVTa//KEYqb9Sn1IZG1A=;
	b=GEu5LG3DN1Mb/GB91WfrQyCRGsgUqHJ543yNNPpKGr4ht5P/ooReUTJeRVDRdQbvIzhw
	 y+t6fbEFhd4CCHACsaHPVl2xsErFijouqeibMTT6BaYQqvPwF5vEc2UDYT1x1ug/W9pwx
	 I8l8wXb3O4hyf3pFAbRgTgkF+JjxVr1YUucUsrIWgJkzHPwxQ/NHLTiqPjMak9rPHCgSL
	 W+j16hFRMLS+t9RO04T0OGyBaweicqU798vJrjE3p1y3bX/KPjnu8Frq+QIUiqxAMN1vj
	 n3ctGjHQuOCTnNLa6NR11JXwTcIiko6K6RupTK0l/vAId8xpr4dv2+WCl3NXlvcBd8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=OPNqRl6S;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7973606A685;
	Mon, 28 Dec 2026 23:36:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=OPNqRl6S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=D38o3SBIPr/Dn9Nattgp/2AxVTa//KEYqb9Sn1IZG1A=;
	t=1798501017; x=1799710617; b=OPNqRl6SGcC/mwE21o88sy1rDldfKDBqVq00+UX2AE/AP2U
	dXUV54Jti25RlzfAKVFRpJZZ04vZLkfwcNIDhhY4wvryHlwAnfJwtUeo8gXe1EbSOPxZo6SLPedAN
	Wek7GouRZWwlEXJKgLLw0U+W8TsW3MELMnScCjRjXWC/AB+E/BhjqxAvgaRR4Fbaz6ML5apt8BjCY
	pDqs4ueqftQmHeVvnu8EX3TYMxndBoozztfNc/BHoke3uyEI2YioQgH7JSp5oNlg85ZqNwYjRtl1m
	TFCMYXNtgJjPpI9VXuTv0JCG0on65Lfpatvy42taqkiYsRBdEmZZcSrAtb1DJw7w==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiKGs-0000000G4ND-2YP6;
	Tue, 29 Dec 2026 00:36:54 +0100
Message-ID: <673a3c18b9622d606dd4516ac92e3d1bf9201724.camel@sipsolutions.net>
Subject: Re: [PATCH wireless-next v5 17/19] wifi: mac80211: add mac80211
 support to handle NL80211_CMD_SET_ST_CTX
From: Johannes Berg <johannes@sipsolutions.net>
To: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Tue, 29 Dec 2026 00:36:53 +0100
In-Reply-To: <4dbcbc764f41b0bbe2b53a0ff05bdc674d951636.camel@sipsolutions.net>
References: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
		 <20261202-smd-v5-17-1b020be65c7c@oss.qualcomm.com>
	 <4dbcbc764f41b0bbe2b53a0ff05bdc674d951636.camel@sipsolutions.net>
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

On Tue, 2026-12-29 at 00:34 +0100, Johannes Berg wrote:
> On Wed, 2026-12-02 at 15:58 +0530, Pooventhiran G wrote:
> >=20
> > +static int ieee80211_set_st_ctx(struct wiphy *wiphy, struct wireless_d=
ev *wdev,
> > +				const u8 *addr,
> > +				struct cfg80211_smd_transition_info *st_info)
> > +{
> > +	struct ieee80211_local *local =3D wiphy_priv(wiphy);
> > +	struct ieee80211_sub_if_data *sdata;
> > +	struct sta_info *sta;
> > +
> > +	lockdep_assert_wiphy(wiphy);
> > +
> > +	sdata =3D IEEE80211_WDEV_TO_SUB_IF(wdev);
> > +
> > +	if (sdata->vif.type !=3D NL80211_IFTYPE_AP &&
> > +	    sdata->vif.type !=3D NL80211_IFTYPE_AP_VLAN)
> > +		return -EOPNOTSUPP;
> > +
> > +	sta =3D sta_info_get_bss(sdata, addr);
> > +	if (!sta)
> > +		return -ENOENT;
> > +	if (!sta->sta.smd_sta ||
> > +	    sta->st_state !=3D IEEE80211_STA_ST_PREPARED)
> > +		return -EINVAL;
> > +
> > +	if (!wiphy_dereference(wiphy, sta->ptk[sta->ptk_idx]))
> > +		return -EINVAL;
>=20
> I'm not really sure I understand this check - on the one hand, you have
> these validity flags for "do I have PNs" but then on the other you're
> requiring a key anyway? I mean, clearly you _have_ to have a key for
> (standard) ST, but why does this check apply? How could the station even
> get to the right state without a key? And if we're not using this check
> for anything, why have it? The driver's probably need to access
> something else anyway, they don't even have that specific key pointer
> available to them?
>=20
> If you had some other code - see my other email - that actually
> populated some info like the PN from this then it'd make more sense, but
> then probably introduce the check with the other code?
>=20

Actually, given that mac80211 always tracks the RX PN (unless you have
only offloaded frames, or *always* set RX_FLAG_PN_VALIDATED, maybe there
really should be some code here?

johannes
