Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798664744;
	b=BQnVDOyW5QzMchKCEeYwUn7+79yzv4Iwlys9ZBN5WSsaTJvRDOFX1IFiywORxwo7sWwI
	 XE9OH4Nahyqjukxlq5n8rg8MnrCwJJmcQeOjY6tWNByatHECefVmcfIyR/Ow3m1/k4usk
	 hrmZmhmpWa4PuShR5e78BEbAbivOWQ6M24X8Sb+HQiutF4GE0BRtPzdFu5lbct9JSPqHK
	 YaFSkBVXhh3SrjVS1LhuGX61ViVoV6qOuUvll0wV8MrdnFaIeIqRaZ8YZDKMFiIp6//3O
	 FFw1RHqOffDpflspZJQ+aWfJmLdkWGW0oOmBdzQ40EldXcUYXcgTiqUXkmq0tpnZqKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798664744;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=fRszjBqer36532DoFHlz8aaP/RhsybZP5V2rArNUmtI=;
	b=0EwkFQ8saRvpTU4TnoMvYcHnZtu//dXDbVDrxyXot4rZnr/sJVuC9QlRtsB5HFazzluM
	 7qncr+MXwm+xj5AQ+/aO7WgpTN7LIlLaLX2/3ap4Vb9j0wdmP1gkeXujM+jr+6/BSzf9L
	 /8s0pnC+BM3FsSOgexxCVwwZGaVobeyQuC7TB9X/Wp3UqHFW2NVNLjz6/y6lAskpA8vVE
	 uauxEJ8sOmg1DHnwBfnIfWPmBqPX29EUc3y6CJAi0f1OVU/ta23WzDTEFIxppTud09kHY
	 xhtiMQuecc5I0c8KM1pg+NU22XQ0rWTSWAlZQEPwy5y6tcA4ntran8FiENk6bWtCYjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CZz31Eun;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52920606A31F;
	Wed, 30 Dec 2026 21:05:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CZz31Eun
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 821941F000DA;
	Wed, 30 Dec 2026 21:05:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798664743;
	bh=fRszjBqer36532DoFHlz8aaP/RhsybZP5V2rArNUmtI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=CZz31EunXaPI+Q0VQpjk9NmCDC9cv68uvmH0WdeWEmtpGbpl6r5Mvhb9aO0OfAw8s
	 V2jQCMPyHuZRN/8ON2DunyMbmhLsBePs+/xhyelPiTZgZsVYMwTBVb79KtX4NiNcps
	 Mik+sLe/qM0eD3lnLUedEyTPrlu0D5WSujCyv/SA+wYeJsiQ2t/NwxdcAWpmnfXNwr
	 Fhyy62YTKGcZAtfKWNnzW68YulbMxAjap+4m4ngeFRu/lnBRP8PYBCclM7b+ghn3jN
	 XCvB9+3msQKaR9rwDi3rk9Q9/qxurmkb6Xs4nds4yEwFan7G3L421UzllRBi0zsJd/
	 TaHpk16XH3iBQ==
Date: Wed, 30 Dec 2026 13:05:42 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Kanishk Rathoria <kanishk25249@iiitd.ac.in>
Cc: Paolo Abeni <pabeni@redhat.com>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jesper Dangaard
 Brouer <hawk@kernel.org>, Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Mina Almasry <almasrymina@google.com>, Alexander Potapenko
 <glider@google.com>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 kasan-dev@googlegroups.com,
 syzbot+0be490756ab5ac6cbbb2@syzkaller.appspotmail.com
Subject: Re: [PATCH net] page_pool: fix wrong KMSAN warning for new pages
Message-ID: <20261230130542.7c134184@kernel.org>
In-Reply-To: <20261228083532.666909-1-kanishk25249@iiitd.ac.in>
References: <20261228083532.666909-1-kanishk25249@iiitd.ac.in>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 28 Dec 2026 14:05:32 +0530 Kanishk Rathoria wrote:
> page_pool maps new pages while they are still blank. For
> DMA_BIDIRECTIONAL mappings, KMSAN checks them and warns, although
> their contents are not being sent to the device.
> 
> Mark the pages initialized before mapping them. KMSAN already does
> this after its check, so only the warning goes away.

I'm not sure, if KMSAN model says this is not correct it's not correct.
This patch is not convincing, and the Fixes tag is nonsensical.
Please note that sending LLM generated fixes to code you don't
understand based on syzbot reports is _not_ helpful.
-- 
pw-bot: reject
