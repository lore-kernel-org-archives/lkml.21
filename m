Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024004;
	b=v0JH1PwI93cmfnKKDcNkiAA4v7hdtcODupHheLI9Vx6Li8bBre91ccE/xTt26v6Az/da
	 8Kzwd6ik5QwB1WLkc48gT/Kt3BZM9ezOBjI35v71+9QURtZyuz7lvjvUX6eHV7/I2B6Cc
	 MbX8j9cZUh7NanXSruPJ3dgaaNVHsOHH0CdRM90Ile8Bgi7iyac4BFDWGdNyn2ivRnsOE
	 Oqqcad7NZs4Pe3XkY3zbx4uSHgd8PYq3UJ3NQkQHhYzavIeMnNA7Hq5gMNm4kVOGaCerj
	 NDOqCCfHlpIujkIwuLCSwZNWrP8qfORQO0k69NoYoRsNJ+SBpzInXs86b0+euswSPpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024004;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	b=nWD/fGcTKSZUUM+h81qNGGFPC7YSveixBa9mtNWzUd5vqdA4lDazpUuQYARMFmeCmqMf
	 4nhincoISmVF2TnJZudwDVr15LhJmswBK3dOj9F42NJ4SnXn7ZmB6sKLR4GFCzXyln+OJ
	 tP8SVBpRySQDBf1gZib2fJ4OXwrGO1sAllhMvkCM6gJWoLwAHIJUVlSPiUbaAmj+ajYMc
	 FZK+QOIs+wCEpNmSUJg6FApoz8NJ77V/aIdIOckBaXFm7fFrG5R/2v62Jv7vuhI6/66sZ
	 lzvGjYgRpQGM6FBv5oywMHJxafZ7YJIXF4mwgOd2izlgFkd0vpOhzLgPi2hxzoZNQOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gQo5/U9H";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5578F606A31C;
	Mon, 30 Nov 2026 07:33:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQo5/U9H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 907E61F00896;
	Mon, 30 Nov 2026 07:33:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796024004;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gQo5/U9Hps28mhpo5puT8Hp6+T1jf3QyEfibSGXLOKWZFX/5OwHxgDbdAyGYbHLsz
	 PZCH2ZBqtYssGqhsNcPlkiRl6sJ7z/JJG+53GWazvyOshHwUPWPDW8Ys6enmgc36fG
	 Mc/mlUE0eDfdbQ+bc5hNX1xACu7ol5BxSySRLBKuOOluNtUbOtMA7O56Q3PhdNhXBj
	 zOPpfV9GQTQhF7YmZP/XKOjq5mULyr0CEgQGttldyBX88IBoHv871LbtGDQA5e8Fvr
	 IM0f/mKPC40TUkJjHRj0GklHndAfFwOcZPasi5B7o98PJrvW3pZi51kqNfGaFk0lRu
	 EJV1BL2V+3kcQ==
From: netdev-bot+sinfo@kernel.org
To: David Oberhollenzer <david.oberhollenzer@sigma-star.at>
Cc: paul@pbarker.dev, niklas.soderlund@ragnatech.se, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
 linux-kernel@vger.kernel.org, upstream+netdev@sigma-star.at
Subject: 
 Re: [PATCH] net: ravb: Honor the promsicuous mode state on device re-init
Date: Mon, 30 Nov 2026 07:33:23 +0000
Message-ID: <179602400313.3305.8034427961133358606@kernel.org>
In-Reply-To: <20261130072856.16909-1-david.oberhollenzer@sigma-star.at>
References: <20261130072856.16909-1-david.oberhollenzer@sigma-star.at>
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
