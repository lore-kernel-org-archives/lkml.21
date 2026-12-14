Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227018;
	b=sIhBUAhIDDfXGLP2UzCABNTy7U7r+oS6ksflDtWolpsIcaQTux1VysIK0PWaaV5mBoog
	 KZR0yhbV6VzBKnkmwSHazQHQmZavL/Nvc7IvjpnkCW/WHSzblKV9Nn4K9icct2w9y90wM
	 PwjbsVFEor1fDeeS9i3TXDIJ/uZfz2FpY/onjy9gn9gTW3iH9nvY9iqd5bjaQY6Jcng7a
	 x/Gpj01AmmtYOL1gpLuERn7HyFtF4UgoXVRBgqUOZAtaseWxUGD3rsSj4d4iNfU8o++4F
	 teG1g5Zz9a6Zi6rPv7KtP7tEA9An5Rfazz3IML9mQCQJUnGXvrHNHXk07sKW4lceLag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227018;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=Vg7m/yCsTDoXQ87VL8EhyypObNe/Uxy8iRz1Ux7skewjE3HNy5oI2KQM3bKfRTcZBE96
	 Dob3ZzLWWozRiklElIPnKgGiyIT09PDYFIGFAAu2Mt/Q1/d1Lq0ZAz7V7/JgZdiF7c57i
	 UZNuEAvPHiVRjjCzMFRIc/VYTBwOasaeWd9UoKieeJB5BBEVDCzvx6sQXFpbxQhLDfuBZ
	 HR1/khRoy7l8p08OwoyEsg8n/uszHW4+GJ1B5NVNE4hmP3x6MQOXRhnRuiHjG5wouJShu
	 +kLuJ1XVcslSkMVaeU0gNgaX1EY5jTj0Pxx3nmyB9sd5hCJ9lFmw5kXVxzHBkKO8hVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TLQesMv1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91E58606A31D;
	Mon, 14 Dec 2026 05:43:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TLQesMv1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EBCE1F00936;
	Mon, 14 Dec 2026 05:43:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797227017;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TLQesMv1KPsQ5vrKHSVQ2bmwZsWebYZkUCBBXWCCB9AURvE84pHLNWOVgv57DNAHP
	 GQQeMDLHnqOEhAbzf0scK436/qtBsfF4iOJe6SZk7cWJLRBHn2RENSYCFnqaIPQFgQ
	 kVpYz9yHmdkbXAsr4QRv4lG9aEHWV5qJcKF/jiFkj75LpLBkhM98Tzh2Fy1nTuUnTj
	 ziyMwACrVHJTjGefHEqDWBHbpIA5RrxcjKlADCa9g2e8dMluVyN3vY6ABFNRqyfOoA
	 Bk/LPnsEkpPwdKrmqlTYPiXfoQ2mE3H+Q7VLQV9PVh6jDo6Bfa7YE4BNumyFqFhGGM
	 2Hl9epEjpeEIw==
From: netdev-bot+sinfo@kernel.org
To: nshettyj@marvell.com
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>
Subject: Re: [PATCH net 0/5] octeontx2-pf: fix AF_XDP zero-copy bugs
Date: Mon, 14 Dec 2026 05:43:36 +0000
Message-ID: <179722701690.3294.9858675777270580510@kernel.org>
In-Reply-To: <20261214233809.55946-1-nshettyj@marvell.com>
References: <20261214233809.55946-1-nshettyj@marvell.com>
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
