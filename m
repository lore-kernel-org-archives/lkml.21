Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389633;
	b=YARqCdQu+Cn3dBUk5/oMHQrNgKWmFFVLsSrobZGli43lc6bfMTsJ1m+lFGXASSVCtBmQ
	 Ib3/HSRFZ7Aaa5fJlLIozyrZzo4Cc+DUnSoMaiyOZhzyvEm4yfOF8L75eqw2X7I3plCZr
	 eDpCdT485p0WTfYH4aFOgtnGInOXy3MIAZC0Qr8DUJhIoKDESR2+bvoBZpDU00vdr/ri2
	 pdqakcrKJMtzE2K6HwzjvS9a3GRODdsh2ZDamMvujhu+zzcI6KtRtgQOuTZsqnElR7Qg7
	 QWSF2v3aE/xp7Rba4VNwyy4LDhSKyDj9sZpPR0WD2ksXxE2U58r5gsMrV+IpcEb9Qvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389633;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	b=jdo/QhjdeilNOFl/6Mvb95vGKGBSeWSIudc1jfq/gBcIygM2Cfsq3MJd7qflIXgVW77H
	 vuG5QHqh5kI2cmV4Hk9JeJA4PQEMAN0mcguHfE/plc80Ok6v8YUwAbHuG61VAOyaDWHql
	 Afdxc/O1bMy0p7AcD4/TPs+vDmUbPmj1LbJGiWNOyaOGVAVMles9jufql41bpPGwi3Bp2
	 U69z++WiJ5aEw6QrOtQkqhqvgfeendVOJxZvi+vLlJPYJtSmQWuJHVgWhm+dQ70kK3saw
	 W6RTF6i8zc5YaEWCoY/tk4mztVdA1zm4QXvSmugcijMEJoCbiRweurCazsH/56L6Qag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dlskHLaa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B1D9606A32C;
	Fri,  4 Dec 2026 13:07:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dlskHLaa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 792F31F00931;
	Fri,  4 Dec 2026 13:07:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796389633;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dlskHLaahg9wkEbUxBotVVeuGPkkF3VkXBAL/Y0ZSVmPI0HOeyjWPBPYz+ITj+YDg
	 Xvh6SoSHyVN7Xtcdulkxy6UZBQxr4nc4fOwJgeCMMySA/60X4j6bU1p6rAOjoiwzIU
	 9Zxl+UUcIi4v/OACdgDw1XxWgcv+4fE9lRwAiH0KW8HXNykE0FCBZJqgthb/sADiys
	 wIwGIaoL68eSt2TqJs1RPaFhngpRKs5o7/lYXQzVCrCvFyvpzcV2LDzK7SUAcHG3Bd
	 guRLAEJmrGOFHWDBRW0h5FiSs6OYNfxKsfOKQd434BLWZBeI/16RAzTxFGtYasAxcK
	 kA4tY+9lbhgbw==
From: netdev-bot+sinfo@kernel.org
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: sgoutham@marvell.com, gakula@marvell.com, rkannoth@marvell.com,
 sbhatta@marvell.com, bbhushan2@marvell.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] octeontx2-pf: Fix potential SQ buffer leaks on
 allocation failure
Date: Fri, 04 Dec 2026 13:07:12 +0000
Message-ID: <179638963199.3305.6766887913817686900@kernel.org>
In-Reply-To: <20261204130235.2418526-1-liguangshuo@mail.sdu.edu.cn>
References: <20261204130235.2418526-1-liguangshuo@mail.sdu.edu.cn>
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
