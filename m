Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798497705;
	b=OvZIXC0bWdfNdYkIDsEZzOSfw9Gbdk4DXeLaZyxnbz+Q2W/rkHvlvQX5LoXROmKYrTcn
	 nbqO5CbQIHCKd7lQJlCW4NdTuZNalR0B4z2pG0xxcad+PyoL2RajmD5K2LOhJcLPdmykn
	 xFmETLDvLNb5YX8dbHkQV0kc2D7ZD4vfYU6bvJxQeBvLvicndSCHyYBxP+jnXygnZAUsN
	 tMPtSsoho98mtI1xiczw08lTFw+Sf+VfVQy8k3WhWakKqP7tSTZMjIP23jTr8kU9+at+3
	 e7tcHPAEtANtTqq0X3SNEKWx5xlB2MKOEr1fM8cPBqVB+rUDoks0DCJI1kOF0ZEoVCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497705;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=/84sCQWkmIMPeR4VDqqTWYo/Rbq3kLWMeuXcXYo0gik=;
	b=KjcSegdAFNYLaPXDZ1bjl/phxDVjmlm2WMNiz/dXe7yrrj/51j4VTeh0PPuroWhWGpD+
	 tO7/EHzFY55xE4aOSPUsevYisGAYV/mwRHPJd8Oh2V4jnitOUedRYipjFcI6xHDtw6TD4
	 6PbrQxapzKBRb6hx5cUYosoe5jOihTM3PS6Xyw6hEgtU51OEiRkZuLECXnZ2WkgOicIYv
	 QJyMXS3Zsd5wbHElyi2uRMssz9rwDNweFMx7YpB5/dJv3SP+Kyl67ISIPeuXDu8TFAQu9
	 p+cddv8P3rJGSIMQOEhSzs+3BbSzUdGLsjBzfzHH49h0ox5Ix7LirYxAMnUuT70WSOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=ktrx3ddi;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1B7D606A31F;
	Mon, 28 Dec 2026 22:41:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=ktrx3ddi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=/84sCQWkmIMPeR4VDqqTWYo/Rbq3kLWMeuXcXYo0gik=;
	t=1798497704; x=1799707304; b=ktrx3ddi9Iafqhl24gvOeAn+DoYAbXNWrxvFY7/zT8Dlmqg
	ykOEAg+GV+j6G4xl6CLxI/o4EoxLuH3tpdwA3xhSWeG99KCGO3b5M2ypMY8dsf5+7GYihSec7EH/0
	j/6/zU5Mesr2oxWgxm7RiDlqu1quFE3KGfCYuWqP8hpwb8ofmsGP7iHvR9fSz3d0Sd0jfeHAly1kQ
	jKVp2azangQT+CvDh94A+TTTAZq7tmY+m8smTcXcRXigVqtGzlc6/urg8OXeeCntcKsPDSfOh/TLz
	nehGSTngZjScoHHc6vvXKDaxyWfXe2n6Te4fwG+42hEj5YguBeol6r4B08zWxkBQ==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiJPQ-0000000Fg2I-3gTl;
	Mon, 28 Dec 2026 23:41:41 +0100
Message-ID: <8e02a41ce5780c0eefd60ea60474190d1ee8aa4f.camel@sipsolutions.net>
Subject: Re: [PATCH wireless-next v5 14/19] wifi: mac80211: filter uplink
 and downlink frames based on ST states
From: Johannes Berg <johannes@sipsolutions.net>
To: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 28 Dec 2026 23:41:39 +0100
In-Reply-To: <20261202-smd-v5-14-1b020be65c7c@oss.qualcomm.com>
References: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
	 <20261202-smd-v5-14-1b020be65c7c@oss.qualcomm.com>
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
> =20
> +static ieee80211_tx_result debug_noinline
> +ieee80211_tx_h_st_state(struct ieee80211_tx_data *tx)

You call this before rx_h_decrypt(),

> +	case IEEE80211_STA_ST_PREPARED:
> +		/* 4a: Class 3 disallowed except ST Execution Response */
> +		if (ieee80211_is_st_exec_resp(tx->skb))

but checks like this access the frame content. That's not likely to be a
problem in practice with hardware crypto, but it's weird to do before
the checks, and maybe someone will do it with software crypto.

Probably just call it later?

johannes
--=20
pw-bot: cr
