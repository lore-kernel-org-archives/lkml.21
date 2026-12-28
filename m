Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798497749;
	b=PLb6SjYROoIW4M6btHEo0/RZzV2kvFo4oTVhJH5qfD+0HO+Je4nNnIaPLg4YqvOmxcTx
	 ZHmr2FaIlwf/YXiK47fR9TUA+Kz1Znz2D1uUVqfPGxjIKX6BwFunZ+YRw8kpFDr8cVC16
	 WyFeNx5XTSGmyse5jxv0j0U02U/L9vtAfC2/s1gbOIwcstT2obi7NqeXBW8hbjmKIwhw4
	 YdROeqHv6+eA1Qgl/K7KXKx4Wj3TTegQFpwKIDhGV7w3jS9fxU9lv3qSWlBH0U2d1HZm/
	 J3ssbOxz6LFxOEdc5cZQYRE2z/iyQToRnFUSNew0jXleuNxfxla6P7GNYPzuLUTYKHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497749;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=0s1dpH2PTyIy0LcT1dyrgJ9WJS5HNUSL9qEwpZrTyAA=;
	b=uFW93myqF9Dlpd9ODcdC1kBXgPzHheTL+XiWK6Tp+rRQxUIpXgETrO6+eBz5NdjNMWgs
	 PVN5t4w1vKnS33hZ4uwkZ3nHPw5qVxKr+9eszSY6jgYjr1VKHkeVtrFKlVfJ3FJayGgnN
	 YQA33d5+r5yk0+HM40U/RtpDUQFPNAE8BTZRzbva03X/HFhtzWScjWbj24ZgZmTkhgaNd
	 g6c8sKEsxEnVNrW7j2yIEbJWSQNnZxpgCHcEPVC5K2I095ThVt3MxpxgCOfURP6W10rS1
	 CxceTY9XSj1YKdK7yHDwhOweD2GASITNNuP50OswTQaZy6R7Q9M0lUIDyPLmbR3NlGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b="W5Y/cvIt";
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65AC9606A335;
	Mon, 28 Dec 2026 22:42:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=W5Y/cvIt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=0s1dpH2PTyIy0LcT1dyrgJ9WJS5HNUSL9qEwpZrTyAA=;
	t=1798497749; x=1799707349; b=W5Y/cvItLdfYWPPMYlz39lUr/G8HBBUrE0rl6IK7eL0gN7G
	ImGF3wVAANAwnSIxBK/c1NKBFSvsjQTl5jS+RforKc2LR8D/IQqn7yDY+wHpDwbnCz1E+g4rj1Hmq
	t+3fwDK+ONENNTD6zhX3wQY9nWiX32WuM+3xgJflJbIg9aMtxRPxgeuevNtkpLFDiIOVbDqDHPqFr
	GH+HnbKKbAYXbmdXhiR8tzm+TGNxVlwgPtcHeNsq931eJEvhzwToKHn4D1RjP7XhITIf5NgUvHoa3
	fWWe03BhXQeeDeAVdAvii85sXABhmnMzqdtFw9VsA3DSj7hTawkVingDmPrgmRaQ==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiJQ9-0000000FgNT-3huo;
	Mon, 28 Dec 2026 23:42:26 +0100
Message-ID: <322b610eb8969f61f4a78c0fb4a008321087c940.camel@sipsolutions.net>
Subject: Re: [PATCH wireless-next v5 14/19] wifi: mac80211: filter uplink
 and downlink frames based on ST states
From: Johannes Berg <johannes@sipsolutions.net>
To: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 28 Dec 2026 23:42:23 +0100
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
> Add the filters in both tx and rx handlers to implement the conditions
> to avoid exchanging those frames while the station is transitioning
> 'seamlessly' (state-4) to the target AP MLD. The unexpected frames will
> cause out-of-state operations and leaks in the context transferred.

Oh, also, fast-rx doesn't filter these? Not sure we strictly need to,
but it's strange?

johannes
