Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796252108;
	b=l8W5HqXdP7FMcMBMt6l9unSeoki27MrhtgoehUwZuCZJMzI6rRAKmnR7zctNmcUJuw87
	 BvXZG7zve0yFmBdOyDpOVY2o/zSjA+Iy5RYKCqnyhZqbjILj5NY7CP+mbnXfG/jCQQfk7
	 0eJn9QIVOB3KFj3QOGYBfhoVpAsvEHadtzEjtVbOpSqWHgOOP4bC+bpzHR6nqne8chcY1
	 QTybyqFhgCpC6KAweu3LxdONg1G1QJ/PtkxyXy4Y18FzsF96FgXN0SUWFCSlMBlQwlnoP
	 ViVGsP0jC6pWEhhdejZXKNWbYkjPrhtRaGA3eE48N0RzEF6IS+LtrhrYI9rQ4ewY1hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796252108;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=GIcL7v5AW/2PlMdu/TSqsYQ8x9DkBCRxnNAEsgJL7gHBXJ/LGahGmSMaQz6Rx+iNjhIJ
	 lLzMmG/EUrF73p1aUwsYsphfooYqCq8wrq8LqSAYEj2lW/EL/uGlqFGyI/glYUkbmH2qk
	 CPlBAe36nrYkEztx1cowmob7GYUWN93ZKntHSnVD9QLqpP1alZQNTfeKvxURTFPp8zdIt
	 A6OVnttIQ+lbp2QEZUGCY6hvLsNKEtLJrR999jbyEcDD14OBYSVrxifkMzgYbahCOFgos
	 HNyWqifQySGR00TQ+VErlRaEWx2lM0zL9yGXMVY5TPguQFR0oo6g/4rHhDi/6xVRM3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OW4a+G51;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 396B8606A322;
	Wed,  2 Dec 2026 22:55:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OW4a+G51
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B0151F00897;
	Wed,  2 Dec 2026 22:55:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796252108;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OW4a+G51g4a5x6v/6ewAR+bVi4079PoQwdqe+HGOfMOiqHb8tq6kZoejyuzY8VmyO
	 cdOprN7kwNcvX/uDjGMlI5HgI0uDm/smzznr5LyPqIPCUaFfkHMQM3COw++0gzzNHU
	 vt3FrK0t65XfcwjPEvgfJASuIAuSbw7M3kVe1aQaBEJ+Bz9RzObhZttQOSmlDnNvVN
	 sF+ly1ONIarrXsW+j4tj+azLnAIhF7tb4ccrvrz6peXSTk2imryH/qqB4q6E/70kR6
	 MXS4ihkoEthIaCTZItGxnRh6LyeYmdeKg3TWsQPPoEYgFPU9JaYij//1tXglExmbHb
	 hlbalcvNbFonQ==
From: netdev-bot+sinfo@kernel.org
To: Florian Fainelli <f.fainelli@gmail.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>,
 Jijie Shao <shaojijie@huawei.com>, Simon Horman <horms@kernel.org>,
 Runyu Xiao <runyu.xiao@seu.edu.cn>, David Yang <mmyangfl@gmail.com>,
 Herbert Valerio Riedel <hvr@gnu.org>, Danny Kukawka <danny.kukawka@bisect.de>,
 Mugunthan V N <mugunthanvnm@ti.com>,
 Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
 linux-kernel@vger.kernel.org, Manuel Lauss <manuel.lauss@gmail.com>
Subject: Re: [PATCH net v5 00/10] net: au1000: Bug fixes
Date: Wed, 02 Dec 2026 22:55:06 +0000
Message-ID: <179625210658.3305.5241814955438861041@kernel.org>
In-Reply-To: <20261202224957.3043478-1-f.fainelli@gmail.com>
References: <20261202224957.3043478-1-f.fainelli@gmail.com>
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
