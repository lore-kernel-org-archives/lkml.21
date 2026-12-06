Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796579608;
	b=QRed4twAMTPpnR9tPEXpV7O4lXsp/A6KFedfv9xb8EO63P7tS6GCar0MxeIkPYGm26Fq
	 eNYEJMKPj8fsOxEPbY2d6HgkjVSzta8dqGpulZQqRfIWd6IcIeay9dsoC/2Ad59n+HVnG
	 CWLkGK21avVYWcNAjIBDCkc9GG9EL9+X4OEnAzalgXpscR3qdk7U31v/V7n++PmmKTgr+
	 1C8NiCKFf0SBtZKR1W/4h8dBUta/DiQTF0WKr2CtF/sF2pxWMQAXWNhnA8fT/x8c4ynUv
	 wp2EphYJ/KX1gdifcOP26WsiJUA27VhsrAmobBeSzsAEjjVM2UoDbtgghfE+PwqCQrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796579608;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=jEaFurrYyZ/Z15ZnlJEk1UF6l9M8zqIV9Cqk1QuvjXdzZBdeDMZQHwSw8OiyB6B1MeQE
	 FVrVKpI3smKgYIrue7kZswz4WjklcCL+K5kh7v3uoopOwSUw1R5gaaTIXbZIDqCcVbPRD
	 3lvhNEUpKSlvppkQbaFvcRuHthPPcRNKd3O29J7IBWzUGDqMaKhBz2ttmpLuA1+/Eqpcd
	 URWR68ZfrTZ+G28GDP3nDmQXEWbSANB8Wm7/3JqgIs6BrmcYxBLIRdLT/5zh/V5LeoPf/
	 CChfe7LeKB+ShTQVEXtb5jjA3vGDHGvWKF61aTjJCIFIouca/ruSLE2SwGCBFR84MBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UMl+oi0Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F228606A31F;
	Sun,  6 Dec 2026 17:53:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UMl+oi0Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 962881F0092B;
	Sun,  6 Dec 2026 17:53:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796579608;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UMl+oi0QNBifohIxreZjWr3M0BEj+Ht9iUYAyVc1iQsdKclpx10gkbg1XoCQvM3p9
	 2xjvef/x3+sqs0ITreRafP4UEfrJIE1BttuQCpiZEhIIgxVLenoS2M/XDdrh56JQNT
	 EwDaF2CYuq+IhVT6ZagpYkDkReusEz8udPHDHu9KANfyc4dIZPyQfFnZM5PCLlMbt3
	 FKxBeQ5juKf/j2EwhVaLVPFYMVIy0+vDOjxlR0RZerN2tCUDNZfVDba4htRsdKa9RK
	 gYLqxdIH2AbhQFA8IQZaHRq7GRLbPrllRWKHRAgIL4TfO7R1nnmi/VQoZSG4LIdeZn
	 TWpS14eOuqh6Q==
From: netdev-bot+sinfo@kernel.org
To: Tomasz Figa <tomasz.figa@gmail.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 Christian Marangi <ansuelsmth@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
 Vladimir Oltean <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH] net: dsa: qca8k: Fix EEE_CTRL_LPI_EN bit definition
Date: Sun, 06 Dec 2026 17:53:27 +0000
Message-ID: <179657960712.3307.14196001563223534204@kernel.org>
In-Reply-To: <20261206174843.34371-1-tomasz.figa@gmail.com>
References: <20261206174843.34371-1-tomasz.figa@gmail.com>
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

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
