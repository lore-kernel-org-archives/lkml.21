Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797202032;
	b=uZE4o7eIweeZjKYSna12QeAWuMmqX9WMaeuFTggUfLXQd0X6aK6CMkRoQAz9Gfv23BDw
	 dQQL+bbDx82x6Sy8bO0P5B+05R7jQGwdnhuueZZYPqX/t+3d2WCd/ih8Pr1SQJ0yfnZJY
	 BqhjQ+bh21U5VaQJ6xCehIi5U/CU5shWLBqMf0ZuvG2hcLO7wpoju72Q0jvOxCSUu6qTs
	 Za2bN0+F12/unlVMXi6Tp3P85dqfljplBePlAMO9FwbtYw9zJL7yt6ihRQOnGdX5PsrwH
	 LS8WSVHra4Uvsh+TbzJ3UfccnS39MFiXs5Pw2dGizLmTGG8nkrWFlUJhBbYqmvbSuxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797202032;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=CIXtrKXGsz3OvmhQaw90uLciyEgUZKkpVq+uKTAQNWm3VOzp9Q2tRGBXTyNO4pRS346w
	 IxXJF4AT12bVnKvLC/XPNG/o58oDZC944/q/Q0NM+inWqn3N5a4GRgmcbwByj0LxOqJ5j
	 Mf/z5qz5CD4ABoLKxC0/zdSNeNJ10zeuu53Od0C2UhapD8DlKCodmI6VM1oJAKJDOwMCo
	 gjMkNg8EcDjGGbfwjOnybinLvIZ2h2FhKdEDROlyk/lo6pOo3DrxtOBITxwD5aR/QVmU1
	 ktrBWOn5KT3sLnQ2inWCK31HPfA1tz0tzOq5vxRg6yCouOAGwIF+l30deTd58GqeK/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EN9xpd9j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE133606A31D;
	Sun, 13 Dec 2026 22:47:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EN9xpd9j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0ACEE1F00936;
	Sun, 13 Dec 2026 22:47:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797202032;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EN9xpd9jJBo3whIxUNeiVy3w9cwLxJnQhUXuZOv7iqDup0qr5mb0P4Qbx1Quunf6R
	 XVJxcrGAoA9UTYXZeihw2duHkJYYiGurnjxpypnYOxa+NG8Gi2riDVs3ZGAa/G+E3c
	 /ldh3IkefQbrb5159PoRpvh/2eF4U1CirJYZyzwXrIwlqffft3FauDzt+lcGODj3nC
	 aJ6ll3CAnqVnDYSafClr2MyKfjIwzoKD3zpRwj4s91EpGiDmaWHWo/TGaOIhKkW6J4
	 zbPUF200FxFbCwzU5EAtiSMFxxYjdeeGrFOaytPSE87fw8DJgDildHh68B6vNAv64w
	 Ka92LhFKc3RlA==
From: netdev-bot+sinfo@kernel.org
To: Zhengchuan Liang <zcliangcn@gmail.com>
Cc: "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: 
 Re: [PATCH net-next] net: stop exposing device base address to userspace
Date: Sun, 13 Dec 2026 22:47:11 +0000
Message-ID: <179720203154.3294.6695543796494607086@kernel.org>
In-Reply-To: <20261213224242.1492582-1-zcliangcn@gmail.com>
References: <20261213224242.1492582-1-zcliangcn@gmail.com>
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
