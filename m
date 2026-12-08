Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692041;
	b=xKvWLDDBjA8V0Dvksi9UoWNIQjSlMNZIgjTeq6FSqdu+udGYntk9Pa2XBpnAfEuA7Z1L
	 +9XFepI4dfimR8z+zfQGdAmFCCDwZrqZE9xgQb9+iOowU1gn+qyQn2bQ+TSXSAaRP9nzh
	 Ehw32VqepiHAbBn6gdg7QhXf9ofR9gCVsR+yDoc5T2VR1geccl67PXQhLIM6GGUsDE03x
	 rPEXf4I0mVAaS14hE0nvJ6rOR7HjaBXn2zdpjIHza+NjmwSYZfe2LRzeOEjgsCBfPfxca
	 WjdohYa5ZNKOqUVNTkjEYW8LzhYRUbkSdLGxLX7AvDArLEpgVn9wlppqgISfd0ChcXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692041;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=F7ORCRidOjhEwylD78BMx5g3BcReZrK+U4AdQ5JAI7GnVrSymJ15C8E7/EAp9MdIHb+2
	 CCPDxfsC64RdI5lRKxsm65hOtFF5WgjJMcyNvsj7np1Ncq1sSYJA63D1tfSmtkFlgK9kQ
	 IInkI4C1qPmjj8Ky2j5/sxeYoYzwO36pR4vlNDfBxv2XArmLz77+qVhjaQthExdHbQ20R
	 a5tOCt7XAY9p1r3QQS/P8w7FcXioYwfb1ujQ5ntosRg73UDzX6IEDftNjSuZDYY6G+JvT
	 N5X+DV08z+4fIDQa1Smd5EOK3o19xyUJz8/DY3yCyRNNJ/yJksOUx1UmoSkH5FncqTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hdsCoWjW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C650606A31D;
	Tue,  8 Dec 2026 01:07:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hdsCoWjW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A3691F00A06;
	Tue,  8 Dec 2026 01:07:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796692041;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hdsCoWjWJJI6IE8D2jsrTH3lnqoIvjz3OSwvyWkS4ogncGIdyk0YteF2GDqM8OdGB
	 fLBj/EE6jSdbyL1WTeqj7QVE8/9IJhUtYgiQpL88qfkIGGgoGP3V7ETrjqkpKDzvhl
	 mzwtWqO5M5b2wDox9CKAoN2C1CuHKEXdPoPv3zcC7RXxcN6snMjSTC8W+CT7hA+DkO
	 9I0Zg/FzrSDJEy1sT3vyxrUp3ho/VRij3dWFeG+ve64LJ235JZidhF0oFhaqGuJtv4
	 4fPzO7d1kGCZfJP1M1Cuf0XYG+JECLLB/Job1P1Z45a3T0vEO41rFvZFyhzcARkWsm
	 wdN2Iu8p7WUVA==
From: netdev-bot+sinfo@kernel.org
To: Florian Fainelli <f.fainelli@gmail.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>,
 Jijie Shao <shaojijie@huawei.com>, Simon Horman <horms@kernel.org>,
 Runyu Xiao <runyu.xiao@seu.edu.cn>, David Yang <mmyangfl@gmail.com>,
 Herbert Valerio Riedel <hvr@gnu.org>, Danny Kukawka <danny.kukawka@bisect.de>,
 Mugunthan V N <mugunthanvnm@ti.com>,
 Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
 linux-kernel@vger.kernel.org, Manuel Lauss <manuel.lauss@gmail.com>
Subject: Re: [PATCH net v6 00/10] net: au1000: Bug fixes
Date: Tue, 08 Dec 2026 01:07:19 +0000
Message-ID: <179669203993.3307.9235431385980354819@kernel.org>
In-Reply-To: <20261208010448.2916600-1-f.fainelli@gmail.com>
References: <20261208010448.2916600-1-f.fainelli@gmail.com>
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
