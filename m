Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499059;
	b=uIdWUcbfwzacE7Pz9qAC4OjQFVxh+kopwZI5If0XdxTKhc/68i3wPPHP7uHRBQHgLQRi
	 kE0YQM9uHuQs7FtHQtBUEfAnqUUWi0hlipAWT4Pb6U8DW08Qr4VMNulYOEAmTMt8a5a5o
	 8bPsYU4BggTzTUY1yNc/0ju5rxDSLll7qwqHJwxelbLHBYxkiuqtu7raF9r72PaduRKGI
	 w19dXvv3qc3+FaF8pz37ZUcmarg0FML4vRDAN8XJ0iZuwNXE3qTOIgdOF0P9td5r5P5/S
	 on6AScbiK8Z3qQSFlKCm4QTrPQL+R75AIMC3Pnk+ug1cuyHV7XOjpIntYxFnVK21noQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499059;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=sE3iOpXPehHC4+JYomIyHjaRyTBpYArPp8GVjN5WQ7k=;
	b=cbtsNmnIwCT+3pyKi97wdSXCBok5LVKHzvHio9BuP5DXiog0ewNeX9WKTq1g2j6Og0zk
	 oZeKOCijEQe/Jt3qSWC0n/fU6Cus0wQYa6t2KCC8XLWYJchj/2snxdSyvh6twGuJ5W4tw
	 RXYqRwcaLBC6phEGoqBSDzUSYR+EYyb0B14C8HEsKv1e3x9OXSP7NbvFGcohPQ9h5OBem
	 pncjV5Gz41vxcf0JCSLSf36wsmKTE0+l7gOkwv7dEViQQyewaypBYFQDddseVFUQcqn8W
	 mzLLpsF1VXNJy3Y9q9DwGwLG+/ViHzvEDjty2xZ7YlenbG1pvxtKSC+YGmqMHS21PtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=LgvfwKEP;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAAC2606A31F;
	Mon, 28 Dec 2026 23:04:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=LgvfwKEP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=sE3iOpXPehHC4+JYomIyHjaRyTBpYArPp8GVjN5WQ7k=;
	t=1798499058; x=1799708658; b=LgvfwKEP9ebnT/CChdWQ7d76Nh27d0gzks7asRketHx49DU
	syMGZiMwb3YE2gvfJEhyyt0ChyAmiSdyUYvlgt7o+Wmb0Ugze1Vflz5GDXogY3kszMJWcd8KYouGt
	LbOP825lbDVGFteLR1PAfEl06wDA21A47gk8IV30dTVHoiN7bHLm6enKf2gykwkx8K603Jv1WtRY2
	+PJx4esRnQgzldxNYEQoArfyo5ERqz8ANV6LkI4WIfWlHBOgZXkrLAa5wcMTMS0vwITOBdph63xUe
	C9oe6H+VFrAw9ZHJM8MMX659iGCeH/yZmVp/MWR9ouXweSc1t9OKtKcyodAHIUpQ==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiJlH-0000000Fpxm-0WbW;
	Tue, 29 Dec 2026 00:04:15 +0100
Message-ID: <32637bed027b0e8235b353af73a5b394738b1c56.camel@sipsolutions.net>
Subject: Re: [PATCH wireless-next v5 12/19] wifi: mac80211: apply SMD
 indication and ST sub-states to STA
From: Johannes Berg <johannes@sipsolutions.net>
To: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Tue, 29 Dec 2026 00:04:13 +0100
In-Reply-To: <20261202-smd-v5-12-1b020be65c7c@oss.qualcomm.com> (sfid-20261202_112935_880327_F86BEDB9)
References: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
	 <20261202-smd-v5-12-1b020be65c7c@oss.qualcomm.com>
	 (sfid-20261202_112935_880327_F86BEDB9)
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

Probably not easy to change, but

> +static int sta_apply_st_state_flags(struct sta_info *sta,
> +				    u32 mask, u32 set)
> +{
> +	bool st_prepared, st_executing, st_dl_drain;
> +	u32 st_state_mask =3D BIT(NL80211_STA_FLAG_ST_PREPARED) |
> +			    BIT(NL80211_STA_FLAG_ST_EXECUTING) |
> +			    BIT(NL80211_STA_FLAG_ST_DL_DRAIN);
> +	u32 st_flags;
> +
> +	if (!(mask & st_state_mask))
> +		return 0;
> +
> +	st_flags =3D mask & st_state_mask & set;
> +	if (hweight32(st_flags) > 1)
> +		return -EINVAL;
> +
> +	st_prepared =3D st_flags & BIT(NL80211_STA_FLAG_ST_PREPARED);
> +	st_executing =3D st_flags & BIT(NL80211_STA_FLAG_ST_EXECUTING);
> +	st_dl_drain =3D st_flags & BIT(NL80211_STA_FLAG_ST_DL_DRAIN);
> +
> +	if (!test_sta_flag(sta, WLAN_STA_AUTHORIZED) &&
> +	    (st_executing || st_dl_drain))
> +		return -EINVAL;

These -EINVAL

>  static int sta_apply_parameters(struct ieee80211_local *local,
>  				struct sta_info *sta,
>  				struct station_parameters *params)
> @@ -2886,6 +2932,12 @@ static int sta_apply_parameters(struct ieee80211_l=
ocal *local,
>  	if (params->link_sta_params.mld_mac)
>  		sta->sta.mlo =3D true;
> =20
> +	if (sta->sta.smd_sta) {
> +		ret =3D sta_apply_st_state_flags(sta, mask, set);
> +		if (ret)
> +			return ret;

Can leave other changes applied that happened before in this function.

I think it's probably fine in practice, but maybe we should just not let
userspace make any other changes (in cfg80211) when changing the
substate?


Also the if (st_prepared) { ... } else if (st_executing) { ... } ...
will behave strangely if you clear a flag that wasn't set. The station
could e.g. be in PREPARED state, but then somehow userspace clears
EXECUTING flag and doesn't change anything else, st_flags will be zero,
so the flags go to none. This probably needs to consider the station's
actual state?

johannes
