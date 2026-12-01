Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115533;
	b=pjnxpkTuMazqCuv6BAk9BCwaHQ7nGGmm8DJ9L2UTKbNswVUyXAPT1dnJcs+AbdkEoYCT
	 Ny1qi4BwrmNJi+GSeL2iJ36CQlOMnaxx0FH9OAQSq2a4sXo8k942TdmBQuh6Xw5XIi4DS
	 01boU7wQUmpUQw031xnm3h0u5B2KJbNnGIyFjD4kexLY4+iKMGN4X6dicSAkg7ryNAyFC
	 UoHtj0oMV0Fc44PXe+6h+eb++6+J3p4Za42j+NJDUxYIZUydl+nwFdCxXdz1PKPIVyTDa
	 h4vDAtrOO+EYZd3Z7xOCX2H92ou3dvhwP5JxX+r+UzC3DPAYkQ/B0wb0c+YTVP+CJyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115533;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=ekpMT1nXn0eMNqL8hqLqsl7JZOiMXZ4ObyuDzL/Wma1QSaehW0dfNLRemdfV0Jm03HFO
	 ZFLBZ5SCGB8v5vsdZ5ZgPuTAIClDuPLA0BEhNRBrcZHOLSqxKAdoujoXIzCaiflwd5JOJ
	 IHEiBrjgARzSFtKv/gJMetN4+VdHYRNebK4pJ45bV8UgraQ6+M1CqV+kqVxTMhKHlSBga
	 BtpPFsqyB5RHOYnRKSHYqzVRhFbH0/koaUyT3U+2lPqohG0HaROcFsaBGon1xOWe/hxDu
	 boFCa6E1v3CMNu5P7VOld93T3mcbqwcIxD6EhlEPCSMJyC+4IqpCEIXTmjxEWbPyIRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RA5N0c0M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24A11606A32A;
	Tue,  1 Dec 2026 08:58:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RA5N0c0M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD7671F00936;
	Tue,  1 Dec 2026 08:58:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796115532;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RA5N0c0MN0kCN4Vh37egjz+/rfFdLWzuFczTNypQCokwG50wTeZZdlKPGuKOUJY5L
	 dGosD7HDLYkvU7IgzP1Yn3bKUofii74NFNf9M4oZFYCmN10mpLa3DB15zNHDpg3O30
	 Z+wKmBZukZ+RYJlzCP+CtK0gZINcyDQnr59XIN3K+6tqCaGzNE1ulazlpSqnP3Au9A
	 xZIxcV/JggN15/mbGKsEMeefaw24LGK0BRZ7AUi+mc2uZBFAs9HZMs2vAVwx07tR6E
	 +f/clmbrk6fEerOV6czYBlQB3twtqGO5EoNYEseg8uWUH8eG4uvqsleGLwDy77i3+d
	 dw4Aa7eCBuLWQ==
From: netdev-bot+sinfo@kernel.org
To: Jack Wang <163wangjack@gmail.com>
Cc: vinicius.gomes@intel.com, jhs@mojatatu.com, xiyou.wangcong@gmail.com,
 jiri@resnulli.us, davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, victor@mojatatu.com, mhm.dawod@gmail.com,
 esalomatkina@ispras.ru, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v4] net/sched: cbs: perform rate conversions in signed
 64-bit arithmetic
Date: Tue, 01 Dec 2026 08:58:51 +0000
Message-ID: <179611553124.3305.1063742348769175720@kernel.org>
In-Reply-To: <20261201085406.228-1-163wangjack@gmail.com>
References: <20261201085406.228-1-163wangjack@gmail.com>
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
