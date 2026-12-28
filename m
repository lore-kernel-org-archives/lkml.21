Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499526;
	b=fTOSRYBojcj4UX9tWlWsoFA+fQXDAASIxyvxWLsmILLuotJsd80JF+vSQlujj3e4GYwn
	 B0DEDezjmtMeruNxY6aR10+hF14Ao8d74cFcine24dN9WCm956HLzL7TelJrLzYKsGWI8
	 pjU/1gpC0cg/80O3FBoOUsdL0Ll2PHGzHlMiPvqWBaJsDsuL4Auv2mMNwpnoeJdnwiWyn
	 N8VolicnEh/uAReHCHEYKToX16nr5lAAy8GI76UBlTZDlPZWdXoB5zTCkSLyIAQ5TDPQB
	 6Bmdvxs7cUB/yxoyIccArkq2h34ravIGAKkE+eRi/f6rUtKhkZ8/Mf3Cg0OD71qkCoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499526;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=NrVwC/x6HSz1Smd6GZ3pfNWQdKdUr+P4baxZJLygV08=;
	b=fZcj/cCgAsv1jc2l0LPVrz6RM4qgHCOTHqAQieh1z/gRO14e4986nVCw5qB0IjAcSkVh
	 CV+c27JQpRkSn1j5ASvrsEpA1P9SIkGcfZt1KZyn3iyDxl1TWgvyVh2Bm9SVJ9+nb3qLE
	 GEmNTNwZrIojkag5lIWbv9d0BY5gH2EZGaGfy+Jao7gI0My3yZanFLwDu5Er+6LB4K6b0
	 C9sA1XL0ChGnfXA4MKvJ+bNaJ69WjXxlTL0Qwfo7ls9DSEVVsdrFnxQt7VvXFZsP3qKKx
	 tI7iNQQUINnMBmiMUmi5su2LwE2klQr+gIPNUd3zgq7MQmx2qzX5C961yVJm5de8FLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=UClinyD8;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 670CE606A31F;
	Mon, 28 Dec 2026 23:12:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=UClinyD8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=NrVwC/x6HSz1Smd6GZ3pfNWQdKdUr+P4baxZJLygV08=;
	t=1798499526; x=1799709126; b=UClinyD8wZSCF7u+rEHW2Fq1rTzeU3MJ+/Y+eXz+R7VcfFk
	JkJt+uXKrGja+zEBLvva64Iv7c6IZPqX3GtxolykhWM+CShyjAdHd2vI5bmr/aVYicbc9ldBlT3mM
	H9wUx2pAoHScLxK2hYvjlBdOsbaGozjepizwgvi4DdybsVtmyK9JcKXdHfVYfLJ6O8MqXqTggfqYO
	JgQRyTeGz5H5ElrBwgFWNIYhOFjok+YfJsqXUaDC+Ji5pOn2ueVTTWNaAdMj3XlCofBK8nLlRuU9N
	zhytA4J2CsVRz/WSuVKtF0bC/Yq0Sgn+ge/+Tv8o7SNA4e2+pzm2k7y/hN8QSTNA==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiJso-0000000FtR1-3WBm;
	Tue, 29 Dec 2026 00:12:03 +0100
Message-ID: <4782879bb4a7ee099d87652e1d1f4232632b3520.camel@sipsolutions.net>
Subject: Re: [PATCH wireless-next v5 19/19] wifi: mac80211: define API to
 invoke ST Drain Completion event
From: Johannes Berg <johannes@sipsolutions.net>
To: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Tue, 29 Dec 2026 00:12:02 +0100
In-Reply-To: <20261202-smd-v5-19-1b020be65c7c@oss.qualcomm.com> (sfid-20261202_113007_191481_AE9302C0)
References: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
	 <20261202-smd-v5-19-1b020be65c7c@oss.qualcomm.com>
	 (sfid-20261202_113007_191481_AE9302C0)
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
> To indicate userspace the early termination of the DL draining period,
> define an API for drivers to invoke the ST Drain Completion event.
>=20
> Suggested-by: Rohan Dutta <drohan@qti.qualcomm.com>
> Signed-off-by: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
> ---
>  include/net/mac80211.h | 18 ++++++++++++++++++
>  1 file changed, 18 insertions(+)
>=20
> diff --git a/include/net/mac80211.h b/include/net/mac80211.h
> index 3d0297795081..c3492f733830 100644
> --- a/include/net/mac80211.h
> +++ b/include/net/mac80211.h
> @@ -8332,4 +8332,22 @@ void ieee80211_get_st_ctx_done(struct ieee80211_vi=
f *vif,
>  	if (wdev)
>  		cfg80211_notify_get_st_ctx_done(wdev, sta_addr, st_info);
>  }
> +
> +/**
> + * ieee80211_notify_st_drain_completion - notify downlink drain completi=
on for
> + *	an SMD station.
> + * @vif: virtual interface
> + * @sta_addr: non-AP MLD address the ST Draining is being completed
> + *
> + * Return: 0 if success, -EINVAL otherwise
> + */
> +static inline
> +void ieee80211_notify_st_drain_completion(struct ieee80211_vif *vif,
> +					  const u8 *sta_addr)

I'd probably line-break after void, but also, void function documenting
a return value?
