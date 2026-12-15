Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334926;
	b=W7/OXDiV2yKYChDnONeWdmNyIYkkUTilMD5p9LXTt+nKsXYS1hrzWEaY1jnCRqnOe0UJ
	 GGebHv5bXK47LIYeFm6lSSTRPP2yalev6FnQEaTEAwZeKfNbv2cQvkDBd6ugiLNCliBsy
	 nVLpo12ls5GzoHYeNZslqEbQEIjaNjFA6LwLWkN8LzdxhIHhZQkMMRWuLaojLuAeORLfH
	 ohCEDiUT/FuD2PxUPrCYto0aRgjJJHwH51bI/Lf9eZIxpM66N/NkN25/p+1Zoldg20dhr
	 vYmSkncE6A9OA9OTpSerJj+xegHl5IpbTix2dqqGiEzuazip5d+1hFkIGTuexZetdRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334926;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=B3UUpERBCE+g2tLTQPPYvlbkjFQJh9+PNvR1+jIDRMeFp2AHF4ATcVLLzlKILGN7J5FH
	 s48AjFkXIQnm2g7Ttbon5jmkV4vQfhzaJSJFJX98C7mLDBDwbdhi1WzBULKV6OBQT7OJW
	 //bPMtjTY6uPyd0QaCRtoV6LqupHeRXMDUmArP1c9jPbMPtohjylGD4z/kTfJhldMd6DG
	 QS0zGDMS6Ci1RRDt+LqrDzOnm6iBuiI6HQ3c2o7spHsLPrBGyMW7F6IMonNUHdYVCtLpC
	 x9tGBCL3M6r4L/0w/rNkONzw7lQeiLsAOyD+/+hFqPAiiAhB8lRMxsBgiox7zIgWoJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RJ4UrZ5n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29567606A31D;
	Tue, 15 Dec 2026 11:42:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RJ4UrZ5n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32FCD1F00936;
	Tue, 15 Dec 2026 11:42:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797334925;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RJ4UrZ5nGSBfl5cFE9c1gS9Y+bIrLCO5kZ7ytG5T3acWLKF+vRxBbUPkh1+e+kJRI
	 dKZeT3NmuJ6UQzuYSs9QDd+k2A2Z3DpWkXDUdYPweQ+OZtlc47pC0NLRRriVD2zMRr
	 NnKa+4ZLeFSIsgnc5Hj9l+ZJWboC8qQhve24/dYw+lpITXW0D9tavULxYGv62HdA/V
	 n7MaNXIkwmZTfedI+GlQr9ipk9KVZneUxI7oBk0O/DjBTU3+643mjdFTteSaI5YRtq
	 PgurDGf/0CDNMW7GDYe/QufXGxTs63aSZAsTsCoS1+Q6Pndj7SCfjyI97dVhctfI/0
	 QpAPkAivMGb4g==
From: netdev-bot+sinfo@kernel.org
To: Daniel Golle <daniel@makrotopia.org>
Cc: Oleksij Rempel <o.rempel@pengutronix.de>,
 Kory Maincent <kory.maincent@bootlin.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, Chad Monroe <chad@monroe.io>,
 John Crispin <john@phrozen.org>
Subject: Re: [PATCH] net: pse-pd: do not re-enable the PI being disabled
Date: Tue, 15 Dec 2026 11:42:04 +0000
Message-ID: <179733492474.3294.12071993666643478409@kernel.org>
In-Reply-To: =?utf-8?q?=3Cffd0ced13f1d9de3e73d8136ec93f890fac80f79=2E1797334?=
 =?utf-8?q?293=2Egit=2Edaniel=40makrotopia=2Eorg=3E?=
References: =?utf-8?q?=3Cffd0ced13f1d9de3e73d8136ec93f890fac80f79=2E17973342?=
 =?utf-8?q?93=2Egit=2Edaniel=40makrotopia=2Eorg=3E?=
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
