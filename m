Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656027;
	b=odN9TrL5G2BYBVHQXPo7L4rHxb9641mJdMUWitIO3C7Dj1Hcas1EVFPDHLwjVMavvJuH
	 9HQdn2eNXcdGtRZ5/K9zpx6bv2U77PanebtbFDQvczOcK+795GIYYrlen1GOKYikzweTw
	 Q7RcPtQTG38fL3gRfpago2ELuZC9ORIlIStRLkj5fgFsQSHvIx0e5XcIcoyqduVFgNWOz
	 8y8jwEI/Pz5cwlN0nRIYXtzTzZ0v0c910oO7aTUPy6R4bZdlb3Pvjix/7I5rAkaqobbUa
	 a/6a6R8vMU0/AskQlRRnxXgXLpTDz8oaX8Adz3IQMBvWPHo4Ub8ep5nJr4JRYFWkjzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656027;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=alIsUK4ksp7mC6NjAeBM6td8FsgsVvwELg689DqkmDw=;
	b=ebNjzY7lfvAzR6HpbzglqX/lpa7xQ6H1LA57e493ztee+BSlsVwKeZgGMM8edCW0gv9b
	 dF2rVYvTVP/J+TAIKurtJianbRom0tLJNgdZwiJezrjX6TGHbi4Nev0SSlwG+Kq/+B9l1
	 R4kQCLpuGsQTvwyCFTesgSXmDacaAtOaBT5K5rkaA+gZpsVv3j0jEqUtQRtWnEd5BhWsF
	 h7y9UnVA6pzhPWtOxVwjCvoaLVq/4MrJgf8UDS7ONkNnyqvlUoomrNn5+BHSBt+plZyNk
	 1p7xvOhHMz9QFuq9tDZIMOslw+4X9Gs4dIP4Xv9YtohdIxsGTD2gaLFzWh6QFjm9lzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FYiFujWN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76C69606A31F;
	Wed, 30 Dec 2026 18:40:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FYiFujWN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA9D71F000CE;
	Wed, 30 Dec 2026 18:40:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656027;
	bh=alIsUK4ksp7mC6NjAeBM6td8FsgsVvwELg689DqkmDw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=FYiFujWNLRiTlvceRVoEbQQ+OplerXVPxWkKWn78g7zRumgn+NQnbmVKFQZGCnZbt
	 PxHH4B78SN7jVWR/viv0ftx5jT5Dxyl9ed8O+fy9/0ivXfrCeTW178lgh4BVJKXR7C
	 2OGfgUTbHWnJk7d08ot5ebHoPMXGSsxGHUEL2UOOzInnyc1IWaRy3kXn+gc9dkWtb5
	 J4DT0Sgyo4g0BQhlVfIgeDfygdXFNSBIzQFMyRYAZxE4ivjKKAfjcnQwhv66259VWh
	 GljYIz55+DCbiCXN7qpI1SS0eKLlfL6AVQVEOKNneXtkdwnNWZKU8ZM2LSH8f1sSG2
	 a7zFvgMx5n18Q==
Date: Wed, 30 Dec 2026 10:40:26 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
Cc: Toke =?UTF-8?B?SMO4aWxhbmQtSsO4cmdlbnNlbg==?= <toke@toke.dk>, Jamal Hadi
 Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman
 <horms@kernel.org>, cake@lists.bufferbloat.net, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net/sched: sch_cake: only update tin_deficit in
 unlimited mode
Message-ID: <20261230104026.0d7120b4@kernel.org>
In-Reply-To: <20261223181249.372508-1-jbt24@mails.tsinghua.edu.cn>
References: <20261223181249.372508-1-jbt24@mails.tsinghua.edu.cn>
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

On Thu, 24 Dec 2026 02:12:49 +0800 Baiting Jiang wrote:
> cake_dequeue() only checks and refills s32 b->tin_deficit in
> unlimited mode (!q->rate_ns). In shaped mode, b->tin_deficit is
> neither used nor refilled.
> 
> However, without checking the mode, cake_dequeue() subtracts the packet
> length from b->tin_deficit on both the normal dequeue and the
> CAKE_FLAG_INGRESS AQM drop path. In shaped mode, b->tin_deficit
> decreases monotonically on every packet and underflows INT_MIN
> after ~2 GiB of traffic on a tin.

Looks like a minor issue, AFAIU.

The relevant developers are AFK for holidays. Please repost this 
in a few weeks when people are back at work.
-- 
pw-bot: defer
