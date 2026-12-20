Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797763709;
	b=SG2tZguqKm/O8VCBN2zghKu3pFD0mafd8J4F+9OPeiZGM1rKT0b6QAOeDS364PRil14W
	 CfCd6idchYYk3b7JG8ReU4vmmX1lnF2sLuw+G6cRti+qoOLyX31NEXE5vL1CAuJcw2UxH
	 i9V1/o58GVQLrJG9+Owqf5qsF7O3bUPHOaazMtx15MivI04q8FanVBSsNPVGR2xF81Vqg
	 tMGThv5OaEp/wWLdp/sBDh6y3KNw9hltfn7EmCdV6japuBD5ubYIFK8rWxVINDALXy3lS
	 6iywFihQEuA/kR90X94tmpOC+SMXs7zHK6QcbSDCDgAVxTByfBH7caydtuoAIP9QqlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797763709;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=ergJ3wvSXF/vClvsWgQe0ddEq03ko10CSxR7m2r1OP1l652IcOp1a2K0mR6cQuAQjg8y
	 tyQMDy64MTggSYSeQDOHv5qUCVt+PRAqwMufvaj19uRlI7gJ+xGCOG/aXRagehg3+21fF
	 Gr4dlr/dOTkqSLXOVuePcmzN92ygDltmpjeo0QQVbJhDJcZI47F8woGmsHvKCUjThCM6Z
	 3Z5I2gZERrAWv6W3YRnjXy2E5jnpLJpBaIH2ete6UiQkOl30RtL0Y1tgaRYUk0vXkqJ2S
	 7D+t01LFc2ELzudMIUbiSZk/PA6TJI6EzbiLa1ssa+pj/xZEB/4suRHdaxaJhlaWbYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lkrLtTQH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 219ED606A31A;
	Sun, 20 Dec 2026 10:48:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lkrLtTQH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D61E31F000D9;
	Sun, 20 Dec 2026 10:48:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797763708;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lkrLtTQH06ohP/ZR56QalXtVcRImSQlJJnz9H/zNQSs027ovsAn9Rx1cRfvfVpnlw
	 xL1YBKDqdrYl77ozJC4rkBsbHtspPwUXMAQk2q7SkLPqIiETSN9108mjLMrhYE3PXV
	 WLQxjTyxAedtioGQ5sJ7/hPN8sV050fZ1gRjpf7iyHltEAvZhrhyFTTIMtGlF6ZL5V
	 fO6SHSiIY83jAszpeWVUVyp0sOHANFpiZLXSdUnpg2Gx+vdfm1Ox5iJakz7d6GVSen
	 TjNQ7qyxatcwiNN2vgv1ucjwXELlfFZoAldOHKowcKVGYnbQkw/dsL/D6pbfmAMhmo
	 9yJOAF4yRm1Kg==
From: netdev-bot+sinfo@kernel.org
To: "William A. Kennington III" <william@wkennington.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
 Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>,
 Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>,
 Jacky Chou <jacky_chou@aspeedtech.com>,
 Benjamin Herrenschmidt <benh@kernel.crashing.org>,
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: ftgmac100: Use phy_get_pause() to resolve
 negotiated pause
Date: Sun, 20 Dec 2026 10:48:27 +0000
Message-ID: <179776370736.382735.12145547470517535074@kernel.org>
In-Reply-To: <20261220104733.891104-1-william@wkennington.com>
References: <20261220104733.891104-1-william@wkennington.com>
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
