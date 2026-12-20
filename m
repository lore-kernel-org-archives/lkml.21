Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797796141;
	b=MAm5Wm4j26D8EyWDoy8cL+9LZk4w8kWj9bDui0ud3so4kmE81AnzPtQ+/0CdWn0g3Uqf
	 p7l1AnO9hg18sfeKZ5QsQxpE0v3+rsY8Xt6C2TtPM9tnh0+6Fd2ib9KTbKtAozAgsT/j/
	 SwpBBQLHP5heqrEfOfIiU3PjE9s6oU/pGTMbaKCwLgCHlNHsB6UfAFYIei87WUGxl8B/+
	 fjjOAQuN0b8K9wK0BhZTVraY26lFCd7ActobmurH4fPAyr1T/mzE4UiEBZ/M4Ekb8suMv
	 ZMtpoRZ68pNgb4Mts6W/QUM0MErXU1/Z1iSj/KB1tdTnw21Ue1CEENSwt/vf6pcTQFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797796141;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=PRseKUv8hvYbISjtCd0AsE9LSwLYuB00knOSq6IzYagDXkkylmCrKuOmQajapchJHvPY
	 P/G/ZmLimkpFGTIEbkg53sCfyHUBTUe69iKWDyG2U2zqmMxNJCGZkbv8utZOdAFvMqLSk
	 sjPR1Qfp+KIQO8w8Ui8XwHSbaz2qGplb2jepa+dQ+0VyfX+HbDlpLYl6c8zuzOj1BJ9XD
	 4dqO79skbLtJaQaNAvGUnuBiNBQUnWGAnTAehtAnjHdKin7alf/b8oCINHZxCVSrUEceD
	 qrhao7ioT170EhQHv4lzfIbU1NGP82OOiv2aouznLysRkAVB5xvvlhofEjhhIvWJl/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QavTcrG2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC379606A31A;
	Sun, 20 Dec 2026 19:49:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QavTcrG2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20C031F000D9;
	Sun, 20 Dec 2026 19:49:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797796141;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QavTcrG2GC1kHpefL23vkDBRuOx8pZHyWK+X3O9gcysgPBsvOxhyxuex+WyZjC3u6
	 gmRC/lP/2F1ELbJpxAGw8V//J+l9sbfPjppE3RL9zJS3e0vdmuYQWwsHytbsNhYpOf
	 LmI1RzRUIlewb3yEDlBcEnmmBGEosQgBRz2JamtnYQGJg+1NdSlDkf+UR6uPwJxata
	 eJBAbT+FkiEIhgoTTMMceQqa6iCcssYMMVNOGYFcQHX4zMJdbBankqPCZOdaKd3yif
	 0HqFnnHl3eVAVkNmQMIOidO7w7gQ/ko9jDV4hCKEg3CriTx/BBck/5iVAhWN8hSmA6
	 B47XD+z2Ipy0w==
From: netdev-bot+sinfo@kernel.org
To: wen.yang@linux.dev
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Ong Boon Leong <boon.leong.ong@intel.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] net: stmmac: fix TX ring use-after-free during XDP reload
Date: Sun, 20 Dec 2026 19:49:00 +0000
Message-ID: <179779614067.382735.16092000286275237840@kernel.org>
In-Reply-To: <20261220194515.141565-1-wen.yang@linux.dev>
References: <20261220194515.141565-1-wen.yang@linux.dev>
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
