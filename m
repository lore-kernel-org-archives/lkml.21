Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498147;
	b=UkBeUPuxb4OBlUhMOIw2QeHtXzzfG62rFfYZMJm9D3ItOTjMYyul3EtfyP2dO155r1UT
	 NIzZIDipu+RG1fydkrX7AFUmcwt9ZEqtyCofeV4L/xqxpGsJyTk7nBLVhF/bM6ccRv3DJ
	 3PW/qrfi0n6XCurr8KzVwX8j714X1/hOjiIuK3CZsAGIuOMgpXq4mShAQv6AG1rhql/X7
	 1u+1ehLIBicrgUeZ7SSQia57z3TpTOvXVWEC7aLi7XfC5YOIf7LW4JY0BMeWXB+3Rg/oQ
	 0bMeZm2gEbZoZVRBsWii7lUmyLfxMdubw3aHAZpRX9uW29MEW62PLkaJD4hVw/ll+WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498147;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=NmMPDINnaNDqpEdWjTdOux0ArvpDokLU1czptwrgBMA=;
	b=brpP9WnuhC9PziTvgO4uCDJ9OpEK1Z0ejfXT8feYThQq6KviQqoFTr8HHENHBKTold51
	 ubjFNBE5PW5jy6+e8HKJNNZtlJERgqpIfFVC4jfnWQSVPCGOwxHeNZ/pwfy8fEnXKVfot
	 L2ilnY296VynOvADTA898zQG2SvKcVosvrxJfM1IAYOVaNBs57aDYm6zFAnzqjMi1mGgY
	 XvwHuZaC1xABJKacWFWu21Ic8KvTXYMsox9VraIXECrMEIuQKwtXO8WRtxtPgK0dq9mfa
	 CZYoOH++2E4ZXnxdBvRHJkad3RF9qna75JMiGGdCgGmFoJz4r4dsLSZHrwr3GjnDOeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=f868aQEH;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E17606A692;
	Mon, 28 Dec 2026 22:49:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=f868aQEH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=NmMPDINnaNDqpEdWjTdOux0ArvpDokLU1czptwrgBMA=;
	t=1798498146; x=1799707746; b=f868aQEHe9KGlT1n3CxzQDTTE9Pc7mZdZvPyowjiRM6Hj2U
	YTCi/PE2vK7zTOgxY04DQDnPjqpt6CAnUDB0D1cWqSI2pZ5xi87TBeZKkJCKKo5+2oZ+ToeXYd2Jn
	7UHOu5PsJlNAIMRtUS0UGsWNjIoQQ5wDCRN7McrZKQb1JWOh28u9iVPR+xDu8eaBNrBv6ZLdmSmJZ
	6iP068BZsXMHCu2iMEwOXCcYqg+ScLcyfYFuNzeVC5EXKq9xJ/UPS6aF4734Js1zyYTq1oyPYFOvc
	NLs2x861rxLVYXF2MJT3sLbIWEGmEbEsqqL/CDa0bo3+5gbUMYhb5Yb+yr9tKN1w==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiJWZ-0000000FjCg-0huQ;
	Mon, 28 Dec 2026 23:49:03 +0100
Message-ID: <c47603a220f1ee75ad92877261b550eb5dee6dfa.camel@sipsolutions.net>
Subject: Re: [PATCH wireless-next v5 09/19] wifi: nl80211/cfg80211: add
 support for ST context programming
From: Johannes Berg <johannes@sipsolutions.net>
To: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 28 Dec 2026 23:49:02 +0100
In-Reply-To: <20261202-smd-v5-9-1b020be65c7c@oss.qualcomm.com>
References: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
	 <20261202-smd-v5-9-1b020be65c7c@oss.qualcomm.com>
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
> +static int nl80211_parse_st_ctx(struct genl_info *info,
> +				struct cfg80211_smd_transition_info *st_info)
> +{
> +	struct nlattr *ctx_tb[NL80211_ST_CTX_INFO_ATTR_MAX + 1];
> +	struct nlattr *tb[NL80211_ST_CTX_ATTR_MAX + 1];
> +	struct ieee80211_st_ctx *ctx;
> +	struct nlattr *ba_attr;
> +
> +	st_info->ctx =3D NULL;
> +
> +	ctx =3D kzalloc_obj(*ctx);
> +	if (!ctx)
> +		return -ENOMEM;
> +
> +	nla_parse_nested(tb, NL80211_ST_CTX_ATTR_MAX,
> +			 info->attrs[NL80211_ATTR_ST_CTX], NULL, NULL);
> +
> +	ctx->no_dl_sn_transfer =3D 1;
> +	ctx->no_ul_sn_transfer =3D 1;
> +
> +	/* DL Context */
> +	if (tb[NL80211_ST_CTX_ATTR_DL]) {
> +		nla_parse_nested(ctx_tb, NL80211_ST_CTX_INFO_ATTR_MAX,
> +				 tb[NL80211_ST_CTX_ATTR_DL], NULL, NULL);
> +
> +		if (ctx_tb[NL80211_ST_CTX_INFO_ATTR_SN]) {
> +			struct nlattr *sn_attr;
> +			int n_tids =3D 0;
> +			int rem, tid;
> +
> +			nla_for_each_nested(sn_attr,
> +					    ctx_tb[NL80211_ST_CTX_INFO_ATTR_SN],
> +					    rem) {
> +				struct nlattr *per_tid[NL80211_ST_CTX_INFO_ATTR_MAX + 1];
> +				struct nlattr *sn;
> +
> +				tid =3D nla_type(sn_attr) - 1;

Things really seem nested too deeply in this code.

> +			nla_for_each_nested(pn_attr,
> +					    ctx_tb[NL80211_ST_CTX_INFO_ATTR_UL_PN],
> +					    rem) {
> +				struct nlattr *per_tid[NL80211_ST_CTX_INFO_ATTR_MAX + 1];

...

> +				memcpy(ctx->ul.pn[tid], pn, nla_len(pn));

What?

> +			ctx->pn_valid =3D 1;

You set pn_valid=3D1 a few times, though a bit confusingly split out over
UL and DL context parsing. That seems wrong. Perhaps your parsing code
should accept only all or nothing, not every individual "do I have DL
PN" and "do I have UL PN" separately, etc. That'd also help with the
nesting levels.

Same for mgmt_tid_valid with different values, and valid_tid_bitmap for
SN and BA params. The driver takes whatever values (zeroes) are in the
allocated struct, presumably, but is that intended? But if that's
intended, why even have the validity bits?

johannes
