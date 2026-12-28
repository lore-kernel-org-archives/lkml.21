Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798502192;
	b=TFOfcIlLFEJrB78v4ltAlvj4vZP3O4OH2JCFI4v3t85ZbuIr9VvdsFksAXn2zVu0656T
	 0MRbYG06dSbKbCg7KrRVv4MJ+qDVHNQ8Fi3W/PgPzUYjdqxNMzR1gLEtgvYVAHHJfM6OH
	 A3mcCJM46MJnFaR5toLFoLqkE55ArU3zb8dLqrBVSnRoi8MM4E8WiJyrIi8kbTn9tdYXk
	 /fq7MQC4TSq6sX/jTjVqZCs9vdWACPTocXClscYhL9gHErm9KPTgfgd+ltune8rQ+qc18
	 IiVs84OoCmO2Dr9SUg0vYrnlCFzGcCrIQ3g9H8XK8dRSxBRT2MVUk1jlOek6lB4+Kig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798502192;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=lbUjwi/OkIZMY3AE1xh6qIFZqSXNSNJ23sECrysWjzg=;
	b=It7TVqAqszw8Pzp7ldP0/D3It9iONis+wS5wnAS4kBolOUO3wfm1DgZa4nmP0//+UIFx
	 o0sNFmLq/gCaksEKidqPejuCPZmSQQU5rIoLNNOVVrjxM0DLFbJpcP0e69YLVyyfQipkF
	 t1cBCFSQEBRLBUgG5BwJFamP9LcuMJHhTRbQunZr4UQ0sRyoVwdblJSQmHSHlmrpS/fdf
	 RDnQ1DZfmDM/QIcgf+VAtip1uBzB7WPPNi9Xz9X1GCmge0Rde9PXL5iiT6ZeeAaV4F0Mn
	 BS33bnQ1LF4c6L8l3Cl48egtGYVML2PH+RmP8LEAFSA4jVxdm39kCcR+K47waoxU8BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=SUknEyH3;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAC2A606A330;
	Mon, 28 Dec 2026 23:56:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=SUknEyH3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=lbUjwi/OkIZMY3AE1xh6qIFZqSXNSNJ23sECrysWjzg=;
	t=1798502191; x=1799711791; b=SUknEyH3H1LHabVwwn4BSInbDDV5m5k5MWiZtZNz/BQxhQc
	l1+FIGwj8hDsQ4ObENfscz/7ZFAxYGld5nyXhA3YTOPhgy0DyaKUnFuR3On1AaLHHfjqeyxHbucpz
	JR6HsyyMaKumBXtgABUEEXd2q0NfAhecjqzP49iyjSmRFHUxGiSoyYn3rhkC6a2CmukO4jtyCa9H9
	5tDie+UgItN09wbwIi+9UZ0Xw4fLLyipvgAWTq/vYm9mTDEVJxiu0FwwpO79c85aptofBfa3wcLWq
	2KrI7JL21j+7mej4nRsOCVz+9r5Txkyqelgn8Unz39LUBRlYuiPpNiZG0cwrsHAg==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiKZo-0000000GDQi-1wMf;
	Tue, 29 Dec 2026 00:56:28 +0100
Message-ID: <0e3c189537e55593fbd579151d059b358d72213a.camel@sipsolutions.net>
Subject: Re: [PATCH wireless-next v5 10/19] wifi: nl80211/cfg80211: add
 support for querying ST context for target AP MLD
From: Johannes Berg <johannes@sipsolutions.net>
To: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Tue, 29 Dec 2026 00:56:26 +0100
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

Come to think of it,


> +	int	(*get_st_ctx)(struct wiphy *wiphy, struct wireless_dev *wdev,
> +			      const u8 *addr, enum nl80211_st_ctx_type type);

Maybe we should give some small context to the driver here (ideally not
allocated though) that it gives back to us?

> +/**
> + * cfg80211_notify_get_st_ctx_done - deliver async GET_ST_CTX result to
> + *	userspace
> + * @wdev: wireless device that handled the request
> + * @sta_addr: non-AP MLD address the context was collected for
> + * @st_info: SMD Transition Info (set @st_info->ctx to NULL to indicate
> + *	failure)
> + *
> + * Sends a multicast %NL80211_CMD_ST_CTX_EVENT reply to userspace (MLME =
group).

Then this can just unicast directly back, which may be nicer?

But if we allocate some struct we need to track it etc. so that'd not
really be worth it.

johannes
