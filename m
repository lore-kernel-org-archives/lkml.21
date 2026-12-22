Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969912;
	b=XposJOgqf4/DkLfAN1IIdj+I7uRcXb3hIXCm9GM9T68Gi4ppw5VqDkrZgliX/vL4y4su
	 siips4We4Xe1274YUAVAQMePkSn5aP54YdnyAWR2rt+CT7N6xpbMU73043WkHxx7tIdSk
	 PPyuNJlIV2X+B0uE+ozdwq6a2iCU1viLrAkO3iXtQ5KPE1NZM4zHSjSVH78utVYPC0JST
	 MlPFq+4Vx4dRSc7FR+5+m3yj9I35/VBSx1KGAnAvX4qNN5orpS7vEpLbfRMsH2BEB0cp9
	 2utAQ7QcsugSJySzXx4GO0dk+oNWmpqjnYs/MSA6Ii+FxpgQg7Fq+5//Ng9Haq3pAyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969912;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=a9O1TMSIw3lekSUgLuSVfMQG7wr12pCSU/j1u7ofCI4=;
	b=CqGnZR9XhSoLOeDAfE2kf5m+I6DqdB3UcWRnppzw2Uz/E/lXYAFxpgtE/GZgdc5tXCu6
	 K5ia1E225BvRn+qkEpd7FtAUlfWRP6Cpn2+Y9FV+uOCcDCupfrgAizABOTvw3MRNcg8yq
	 f/tLJWaPrYyE1z1ABKYHxkpinirrwC+GE9fG1mqJDn0yAI6/HW2wbMnpVaNGd7bzXUvwq
	 TTDOjWD3pqh0gXL7crnExDy+H60WRMGpTvRwCrOZ34YK4N/HM2FMil2xeOpEuk1WiQwKE
	 OKtFKc5bC3E6+z7fVMQMI8YDFsP5MZc8zHS4Uq4xs1z6kOPupPgbMjDtwT3gFXmHjeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SeW+A9uO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BB7F606A31A;
	Tue, 22 Dec 2026 20:05:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SeW+A9uO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2DA11F000D9;
	Tue, 22 Dec 2026 20:05:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797969912;
	bh=a9O1TMSIw3lekSUgLuSVfMQG7wr12pCSU/j1u7ofCI4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=SeW+A9uO9aZ0ewWBH6SwhumCa9PWXHoukvwPxRf2bwen1SOPxBPDKByeF+4Yi572V
	 SWePMjwJCqaqFcOHmAEQADf6xcvs2nT6QqBCvtc3tIxpmBMm+aaYTAg57XC1yyFj+D
	 NtmBvW2FTHbG0KK62uAy4N8rt6DDpXdMjUHfWViynVmwe7uEwBZD3TRxmf1OLCj3cS
	 /RJVWxICfxZ3PGbKcPZdeLv41KJKn1VVcUfScPmXk98PCrFS/KCGB2iQtVumjjjMlu
	 HjQqHD+YDmooljZeOfR8FIubem18iheitFsNA3TgEt1gRim7hhsTRM3TAheJlN0es2
	 dp9ZwulhOw38A==
Date: Tue, 22 Dec 2026 12:05:11 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Javen <javen_xu@realsil.com.cn>
Cc: "andrew@lunn.ch" <andrew@lunn.ch>, "hkallweit1@gmail.com"
 <hkallweit1@gmail.com>, "linux@armlinux.org.uk" <linux@armlinux.org.uk>,
 "davem@davemloft.net" <davem@davemloft.net>, "edumazet@google.com"
 <edumazet@google.com>, "pabeni@redhat.com" <pabeni@redhat.com>,
 "nb@tipi-net.de" <nb@tipi-net.de>, "maxime.chevallier@bootlin.com"
 <maxime.chevallier@bootlin.com>, "netdev@vger.kernel.org"
 <netdev@vger.kernel.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>, "daniel@makrotopia.org"
 <daniel@makrotopia.org>, "vladimir.oltean@nxp.com"
 <vladimir.oltean@nxp.com>
Subject: Re: [PATCH net-next v8 1/4] net: ethtool: tsconfig: allow selecting
 a provider
Message-ID: <20261222120511.59be4527@kernel.org>
In-Reply-To: <b72f392c972347e8a60937794e27545c@realsil.com.cn>
References: <20261214064136.617-1-javen_xu@realsil.com.cn>
	<20261214064136.617-2-javen_xu@realsil.com.cn>
	<20261219131934.7a36dbf3@kernel.org>
	<b72f392c972347e8a60937794e27545c@realsil.com.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 21 Dec 2026 06:36:23 +0000 Javen wrote:
> >> when the device already has an active time stamping source: a MAC
> >> implementing ndo_hwtstamp_set(), a PHY flagged as default_timestamp,
> >> or a previously selected dev->hwprov.
> >>
> >> This patch makes it possible to select a PHY time stamper on a MAC
> >> without time stamping support. New phy drivers are expected to rely on
> >> dev->hwprov rather than default_timestamp.  
> >
> >This lacks context. Why do we have to select anything if there's only one
> >option? Cover letter also doesn't explain. Please improve the explanation, and
> >answer the unanswered Clashiko reports.  
> 
> Kernel uses the MAC as the time stamping source and new PHY drivers
> are not allowed to set default_timestamp. So on a MAC without
> hwtstamp support, the PHY cannot be auto-selected and has to be
> selected by user.

Not just this, but also why can't this happen automatically!?

Please note that net-next is closed.
