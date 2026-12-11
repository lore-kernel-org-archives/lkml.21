Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957581;
	b=2BVxVwslA9jHi0b22M0qXbNtb4AwH5pY7tU4+lY8fmFwYcxhu5ruQn7h3Yftd2IAmoqF
	 4hXIt34Ql6/bRv5pfefepcEvb9N+p0bIdU91LGwiZScMLBI5LIuPV4Kb6z94l87Be4gr6
	 lMa7f/7cqL1MmGYOdHYDe7T6v4Rv+ws2BifxNAeCbTCJXpB01+UfWm5rqVA/375nqP46e
	 M/h3pRqZ1Hd6+vx8KUA/Z2lr6U37z3HOlW5vkybgbNoiAd8ezGGQo0ZTWPVXAfZ+1HMoF
	 AKSV+RZhlDTZ3ngG0tZGiXBFNj6FQrusVRmLjgdyAiZ9mBS9126V4THVQj2+Ln5yocQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957581;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=W04xwKczYmV9YvVo+35hSkV0ehkBk0yx1ytg6gDJS7327beDbiMdrmX6QDm8AwsEAyd9
	 4/gDXUTjACML47P8UgP2XSxjxr0Fr0EA4xpu+iTkyzBhxuWMn0SrBc60e4E8KkOpi213t
	 xyhJHt1EZsWhHkzCs2QMC4F9OHKwJhdRBe6zRbhYC15xID+g+8RXrzfF1q8n1lOlHm90y
	 MHcM9M4yQIdECaNIP74goH7TuEMUZSZ3v8/WsBnhORJdNrOsDFnEQ1+jfa06U+ABsQlrE
	 YvdGx4BTqSRnQ1iLJwQCuKrJD2oGXO4vDHd3Ql9nVVzi5mFQOcFerrewdODLKiwhnXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e7KYeS+3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17013606A327;
	Fri, 11 Dec 2026 02:53:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e7KYeS+3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C7941F0092B;
	Fri, 11 Dec 2026 02:52:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796957580;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e7KYeS+3eBcOtcCc2HX9TO4e76sYqyzpsmy2rsO+sDV4GTBjQO4HiXhGmHWEoyBKA
	 FHMyCYTh1aQ/AmcwAvepYkEiXlWbHI+LXbqS68jvJPC7kwRFMSny8xhHm8Lk3hKRd2
	 4MkqetXRnfRGfNSw1fxSlH90nO58Q6e904NLF6J5RdLqkyHRegggestqpcoDHv6uL7
	 4CoXFFys3rdDGdjEIViAbvFQmZvWbFb9ThYCDHzszoDFAGJ2tQnUoE6NybldkGfkeL
	 fo4hpYnH7rlHZX2assGK0552QpZt6QJsbQzqzrcPTRcVWrLa1cg2Q+FAA/B8lynTXT
	 T2XHX9OBrpFYg==
From: netdev-bot+sinfo@kernel.org
To: Tristram.Ha@microchip.com
Cc: Thangaraj Samynathan <Thangaraj.S@microchip.com>,
 Nicolai Buchwitz <nb@tipi-net.de>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Oleksij Rempel <o.rempel@pengutronix.de>, UNGLinuxDriver@microchip.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: usb: lan78xx: Skip VLAN table programming when
 fixed link is used
Date: Fri, 11 Dec 2026 02:52:59 +0000
Message-ID: <179695757953.3307.11105943182451489812@kernel.org>
In-Reply-To: <20261211025146.12851-1-Tristram.Ha@microchip.com>
References: <20261211025146.12851-1-Tristram.Ha@microchip.com>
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

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
