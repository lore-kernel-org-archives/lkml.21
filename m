Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795996139;
	b=CEB+39HaLxSLbQYUdU3UhiBy9F6tBSNxeVL+rPBELBv9P4k3X29RDN2+9VR9fU6flV/6
	 LYISR+NlKUzJ9SleMoQlcteBFIQ0P/ZQDqBPXFVDSZl09xfWp8RHntqyHm9HpzGuxElwJ
	 iPezo7YmyPW8sXxOth2qexGdOwncpLXJIZhOWg/sNBOg7Dr3KbSucspZG7pfWl0qm4rJ4
	 3aFwk/D8SSWIVKlg5GphU/w/0ede7EZO8fMdmvRerhzmJx8TtPKm7iV/NOAZRRx49W/PS
	 OgHYbSu9yOdZ8wTMbpTHpuJpX7ZDObBAuLqr+m4z5+wo+O10AyP6JGfhOkJC8jl/4vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795996139;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=IFen7R3//LjMlNUJfv+JYcsoDo7BIU2tUX62vXiAQvtPpCfifFS2a9cXgnzCMOA77a4v
	 Iwcd+4Xu7YKa4/09Y6n9V+AMbBsWhU5F2p4eYH2fDHB6CbF2WOWkdyTNBrMQ0rEw4XcDl
	 cfZdVAa6L7NwFZl9S7wg2D4w+hhB0EXijM+UTZSUb7X1XfloZrQpgsLrlppCZziZ1x5ns
	 s8Mn4QSe3+vMVSdHiJ36SHkI9/KWbtoiWCusXdKHGrEODIEHC9Co6eT16LsB41IahochS
	 BnrMeaH8AgEeVeBUnUfAbfNnnPzg/UJUZH8CfaOIVjGsirGVj/LsvC6OCCR/StFfKCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=McL88HzD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25313606A31C;
	Sun, 29 Nov 2026 23:48:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=McL88HzD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B4D61F00897;
	Sun, 29 Nov 2026 23:48:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795996138;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=McL88HzDkX0ZlcgGXLcjpLUNfz2a6MMHwf8gtX2/LMZYyCcDhMN87EyTMKSf5DZ7c
	 TO9nMkoheidbrsRNkO6nsh1liAJGmqZV9/e1TYHVbM+9Zzig5CtTvTrCYL78gubYWF
	 xCF0GnlJn0ztDaf1t+btpzczoaQBx3P+7hzuHRxu5qRrGL650TQYrQfxaeYSpjgQS9
	 Kij9KrALYRMZc9O45h87tp5KP6AaN7seRLJUgfKLcm+tyhCeyFvjIxQHhZo3XhX8x3
	 0TAtoeMD+Gm9SrOhd4/3ItgwJN+rQGZi+MOXRN6FLsO2daIZ5vYcrC8BIJAADgK6ze
	 YB+Obn4n/S4Aw==
From: netdev-bot+sinfo@kernel.org
To: Jonas Jelonek <jonas@jonasjelonek.de>
Cc: Oleksij Rempel <o.rempel@pengutronix.de>,
 Kory Maincent <kory.maincent@bootlin.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, Russell Senior <russell@personaltelco.net>
Subject: Re: [PATCH net] net: pse-pd: realtek-pse-mcu: ensure MCU does dynamic
 power management
Date: Sun, 29 Nov 2026 23:48:56 +0000
Message-ID: <179599613698.3305.304132668682797940@kernel.org>
In-Reply-To: <20261129234635.3357243-1-jonas@jonasjelonek.de>
References: <20261129234635.3357243-1-jonas@jonasjelonek.de>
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

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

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
