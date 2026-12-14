Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236887;
	b=Lp9tmaM69kvMqJNVSqBUWK4QZ8LDZqt2qxh9+5RjZxJjM18hoCnTvj5OXwTo7c7HsZ2J
	 nrcmhp3+YSNXJOeLx0A0QF5cXgzxDWbQpxEsFEZcTC/hWT59BpYAD7PH0aIIL/4yEKJZB
	 k5fkbO2dvNMh4zjqg58i1oyI9FC7r2qLPEQQzFv9VRNh5Hvnx4SxZfl9FMMy7iqhk3OYB
	 0FJ4l2yRBsMwgdL/yvndHe0jFdD/KWHA093s+Q+q6QoougPdXdkJ1gHhxH6devm0+QVSj
	 1xpaJcTVmp9/tfn1JN6M/zPXWds3K0SGfWIePN6mqBrDWG0eHhpnXwOWW2H+YTSLQSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236887;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=1ldj9eWaTQB5fPSrpHJtsvhOsnzHLeA3DfI+MbR1B8sndPn+68glaTXhitTCYzZ3Aj5L
	 q20XBViyX4i/nAMla5EIbk8jXyeAY/9OMQjZTrch+USuP1GUzllYf8w9S4X1dY6iuFQ8a
	 7JAGwclk3eMcJWqk9DfhXjqZQ8qx0ycDYHjcu0/uqhLY7N7WAHu4WDbxXtODntiuoK5Fj
	 YFnF3I9RNjBIWWTlaex+Q/Ry23x2fzsIhVn5UqT5BpGBUWlLNK8+fncf+JiqoWWgv1A9L
	 aIKrtOvs4OYhhuzVepFVGhE7H8HdeTXMdX2hIYmJ0zGOy5EDvm5VOyclof5uES/el5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C0F05SDg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45C8E606A327;
	Mon, 14 Dec 2026 08:28:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C0F05SDg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71DEA1F00936;
	Mon, 14 Dec 2026 08:28:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797236887;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C0F05SDgcaJTi972jL74iR6pa7tf4JYw7Fo33VvBBLfAdYL12J3eYQU28MjZJ2VcN
	 MtwLxQTbWUnT7gfCiJtFDaFWt6QNn4XSRjk2pXiH8I2z7KJ/rK4+kvznzWmUN2Zptv
	 POviTw3ESzIm18NLVwQ3X4ydl+xPkd9vpy+VSZ8k+vx4WC0z9uemrs48JyRkiOqaqg
	 4ARcw4/Drhpu0DY4Dx//ebu+NdfvXgJbJtOxkKMkxEcg0HmEayBzfzY2zu/IDlUURr
	 8q+NAvJ3VAFLOb/xPrUMOikxe7/74WDH6eDWwb7cpofwMfFqwc1rtx0L+xBqS9iZHt
	 vKy829NlvQqig==
From: netdev-bot+sinfo@kernel.org
To: javen <javen_xu@realsil.com.cn>
Cc: hkallweit1@gmail.com, nic_swsd@realtek.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: 
 Re: [PATCH net v2] r8169: use new Tx descriptor format for TSO on RTL8127A
Date: Mon, 14 Dec 2026 08:28:06 +0000
Message-ID: <179723688600.3294.655654275163673935@kernel.org>
In-Reply-To: <20261214082344.1762-1-javen_xu@realsil.com.cn>
References: <20261214082344.1762-1-javen_xu@realsil.com.cn>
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
