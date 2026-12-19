Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797690177;
	b=ERyJdmtMbwiarPyo/7+JD28JsYqetWUhPfllO85AdjNuDR1qKGq1vbKL2Zdpgbhl3sEy
	 g4N/Kjm/TNY0rGbQs8jEb56xe+KJvqS1Zd2wUylKTmqV3tw18ryu5Zvc9M3Xk+AgfsgzQ
	 IDdcb4XDPbMDRB03dcGDxdmyhztx7SI3zVARs8sfBsF/MJ5hCWMFZ2hYts6+d/aODA9wn
	 Hq3iZvEBjSQcmLEeMIwaD0sm+qCNDV6e09shQHb3Agj0Po2BXRgkS4GlER8Im8Tkbejo2
	 EIgDM2/ZLcZAyn1AbluUimyO9U0hySLiC8riGwNbFlRKx7Oz3ho7TlLP6Ih2o3DFpRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797690177;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=W+HNygx5synFSDEo8MIzUaw5IBTtqe8yrIq+dAmQo2M=;
	b=nDKW600IMVoHgQlh5Feh4QZpPIjCa3U2ErFz67gpo0BtUqvxKFYtFtPGUiUwFqjAYYU3
	 El3oOh2VKwrCv91PG+a3ex4/4akgjHBR9Rdwao+ni1e/N1axTWaLnZ0+Z0K7aEKkQMHSd
	 okTpdcs2W5Km90vyT7KoVwZsZpE9uFngGKoYYADXWzD2mxsqZGMOSkj2UWiup5WRMoygv
	 5c1aGPlSuJjuuYxPwo9L4cCr+x9ab5mqO+ngco4EunnHIr/LS4CFoss+BDXG9Co/Vy/3P
	 8VZbzLg5KNIl/h4/AVqNWzS7lRJEUaIsU303txZpF3WYPbAK8CkwIFujA9SRIrZryWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bawxpBy2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F8B3606A32F;
	Sat, 19 Dec 2026 14:22:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bawxpBy2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2889F1F000D9;
	Sat, 19 Dec 2026 14:22:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797690176;
	bh=W+HNygx5synFSDEo8MIzUaw5IBTtqe8yrIq+dAmQo2M=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=bawxpBy2HVou74x43znPU+zAGdWTpI3FfzP2tO2+3zAd6PMb6YwOJLYIIt9KjMg/J
	 cAkSyyAwyziTKSnGuGi1K2g6S0sdRUvoiIVPWVG9gJOlMSgtF6sn8Ugg4kNtOzwjRI
	 shJtWK/sn3POOx8tlQdzKH0cQwqT0QdLJkru69NfL5qLW1yzxF0l+a7BQkNSREEMyz
	 rJjwV/jauwokE0QKGw4ueb6NTFFk97HRFAUBRlbe9n7huQp3+R3PUN2alVePVsDZHv
	 WWiE3Fu+gcribLj/G3DT33ZAjFCJ3Q7fL2nkqnnHMl6KiZolbs7BQPRkd0H6xisg4y
	 biWOobZ2o67Ew==
Date: Sat, 19 Dec 2026 06:22:55 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Vikas Gupta <vikas.gupta@broadcom.com>
Cc: netdev-bot+sashiko@kernel.org, davem@davemloft.net, edumazet@google.com,
 pabeni@redhat.com, andrew+netdev@lunn.ch, horms@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 bhargava.marreddy@broadcom.com, rahul-rg.gupta@broadcom.com,
 vsrama-krishna.nemani@broadcom.com, rajashekar.hudumula@broadcom.com,
 dharmender.garg@broadcom.com, ajit.khaparde@broadcom.com
Subject: Re: [PATCH net-next v12 05/10] bnge: add ethtool support to manage
 RSS contexts
Message-ID: <20261219062255.5780b374@kernel.org>
In-Reply-To: <CAHLZf_ticqZP0P8NZx8pW9+YmPkfY-BfwDaSsHNnBSzi=JAByg@mail.gmail.com>
References: <20261201132011.2705569-6-vikas.gupta@broadcom.com>
	<179648197746.3146.17151739096735720714@kernel.org>
	<CAHLZf_vRgPf-ExvHNa7nh8KVLeSTv-ErDFv66XsCQt+rZ_CGXw@mail.gmail.com>
	<20261218071859.5672865a@kernel.org>
	<CAHLZf_ticqZP0P8NZx8pW9+YmPkfY-BfwDaSsHNnBSzi=JAByg@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Sat, 19 Dec 2026 10:43:57 +0530 Vikas Gupta wrote:
> Thanks, I agree with your points.
>=20
> In the in-flight series the runtime firmware reservation is gone =E2=80=94
> ring layouts are
> validated against a local pool reserved once at probe, so the firmware ca=
n no
> longer grant fewer RX rings than requested on the ethtool -L path:
> https://lore.kernel.org/netdev/20261218055227.1230321-1-vikas.gupta@broad=
com.com/
>=20
> Please review the series above. On top of that I'll drop the
> extra-context resize/refill itself
> (bnge_refill_dflt_rss_ctxs() and the ethtool_rxfh_ctxs_resize()/notify pa=
th),
> so the driver only refreshes its own default table and never touches
> additional contexts.
> If this looks good, I'll post v2 with those changes.

What you linked doesn't build and net-next is now closed.

Please post just the incremental patch for net-next with
a Fixes tag to remove the incorrect handling of additional
contexts.
