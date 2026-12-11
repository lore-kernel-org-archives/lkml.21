Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957548;
	b=mfKO92vfjfFREmE5PFx9tC3mLsRTJhZDQ7j4cF5KUPNRRU2bKZgM6AE1H9nI8iLwOtBr
	 FmpCJ6A02aYbNQku0tOgAs930tWnIkcHlVM5NXdLyBr1qOKg/CQpwum0903jQz/sgWp66
	 Rxz3nJ4Mg5AAZ22YWAZPQMR5UO3GoqG/J4NUHhkfhxTOG0T0P29DCKtx7BvqnVCOuiA9C
	 zDL5azf10zOsVF1QNh023SaSeMNA6KrqaEDwbV+2m5sz2q6tD8q5gKP1KAjufbrdLVypA
	 cHuoL/fuDqtnPaPBRIA6GeB5IPTdBJKhjkjM6e++46H0F74bZinEBSJPXsz6SHtPLXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957548;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=C03vHP0xwyOM1nLfTMPJQSqSw54i5g9mFim9UiqcwQMpxCM1xKn7+u3oJGUToSl4ZXTJ
	 to/36VzJau+aeEOr34tHtENsCbGcNSIZce64WeJoj4bAYTYoRCfYcsSmALyVFCKeLAEOI
	 JVaPNZoapBTIyYcL1HW6xjIKo0Uo9XgRE9MlHj4SyQw90IKjcp4iqRIi9Ra3qiyPchamK
	 sjS1c+Y7BRTHjPVObK0U+yuSsQtPR+Wc9fwDdEXbgRkpDLYECuFllR6NtjMVc1xZKHg6k
	 LN1LevM/OP6nQcCrb7brWeIqLQHor6d7OYDNfMtMxNTDe7cm8UNgyEENLtnw/NgRfGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D5UGDE7o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C980C606A31A;
	Fri, 11 Dec 2026 02:52:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D5UGDE7o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC0B21F0093B;
	Fri, 11 Dec 2026 02:52:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796957548;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D5UGDE7oTLDvp3Ri9sO/BgQrl4ndtYY+HfDiMP7B5YxhRlO/Py4QgRu9s/9/0kQEh
	 WXS08Vs/viRUUU8LFTfxET7rlf/iJsRSRC9PRkeB2Ny0n6y8XohnGAJik6g+9tfBEm
	 HEZMHE2uWDieDLPjGdfoj+LH3fClbmkSm65dd496IednlY4rUOoFLnX/6zgcOgvisW
	 qU+8xqm0R3jNNQpTKMG6vwN08+oxSzgOGch5ZWuxCMWQ6YzChip5jDrhXP2HBSSw5B
	 6iPWhcGheeiSmA49dQalmZDSXFR+a9Ekjy2qo3FTL7dzXC5muYrisi2TyNs3J+taJP
	 B8SDlm5EOkUmg==
From: netdev-bot+sinfo@kernel.org
To: Tristram.Ha@microchip.com
Cc: =?utf-8?q?Th=C3=A9o?= Lebrun <theo.lebrun@bootlin.com>,
 Conor Dooley <conor.dooley@microchip.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, UNGLinuxDriver@microchip.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: macb: Fix MAC phylink capabilities so that it
 can activate rx flow control
Date: Fri, 11 Dec 2026 02:52:27 +0000
Message-ID: <179695754727.3307.739285239917566034@kernel.org>
In-Reply-To: <20261211025047.12777-1-Tristram.Ha@microchip.com>
References: <20261211025047.12777-1-Tristram.Ha@microchip.com>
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

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
