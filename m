Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797738624;
	b=J3XhsQWYx0feOUVjSEvTYZdKEktXYNL3qVx8uhJlZGfTGNl8x39BPwofI2CWwIlyJWbl
	 jX24qxDbt+eikSxWkyh4/dpu9GMYhKcB0NQDdxAp0bLPiYst4gdoLCWrudkVF9X0XyVcn
	 JyDHJEZAqd7cIN5b+BnUojziQdo7ODoMShBDaRYHJON3f324OsrT7Ly/CNj0qbC0QUDw6
	 fwqutj+kZ3gFPU6nmtlxhHKzFASXT37f2hszdP01nY02cUo/Qiunk6865v3wHdW8c/0N1
	 cDrtqgVBNHkjcfH4EnvtpKNam3kNvneWISSwx6qTZjilkgolPs6v3IrAqTPta4KyBpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797738624;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=QVbbpa7ntcTNEtF/Vgp0e2hsKic5jpFpx5jidL2vYhxM1Mu+WPEawqyytJKXfBZR5uow
	 LDe8/4oy89kennvOQdj0Jf4yVNS4bu8U61s+7NNOsqEUOidio+d3Gd/kYy9bzONC8POeI
	 sNsy/WSCu1SG1nqTTBOvLdJFbWkQxihjri3LxkyrmvwTJtae/wQSD2T0igL2JVa/NoCcA
	 4TxSnqDIkUN0jJ//+jYp+dadRQHMzqnja0ZBbbj5n1zSG9E/tThnO+vVWhwKDatQ6GYkx
	 EsLm9kVGl8emEgBnJfE4qvgxKIeQG+aEzCJ7zbup0W2RJj/cgsGoYfd9t491GoVGW6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KkTf7T8o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C504606A31A;
	Sun, 20 Dec 2026 03:50:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KkTf7T8o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78A001F000D9;
	Sun, 20 Dec 2026 03:50:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797738624;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KkTf7T8oFl65KnvA3HK5qZovJL3CQEVHAmMXtow0nQ+vuTX5361YWKrvKPdnZFAJW
	 +kGke2kSadjR4wRjs+FxC9xJKKmjAM3thNH1UtIiqLIMal94B3lZdb3p7n+3A81x/6
	 EgfjoyaKBHtDIhABUFT6wroi7MvM10nHCLvuym9RhJ13/GDon1b89zr9QAERoM+caI
	 X/z6mbJUOwbAz90MC7rs36SSys/5xfDAk3JL2xjiXLKcUCrM3U7kGIM0Xtd+UoB5AN
	 tZYJZy/mDlorFS0nK9MbxWO5Ax0xP2wfugPW0ByGT2ThJY65txCrHJnp4gbYLqb7+D
	 W9wkAL2CzMv7w==
From: netdev-bot+sinfo@kernel.org
To: Jianqiang Zou <jq.zou@outlook.com>
Cc: Justin Lai <justinlai0215@realtek.com>,
 Larry Chiu <larry.chiu@realtek.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Bin Yu <byu@xidian.edu.cn>, Mingyu Wang <25181214217@stu.xidian.edu.cn>,
 Xuan Tang <26031212449@stu.xidian.edu.cn>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rtase: serialize deferred transmit timeout reset
Date: Sun, 20 Dec 2026 03:50:23 +0000
Message-ID: <179773862299.382735.11406322438922250903@kernel.org>
In-Reply-To: <TYCPR01MB11607E75C24C9F2058A1D0E01895A2@TYCPR01MB11607.jpnprd01.prod.outlook.com>
References: <TYCPR01MB11607E75C24C9F2058A1D0E01895A2@TYCPR01MB11607.jpnprd01.prod.outlook.com>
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
