Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798731039;
	b=SSRBV2h5ZG3Gfq9KcRclIubm0DwCxj4wWasfyi87/4sZkKSblJybbj3skiI7QnvvJwpr
	 cekj9Mm0TdTSTYCTpfrC5Cq+51Fdu+TsXtE/9vBS87+/nXwY8VdaaYm9Sam8nglMBitnB
	 u+REKog1S5yYZssbhZxhP/tVzRAXZpR3z80D3PgXa4tRLVaen1X6PdIAitFhecuG3EEBz
	 3S2+zdf9D2m7cAdEHEuEJ3TIx10+10pS4nt0J4hIzMGShZTUTotz82Srsrg2xv3ec2iLq
	 75rRDgEvhVzwa+o/PUn6X/RHlw6bpTBjaMASIT/I2dZD/WdgV7N1n+bx1Et+DG8hWNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798731039;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=1aKhhwz0aENCLGbGiPKENdZOLZyEU22sYH/n71b5BzhP+IZ66A9nsIOfGl9WQBWGWwNl
	 qDn0hNUq2cBQAPAaB7cG/Dqmn6OifklM/ssg1dF4NFEKEKri3T1zvKSk5FpSFVt5FkhQF
	 QQoG+E9RbYJ9keZYfjfMrwvuvPPr5zkfdsTj8exAOxL6UAyuNc78PP1D1jY0ItQdSSW5w
	 X5A5gTXVLtCFYK95vuTLtuKb/gAhLqqcyq1gq0lJ8B9N+0ACleP7uz7tvhQFwpazgtRRO
	 +HUbbI58pjAAp3pcKaQgaYYlsaROImqlZrMOiEjD9YS1iKBv50xRKaQOxvYznhL0Yew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BI5ZW6CC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45079606A31F;
	Thu, 31 Dec 2026 15:30:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BI5ZW6CC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52F761F000CA;
	Thu, 31 Dec 2026 15:30:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798731038;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BI5ZW6CCYc8P9wy6hs1RckT/fqsmiHHdpfkKdhX4karTAw72FQEARmupG+uQZCWkG
	 VdjyuFNvR5JpOXh91fKEODW1Fd8/ryr4pOkdt/OYKXAp5cvAOHzBGCioVpP465nfst
	 oTbAD2XRpfwoy6bRdERknsU/FIk851SL8z2X8Uyg6I6tw0lmcnrlp/sqsPQdY0xa7f
	 DJYnqv38oAqJ9v5uMwDobQ09DGH3teKzliBLYgz5/tR6sno5jDueGDZwCWeW1dx+BT
	 ci0KmPzhawKqnZjWaPXzJW197V7iBZOq2zyCC6r3IHnqI1jE7Rc2bst46fTfReul2s
	 W/JHkshB7InaQ==
From: netdev-bot+sinfo@kernel.org
To: Kiwon Lee <kwl3434@gmail.com>
Cc: James Chapman <jchapman@katalix.com>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] l2tp: prevent connecting socket to a dead PPP session
Date: Thu, 31 Dec 2026 15:30:37 +0000
Message-ID: <179873103789.3287.16457145043844584247@kernel.org>
In-Reply-To: <20261231152445.263047-1-kwl3434@gmail.com>
References: <20261231152445.263047-1-kwl3434@gmail.com>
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
