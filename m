Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498402;
	b=5Y02l7XLjR8lG2zruGJIqL8elvVILllgI3Wmm0P7fh7Oy9PrdqtwEE/ULm6uVr4nY0Wv
	 ufKtv0PPmP18kC0lV8Bntw0iqx+M2lNmeyEjzecqo/L12j+kWoOZMwZV8JYOQQThU1onF
	 oHFKkWzknjRx0N1O7b4SAoMyBT2fCthRQLC+/+Wmvxd6xVa/RzxHZtUddY6mBg6Hl9XPF
	 fgut12GDMPRTg3ArAw2iWUk0sWhAx/H7clqwe9Ng6le/SqJzIlplyPhneC9pVNoT0adjg
	 0zjSI3uK3F5MxGzj84Lb81WGedY+sNA/eiCpJmmkxXT2Om56vEBzfq3W15GqZNZmMDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498402;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=OGhzA/WfILKeREGF+5pbiTwpkquMvqH8QoEZRkmTIWw=;
	b=4FjiA6npx3WMrbVJQm9VVAzD5Bxfc9AKpT6qL+nHaEV6Ka8dyH2w1LtcT6vHFobbF/I2
	 6xb2S86LwbrX/L/NtwYOUemGg0/BwlXjkh0lRhAU+O33sGnbBsRp/skAFRvjiWsVgIcUl
	 ow6NpDckBzJ8sbDoQnO7s/fQDW6evE3CsxxAm0O+bQp+0DgGd8WfEDg/6FCHqImktxOfH
	 5DzpTnPsmU+/yE06ZN11zuQLIbmOwCiuGZyrBx4Eg8QHa9JwSVD0tSjQHC8oFXVU8KyyW
	 yDCDbqstjqopmag01MTc2g1rfWThXIlb1aVFUby/2vtvUa5PjqSUz9c+wrEzQtTOPxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=w4HsxKqi;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA0E0606A31F;
	Mon, 28 Dec 2026 22:53:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=w4HsxKqi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=OGhzA/WfILKeREGF+5pbiTwpkquMvqH8QoEZRkmTIWw=;
	t=1798498401; x=1799708001; b=w4HsxKqij2iq+zBX/TwOSkoPcxoDeU4b6PkqI7Drr8rGTqr
	o7Aaj0zaFYNHsv0YOWqNUoZf8TnPE1k8tT3FHC924+6X4CCr1lxJ2AqKXrBMGPE8oimbPtlB2QBL7
	qyYVaGQVm7KppBT7JazDgDqd4y14SZkkZ6i44TVo+9yU++P/ccFOeHwhJxdIWDsfZjXPPjTSohT+H
	Acy7UwVZx79JNpmqfrBsqnRoWma9t8/90DN3SZRXSsB0PyrqAlq1qzfLXTbek+LLyvLpMMU3ELa9g
	VjpghL+gaLD8bRSg6V1Mcb9ViErgDQTJAVlQXQ6IqrgIj9aAOOI2XOAtJfQyQx0Q==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiJag-0000000Fl0y-00zz;
	Mon, 28 Dec 2026 23:53:18 +0100
Message-ID: <80eddac9045e25ee412e58eb1cb5bb6bac49dc78.camel@sipsolutions.net>
Subject: Re: [PATCH wireless-next v5 17/19] wifi: mac80211: add mac80211
 support to handle NL80211_CMD_SET_ST_CTX
From: Johannes Berg <johannes@sipsolutions.net>
To: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 28 Dec 2026 23:53:15 +0100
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
> cfg80211 supports NL80211_CMD_SET_ST_CTX on the target AP MLD for
> userspace to program the station's dynamic context on the TX and RX
> queues.
>=20
> Add mac80211 support to handle this command in driver and lower layers

Maybe that's getting too much for this patchset, but some of the state
really could/should be populated in mac80211, at least for some drivers
like hwsim?

johannes
