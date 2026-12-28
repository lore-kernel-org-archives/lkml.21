Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499270;
	b=dbJk1ZwsVl4/OyXiQ7KdM8xRuZVds87Z+QJQM7juz2/xIhb/q7eOQqRwdazlgtOFzdWp
	 EkUJU3YXjsC9tWMbVPh2FYY7xZhDhJ8IAZoCsTnrDyrkw2JrlG08bYATEPcCTnWfM38d/
	 ydkonCOaLuxBKIzit4vjPwtYZOxFSUdVCzJz2sub1Y5raaOfnN1Ol+TpUpt73XwhUcKvj
	 HxLjEaQDHBtKf0uYPiLmg53fdd/fy+P1xcNE0GIRaoUbr4YgRUQjHg0sTLt45RPhdeFmX
	 /aZpxaBL1RQWTY4G2wyrQ2CmH2NbVkHdjLINbk7rlKIVGDw4wIf/rmbEPRs3kWwyeDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499270;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=ZLsVR8uX+nHJftix0Afp0DMeBkC7GoyU5whAkOKbtEg=;
	b=fuyndxF16GNtfZ3c99lGzUef/QoQJ4wsopQmQv00fXGv4qOt7sierzDhUEYRZMikVkYt
	 GcmnSOivN7Kq7Yt5HyARO0snEcnFPIc0Tu0xkFziCtPg36GoNcD818e5Eh9i/0Y+s9Aak
	 LxvOzxFGVVeyin7J1nbf39uFUDj5BrPtweehMSUMTVyOmhiQfVyepS0JTt6OPM6mweLsT
	 sqhFECArH2blU9KPGjwhG5JQ2HDlbvInIdANw9vs0ov7mlEw+Mmx6Tk8a14oiLKuDKTDw
	 miaqMa0OJ7pOt5kdSCwFFgSI9SbBTK5VLMIDNiK6+QfueoSMKjXNh9hNblSpeA37jKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=eHr9tbt0;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19F00606A31F;
	Mon, 28 Dec 2026 23:07:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=eHr9tbt0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=ZLsVR8uX+nHJftix0Afp0DMeBkC7GoyU5whAkOKbtEg=;
	t=1798499269; x=1799708869; b=eHr9tbt0Q+4PgOtFYHsOFMURwR2SDKVn2YbjWlWR5FCn4Wg
	0aksTCeS2IG6ewVTtsZ4s+hSZdhOGoYHTw+2LMD2vv3EeMoNNJZhrxccqr/C2k/Mt4IsKBUJ3v3a2
	FJQ+Ct7RfDuGTL3QrchzNqu+rGrbbskzZQIj0RKie87Tu6XOeghO2RneVCAOi6H8PXkdz3fxmaNmZ
	yFGUnNKFfHnY/wLo6drglYLmOcpyklwhuD244VgWmt2+1OLo/NLPQPZcY5thkzeg0O4jsJv5hEJXp
	I32liLFVyc5zgKThfZanUNEHiof+B2gVT+9Z/2lQNUBcpKk67rvEuMJScTZrJpzA==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiJof-0000000FrUS-3zQv;
	Tue, 29 Dec 2026 00:07:46 +0100
Message-ID: <310ca2a01ba43a15d1742e617619424c201ebdc4.camel@sipsolutions.net>
Subject: Re: [PATCH wireless-next v5 12/19] wifi: mac80211: apply SMD
 indication and ST sub-states to STA
From: Johannes Berg <johannes@sipsolutions.net>
To: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Tue, 29 Dec 2026 00:07:40 +0100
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

And actually ...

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

isn't this static and could be in mac80211? You _should_ consider the
station's flags as I wrote before, but this part is something you could
do in cfg80211 first?

> +
> +	st_prepared =3D st_flags & BIT(NL80211_STA_FLAG_ST_PREPARED);
> +	st_executing =3D st_flags & BIT(NL80211_STA_FLAG_ST_EXECUTING);
> +	st_dl_drain =3D st_flags & BIT(NL80211_STA_FLAG_ST_DL_DRAIN);
> +
> +	if (!test_sta_flag(sta, WLAN_STA_AUTHORIZED) &&
> +	    (st_executing || st_dl_drain))
> +		return -EINVAL;
> +
> +	if (st_prepared) {
> +		set_sta_flag(sta, WLAN_STA_ST_PREPARED);
> +		clear_sta_flag(sta, WLAN_STA_ST_EXECUTING);
> +		clear_sta_flag(sta, WLAN_STA_ST_DL_DRAIN);

You also never even really check these flags, the traffic filtering
using sta->st_state, so maybe we don't need them anyway? If it's for
debugfs we can expose st_state and it'll be simpler to use?

johannes
