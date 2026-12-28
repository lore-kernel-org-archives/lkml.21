Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798493195;
	b=kyhvIliRuZDlxdYl94zTs2+7YGKY0qKiHOCYlflYM/IH6JSvEoJkkFzQPTa8aBxenSay
	 Yc+LhGC/n5VbCCkQYSLmI7T+XBYkkFJpWAo+KFhTfrtj09CGjIvix5Q22DdpDX4QsFkWw
	 Nbo4mT7XS35+OyGbTZkdBKwQSzLQ/VvRWxAx42jBRpNzf7xm9BEEbR6dKK7TZR40R8pXF
	 A7Z2zf84NtiOdW/0/D5nAltQ5qGk5+1vbUmOmdD6Hh4hiCabZ8wLyFv1tQKEy/nV54ghV
	 vmn/cZ3HXvQNxTt4f8/FKYnIAyTmwqk4FMhIcB4t2+RGZKxb/R/oVckX/xykXFZuyTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798493195;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=Gp1+prwHkeqyVIuXsw7jPxCuu0pp5tZeGR69cBouINU=;
	b=e82Rhgi+NGXerHmKcD/XbcVVAo7gA8dbzz8X1FWHn0k80jg/xH0S9TNCcINKpE/8WO17
	 17U5zmJZMa6QxVV9mELe6Ek0LbYU25TVC8XTbg284MsiDg1eoM2IBzecSUfoBjFwos85Z
	 vtzwRZO+gwyEmftci3xVnAg5cdOGSxKrm7wBgUIhwaYgR9HLVyE/iL0cZjVjtNRiS9nEu
	 eHZjHjhDO+nM3cujPRwzRhK9jqAARo38WQBjQ/xXUgTs4GAI3+6YMTTRKNa6TMoKj8fQt
	 fnDaMMOgh6uiugZzObfh6btUJKdfyp2dMoriWWY77AZLWu/KFBNV0O2FXsf95BniQ2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b="P6zmR/gX";
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5515606A31F;
	Mon, 28 Dec 2026 21:26:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=P6zmR/gX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=Gp1+prwHkeqyVIuXsw7jPxCuu0pp5tZeGR69cBouINU=;
	t=1798493194; x=1799702794; b=P6zmR/gXHmUGtzceT9T3e0Yqb85oJIoUjAP9MLDloi3CZH8
	6AaSnm/SoUW4esSxSZcqRQ280sLYJ260C9lNOIS55nZdmFxveLsadjcwF0GUB1O84UHXsz8nStXW8
	IBWbHJjy3Evnb/BD9AJ7TZaKu6Ox3tN4ObaKk/pmBxzEt+zlIaJHBj+3JITzf47aO/fpPjdfj97iX
	1DEJPOpjp+dcFHKrLzumRjs/l1TRmLiCl/xkIaK+0EJHJ8q7q9nOMGjsNae/G49P/fKotEYF3hcMs
	mvF0k4Wy8XBTUiUAqwrdwWZDI+vegYQXSZFSNuN+7dtqdXnczdoK1dgExRxIRCNA==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiIEd-0000000F8Le-0mV0;
	Mon, 28 Dec 2026 22:26:27 +0100
Message-ID: <4dcf1337457cf17a3327213e320bad5bc3b0f628.camel@sipsolutions.net>
Subject: Re: [PATCH wireless-next v5 3/6] wifi: mac80211: need the band only
 for a legacy rate in the AQL estimate
From: Johannes Berg <johannes@sipsolutions.net>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: linux-wireless@vger.kernel.org, Jeff Johnson <jjohnson@kernel.org>, 
 Baochen Qiang <baochen.qiang@oss.qualcomm.com>, Lorenzo Bianconi
 <lorenzo.bianconi@oss.qualcomm.com>,  Felix Fietkau	 <nbd@nbd.name>, Toke
 =?ISO-8859-1?Q?H=F8iland-J=F8rgensen?= <toke@toke.dk>,  Toke
 =?ISO-8859-1?Q?H=F8iland-J=F8rgensen?=	 <toke@redhat.com>,
 ath11k@lists.infradead.org, ath12k@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Date: Mon, 28 Dec 2026 22:26:26 +0100
In-Reply-To: <20261222221535.3685834-4-julius@bairaktaris.de>
References: <20261222221535.3685834-1-julius@bairaktaris.de>
	 <20261222221535.3685834-4-julius@bairaktaris.de>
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

On Tue, 2026-12-22 at 23:15 +0100, Julius Bairaktaris wrote:
>=20
> +static bool ieee80211_fill_legacy_rate(struct ieee80211_hw *hw,
> +				       struct ieee80211_rx_status *stat,
> +				       u8 band, u16 bitrate)
>  {
>  	struct ieee80211_supported_band *sband =3D hw->wiphy->bands[band];
>  	int i;
> =20
> -	if (!ri || !sband)
> -	    return false;
> +	if (!sband)
> +		return false;
> +
> +	for (i =3D 0; i < sband->n_bitrates; i++) {
> +		if (bitrate !=3D sband->bitrates[i].bitrate)
> +			continue;
> +
> +		stat->band =3D band;
> +		stat->rate_idx =3D i;
> +		return true;
> +	}
> +
> +	return false;
> +}
> +
> +static bool ieee80211_fill_rate_info(struct ieee80211_hw *hw,
> +				     struct ieee80211_rx_status *stat, u8 band,
> +				     struct rate_info *ri)
> +{
> +	if (!ri)
> +		return false;
> =20
>  	/*
>  	 * ieee80211_get_rate_duration() only handles these widths. Drivers
> @@ -678,13 +697,16 @@ static bool ieee80211_fill_rate_info(struct ieee802=
11_hw *hw,
>  	if (stat->encoding !=3D RX_ENC_LEGACY)
>  		return true;
> =20
> -	stat->rate_idx =3D 0;
> -	for (i =3D 0; i < sband->n_bitrates; i++) {
> -		if (ri->legacy !=3D sband->bitrates[i].bitrate)
> +	if (band < NUM_NL80211_BANDS)
> +		return ieee80211_fill_legacy_rate(hw, stat, band, ri->legacy);
> +
> +	/* every band that has the bitrate gives the same duration */
> +	for (band =3D 0; band < NUM_NL80211_BANDS; band++) {
> +		if (band =3D=3D NL80211_BAND_60GHZ || band =3D=3D NL80211_BAND_S1GHZ)
>  			continue;
> =20
> -		stat->rate_idx =3D i;
> -		return true;
> +		if (ieee80211_fill_legacy_rate(hw, stat, band, ri->legacy))
> +			return true;
>  	}

That now fills stat->band with a random band that happens to match the
rate?!

This isn't even the first patch I see that tries to look up things this
way, I think that whole story needs some thinking, not just throwing an
LLM at generating code.

pw-bot: cr

