Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798596994;
	b=NnOwd7bQWOa0AgTVNEyEAgNNcJ++k9R3HeGxZ43gDAtIyz5Be+KPyruIzpI44dIa85Fu
	 6fepvtAjLA5xOVOjKPyMIdhDHGaVLsmlPUHyyvKbMMOo70F/+965ElbNUrnuu5CvuCsKg
	 zaEWtOWTQVxc8sEbGAVIfBuqaXGnq/7c/o/USLEaJzN/NpPASInHM+O90j7ALJsWRCtHN
	 6wOPyOAQxBdJvOeQWkY4I2jvQe8C0Pd3yG7YsenywKk7xl/DRBVfjOqAiYZVnDaeWUHld
	 erREfvyWyzZEOJfWSJ5yYLpzfBcRZiIDShICsEEzleW5SWkC58YjuRPleX9FIT7Og1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798596994;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=WRlGh0r9aT/m0Jk5+M65678si0Ll27I+ahbsnGBvoaP9E+2xARw73g2EOAKdQo38X3FM
	 CjeyWOPP7REpNuAkdbDd15t0bUAuY3Vf8OUTilTIiw/nWunc741lNcGHK1RGJRa4zy42J
	 LNgI2hTqDY5tnCDWCeFcNt4itJeZYzB27Qxd3BPcE2rnTewYXjio4UdgT37JusI+ew45U
	 siuSBkZPuQ+bgMGbCuY+oxMyIj0BB8xihxPHVvRH6ese3SRSQdfnkwUqsLxAHlmgsyagS
	 Og86K7+D9HUsE0iBNXiaRERh7A4TVsWdKMeHA2F2MuycT1pRGKZC7Bs9evV5jaCWKNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B216rwJO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 086A5606A31F;
	Wed, 30 Dec 2026 02:16:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B216rwJO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CFF41F000D9;
	Wed, 30 Dec 2026 02:16:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798596993;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B216rwJOFUBgHMy4Fm/hMqsRmOS1lvOjwJ56otIdAtLxnCgIupRTzXEb2A2MBOTmW
	 kIrQwMxboyzz5vDS8F8jxuWJHpvaoChwPmIS4pj2gvALR+nfCzRb1ruGgTiF2cvsPJ
	 9DkeVdFhEdPG+nxNK/C36P6WX+e2NQcNmBtY0+j2yJm83aTyreplv7wWJQtwAHmj1S
	 CPl9gvQ/JY1rXRD/Ulr6HeIOSFpRBXjmhZvgELbVfcH75Z2Up8JPTFvDgOUDZ994Zh
	 3GvCuKXfUGHiQYmWDy2YJV6hFScz71cDLqMjLyL09XVOhCwXMV1bXKXtPRSKdrA/u6
	 0gLKa/ATLahCQ==
From: netdev-bot+sinfo@kernel.org
To: javen <javen_xu@realsil.com.cn>
Cc: hkallweit1@gmail.com, nic_swsd@realtek.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: 
 Re: [Patch net v1 0/2] r8169: fix TD_MSS_MAX overflow and RTL8127a TSO
Date: Wed, 30 Dec 2026 02:16:32 +0000
Message-ID: <179859699267.3287.3750052313809818926@kernel.org>
In-Reply-To: <20261230021217.2005-1-javen_xu@realsil.com.cn>
References: <20261230021217.2005-1-javen_xu@realsil.com.cn>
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
