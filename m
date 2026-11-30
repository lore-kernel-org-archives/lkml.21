Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029169;
	b=uRc3L7xkXcJ29F2xC1heIgwkMPll/JwwIql68q14/KWHnFI7cEwyqmh03Ouck/ZLQ+d2
	 ocZjSPJS6KKfCHh1MiueY48bk4jq7dtIwhaIs9gmzx1HNkzULUO1AgKAyJDpe10DJcpOb
	 wi4OrD2x09HfAG5EbdMFw/xnoZLejekQjSv48lCVZybxr8Dw7EiJVYtoRG8ScCab/509J
	 GFttsgvX/BPRBi5DynYfw2p3SRlQ7H59x+wbU9tJtG8enK657jpLtTvEtWv1zlS+x/hNP
	 7WeQQlTFRAVrO3L2Yp+FFZzIsa5sUuUDJpx7hUX8Hbc4LMxoLWrVBb4xuzdIILFc7Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029169;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=qzw3tYUkcNAnklKT3UF8Dk7Xo0ywdZidvA2f4DT0mCFxzWuu2woOl0r0IxOvCi3dMZHh
	 d/vvC7LjaPnS3w/tIAdwBEG60d3qtWaZCMQ4dwES8uzxlo6NN0wxK/88Kib9qGy2r/JZp
	 6iOftH+h0dpZ1Bqef/UCnucuJRbUh0BQ34d7yro1BgB98ONT8aU1blDWy1HwlaleNT2Nc
	 7HpIg5w9zKPJtjZ3PWbTWpYJTGRr6UFK+cpw6vDTOf+Ru52Efd4ln0r3lF7wehtt0r8vp
	 4pL81br9OWik16IH9kv9PbaRVHA5TYZwgitSd2i5FnJH0QRmx/q1sqyGbQMEKlm1/Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DfXdysUB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11870606A31C;
	Mon, 30 Nov 2026 08:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DfXdysUB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 166551F00896;
	Mon, 30 Nov 2026 08:59:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796029168;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DfXdysUBwxG+RO+9NjwTulCgp3DUHC84WLUArw4qwurDguabl6emlWg3fwhqbSbMG
	 fQL8Y8kp11CCz3m3KJMnHeKeAJKRNrJU2itRdYq0ipaM2RIYAsk5bXC8l9CWXO9njb
	 zZ66zvloSjauhuZVEpS/EgjMtFht+J8mzkY0mNuXpXWHEcOl/2bQWBP1hyJjny6vd2
	 Q7mkX93/wIvdPDRs2DbYKMOJ2VvpXHUQpOTcfTVaRYmNN32lAl953M3FWeTlfIPoOU
	 8eScaTB7+fLTiq2GPW5+6djNu7NrtQOgy9mjc2zwmVzYWETJuFMN5Q00io/dkSn2SL
	 r07LxCtjWW7+w==
From: netdev-bot+sinfo@kernel.org
To: Bilal Hashim <AeeSec@126.com>
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] xfrm: do not move state_cache_input across CPUs
 without RCU grace period
Date: Mon, 30 Nov 2026 08:59:27 +0000
Message-ID: <179602916757.3305.10146401836346828963@kernel.org>
In-Reply-To: <179602873084.13688.6020955771339996047@126.com>
References: <179602873084.13688.6020955771339996047@126.com>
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
