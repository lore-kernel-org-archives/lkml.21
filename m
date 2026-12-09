Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825604;
	b=MnNxyMDF4ROAi0XTNLc9mTb5HvKNAXmS6GeXodeD6k/F5QObtBRhvIw9XIwrHGDo/5Dh
	 rF6SLpu3XS9LyPk0OFjsyVlhwLgd2VzCbgnxXTC+lmyWNmIlQuTGygEwuZH/C9m08Yz6c
	 LD7rxMJJl+TJhOGmxeNnE4rYZ5trrCnU7y9Hvv/F1VallPMiyKYODoOlDKtJqeZQRz9LH
	 4J/oZdr+PKfuRrqqeHljQMo/B4KAdFAc8hGeKz9kcCPGTC4zY32SF53Dr8ZcS44312Yrf
	 QjndeLHjbDIdg6tMXbSrSEWfEXHWYNMjfyB5edz8GvLmvLVS+fLDBOsXhgMhLlY21LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825604;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	b=1IbX4Vq26xQ5lsWQV1VxyWjC7xnfc13fd1CL9qmjEAEDKq8Dlj+aRwI5eIlnDGld00z1
	 Gdpr228MyQIwWcpXZcH1x3aSZ5fZi3zxcccVGZm5YHaeJGArzGMSpnhXxKA5d6KV7PD19
	 LiIipMC+QNMggxr1puhjmirCzQsfqFok31ufsPKMEJOZO5+0zICj4b4TX1eVhenTjqEHb
	 Wb6wwhl4U4SrfbQqqkgBSL+c0RTQ8lOx22bk4krLfd1+LS39eOlk14ncjSXBJ1LuvfW99
	 kjRcGqFubdSXTDohno02Nduy9SS9wbpDXjnFGlhFcKr5G0LiGvUJouBbkTzsuB/8MKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W42ADjQz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FD2D606A31D;
	Wed,  9 Dec 2026 14:13:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W42ADjQz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 405341F0092B;
	Wed,  9 Dec 2026 14:13:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796825603;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W42ADjQzTE3DpYQTQr464VDQdri1Ou7bhMG+BD+HonpwB4BRGMkb2dIN8Cj2+N9S/
	 u5ZJDoFheXJOVNDv8lV6XFyqQ4WuqXkUJAc9VgK+MwCDD64jqlFjQGs7cgtbmmgQCH
	 HPMmrSt+WgGrdtMk7+Yh9ITfObxkpyW3Msiu5YunCueqHBriIgwLCQ1mZDnqIrAjgI
	 o8grbF1GoLAifgrvXzE+B2kw2V342x8a6laiUW2b2NX1SJ3NZ5O2Xjg0Fx9gxPY9pg
	 hPUaGY34OCOcdR4FCqd+rLDEQhFyYmwZsIzkWNX7DiozIMQ93u7Qxdm5u5fl2s4MZj
	 VtFPWoVer0E5Q==
From: netdev-bot+sinfo@kernel.org
To: Alex Guo <alexguo1023@gmail.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Mateusz Palczewski <mateusz.palczewski@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: 
 Re: [PATCH iwl-net] i40e: use 5000baseT in the 5G entry of i40e_speed_lut
Date: Wed, 09 Dec 2026 14:13:22 +0000
Message-ID: <179682560275.3307.11856473352484139374@kernel.org>
In-Reply-To: <179682517631.1752025.8370989447810280025@gmail.com>
References: <179682517631.1752025.8370989447810280025@gmail.com>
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
