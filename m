Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795997339;
	b=YErbEx/l2M5C/PEglHPaZhObCFcIpaItUvcDd2HXldQOZOI6J04QIpJ5rbILfXt9V1ks
	 Q6fWLqCwkE4b/LbD36w+Qw6MTW+9eu1fHKTnHz9o4+7tglwD1fCiJ4q6F6/GKnU5GGBh9
	 UblZaJhTUQPZn9WufdB5KLwYbQnHTbAcL2xVItf3sfRnVoQ3p7eg1VrcCf7olr8cMF8Du
	 443wSXsV7wYES17pg05Txg2HkohOFCoC9QzlNmvSFBlYki3vj9dPSK8rbTl8vlrzcM53D
	 eE/ZiZd7i8ltaHi+eBL05JYcz/HS8qNsmyFvgjLlpX8SkX1V4Bpf1m+LT+2Ub+WI7Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997339;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=JlKIh2Y8bzcEDOlNYQOvLk1RIkQmluYQZf3mHRLrVSZxTnFWtir+RTAtm6OIQs+7Xi17
	 LSp1440fISc32hpnVeEUk4HjHeI9w2gV2iQXsSRZOJ9OZGqykQI9IY2sUweZEZRo4YHJ2
	 djKIsn83N3juWMvIzMwJDLUqqfypRwiv2ZBTpbOQWBRknqIAZJDJ3zDj+0/u8Qriy1M02
	 ke+duTiT+xVbvaHo78VTqwUz8schEpNN2zKZ+e6f8kJzXGeL2QzpyFG3BGQzz/kbnln6v
	 t9490183E+p27N0pfncRriewtLwsXkoFh/7s4z0XPXVGjn5FIfazNZqo2GGERQbmyGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dm4KR2mO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6883F606A31C;
	Mon, 30 Nov 2026 00:08:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dm4KR2mO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64ABA1F00896;
	Mon, 30 Nov 2026 00:08:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997339;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Dm4KR2mO3OeQH1aa5rQ08IghtXPqdT5FYzR1iB1W3oyXA8JXzB04naTuvvX/+nf0F
	 jyZ+qm26sXMDcQh3ESv+i9JiCd9bDDnhw077hfdYi+8KeOrpM8qjAHWhuUEEsZjvOF
	 0o74c+NapkMbD5DAFLeWc/oz6FvaNAayYWQmrZsFGa1WU0+hnbI/zRyG+rYlbURWIP
	 A/onOlIGyZ/d2raS8xux3JxweHCYBvLuzgnIkpa9agx34zHJZe8PHcrdVNQ9F+N5tr
	 5gMWUKK3O9//4kLF9WD6YVlPRC+jSkVLU+Q1orviZoa6weWb+DMyWX1CaeiGD1XYeH
	 HVGqLtMKqnKYg==
From: netdev-bot+sinfo@kernel.org
To: Yuho Choi <oss.patchbox@gmail.com>
Cc: Arthur Kiyanovski <akiyano@amazon.com>,
 David Arinzon <darinzon@amazon.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: ena: reset the device before freeing admin
 queues on restore error
Date: Mon, 30 Nov 2026 00:08:57 +0000
Message-ID: <179599733786.3305.5292890565164146376@kernel.org>
In-Reply-To: <20261130000647.1158646-2-oss.patchbox@gmail.com>
References: <20261130000647.1158646-2-oss.patchbox@gmail.com>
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
