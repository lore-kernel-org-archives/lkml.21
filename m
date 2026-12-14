Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255131;
	b=MVOxzFGGKlJFnayamLHzc3Ra7gELMI8G/GLQsFW6w8Pfb5Sf2r/miw8alHe+6agAoQXC
	 BpcYwSbGTtZ0jp3fNDD6AjPjZvDcGG/5WSk166FhWkIjijDCS4gNbjhZ9woHL/vCHcNuW
	 EENG/bLgaOsbsj5hNvaZ7PzIlktaa0+ZcZs6/ipMbqyJ8YIZoFO7UA1P/WQzgqTqS3v6A
	 Fmb9TQAh+OcOdlZjfd9/S2/FvJ8aqvZEY6RJHL1gHHmotj+9DQwzZXxTjytUm4Z7M9g+y
	 EDYolpe0SIx8K2/58Iemss/dx7Elk2TnXuYZkJvRXNmU5K/hexyiXRny4aVO3TY/q3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255131;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	b=BrxcBfGMcK55BtWokeZXH5oFie9U6G9C76dZOIq3G6laiNEYU2mH3XrrFMi3IJO86bXu
	 itTyFz7Zov5tW9lDRYtPJT0OSAYXE4chOHNgpUPy7t8qvTQpo8ngTucNy6cXeHoJUYUa3
	 8Db+iC/Dq0A66w33urTAKcXKB1ILg0TZjGk1luF6/CG/bxz0DPCFV8om2mHFHiHytV6B9
	 KNhJPPyXGIv9xs6o30PdKEnt5xW1lnNLoaBGn/+pRQu+40fWQ2UQDzUKkNEGv60br7kxz
	 pfE8X1xGxCg7YSK6kN5jllbbOxH9jaLnzATYZGgeNRGPJhmv7IouYuLIicYaw9dgoPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mvzP4ogr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF46B606A31D;
	Mon, 14 Dec 2026 13:32:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mvzP4ogr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA5221F01568;
	Mon, 14 Dec 2026 13:32:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797255131;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mvzP4ogrRU2jCzx8bARvjTyp87VoGL5qGClREGF9V0vr2MDk4UGrTm05YnUAy87Px
	 DLHRpQJhBRRpDRJXVakbPNpmFkfXENP5/TEglCRfJ6t+CLmoMNxoqgNtJw23ueNWav
	 tzPqtNvmVRb91r7y/Y64QdHj0g5wXvTSShJQuP/1pAStEdo+Qc1EEbhonYJrXE5Llm
	 nTHv1UjsDQU6PPNAUvdjy3z7OjRQL5nEWoDq59oHqmczmKc/oivDbhXnUZK0MXoInu
	 eMglFCPaiqRS6cUDrrUHFmqTovM49XM3MJK3w5ntrNZ3RnvXtqNaFT8Ho1O+1XTZJS
	 YJ1YdDvzDbe2w==
From: netdev-bot+sinfo@kernel.org
To: Ziheng Wei <zihengw03@163.com>
Cc: Raju Rangoju <Raju.Rangoju@amd.com>,
 Prashanth Kumar K R <PrashanthKumar.K.R@amd.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: 
 Re: [PATCH net v2] net: amd-xgbe: clear skb after freeing on RX error path
Date: Mon, 14 Dec 2026 13:32:10 +0000
Message-ID: <179725513041.3294.3828997969619151689@kernel.org>
In-Reply-To: <20261214132926.228160-1-zihengw03@163.com>
References: <20261214132926.228160-1-zihengw03@163.com>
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
