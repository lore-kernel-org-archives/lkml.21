Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243479;
	b=WSYIhzAozL4Ew8M7zu7Eb9VyLS3FHna8G65DY4LaguNWAor8Wb5kGLLKuQATXVE45vky
	 UeD70ll3b4Vi7X1xtJcBQ6JmZ2lu+44goVwZVfoMYrWBThpxRe6n/eKugj8G5cygIorVF
	 ombjfttjpf9PryTWHBeRSzz8m8NtRyrbiHZ8xjqBmyZ4+viP/16bP3nBB5UQBrDojtFcX
	 5xloO55LCcA0x2850m5NO/lcK+KrBIQ13x98aP0IC2vH2WTjJc043XohHitG4+P6Ej9fy
	 bjIXLDT3xsgI7CCTyhhUVPfqfXcnfZnxJA2sologbMDEQTjmONXJ1HKNx7MI1ivHEAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243479;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=VfnXYdsuKRphyuOybfK/ZWX14Hs6tM3H68uB24u59kS5H+qOtJU+BKdq+7j8O0++NCLK
	 tgC2MHZJMY/5/TiMuPSVD26hupQt/O6kUg/72zBNfoFRdN8wcH/vKde5Qc93g2xdYBFi+
	 7eqVwHG7LaEhNmzi47pcKFDly1qpNCTgeBmTl+cH58aZE7gRy9Rpk1YINhAxnx23nkENI
	 nBxwZ+P5XVcCUYwGr0nvme0KTuWeAA9G+TbLd65t77tSlnYlvd1dsxKC53Lsv8dPd7yiJ
	 prJZBNMu4+dvURT3AwmRX72ieqJwjHQblpPKyEQ0IY+zyuyaVti/5PHdJHleuYy2Omg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IWED728o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50F62606A31D;
	Mon, 14 Dec 2026 10:17:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IWED728o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AD931F01563;
	Mon, 14 Dec 2026 10:17:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243478;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IWED728oSwF3bbj9qUhZQkEdqlIr2IfpP0ibzwKMAai6PeAuo5T+vuxxNEhE1N308
	 DFs/GWIkiuXpxJmLlPY8LwrVnEgFbW6yK5gx5d/7GE0dzhbKGrGJC+zs5jEPEDSrti
	 f0YZGDEJIMT57CrCz2vpoOqE+cx1jpdk4vKHR3eHnzbHV2hnfW1ZThA6fQucRXNzFt
	 667fI/L9pefDuJQDvSxLkzgUeHXDl/l5CmYmZl8DnwUnJqQwQgYZ2mxNzv98VHl0ZI
	 kP3BkLc9ujOmZzr1e8t+mPeRI0z2F3CiKvV7KN/zzZJIZx4zZVxkKJZs82Yk8CyXnt
	 qwtRFuXGpSx0g==
From: netdev-bot+sinfo@kernel.org
To: Jingyi Sun <1045704958@qq.com>
Cc: "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, David Ahern <dsahern@kernel.org>,
 Ido Schimmel <idosch@nvidia.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: avoid 32-bit overflow in cstamp_delta() and
 inet_fill_ifmcaddr()
Date: Mon, 14 Dec 2026 10:17:57 +0000
Message-ID: <179724347778.3294.7504969942864693189@kernel.org>
In-Reply-To: <tencent_2272E0C5D01C5AEC4E9DDC0575392AD48509@qq.com>
References: <tencent_2272E0C5D01C5AEC4E9DDC0575392AD48509@qq.com>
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
