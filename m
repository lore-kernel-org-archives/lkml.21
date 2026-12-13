Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797174776;
	b=CeFk8WCC8HEOTMxjYjS2/MVtIn6yTneNyqdg5o6RolMVwc6f+7P5Mk6j9qavs6X4okUz
	 piLC8a67gg4ZvhBN1UyHu7200m/+QGq4oTsWDljlN2cp3Lro8SNQGENPZ7XBTNUAoX7gV
	 N0Sih10/bFQNYDelwuDixwT2A+i/eQBgsCLmnwVVVTmAeUniYK4axlbZ7rTMnMkNivU4b
	 CBspTQ4eYv0rkzh2AIRNRHhBxPEiv+tNdkrJ1P4biZEZxZIc3w+Pu5SqQ8Ayt8W/lcpVd
	 HPujg7WSk3IgewPvGNhOFqS4hzf/2my/xytZs8eXByqi/cr8IPm2CThzQ8sfp2jpzcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174776;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=sQzah+kfU87/NJy135ReAR9lRzY8UhkVgU5CZNJpT0sh5+vUNBENWWAANd1ZX4lXoH42
	 YfUAPU+9xQMmZYbjDpBhRJvvBfC6L9RrNSOwZw8Q3bLoMJhSksfJiDtQ/aTOEKK21CBeD
	 YhGcpwgRzyt/kD51d8WSmio3uNWqGXBC39Eh7dzDh8LeLk2i6Mtx43qDpXcjfiMzxLB2+
	 qeGemPRbUCuJpmTck6xeFXLLSG0rplnUdXy4zb8f9xlInJh4FfrUxuqMJE5fVYsIBpsQi
	 5AB1AEm6iX7XCM5BQnqZga0P9GNa0cU2fVQXEoo2aHnm5OX6XKWsZQienEZy38cjz5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="OJzJHd/S";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06FAB606A31D;
	Sun, 13 Dec 2026 15:12:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OJzJHd/S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 314C71F01562;
	Sun, 13 Dec 2026 15:12:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797174775;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OJzJHd/SAajU4nOsSIhAEidaS1EjWdvk+8J5rtShbjEnpbN/dZqPdeXT5qjDrzTkj
	 dQZT97Ua6GVUGbKiITEAERxEzcR/ZrZSYB+W+xLGoP7mAchd33gYUiE9wWkVLLVzPi
	 etaI0ltwzOB/5dyB9QAeB/iJVSUU1W+h/Yw2tLFA8W/4xXEXJ2ZjxYQLecfeIF21QP
	 k8SukkDgt51zy69YZ9wsBL28/sm8yS98EAconbg+toZkjm+QecBTsqlmKfDGPcTU22
	 pkgd2l0bbEwn0g9k1Ud1hBFko87+yZ/N2dnSgLx5dOOB9TSYWo3Dm0w6waoMgy/vIx
	 1ci+7fOJ44L8A==
From: netdev-bot+sinfo@kernel.org
To: Kerem KIRMACI <kerem300yt@gmail.com>
Cc: Richard Cochran <richardcochran@gmail.com>, Yangbo Lu <yangbo.lu@nxp.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] ptp: Protect max_vclocks reads with n_vclocks_mux
Date: Sun, 13 Dec 2026 15:12:54 +0000
Message-ID: <179717477469.3294.14679036407955328105@kernel.org>
In-Reply-To: <20261213150739.916-1-kerem300yt@gmail.com>
References: <20261213150739.916-1-kerem300yt@gmail.com>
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
