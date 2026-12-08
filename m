Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746691;
	b=ps0P/9KzUEZuUocN9A1vFBTwpaxGdLY9aTKV7K5oqXthiryaWGJRnta0UOYc4LVeYGLQ
	 7vRcgYmDjEzCn5j2wMj5nw3HyWskYJa/aB9mmFGBQgBvUvawltX3eW6wpmlcmTNdPhHXO
	 ICdotF3ACOO3RU3nrK1UYC4S02T96Jt00HgE1hx558sBaTsFNMH9Su4QaXjX/fwbjDUwk
	 pyzRruFyrRv9qcWryCVs0/xcdne1Zh6T1/lgDm+5eLOdz3Weqsrqxethl0l4/rMIOxI4M
	 S0lIyAZ1UybbpMueqEKdEPzxyDw3HyzmiVa3Q1PZ3slDHlhE9j5Wt+04nlKgN+gdn1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746691;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=XhpSbwx3cw448foyMFmdrJvOVo1ZjrfW9NTQPcA5vJUFgn0BtZ1RBim6D+mKVA13EvmA
	 xMoast0Cp59G/I+W29FBM75ixpdMrBqqiG9Kfp3atpkc4Dx63abDso1kFdqSiS/R1VSZe
	 T10pbNpSY2nXn2ixFvBddaN2IuAeVIoPMHvTJjepSlMQJQIG2VGZ8NDqxYc0Ntl3mO+4R
	 F/hd60hC8Vtyc4z7gl/LqRoOF/H+0LGDAT+SF7jfhVr5vbWgQUhIL+Z2Nz5XrxzGidMNW
	 6Cdyh2tVwd8Ohg0tcKAlW9AEVC3PrykvrqXxBA+dH8MNmyVAv+AGzA4rFc142TiYqDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I19AVH2Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2365606A334;
	Tue,  8 Dec 2026 16:18:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I19AVH2Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB3771F00A06;
	Tue,  8 Dec 2026 16:18:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796746691;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I19AVH2Zw3v7QlxANO59rS9OY2YqYS7KBbzaEvcps9t96RBYgdE9+soJpb0Dn3B2R
	 KqzRRQ7WmRX/9FHHoU5kzO9Cx2ItQsqwW5rrtaayxWBKwBGbJU7u5EIbcMJICzyhDj
	 Yo2p31wuVrQpJeIRqsNg1qnMjtFC2SUnB6qLyuIYrNOzI7kPD9FMVxUAQQgLYmBT1a
	 DQ/x4snG42JSMggqNkldy0XU2fPg0F7Oyifk6wIxqxcntkTFWVdAF4/BpBMnW5Zw0i
	 UGPPd2iY/iweR/RZRshi+mlph4VSxtzMkI1Aq1hVcTLBNejBZdS0vZAhFCPDxphtly
	 opwr50ex9Oa2Q==
From: netdev-bot+sinfo@kernel.org
To: Ralf Lici <ralf@mandelbit.com>
Cc: netdev@vger.kernel.org, David Ahern <dsahern@kernel.org>,
 Ido Schimmel <idosch@nvidia.com>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, linux-kernel@vger.kernel.org,
 Antonio Quartulli <antonio@mandelbit.com>, David Ahern <dahern@nvidia.com>,
 Andrea Mayer <andrea.mayer@uniroma2.it>
Subject: Re: [PATCH net-next v2 0/4] ipv6: move superseded pcpu dsts to the
 uncached list
Date: Tue, 08 Dec 2026 16:18:10 +0000
Message-ID: <179674669036.3307.7698511211950159973@kernel.org>
In-Reply-To: <cover.1796746099.git.ralf@mandelbit.com>
References: <cover.1796746099.git.ralf@mandelbit.com>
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
