Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612859;
	b=3UyKMkeKc2EF64F3WNphRHKIdQ4qnWR/9Ax1UJsI/RaQ3Jb/PCGiWY/Ql8tpnKP3SBHU
	 6I5NkGcuRbjTS/rKgn5hqDfpYVeWlTGdc+k3ve7fFLT7O+Sw61EgbDTy0trlmAdCtOdAp
	 okp4Agh+rs6LPbCQD+LyyXnYWGemyIV5PCIxkodbMQcDWs8M9cMFW5YM4u7lWAailhar9
	 pWOzmIuCjpLU/EYWpuGN9c/sw3kU0jdRvr3M7PlzfHoOR6NNq4pti2QYHz8z1oQdbb1Ki
	 nPzIk5TGYJQ2EU5EHSA0NlDEQk8DC7/4ltQHXX9GpWo90vtpnL+DscxPolsy3AV9sMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612859;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=ZncvQV1Ug0jft2A30OObWgbk38SenDI4i6Oochz/mJz40i1NrjFDO+hloCd0ZuFo801W
	 8Pt45xQL4ghPxrfqkMYnR4Fz8otyvdqlH18hMlBo1jt2LLmoG0j/zCXpooiqQLsSnVloe
	 ZOTHDzazrYImxqGUEve6hPPRGtOcICRBSkfzWwfY98UN5YyqFMr+jqJw/wBTWpUhWB9nk
	 gOpfexkOwFXceorNZwPD3HXWukSE0n0hH4ipRZZ9S4JkLB6SADETT1cHvJIaZFJr6TXoL
	 +orvyiJH/m3g932zaCdfHPMVaxhZcHitz0Mcj4xT1wED/NahRP+yJVJ5dAtJgro226g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fWLs1BtT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A79EC606A32D;
	Fri, 18 Dec 2026 16:54:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fWLs1BtT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D86941F000DB;
	Fri, 18 Dec 2026 16:54:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612859;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fWLs1BtTNCTnVNDxsub8Ro3hTF68bbslNoqD7dR+SuTjY1mKAFDL73wUZI9tf5c3o
	 xUL1bhLUHsPzT3/oRyvjrpeXPBC8CjJD/zY0hqd83B7VctVWafUkvXme430keOnTTp
	 WzLP44/lOaDmbAA8dELmXYEkYm2El/zXxpXFDQdfxsBBIbg1gRhlHAT9OwoI3tH7sZ
	 vLksaZzhFyqpH+cTNQ7cmWmIQp/bvgUYfqZNXXRWHjuOQ1c/DW1OWa76RWqMGySHCj
	 RAnVuhwTfU2Xz9J4W1MtBx1zI+mEt2/I2B71rdHuiSYk225HraAuYWOtqiEFb+QWnU
	 yBPamzvJe0I5w==
From: netdev-bot+sinfo@kernel.org
To: Prabhakar Reddy K <k.prabhakarr84@gmail.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
 Russell King <linux@armlinux.org.uk>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Divya Koppera <divya.koppera@microchip.com>,
 Richard Cochran <richardcochran@gmail.com>,
 Vadim Fedorenko <vadim.fedorenko@linux.dev>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: phy: microchip_rds_ptp: fix skb leak and
 unbalanced skb_push() on RX
Date: Fri, 18 Dec 2026 16:54:18 +0000
Message-ID: <179761285843.382735.10575495041375842234@kernel.org>
In-Reply-To: <20261218164744.59977-1-K.Prabhakarr84@gmail.com>
References: <20261218164744.59977-1-K.Prabhakarr84@gmail.com>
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
