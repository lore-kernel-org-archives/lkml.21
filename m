Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797653086;
	b=lI1rGEjnfb99RY4GcejS/uua3WfLQhzU/2BCKnLUXHyiDiYqMRXhmgpk/tCIy1g/nZ5y
	 relhklgG1vTuXhuYqINO8W1dNEBpoDpZVYvQcfMWA7DfKBrInvRq0+7mXwuKI76KLJevw
	 /3NJ7oSp+qcLxu/tDh61Oo+SHHFucUQsUNX3OMAkCdLyKuf79i8Or7XeADKhF1nho2gdg
	 +kwy2amZleM+syWPdb6A6NUIyM1xf8Rbff7twVn96QiQ19ww3mLqTS3eeC1S60ldp3xrr
	 cUh3FMPSJwAYK8zowrCMpr4PRiD2LM1MzvfTUn3oocmv22QWsN1AZYWrnRK3c0wzIdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797653086;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=jX5ETXodSJBMbL4a5+HU+t4pqxLHfS5juS8ONV1w03MAFN8COpE8tLmmwNygC6PV8+gF
	 7QFgDqQyPK3USJIvF6mfy+FgEfwvKZjBu2dS7bV6TIOcp2gC3RWHnIha1FHpWh85l+1zd
	 yC/Nw0NNU6LUrsqclZtjH4TcFg6h8McJms8JZHqUPvJhMP7k+xD/W0A+fF4l4aiQRjj+o
	 8ACiof+VXyA97bVgIy1Cr8S1IMIMfIZOOmYtDINBgwv0ib4JFAPfziKbKQ23dSmcEyNu0
	 UkGLIiE69xMXapGwLxS+p11qhCoYKbrOWjBDt89ml4PyqDjv66VM+5vyatqJXyY8Bsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TsEcQpnF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ECB5606A684;
	Sat, 19 Dec 2026 04:04:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TsEcQpnF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC9AD1F000D9;
	Sat, 19 Dec 2026 04:04:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797653085;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TsEcQpnFDbwrIlJE66oRf42B+H3gmdH/L2A0yhxlC5vqmqzYoP2QQNCbejnPO/RO3
	 RkzqCdM5ou1pWHIQv4iqjPTHtzsjp5OaLuAcHFmcNlzG85vMElM8dWd1qN1dTY/Hba
	 papJj3OEBST5aqJbd0JXPmMBoAieaWa9wduNSXAmLmaSQFoONQY+VlTL5OBfza4rjF
	 IjLkqYMlLy0UYPq2GgpZ1TEIDPyW2p7wbUZNJt0hX6xuZKP22Y9d4HW1UGJn/ceeWl
	 5xJOxTfpri0ZoLeb0M7CTQdRDSlSgIzlpQPw9IENwQ1bGTgX6P+UEQtZli72oVXGfZ
	 zXv4iciXTjWDA==
From: netdev-bot+sinfo@kernel.org
To: Hanyang Zhou <justiceupholdyqm@gmail.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Florian Fainelli <f.fainelli@gmail.com>,
 Vladimir Oltean <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 Luke Howard <lukeh@padl.com>
Subject: Re: [PATCH net-next v2] net: dsa: mv88e6xxx: size ATU snapshot buffer
 and region by num_macs
Date: Sat, 19 Dec 2026 04:04:44 +0000
Message-ID: <179765308444.382735.12806799438592597522@kernel.org>
In-Reply-To: <CA+TLk-6LpuYsCkHdUnhPJuL7ZaXKBMGprxWQJU2PgGd61oQkJw@mail.gmail.com>
References: <CA+TLk-6LpuYsCkHdUnhPJuL7ZaXKBMGprxWQJU2PgGd61oQkJw@mail.gmail.com>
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
