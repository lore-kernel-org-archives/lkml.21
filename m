Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797061061;
	b=zf/xD/oYiYnFVF4y8kYlYmQODjGWqSNd4mlxnsoEI8hYypVMeKlqZcm35KGKKgaGIco+
	 XdBAtww0g7fzE8BCZdfPWGiuf2fA/ZUuxSmb08029asFqg/5oZe2kRqRGjLy8tnC8mTBa
	 oKFs434Ov+xeyYp/BabINusN1C9pFmTsCmHYNHyVsvOKv150BpZknNGptZdRwAWH7V0N/
	 jDyWSr0gq4kXQfEc3jNVcHrXQyiGFlTKEND38XDhnQ5oo/m6gPTLrk0fpvmqvfjewTCgZ
	 8wOwzdF+sndGL093HXxDoE4k0X0OPgdlGA2sQDg1NEXrDuyR97uALsQJA2mhI4M6NOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797061061;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=47lSgbUdiHqf6doKokHgaRsBsbaSGKDITBGrTvMkLO3+ZJxLYN3E9xYuvgd19od5oeAB
	 AUgYnfSSVhMj57OLfcSW+1QQrzVdLlEWNwEc4tmGLT5nbIEBCKl22bYg51HGf6nDptrMh
	 t+Q9YZUJXCGBzGUBKGmadyqJy0d4Om6VLPVZfLwYaNPBAIxQ8oF0bSCCA3AC9JrIinpUl
	 gcuWbEJbnVsGMejmrtaJ+DOZYIIdi/ylzsr1aOu85UqZCOY4RLMGRqVGiLBHvZqMkWiBY
	 aqKeSeItPMMdPqqeEioha3181uXsFXcyq1lzrOvMiuRSxmFOyhP00uq4OUNR4RDOqkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONpK6rIH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E482606A31A;
	Sat, 12 Dec 2026 07:37:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONpK6rIH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DB571F01567;
	Sat, 12 Dec 2026 07:37:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797061061;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ONpK6rIHLrc9W8zCrkogSPqH7kjxX2kmvFxy1RnVS24sbTATNTqN29LdtifWD58+n
	 X8p7Z60qf3Pm88tjTq5OkgLfWqjhpLs04eNxTz+2MqDYVUNpMaP9PnI+tpsjntdDvO
	 bK9B64tkReTaIBNYpY4YGpymIZjPYA4pxripTTEP/qOlEYxfePayKRLjdtbexuoHUB
	 XD5wd38HsUi4FQfpQH/o77eUFyjyZAlCTtMGtPZPqNAMqYQFo3lU1pQ/j5FA2BGTOA
	 CgbUep8O+V+twjXa1R6jN3fHDUue/oKgpuJI9TZXsWovsttz1sH0+MSs2tkR+bLwYn
	 OtG9Ynz1x98TQ==
From: netdev-bot+sinfo@kernel.org
To: Alex Guo <alexguo1023@gmail.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Jesse Brandeburg <jbrandeb@kernel.org>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH iwl-net v3] i40e: report 1000BASE_T_OPTICAL PHYs as
 1000baseT copper ports
Date: Sat, 12 Dec 2026 07:37:40 +0000
Message-ID: <179706106015.3307.6224523369069581712@kernel.org>
In-Reply-To: <179706084372.2541082.1987419293392896213@gmail.com>
References: <179706084372.2541082.1987419293392896213@gmail.com>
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
