Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.120.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227329;
	b=YQj1xyPSsFIE8IhKb4Vq04E/GLVnmUfM6vj4jSSme4ozuAtHsffuiBjsBTypeXnBiuqw
	 E+oEyB+KDAYhkDCJpcbaF7mko70tHgfG3XXFbBvJTAqptkNBZTUuq9NUJf/ia6+N262bh
	 g8iwFNeQwvryhRodLD26WuPot1e79rosvmImvysutoz/TiIHsQj32+ChVgdbKwWri5yh6
	 STnI72bJSgyl2nWhAP+v1bbSbE1F1/6B0YJaRFHneodH6NZG5fxdPkjxxZttpmvQMBVpU
	 mBjKXbYvN6ApTBnQckGmtFM+1wAXVF4PLmFK0DbH80QUFADzcNjr9JwEC7FG6aY0Nqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227329;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-Id:In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding:X-Spam_score:X-Spam_bar;
	bh=aXJHXw1KP0w9VnvuFrcCz1HhazikBcK16bay8RvqIBs=;
	b=LGwt1Wsm2bL94jz61QCyleOPJUImQEGkh+6pyrwWH286LwNPMdL7WbGAcNdow9dw06ij
	 8JkHNTLT6+Qe4hw7+P2uWhas6gHZxO9X861JPMR/ZFq1j/2LCQ3TUGXmSk9ze/CprTZph
	 3pmU5WZ47XS0bBLfSS0nY1e+k09kleRAUdz68avCEFLroFarG/qrj0F+k8roRQM2qRVrT
	 rP3O6FqlgJ1HYmlPsABJ7IZgjIHzj5wOesePRdPyfrovTvlwkHidHhi9zJGUjqJ63XFL4
	 02fBD7/GZCwOHOF4zLuSTLpL1CzvYpIv54lEcSaZFTZRYDp/KV7VLK3dlRMw67DEPDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hugovil.com;
	spf=pass smtp.mailfrom=hugovil.com;
	dkim=pass header.d=hugovil.com header.i=@hugovil.com header.a=rsa-sha256 header.s=default header.b=qDq41Sd+;
	arc=none smtp.remote-ip=162.243.120.170
Received: from mail.hugovil.com (mail.hugovil.com [162.243.120.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32098606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:02:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32098606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hugovil.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hugovil.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=hugovil.com header.i=@hugovil.com header.a=rsa-sha256 header.s=default header.b=qDq41Sd+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=hugovil.com
	; s=default; h=Content-Transfer-Encoding:Mime-Version:Message-Id:Subject:Cc:
	To:From:Date:subject:date:message-id:reply-to;
	bh=aXJHXw1KP0w9VnvuFrcCz1HhazikBcK16bay8RvqIBs=; b=qDq41Sd+IbuKG6Bh4aZG0hKYmq
	VbDM4PP4COp1MYpd1W0N56/OWPzHuY2CIKzoDe17ip+6L9GiH11fGSSL+OW+LbCMv4kpBgDRl47HK
	dDhyDUDDq1U2YM0YoAi02d4Jzvq+7cBO9ECSyJ3jVKqdxOx219A09jk/kLt+3iX3sltc=;
Received: from modemcable168.174-80-70.mc.videotron.ca ([70.80.174.168] helo=chambers)
	by mail.hugovil.com with esmtpa (Exim 4.98.2)
	(envelope-from <hugo@hugovil.com>)
	id 1xYmmV-000000003Z7-1Yyw;
	Wed, 02 Dec 2026 11:02:07 -0500
Date: Wed, 2 Dec 2026 11:02:06 -0500
From: Hugo Villeneuve <hugo@hugovil.com>
To: Rob Herring <robh@kernel.org>
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH] MAINTAINERS, mailmap: update my email address
Message-Id: <20261202110206.f177cbac36736deb49bd9e19@hugovil.com>
In-Reply-To: <20261202155356.GA2976898-robh@kernel.org>
References: <20261130144201.1018037-1-hugo@hugovil.com>
	<20261202155356.GA2976898-robh@kernel.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Spam_score: -2.0
X-Spam_bar: --

On Wed, 2 Dec 2026 09:53:56 -0600
Rob Herring <robh@kernel.org> wrote:

> On Mon, Nov 30, 2026 at 09:41:57AM -0500, Hugo Villeneuve wrote:
> > I no longer work for dimonoff, hvilleneuve@dimonoff.com corporate address
> > will be deactivated on november 27, so switch to my private address.
> > 
> > Signed-off-by: Hugo Villeneuve <hugo@hugovil.com>
> > ---
> >  .mailmap    | 1 +
> >  MAINTAINERS | 4 ++--
> >  2 files changed, 3 insertions(+), 2 deletions(-)
> 
> Applied this one too since it was listed as a dependency.
> 
> I updated the subject on both with your name as 'update my email' is not 
> too specific.
> 
> Rob

Ok, thank you.

-- 
Hugo Villeneuve
