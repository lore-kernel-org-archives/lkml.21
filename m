Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825243;
	b=mKA40NWrXmORIooDSpmR8ZZ/eTS0Oa7E3wwsu8JTbcHOsZ/kQupdL9JIbOkBVWn1z10o
	 2rrJhuYzboQC65UyID7/adalm6v1jsVjmEoSpWtKtTLGdvayOb19XpE3j6WBdsdubSBRA
	 AvBfjvihx9TW5bkf/veE+iaJPplRh36CjweTaPJ0R7/5b5s/hDbWh6o6YqYZ3FFS9yzzG
	 9V1eM/CRJXjZN63vQ10oZwHP3Nvni3pH0gqp4yWoDVojLh6UQM4V2ZEDOYAmCBHm/aqFd
	 07/Dxzv2y89RpwrZ6wEAAiOqg2oEGOj3oiFVtReIIBMGQWFRz1o6TttWXGMQGNFwSjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825243;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=EtWLOWyBJSy/EEqznfqfjnSkS61LLYY019KkMA0Gayqa0FnuTKjo9rASG8A4fXcssTgX
	 wCUzbl1b9aGkj21E7Jht75vk0+XRmUyC5mxuP/sfeteidI0B/Zcf+01+4+NtY3/O98NnF
	 kQCy/MHS9AOZJ2JPOOEQV0b+GaDYtMEeaCnp2cLwBDGiPvIq9oMDZx6vdtZKcNyPIqT5k
	 YPfmzVdWflN1lsBgsCkmLBBlrUjNIJcAKtloAFT5HTdQxhETRI9+Gew7osMlnRvoF4kOR
	 d4RUVGUdV8s8/LPazoAmPkjg75LOXOQB0qgAHOJ9+XXMQ+uIUU08ZOvfHqgs3S3pnHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZaDwyxtV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0332D606A32D;
	Wed,  9 Dec 2026 14:07:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZaDwyxtV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D37521F00A04;
	Wed,  9 Dec 2026 14:07:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796825242;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZaDwyxtVN0Evdaba7D1SKXddp4c4Sm+qlKPGr528WlbMEw1CB9EG2FJIwZFq73xpd
	 bT6ydJ+cHLMop8MLwZTj4YPo0SjonMn/KwLN9a9W2HQW5gGL6szITxgvu6xptv6464
	 gyD2imiXo387o/yMYlTJmyMrDaErFwtvMQ8ePoei5popiSGlVFE4JFn04qtxPD5J+f
	 4qdfsuqmewikIeXNSKK6vo3Fep3EquQc2CMSl2o49F112rcAw4ocgo4YEJvpuchDhZ
	 Dgx8T+MG7UCMBhU2Swo/TJ+IfcW02igJLsYctb7BwLori7z8ELZkJNeY/dIBpF3yo0
	 O8q1d2clE9phw==
From: netdev-bot+sinfo@kernel.org
To: Alex Guo <alexguo1023@gmail.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: 
 Re: [PATCH iwl-net] ice: fix 200G ethtool speed to AQ link speed mapping
Date: Wed, 09 Dec 2026 14:07:21 +0000
Message-ID: <179682524135.3307.16053977307174046577@kernel.org>
In-Reply-To: <179682498295.1750510.6111917676203606469@gmail.com>
References: <179682498295.1750510.6111917676203606469@gmail.com>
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
