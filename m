Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396063;
	b=2tpXl+gL970uZoV9CGpBnQTs6pfAHOyAluVWthSPatFAsvrB/Q527HDhqKPWG7j9uo7M
	 EkQVCIkD0vNRPp8Yx4E4lT2QscGrqdboxN7Ai8zpAyBiwqWseLX0D9IZQyS1ec8bidXHC
	 AI30xVW4FcLMnKiYWuvewmJzzZH4jxCu6X1LTogB7T3TLanKYYxl+3Bt1+ONcCuITNhBD
	 MFSlcEZ7w2mGijNRFCZcKbV7HE8NCO7UUkS4juGCLjpZUASe8Rqw6HsKS/yWqAI6frKk/
	 IuaWsdgxEYWwZ9DATrNwHe5vrHSu4xG8OGTQwBB/jK1ZLgCkzQwVYkzua6xiCseWjTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396063;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=ec/qB7rRLBbURJlaDu9xm4kM6zGagSaPvTLGWfblm6zJ0U50jMmFkw8edEo2ob8RuiwI
	 sjP5HkHV7srdytPd2Vp/xIUdYGq1N4ItWhCumozeNgFYNWs/JomcG7mFuBUtXo++VlLKu
	 KN36dRZl/wJYB38X8K2iSuHe/eVG5Dr95ajm8Fkp/gZehWGveoL1vzQGcFlD2xg0VrdAt
	 B3krbcSd34orTZq2cXiCqdP5j8IcH8rlr45GtKzQWgdJiKdkvSQJPZcMGSDkmgxqQtZBv
	 VO9a/cnAe5xz7Hu2ceyURyhUgJzpAWAxl8Cfn3Qu94xdIj/EESIkRrIdk2W5C+yRy2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aVNPovT2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE3E606A31D;
	Wed, 16 Dec 2026 04:41:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aVNPovT2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E50541F00936;
	Wed, 16 Dec 2026 04:41:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797396062;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aVNPovT2U/qXwo+n8hKr7cl3Qc6hl+LTMEXuGdz8u+fg0YJeRhOsYPIcvTxeQ0ZUz
	 EJIFwxpU6mxUwlbp7LMftfICBV38LzWLRo/F4ZkNWGtTgGTJ6OzJMk6Ikyv1Cfb+/L
	 nP6cQDQzYKdilSJMDesQNOQia1gA55HpT6eiYrjfr69VBNkDSHug+fKW3CdRqHelu3
	 WDvJrttR3HUlpJftuimjj7TDhPcTdjcLuFe0D89OKgO5OYfW9gw35GZ9dy/wpuhG6W
	 643iRhVPDb+V1501dNY6EJ4usoRwOXkUKVpGFhUU2sgIIETWeVMJygHUYQA91OjJUm
	 H85bq7sGFeijw==
From: netdev-bot+sinfo@kernel.org
To: Yi Lu <cod2643377464@163.com>
Cc: David Howells <dhowells@redhat.com>,
 Marc Dionne <marc.dionne@auristor.com>, Yi Lu <amatri@whu.edu.cn>,
 Jing Chen <chenjing@whu.edu.cn>, Cong Wu <cnacwu@whu.edu.cn>,
 Ruichao Liang <ruichao.liang@ntu.edu.sg>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, linux-afs@lists.infradead.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rxrpc: Wake socket waiters when requeuing a contended
 call in recvmsg()
Date: Wed, 16 Dec 2026 04:41:01 +0000
Message-ID: <179739606146.3294.7358593032700349416@kernel.org>
In-Reply-To: <20261216043618.1511-1-cod2643377464@163.com>
References: <20261216043618.1511-1-cod2643377464@163.com>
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
