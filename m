Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957535;
	b=1SDVCvoZ5ywO2idXXG3L4/vXwC+ioVibERznzAAwXhaItbgBfMF4KGDvi63zzoc4Sanq
	 V+QQWoj40E+90m2Ud8h5cR95sUlkoIG2vy2xbMnvtPBypgBWViCRJXwRSGSZae3ExGUBz
	 vHkYA/ga1cmOez0QIPT1FPfbVXMjTEi982GmJAkM/jPr75XkGxHdQeMDoURzlJhtWtOHH
	 68Ns8KyHpJp0LMHL3bviUyG5et7ZGAWKBXB1EmF5FMZLV7m6Ny8t6ef+c+OcQdTd3/G95
	 WbgIk6SkuwzzRwTVMUjOT43wNdQwOOn6pdXUO6xkjq2/O4/5Y2t4gLfn4lyTtwrWp6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957535;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=b/euNtAQ64BfkQVwQoBhOj7nF+c3bEi6RLMMBotwzqgsJWK4x2nY26O+bsOVwwcgqy4D
	 JBhkpPcnWeyXwyI1DLgGEiVap/AOwfzDa4NyxdXDqG5jEaWJNJekeQiKxo2wgVOSMb5Ap
	 un/dVz9AH2i66cpIkGVOmmh0Sx6D6dmXY3RBJS6hJXGVigWQNDtrR6FnRxi84w15jY0n/
	 hopuqHFlEvl0aHXSnYvdk2acAV+00ilwb7lM/q3zHEeed0PEpDfO3p6m0/NjY3SKaZQiY
	 0GpqXPEfalI5GlmV+fSqIgI4PdiSzHgxRswfLK3yriYCeahaB752LRLzvDpgkOxuzcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MPjphEeu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33D1F606A31D;
	Fri, 11 Dec 2026 02:52:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MPjphEeu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 653EC1F00A1A;
	Fri, 11 Dec 2026 02:52:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796957535;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MPjphEeu+y/4mxyqNDfcWY0mz1lONUeCLPYjaBmraRP4RCqL013ht+z5A4RxWWwLH
	 1/9KkwgvcUOJP5A4Wtk5af+FFXMqAr6MQwLQeKwPCvz0ldVMGVJV9iKbRst0D1DZ0+
	 2o7bUREPF1VyyGkCQrq+AzP6TIEDLKVGKdIeQoFDK9Fj5kHwx6JqMFkVtpIKRM1yf3
	 27FI+B+zZbLxNWoHYuAt9BSdD4IkeTy9733WSt+zlj+E34oOYiMmCkWojPW6gjymec
	 NaxuSVrGQYPncGeUCBoQImaA4WWeEe+8qVgq06HHHwU+Z/zyU5Y9qsUngUpu8rV2jo
	 mC0OpmZcK3vHA==
From: netdev-bot+sinfo@kernel.org
To: Tristram.Ha@microchip.com
Cc: Woojung Huh <woojung.huh@microchip.com>, Andrew Lunn <andrew@lunn.ch>,
 Vladimir Oltean <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, UNGLinuxDriver@microchip.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: 
 Re: [PATCH net] net: dsa: microchip: Fix PHY interrupt issue during suspend
Date: Fri, 11 Dec 2026 02:52:13 +0000
Message-ID: <179695753387.3307.9856400077443566308@kernel.org>
In-Reply-To: <20261211025012.12739-1-Tristram.Ha@microchip.com>
References: <20261211025012.12739-1-Tristram.Ha@microchip.com>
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
