Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309396;
	b=DTd/ApPlebrNeGNBEwH6S4pxJSIdGz3ICSRz8uRVLCCm9idwNf2Agtpt93vUZq9B6VZg
	 U7ismnKUOdXU7ldDFn3bS4zTIK4W8g29yE72GRk3dziqkTSJ3uuvD7VPCkNkMidVLncvA
	 Xvn2+fB6n/KJ/JXDrJQpiMnIXMdd4bo25kZhGAYsalg+jxgVVHfpqoDK7o6KS9I1X5o8W
	 FrRcu/fiHHuUVWQBwOnpjMFevDI8k5Gh9CedxObSyQ7KbkANmy0+2vrRPGCKTFmvLCLdK
	 fJs842nPOw8exKPFTpO+PlwWty9cxIj4A4uVZ8Ka/sdtamVtBgU4Z5cXMvL9UphAouA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309396;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=gJHyX7Qw8JfaWig5f9wzcO2hFZ2XD+o4SLO8hFejOGkqmgmUkoCFIzkifKlK9X+o5Ni1
	 enbILMN0YqEketw2a2NRdNvO8+jqQHv5AMLtMKsSkau/ceggvg+94K+U1NRmiSOaLb2tB
	 N8cOmgwTdUrwPbLMTdPVrlGoZcAhyb9y/jUKZLXMNn2zFBHpB0BLozf5JDWN2lY4PuDoG
	 gY4niDlpX7w0XfCnF0VnHs7CEGRhzuk8gnenJkGMkrluB08mqDeswfZYBO42CyMg2lqfG
	 /uDVWdYbEJk4lLwFWAo3mMavsowVgvq0uxT19OVgBPiYU9kEC2CcYfssERtUweRw9ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kryu8qvw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 017DA606A339;
	Thu,  3 Dec 2026 14:49:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kryu8qvw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A64B1F00893;
	Thu,  3 Dec 2026 14:49:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796309395;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kryu8qvwZ8ITGsL4wgLo0lcnjQDe/a9sigtocMOQugYjXA8T5jkFkyvxU/NmLXRp/
	 GSWSJKKnnP2sp1be9EsnAn1rN1JTYkzp3a4FbWHmINUkPAjXBpiwb7PtBL/xCuIpgp
	 eljmXtfOJUWM9FruzlJxb9uZqqvsGU07xGOus8vSLWXTsv0NPkqYUHULNoBzr3WBdl
	 6RjyoAZ7/3z00coGSidU6F9ppZ+VAlr4cLI7qZwomcZfBwUFARjB5H+33wXEDC/W9A
	 TFvawlvMy3RPnKBJMB2U8duDsB7qgtRog4DhjBiaQcAh+QCr4d6sx8f/rniY7geaUt
	 k+3uPPLbicpYw==
From: netdev-bot+sinfo@kernel.org
To: Kory Maincent <kory.maincent@bootlin.com>
Cc: Paolo Abeni <pabeni@redhat.com>, Oleksij Rempel <o.rempel@pengutronix.de>,
 Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, Phil.Edworthy@addsecure.com,
 Sashiko <sashiko-bot@kernel.org>, thomas.petazzoni@bootlin.com,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>
Subject: 
 Re: [PATCH net] net: pse-pd: tps23881: Fix FOLDBACK register access width
Date: Thu, 03 Dec 2026 14:49:54 +0000
Message-ID: <179630939468.3305.16090606531915855272@kernel.org>
In-Reply-To: <20261203144455.473477-1-kory.maincent@bootlin.com>
References: <20261203144455.473477-1-kory.maincent@bootlin.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
