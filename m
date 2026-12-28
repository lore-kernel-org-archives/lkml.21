Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498548;
	b=rmtNv/jc5HKJjcovxdmL7ARTtzW9Yypv9xe4dhmufWooxFvpCaBVzVZJ1rAc8sb7hX9q
	 ZnUggxNFMdYYiV+UEJDS8/QmabebpiU79RylShOAcdQQRCAcy/nHeG/AjZtM/iBh5GTcq
	 V87z/cW2Mi+tMEs6QxanKkPvB6YANwWC+K/r0y69RfB7/lpmUjkIEVKhyVg5dS2ZbxYyO
	 otz2f1pdao1vXAISNWjIAJL+EVJLJQnP0JZVozHL7VCJImgqGmD4QiYAwFFJAeUizFGro
	 3ZwFlF6T2lRMQERkdWyBdCIdQyK0zG3NqN8zIB/p5ynJL0oRDJZBYgx5ccBYiTkgvcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498548;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=D349N3HlwqB/KOYutZv66kzUX4qe70YiPaInkfORY3s=;
	b=p/pBGsaMuUCzxCjCd2OnqZlIgF8b4nourHkkPDks+dRamzjTCQgNYcHyiao/e3fvHsXj
	 c4GtslGw3Bbpk/EjGuK7sytZ2UyIfeCy5PF0+DwAlx94M8F9ocIVsjkRoOfVZa5db3VDt
	 PdcF33Df+rUHgxQbp1qCzr//WNGMdU3MOnR/tqX1k/uf+moYqGSJVHRDE67jWVkLdF4SD
	 nh+AAyGT5v/M7P9oVHTRChK4FJYXGRDDicU5taG+yB9SC5ZPTuLCR40iBUrX6n5WgorXC
	 j3LQ3CxTyU6vIWP8tSaVjeDr21PDKsfEdevKSeQ0PZPT6/KB3IqsBG4Q8vDyD1AeybQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=JB+ClhhG;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B04C606A693;
	Mon, 28 Dec 2026 22:55:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=JB+ClhhG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=D349N3HlwqB/KOYutZv66kzUX4qe70YiPaInkfORY3s=;
	t=1798498547; x=1799708147; b=JB+ClhhGmZ1kkygpC1OM4Ph5RIedT5ijVXI59qLpxkb2oHO
	XJQuEnfVMRrNdBdLnETUbscLi9yCs2sfHDwM8Iq+eBRL2ZWhRLfN4wZ4gAjSO6gsT/e1qNE3LXjyI
	def7lcFoLD74NuSF1ldLEHHOahPdvruGi07uzZfSbFvaIBJlyhG6yNPZJIQ4Y9TH5gAUVVE0Xcus2
	fJjN9XMLRX9rbnx44bPRMEJKWN4cXVxOcCJYnj1LfKkSO4Q+7SQvizSk4H6fYcQDCLLtzeKl4ClzF
	DqYqITkC2JaMaS3H4tbDl8N1L5oIV4e4h+2D3yfUAqq0CZs7h5X2VL1f0wC19hzQ==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiJd1-0000000Fm7l-3jZ6;
	Mon, 28 Dec 2026 23:55:44 +0100
Message-ID: <fe28363107566897756d1cf35dada083aacb7e22.camel@sipsolutions.net>
Subject: Re: [PATCH wireless-next v5 10/19] wifi: nl80211/cfg80211: add
 support for querying ST context for target AP MLD
From: Johannes Berg <johannes@sipsolutions.net>
To: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 28 Dec 2026 23:55:43 +0100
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

On Wed, 2026-12-02 at 15:58 +0530, Pooventhiran G wrote:
>=20
> +static int nl80211_get_st_ctx(struct sk_buff *skb, struct genl_info *inf=
o)
> +{
> +	struct cfg80211_registered_device *rdev =3D info->user_ptr[0];
> +	struct net_device *dev =3D info->user_ptr[1];
> +	struct wireless_dev *wdev =3D dev->ieee80211_ptr;
> +	enum nl80211_st_ctx_type type;
> +	const u8 *addr =3D NULL;
> +	int err;
> +
> +	if (!rdev->ops->get_st_ctx)
> +		return -EOPNOTSUPP;
>=20

This doesn't do much for mac80211 drivers, should check the feature
flag? Same for other APIs I guess.

johannes
