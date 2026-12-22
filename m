Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797918342;
	b=t7Hjhu3nF6LeVycTV5WLCOsQp+/5L82N3v8AlL5H25YQZaI3wpIY88zu6Ws78SsqEKpJ
	 kpwXpVyWldThQr5SVKv0Ag0wdF9jpjuIBzFaaDtVMDNl+F1ly6VpUaVVo7NPrU0d5GJj6
	 tNHMB6uRKA6z6dL7qXBIKG/ohUtKytNuR7EOtebxZ2yZQTMhqapBIEi16HPIfZF72Kux5
	 pKLlV8yJnm/b4dAZTdSg3OEYLufporaAmYkHIF/92MInId3Ec1Y+8WfELZR+3g1UxGZdy
	 JMdlKLQB5Y00Wm/K+I/WmWmfVAFa8VeWe15z+xs5r5NkTvBjDwztrBLyNs5PkisT74A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797918342;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=ay6qs1z4QGMoPhLlxob/dfxnSK5+t6252P2TVQV960JrYv8DUqnkLNERrYdwTZ/YzMvz
	 6T1fXTiK/dK470O/VDWBmLagypYLfQpJMQk0vuJx3d5hsNPSerzlU4M5RtTQnVzsqUdsh
	 c4YrAepv0915xCxM8gEMpV00HGCDkAxpG21ZGl3Qves8amXafvUsNDuxp3/eV7efllEYn
	 Qc0sZQnS5ubpO/RA9H0WzzTwTB2vUC/HEcLJBxQFqn9xTqd6pOtP2IU9O0BdRpJ+tEAGV
	 rrLmc1581ZZO67NzzHxX9jDe6R/NsI8rXVU3CYK9F/JZ9OMjlwu69EAX5sg9hU4Rxow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DnHbtPMl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA4C606A31A;
	Tue, 22 Dec 2026 05:45:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DnHbtPMl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DE571F000D9;
	Tue, 22 Dec 2026 05:45:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797918341;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DnHbtPMlEMiArDrCZLYiRW8dhfd1SXXUSYte7NyY4CIv3AHlJEEu5KLcJhvqwrJKE
	 rPpX5fYSx32o89rvYKmBZzP1VB1wCPaSViYB8gxkQhOSc8XDY83mbMp7DeIyApHnwc
	 ifaabhhrvZcIV6t2pk52Z05FkMsIQz98hHipUgdtbkZfbZ8T/heessybBXtwo0Jkzo
	 UEQXX4nHmdrEXAZ2kyk+tGSoC72+BwTQTGKXiaceHkHALqGAmAcuG5U0tMzz+MEcSx
	 /O+0HXEUGRgEyQH+72otXwGqJaSV7WEa+2IjC+/1ZuzGNidLMAvcDUrbnj/jmQWsga
	 OL/ERDSgO6XIA==
From: netdev-bot+sinfo@kernel.org
To: wen.yang@linux.dev
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Ong Boon Leong <boon.leong.ong@intel.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 Kurt Kanzenbach <kurt@linutronix.de>,
 Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>
Subject: Re: [PATCH net RESEND] net: stmmac: fix TX ring use-after-free during
 XDP reload
Date: Tue, 22 Dec 2026 05:45:40 +0000
Message-ID: <179791834080.3287.3336565651805734911@kernel.org>
In-Reply-To: <20261222053801.145181-1-wen.yang@linux.dev>
References: <20261222053801.145181-1-wen.yang@linux.dev>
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
