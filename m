Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385079;
	b=Cq9fgsQgO4d61HITwykxsUrb380cSHK1izvH6IcxhWF38xGvIGApeKN62zdXPdt8Y+4v
	 XK2EI0W3z5y13Ibmuby7FXQMbZprkL6snZNB8UPt+p9VMDEkyX61GlwvlHdQs8LGhYVCI
	 xaHaWigJAE89K8R+97OXRBA5Nd+llObgM2XAew4OOOca5Pm2bItR1JRgzsBOGJpV0HaI7
	 Duah+65lF3Lk5fmFVg9jVo/ABBNPiWZPxGFgA0RHSOBhXI4RMZDiL3vHGcxsXeyPADCg3
	 FnFSxUQLl3isXMd1uLoEmAJFzLAj+kp/QVmfk1gRMWp1+J533EF1If8MaVo0a/4qjoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385079;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Ler7XJnu906eHJn3lNRrxNBlVtnIQDRzEwsnNAWXLq4=;
	b=YaY8kQHNkHOGVBUe5GpCaohrZ0Qw3c74YIOEXale6VsgD8C5+WLxucUpSuDamzTw/x2z
	 DxvS22QAWf4z1ri3KWWXXj7D6/Rb34HJijhToURnNemurx3elm5OdMgQ0oSfn4v8tpNre
	 L8L4A2hDL2eFliMvyRcFfNrVQ4X07/MVy1+WPJiGIFyZOhVOb6C/8qDLR6FDOh5MJWsGg
	 PlcTPh8IH1dSPHHI1OVFZQ53zcVnRLK3lnAN3wpXe0t/wHeDuBIu5TT3kZlmvcj/hyiDQ
	 zkB+cqAVEUh1LBNlMEp0D6tBORGVxur+tARl0Lq0/UjJ6ai90cjL0BhP4szF9cF8BDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=OiA5JFK6;
	arc=none smtp.remote-ip=185.70.43.98
Received: from mail-4398.protonmail.ch (mail-4398.protonmail.ch [185.70.43.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71208606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:51:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71208606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=OiA5JFK6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1796385076; x=1796644276;
	bh=Ler7XJnu906eHJn3lNRrxNBlVtnIQDRzEwsnNAWXLq4=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=OiA5JFK62p76a/CXrviy1MPsho/BEJHaMeORQgX4aluay3tP4/lFUQqHFPoe/7yR2
	 vbyWksvcmk9kAYWSVqVjMwq6Sz27Nw9bFa22k0nuL4EqT+8929bHfEMz8omJiI3Rkz
	 Ir/X5vxFMX10n+5lmM9mvdZ3oEh+Kjk2piZmRv+M5OU8TMSDmMjTcF2pwmuNUF1iw4
	 pPelUpsUHsmRWF3ger+qejX+0fp4k069ydVJIpbjzHYB043JOYG9ZmyMsWXcios+WN
	 JZ4hB8PNmTvGb9QlT1zxBZszv7K805hUpZLvUMh1JS5Rb/p+hwtZTUHiiq5ewnow5g
	 fyQKCzc0LWY2g==
Date: Fri, 04 Dec 2026 11:51:10 +0000
To: Anuj Gupta <anuj20.g@samsung.com>
From: arsenova@a7snv.com
Cc: Jens Axboe <axboe@kernel.dk>, Pavel Begunkov <asml.silence@gmail.com>, Hao Xu <haoxu@linux.alibaba.com>, Mengmeng Zhao <mengmeng.zhao@linux.dev>, io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/3] io_uring/rw: don't retry dma-buf requests that fail with -EOPNOTSUPP
Message-ID: <O0aWiPrLdw41oRcbzQgFWLXtV7kcV_MfY7yeWZz7OLPVNhx9kbgXJzaAmn4YiOtcshsx2ceuxEBW77ioFTjmvPzjKwdXjcoYIPg4O9oiEk0=@a7snv.com>
In-Reply-To: <20261204064343.2668485-1-anuj20.g@samsung.com>
References: <20261129183214.3303492-1-arsenova@a7snv.com> <20261129183214.3303492-4-arsenova@a7snv.com> <CGME20261204064444epcas5p341a59655d9c8e82565f051f8d2f999df@epcas5p3.samsung.com> <20261204064343.2668485-1-anuj20.g@samsung.com>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: e47b8c8eb0c3149323a3a9fcd1c818f56b7a5679
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Friday, December 4th, 2026 at 3:43 PM, Anuj Gupta <anuj20.g@samsung.com>=
 wrote:

> On Sun, Nov 29, 2026 at 06:34:03PM +0000, Yun Wang wrote:
> > Leave -EOPNOTSUPP alone for REQ_F_DMABUF requests. The flag is still se=
t
> > after io_detach_dmabuf_map(), so io_complete_rw() can check it.
>=20
> Is it worth special-casing dma-buf in the core read/write paths? With
> patches 1 and 2, the retry is bounded, and this only avoids a retry on
> an error path.
>=20
> dma-buf I/O is still new and will gain more capabilities. If a future
> path returns -EOPNOTSUPP for a nonblocking attempt but can succeed in
> blocking context, we would need to revisit these checks.
>=20

Agreed. Patches 1 and 2 bound the retry, and the only other effect the
changelog mentions is the RWF_NOWAIT -EAGAIN case, which is minor. The
changelog also notes these checks would need another look as dma-buf
I/O grows, so it's premature to special-case dma-buf here for now. I'll
drop this patch from v2 and revisit it with the ext4 dma-buf series.

Best Regards,
Yun
