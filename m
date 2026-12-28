Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498493;
	b=T5xXiJ+Ad+FlJ3aMprKsPd4nZPe33eCXcgouHmdMfEbhVN9Kf3g5MKdG1vbmdelHNuKj
	 MIHouo8kXM6rMr7pnD1FyAosyc7wDekDy88WSD/DFNV+ABHe/j6HmcK+5NwXlg1J79jWc
	 x0J7Fj+/1PK9npFD1SmRYYlOtJHWX61XVRW97A5M4PZHrJPHgsCsCwEWaD8VCDPT6ARU/
	 tohsSPMx91mIUQinCV0j4MXw/bhxayyp6NfUCKi6JVpfrDVywqNGagNTYbWtyb5Yyt9fq
	 czjnCfKpgiq6bGSCvs828HJJDsNXJvoBPJ7MdqZYLXX/0Y+KzteBcrhh15euLHaR58w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498493;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=sUDAW6XkzvKtxBLdpuooMbxf7mZjh5+d9mXGazaSfRA=;
	b=StBOMk0jxUKML7WHL0laRBhtZYIto65zMZ3fZOIn2riYbE1Mr0FDlPy9Y5YNyWgbxqfP
	 mhJhBOvv8o6EdCYSXWFD2Mow3Gacy/Li5aHlp44Q4GnaPiVrM21Zo17vLRP6UkCY1ZYZI
	 tCIwnJoeA9ebpc3HVKmPKEd+NrCsOEMBU2NbTMHcPqiJkGhOWTE8gm6DcUYUHO2ZPiv2i
	 7ZCTwQ1uZFhg1AlC91mGSgt91RfAOOfiqIM5U9WyY2fZ14wpfqwPum/Z9o0osJDWJSqHz
	 aQK+i/LXq0lLeVEBP+7mfTkznt2PAsAXYVFnr4hrvJ7xySHbfcXCXq8nnBvit6hfKUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=Ph54YHEl;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8064606A68A;
	Mon, 28 Dec 2026 22:54:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=Ph54YHEl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=sUDAW6XkzvKtxBLdpuooMbxf7mZjh5+d9mXGazaSfRA=;
	t=1798498489; x=1799708089; b=Ph54YHElo8q9GyyQBmuGXDOQ/IaAXVx9RJRjUGr9LCsyYjm
	8ZAEHPAEviPKZ94XFIqtYKr+MPMwOyIBzecOI2Qbb6dTAy/8Pu3hvE6URl5YT0d3RPY4LyF+qq1iC
	0UlkNXckZTreTzWTPMxhRlyTx5vZbPGMvxX0f3nDhqhkYLOuJBJHmLctCqQk276SYMmU33Gb3UFmo
	aHXx8/mLSovP692YLdpQ1r6RFonA0DLfJ2xIaKgDrFZt/ED+RDKRGSYEnZ86l1uocf6eXn6vs+/BW
	ekn69aEds39+wyqesQ6TgyFjX1Jk8QfnrK5ykMJ/rPtZn8GZKdxGc715Ny7lwmEw==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiJc5-0000000Flg3-3Y84;
	Mon, 28 Dec 2026 23:54:46 +0100
Message-ID: <ec0a7098b85d947f4910026c0e869e96a91e244b.camel@sipsolutions.net>
Subject: Re: [PATCH wireless-next v5 03/19] wifi: nl80211: add ST sub-state
 STA flags for non-AP MLD
From: Johannes Berg <johannes@sipsolutions.net>
To: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 28 Dec 2026 23:54:45 +0100
In-Reply-To: <20261202-smd-v5-3-1b020be65c7c@oss.qualcomm.com>
References: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
	 <20261202-smd-v5-3-1b020be65c7c@oss.qualcomm.com>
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


> @@ -9393,7 +9401,10 @@ int cfg80211_check_station_change(struct wiphy *wi=
phy,
>  				  BIT(NL80211_STA_FLAG_WME) |
>  				  BIT(NL80211_STA_FLAG_MFP) |
>  				  BIT(NL80211_STA_FLAG_SPP_AMSDU) |
> -				  BIT(NL80211_STA_FLAG_CIP)))
> +				  BIT(NL80211_STA_FLAG_CIP) |
> +				  BIT(NL80211_STA_FLAG_ST_PREPARED) |
> +				  BIT(NL80211_STA_FLAG_ST_EXECUTING) |
> +				  BIT(NL80211_STA_FLAG_ST_DL_DRAIN)))
>  			return -EINVAL;
> =20
>  		/* but authenticated/associated only if driver handles it */

don't we need a similar check to the one that follows this comment?

johannes
