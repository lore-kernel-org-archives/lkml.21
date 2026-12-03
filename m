Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796279610;
	b=08RviEwpI468dsq03TVBKoVmHBrx7LK5p4d5sX5GyEEfyM2EytJcPiAttfOVlWUMbIUg
	 mdiZtDqjA0cNQudJn9js9y5TB9r+hSpNVYYPQPAsHpoenxtxk6UxzI0aXWv3cT91UDrpB
	 MaxPxCTnQO5eXWDzM/rEk15nPuJ4M5GBlg90rdntmivy5DdxmrdEk+BC66bJ8gMQQpzBG
	 xZAS21hmnuECBT21mT5FIckMI3itVopw1MNTMZp1n6K3Y/6ebqMbUkTHAYrxVjkpymYYC
	 2PS5mUNV1UxOcLuXpZ375Qhj7jRvlXHACNMtSaNg0UZl4ClFOoXW0mbyzV1ksWuki3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279610;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=iLWjoCO1lUTwkHE1TADaOyPl7B+gdJux2HkClGRRQVcwhhLZlClqvGxFLtKtLduyQMc8
	 VlT9oOm0TqTOamJDrcuo/b59oePdNx3YiZjiuOXYCm2NtRlBY7jJ/S5tVFabAX78F+IcZ
	 08U4yvN4Xoq6MwNN4QY97hO/fWU4maAXjt0h3TH1QLILu/vFd2L6pscg4rZkW7u84G88z
	 98rX4b6eTKKL2huSM7d2bVCoDWTNu72i8sXg39wKn+UmMnXoc0HLyjOC40vSQ0C+JV5d6
	 N/A15OHiqy4E60BbPQefZuTARMpuEsTdf/VqHkgw+Mx+9Nx+MVqX+intVBMs4dQg6xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVnoe+tT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C4D7606A32C;
	Thu,  3 Dec 2026 06:33:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVnoe+tT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 758901F000C1;
	Thu,  3 Dec 2026 06:33:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796279610;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JVnoe+tT3URo3MuVj+6wKj2cOQF//fu2gVLkEGIjYTZXabyM1o09osYeEjDWdgvTx
	 ru7B52KOTwbpr8C8pma5i3x68t5S0O161LCoN4UIPbZiwRUcErANLNws8TL5b3G10A
	 H8KOfAKazuBrS28U6hbXHn/F59wpIoUFO+oyM+nTPR26aGWYjRYC/HtjKxLmixD6qE
	 SzatvmPE5XqemTEsekH4+JLi2Cc7oAzAn2LC8awVe3nYm8e2BIzsL1V1GDSSDgLt04
	 kHdDxfjON3qIlXw9myiTq+wCZeMGN4TpdwH1aDO5fxoxpHtzzdcpkuuf83FjsRSOpb
	 52REhTeKtajUQ==
From: netdev-bot+sinfo@kernel.org
To: Wanquan Zhong <zwq2226404116@163.com>
Cc: netdev@vger.kernel.org, chandrashekar.devegowda@intel.com,
 haijun.liu@mediatek.com, ricardo.martinez@linux.intel.com,
 loic.poulain@oss.qualcomm.com, ryazanov.s.a@gmail.com,
 johannes@sipsolutions.net, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 0/5] t7xx: validate DPMAIF RX, handshake bounds, and
 CLDMA teardown
Date: Thu, 03 Dec 2026 06:33:28 +0000
Message-ID: <179627960899.3305.8568307735942161937@kernel.org>
In-Reply-To: <cover.1796279181.git.zwq2226404116@163.com>
References: <cover.1796279181.git.zwq2226404116@163.com>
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
