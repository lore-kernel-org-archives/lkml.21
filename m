Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957564;
	b=3lsAAGWm/z2YnsKvfo0GdJ6a7ogKVt5amOdDqVNc03LUFnCvo194zfjElAbNopENkWZf
	 kr+Wt4bFwkhN27cszBSSMoEtg5sRniqr1kEjgsPvX0RRtzc1YKLenyujPioo+wYEH0QiP
	 NmcU/cvoi+dsy9fw4ej3qwlEAL49ZfWoAhvXneKgrFmlnEe93Ug5XOrsct+enbAMe/pzA
	 KZL0/NxFsBY027nkblZwQx1yGv4y8yj3McFlcdqhzMbDTxFsAnSeQiw+DONDKRJPYLppe
	 65F34844mNYob6xvlqSLcyPhpNuYodfO0DY2vXMgvDJPL9csXuYzUwg4360SHkNzofw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957564;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=Osk+o4itUyJJC64lR4t5KfHhr261PJ5UHxw5e+Og1Cskjv49FjzO4/uq/zXkCE7vKHba
	 cjdziO7TEHnl3DQ4O0+Jcp+rlqJTqGaZDfUPd/Y6EKIRGPFsORC+7SzPuFWPlb3vAVul0
	 lfqwV8oIpktodQXcPesoDJQ9MA+vxkorG+xZ/odVOsU2e3oRFRg3gqVs4nRO0RM40fE2C
	 fH+jo0Mj3Gfd325sRk634SJ3C3759baLKGZ6+oeYER6g3+jyWjE9SKIPyehjMMceNYICs
	 q6TY1VCuFLVkalVrnwXcCoek2X+Y+YWvHSL2sLcartwHtm6fphpfZ3OyVnJ99/Xh8Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TByfD/Ap";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E017B606A31A;
	Fri, 11 Dec 2026 02:52:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TByfD/Ap
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D65451F0092B;
	Fri, 11 Dec 2026 02:52:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796957563;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TByfD/ApDbBLbqbmEF3LNN2+0eX4H7mFL4pRBCIq+5+0qlmlQb+pON8M7JmHKSJSo
	 UPrtTc0krgvzDvJw+JkFAqBGE4Av+BrARrOUd9LZEKCSDPXTKHDNO9zu7flAvJGnGg
	 w0orPT0Nzovlh9Ab2h2k/OuRN6WWwROR2bRlz53Hf2Dg/ecW6bdJrFOXOJgHb0XXrY
	 gT0OBTVYb6kBxx2VJBv1s8IzC77eVyUNfDsXySdulnXSCDzqwcXs8KwCD/Dk+R+WHn
	 ZKjR00Mr+71cqtNNNOBTv8M0h2YcIYORlQjCH4tLw5ttNUfug16HsqAp9u8yI0WBqy
	 +5E38OU1oZ5AQ==
From: netdev-bot+sinfo@kernel.org
To: Tristram.Ha@microchip.com
Cc: Thangaraj Samynathan <Thangaraj.S@microchip.com>,
 Oleksij Rempel <o.rempel@pengutronix.de>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 UNGLinuxDriver@microchip.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: 
 Re: [PATCH net] net: usb: lan78xx: Start statistics monitoring when link up
Date: Fri, 11 Dec 2026 02:52:42 +0000
Message-ID: <179695756237.3307.17322933887413823525@kernel.org>
In-Reply-To: <20261211025117.12812-1-Tristram.Ha@microchip.com>
References: <20261211025117.12812-1-Tristram.Ha@microchip.com>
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
