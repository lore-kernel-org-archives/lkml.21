Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829809;
	b=S+ous5MuQJHvbNQaV5OQ5xmE+3dkGoCQRttF+57LuHh9cCCuT/v+lRi2yGQ+f6syTXdI
	 9atGUP8hjA+A1UmyLSOCrOeSEZOSMRWF5JwYhRBkNz/L+Qn2NXJJ+FPlIBG0NBXVRdHv1
	 PPTfE0PbXGMNcSpE999IaccUgRx8RYMJiLMfidNsQ60IxeP1uqdE3Di3S4FAVbiJw7R6P
	 hJjGxEuStS2zBS1DapEoI9AI9zT1VT8DaP5WLWKBTOfuylSKCxG2+iydJP8Ci3qGzyHu0
	 XOh9NwjHPnHzPR3JU9MZsg5PXHbKRiw1sCJIDXxR6E23YDTxrCx9JgkLA903V/oGU5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829809;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=aelk02CGcTy3DPqWWgy3GJ4r/Wch8a85eGKPAIUk0WKJGAT7Ek6B97HyRFJU57AHw8iC
	 V1vnnR8ywODc8im1r7u4tCtairv4aEvaDTUsMbt0eSR1VroAPjyJ4YiGOKEnQGhEr1FP8
	 eUOxt9C2uCFKizOc+Cu6+SR800eQQZHTSZ6Ph52/bwlURYznK1djRIVY2TsvqupFvs5Ug
	 zCf15/y8yJDfNNTg1aDQoM+5tLWl1gLuiAuOxwikR+eN13FnMOxI1PW3aB+kiNWh6c4Zb
	 lYcxvc/IF85FfaDZDZt3gcRPFeOE30wjCB/OI9smMhubUJZh+Uf4BoRpgp18H6YPzsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SLaTdfzO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65174606A696;
	Wed,  9 Dec 2026 15:23:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SLaTdfzO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EB851F0092B;
	Wed,  9 Dec 2026 15:23:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829809;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SLaTdfzOBzAeKfPOcVXX7JzPf9lSiN6RiCA4PbKDeOldHSKG7M9mrQkH+GVua+5sV
	 sks+xZQcRXjJWvSesC4ZMxquw0xxQB27aw4/2aIjIGU0MGbug83UNUpyEAVtiGHIr2
	 yQlXXcyzMt8BZo6mATME9pI2UqDo9gjS5ExpwOOB9xDNS5jdi8/2G3Q65RyynOCfqX
	 pIBEch1Nf8XSEmO3teRUoSR9zcKqlB0mL33D42O2zeIBWw5wCd4v4I+e2Iq48Vr2Oa
	 qotyJatZUzYz5Fj7kt+u7mDKxflzXJPeUIl+ZrhfRONaAUiiq5bS8dcsYAR5u1aeR4
	 dbtbUAVJerr5w==
From: netdev-bot+sinfo@kernel.org
To: Kordian Chmielewski <kudzo51@gmail.com>
Cc: netdev@vger.kernel.org, Florian Fainelli <f.fainelli@gmail.com>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>,
 bcm-kernel-feedback-list@broadcom.com, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 linux-kernel@vger.kernel.org
Subject: 
 Re: [PATCH net-next 0/2] net: bcm4908_enet: fix filling the RX ring in open()
Date: Wed, 09 Dec 2026 15:23:27 +0000
Message-ID: <179682980780.3307.15327982384191918193@kernel.org>
In-Reply-To: <20261209152016.3293927-1-kudzo51@gmail.com>
References: <20261209152016.3293927-1-kudzo51@gmail.com>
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
