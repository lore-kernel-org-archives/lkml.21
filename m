Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797738868;
	b=DLOQ8tEzL1IkoGDSlzITqixCC4ykYWS/RdCEpYRjpp470TcwT33y1D2LoLKinBJ1cDeE
	 /W7idPlGAB4J597aTAdC7toOesWypYSXaUJWET54BSdB/nt1j8hWg6q5ZeHe30Gg9jBLD
	 udajQmIem+bOWcsE2FLjuPAMhqYPYmnoFkdYE9eCOT4hhMsnbfl/weDEnazLKM6ZODChE
	 4nfl54iRDOmmqk6FWwLovIR2IPqWA96Q0NjbGKhbTVj5h8YFH7ZZ0pPEP5WiZ60ASFLY5
	 zm0+DY/6IGq/QGMP/KeZk1yKBWu1xCxaom35XTP7eK0lnK+f7Va3ToiRrDIAHjdarhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797738868;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=RStjE7ST3oEsLPDCCF9oysLaXFGd4Q2+w8J6CtGFQEfiPSMnkNsbFnh9UPUsARnpFkPG
	 BOm1Htq/l8ZulDDPMWdCEwRCG7WLkwQtVkAUcdTKcT1EZJ+EmS6nbtZbIoBiL7DCGRZ3z
	 UMAEYdq/ellnMHbKvVJQJwHunDu77RzKpqbeW9SFfzlLFxFcNgyiXNkTUorf09yvQOwXL
	 mJHRMO2GnknKJum/zICOp/rsgyVWUyZ35t44r2hKyXdrIRXRv9CNlr49cq+xoduDj18h9
	 rFYIAocBTIMBEFBbDBJrqoMNDmEEKfG+bgOs8ViDxuv49x+cFDzSpmMcvbrIl9XIYLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FExWIEVL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF941606A31A;
	Sun, 20 Dec 2026 03:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FExWIEVL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4E1C1F000DA;
	Sun, 20 Dec 2026 03:54:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797738867;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FExWIEVLuYV/kqHNwH98ePcSZs/2x2q4WebpY5nA1y/I3J3CdUODJRe065NfU//kl
	 w7KjczkKDR1Ut4tMyyehtE5938+A9K3GcPsftGyjunkAAa47jK44tYT0UhNMh38plV
	 MRgi/wfmYm2ZZg+/YQKrH2j5z95/O6+j8VLLD2g9kadZYCRL8YdOx2JZCLP7nPrzWz
	 aFgJhziJFoY0E3yErOoOmpwF8O9EetS6lmTdjqHHjpF8zEhKm1mZaBBorDZ5TA9DmW
	 75O8iBhmRtBl5LK71RAyv1NnN08BqDBD7pHiX64gokdQGC/lRJa+QXE7dDbHBw6MHJ
	 3P6HTG88+tZVw==
From: netdev-bot+sinfo@kernel.org
To: Vikas Gupta <vikas.gupta@broadcom.com>
Cc: davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
 pabeni@redhat.com, andrew+netdev@lunn.ch, horms@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 bhargava.marreddy@broadcom.com, rahul-rg.gupta@broadcom.com,
 vsrama-krishna.nemani@broadcom.com, rajashekar.hudumula@broadcom.com,
 dharmender.garg@broadcom.com, ajit.khaparde@broadcom.com
Subject: Re: [PATCH net-next] bnge: preserve additional RSS context tables
Date: Sun, 20 Dec 2026 03:54:26 +0000
Message-ID: <179773886618.382735.17598255662413240099@kernel.org>
In-Reply-To: <20261220034942.1530928-1-vikas.gupta@broadcom.com>
References: <20261220034942.1530928-1-vikas.gupta@broadcom.com>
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
