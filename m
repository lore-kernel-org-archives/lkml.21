Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255124;
	b=UpJtMFIuWdbO5aCYAca/dUizjbNDtjeSn/PuTHbvX34QD4IoEU5gshg5gvDkorTa4hzp
	 jbtih+Vk2dxqaw2mnvwR1g+h2/R7BYYY7y31fbYU8f1DDfgSYy9NZVM8X9PVIQC8LAvvH
	 1WgM+BxzUtKgSo/6iXnVShI7eyt49XvXYiNvq0yxtHszfHVVWBpwr0JT0XTd8cZXogYs7
	 xLm+S5o7UVzHVgNHYYgzTN7/tal/AyL6fdBZeR0NZZD1EJulPOTgvIJKIm4Y9PhtJZn+V
	 YlyK8+TKLIuo4gQpOk1lZ3L6KrIBlO8CTwygwFJeQIoM86/8MlGqSR6jQ6M1m2xPiig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255124;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=KoS0n3pgXI1tIezqnnCsXrllUumBLdiKvOtCJK20qje6WolSTxyg92IrbxtpAExLEsrm
	 TKlZhgt4i9NSa/ohn3qaPYuPvhPK/bENX1SqNxLJ70xw3QZZFcQUcFjfILmFQtve5x/Kx
	 U1oqR6bsHGENuqRpBZQHK033xP+JF/Z0i3AGwI13UNkXKa3FpK1kHSjzb4wSyDmAnuqxD
	 B/fWfMJ/H3ObQSNAwhLmQk5iSa9K4yxrXtYhX9T0d55mC/6jjsBzMagTbZ3OOzCGIbMkJ
	 FJ7yxpHpXk+L+59EP7GUt1q/T9ycnCsTwr+EcJ6YeEqz93SE7SDDRiqlsG9DlGbCMXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k98eIzEm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55383606A33B;
	Mon, 14 Dec 2026 13:32:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k98eIzEm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59BC51F01564;
	Mon, 14 Dec 2026 13:32:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797255124;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k98eIzEmuRJkwpHjZ7AyOTlVnjYAlXSuQB9LsKdfqyoVCX4iiMbNCQdtN24NxcjsD
	 4ke+2wF/W7G1xRLow0k9en9VlmImBhl+2GN6b3k4kaqWJtIlG9jtfyO4pMntM4e1Js
	 dUkWihh6U+hfYEcBJaJJFwZBsLRy8e/N0NJRGqILXUECk4NaZrBqbbiJXc21oCcTbD
	 np2SvTHioQSy8l6cHyuSbIRRE5x2Vrr8JV3hwbFHDVmtTpyXObg8s7utXaAKWVV8Vj
	 z6PISg3Phf+0FXBlf03vqtdeZ0USwYhVaJ7s9H3aI2JFXeD2zX3vt8aZVrRfQdBIzU
	 3ArlvioOhSX9g==
From: netdev-bot+sinfo@kernel.org
To: Ziheng Wei <zihengw03@163.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] e1000e: clear buffer_info on ring setup failure and
 guard ring free
Date: Mon, 14 Dec 2026 13:32:02 +0000
Message-ID: <179725512287.3294.656355044144112895@kernel.org>
In-Reply-To: <20261214132621.227871-1-zihengw03@163.com>
References: <20261214132621.227871-1-zihengw03@163.com>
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
