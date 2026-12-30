Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798605882;
	b=t85jD5jwob0X2NvXu0e8FEIuWHPgZPDEV7iG6g55lmDXTQp5GGaTfgtXTeIXbmfhDd/P
	 J21oX4jOxio53OuVHhkD5UFiphGLvTR4tHavErI4+C/EXHZDfFw8oRCCueYnDmZk14PLz
	 lvi7QOsbYB9RfA1ch48CTZxzQn4p2nFdXhA9vYe6XXT6XxZ5iJtO/4eHGyNjnn+Rpz+Ql
	 MRvwoJiSVNCMEIwmDtfLCMF0c0A/J+w59MUt2sibQyi5+UlG2y15DYlAJtMHYA9YyW0p/
	 x/UWTaScuFiisvH4Gkkyz7oUG+bT8FcA649afNejgD/QKKp22CxY+cQ8TlJmsY2/9WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798605882;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=ysuJ24FXl5BpRK7JitrbzmlCfI8XgT3A/kc5mu93N37KXc9R1n1BRi4V8IzmM14WGjnr
	 RrdS7Xoz5rTKdXjlGRsrNnhNb6z80tRnwZkXOzzbIJ1HZHv2n5r41rEIagh7k4BqbxxfN
	 dxsoQbnV5YeBkPw9ssEIcbVMRdUABNyESUF/C6kHYXgDHt4ISh4lsRGUcWkI8IIDMhU9M
	 nNy2FLcGwqVYCGKELG/M6WJMQKtjbii+8rvW1WuJLutDdIiWIRumS+w34lPsw7UPOqqi0
	 OPh32uJlAc50nWNw6v//q8zLkqDPah56d6jfg9wHXnZ8pshIgwXLPqXKI+wxwb9OS2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cbLD585L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4E88606A31F;
	Wed, 30 Dec 2026 04:44:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cbLD585L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78E531F000D9;
	Wed, 30 Dec 2026 04:44:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798605882;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cbLD585L+BMI2+1HPkNwjzlmIFGG0dafT6BgR6+O5vdDZKZRh56YQjNepvVEJQuQ8
	 mqNuxyngMQo8JxAVgRq6TMkouwKJ9OQeaMX59TFFb3xVobcm5YqO/hLh6ul2owCBZv
	 /od6JF26JrPOZ6e+vTiz4KTlgP+6jDs4w+FF9nm7LWtPW+cDlRViapBLHOOH6tNj36
	 BGcpPO0YRB2XeTEcf3NcAbgWwpG3JTn5dKEgT/h1Gzk5SJweYCLf8dXv9d2wbOjHa1
	 NR7LUvFn+eFWOkdJXiHxQLsvpJcy2mJZeRKJatGe0jbe9xi8Q2LBfq8lFuY7iqIyA6
	 +nv2I3CE/H50g==
From: netdev-bot+sinfo@kernel.org
To: Bin Luo <luob87709@gmail.com>
Cc: Antonio Quartulli <antonio@openvpn.net>, Ralf Lici <ralf@mandelbit.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Sabrina Dubroca <sd@queasysnail.net>,
 John Fastabend <john.fastabend@gmail.com>,
 Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>,
 Simon Horman <horms@kernel.org>,
 Rishikesh Jethwani <rjethwani@purestorage.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2 0/2] tcp, ovpn: generalize no_ulp flag and disallow
 TCP ULP stacking on ovpn
Date: Wed, 30 Dec 2026 04:44:40 +0000
Message-ID: <179860588099.3287.537947483751780316@kernel.org>
In-Reply-To: <20261230043921.479-1-luob87709@gmail.com>
References: <20261230043921.479-1-luob87709@gmail.com>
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
