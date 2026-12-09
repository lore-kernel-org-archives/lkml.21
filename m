Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825614;
	b=Gi/UsgXUEUlFF7WphYb/5A39Ou35oGRjuMOygbBtSZz/BD8u1TCEHCjUCnx4lcx9rJtz
	 j42yI/BB5tgR6Pt+3WlhYdOAX15oQpr3J9CdaadhUYZrzE8cLMpphBLKeBXJzVipN0ABJ
	 oGHlJK0psfe5omf/5H4yJzZPj15BSHdkAKFtbZINOnydsttvqogeBbIO+7rhQgwbu4Apj
	 ODe6YDIyI2VJvuuJ+nmCZRvIx+Cyyf/1O1Xr61YrMmPfMYJFRllSNNrAYFjBUgjv4W5US
	 Q+iofGtMPJur1GKSH+oz7+iK0yFz0wYgP5d+WVtt2oOV0m9f2MazbEBKL2J2jxfDrEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825614;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=h/VtuyUzR3S92DKZAnWmYYtkzEkEWiVLYb/z+/JeIAmS6hKp72Bi7EKAjfPPiepq0uC5
	 WEhKX5f4+u+h26pTyDK/XijgraYfbekZmAvetq69TXHVfNLd5AmOadJhQVE4UY9SkzMRN
	 95qj7XmglD9BDfOOjfBoW1c/6pMs0pX50LFjk2Sp+Qol1Nhk3c0C6v9vRgmiWVTTKwYOi
	 ZCYSQDrKbgj3QY2sCgNTgWSDv6iUea6q0w86Na5G2h8XAPZT+esnJG6hXzxTQ4Fmj1e3c
	 ruY86bzLS1ESB+vd/IPKlZdtB6jL5wNm+FBmsJx2dOUoTXgrf1N12rAnQFLT9gijcyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ju3wxdD+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F79F606A32D;
	Wed,  9 Dec 2026 14:13:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ju3wxdD+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6170A1F00A10;
	Wed,  9 Dec 2026 14:13:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796825614;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ju3wxdD+Z0ulH/PGJHK9opRG/ZsT8eO54CebHzv9Nvq7eVh2Vvsl57bwKtX9aMkDV
	 ePFp4HDm/wWFyPwm7uBEtvRDV+0PesP2hRc5By4Oc1uCjlb8lDbEpw4Iumw0TgBkDC
	 RHWOeXSFSHVxNA4Tbok+6U1NBBDNCX+68B0lyRPs68IQdhpzYhVRwp4fWxLP/dZGVd
	 LU762YpECugUrPJThG/ElsdOMf0I/rMI7m32cCJe1lHk8UBOx2qH4mT2f91wKHS0X6
	 pwrzg0Hbvbq+BA1c0ZU3nI4FPLaBrTkU+CFNf1lLlX0JbDeCweY6SegygxG+x94KV/
	 xDCx+GAhmzqug==
From: netdev-bot+sinfo@kernel.org
To: Alex Guo <alexguo1023@gmail.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Don Skidmore <donald.c.skidmore@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH iwl-net] ixgbe: report active DA cables as direct attach
 in ethtool
Date: Wed, 09 Dec 2026 14:13:32 +0000
Message-ID: <179682561290.3307.18334123472131415324@kernel.org>
In-Reply-To: <179682523132.1752600.56310336593378823@gmail.com>
References: <179682523132.1752600.56310336593378823@gmail.com>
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
