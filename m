Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914909;
	b=rG9sQAo87a0hivRlhOiTMVvdZNK4PJilTVWdEB1hOWN5LUVK746BdLX056sxs0U0idXw
	 ZH28QgYKH4mwc4FWR2MKN/wYh3r9GsK+db0ByrLduVF7/4weEnMkVQDiD3eh01nll+q5O
	 wQEII9xpQ3KwjgiVUD0j/A5Axjl1GOufPvwgtn/2yUCa/M+/1+MVmlTc4j5bWNPGv92+4
	 9SDoa8v4JtXd1GyncgQIUxBozx6R3egIGjYoFJhEkOn97OFkdP+UjtXBS9dTsoj6wR27v
	 U2rk90xSeoom6oT6qABOB76agZsd9LVygWFEAjko9L3FX+jafvEYciJvhOWkTr4aGOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=Z88tT/e7KHAxRtPjYfl6k30rUF1iHOWW9xww2lwz6Bw=;
	b=xvN4VVrFbXdR6s8apkjlgcg6k1edebsVzrBZSk8sQLhGWAxSUJDUPquezEog6MU2/5FM
	 0C7jrkvNkRy31Vpxyn2Yj1Vq+QzIHRGcP5mX+yOElODi7Z6AhBiAE+ge1CWVqsHgaKvcg
	 Q7EiMxuvACWVH+gDRiZRygVfzM8eOlgpOGETJ6SglXxRufEE9cDJ3aSuUZTA3whkdPGR6
	 WrnEqpKbQHnVWmum34iQQm9buIEJEIIwVq/ZGym/y0ukOF10+QdkN6m0BAlNT2DBS1dd6
	 VyOztn/5utYbbiFh3EfNTrMg7wzyTi8q56SIgZH3K2y/L6A6qMmFNTWMj+r4T4ABP0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b="o3/6E0ll";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0D5D606A6BB
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:01:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0D5D606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=o3/6E0ll
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso1292137f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:01:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796914907; x=1797519707; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z88tT/e7KHAxRtPjYfl6k30rUF1iHOWW9xww2lwz6Bw=;
        b=o3/6E0llIYaN4ObJHKPj/lJ8ERgof19H6t9tizCem6X+SmIBvmrtl61hhin2RFEyZA
         WH7XxoIj3tK/eu+J17rI3ypcEXFYMG7OYyIyOC6uUeCxDgqfll0KVMSVHqbQ94YHx2WL
         WAGeOwhp7UzGaeOOj3vnjlHnWtU4ujE1Myrt2yul98FifLgIr/uCchBROdJaUSXUUh/Q
         QAe8Pw6Zni7f7xrvMLgHpiqB9DFlVoZwIOMpT8xAMBffjn4T1Q51Af1VLLgNIc9ftx6E
         l9YdBfKbJjSsJBaF9wWA4xCTMUwWzQBXPaoIOs8yoRLjJmV5q//tcC6ov4qkdMfi7qpl
         gbbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914907; x=1797519707;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z88tT/e7KHAxRtPjYfl6k30rUF1iHOWW9xww2lwz6Bw=;
        b=FQzQ/Csmu68gqx2UOFxmC1C5cu0sbVF4N9++0V6yCzQUlkuiux6lrUQTk3ycaLvuTT
         CDWuxzN+9FKMus37aVPnsjpz0YbsO6uOQUX/VZUpZueYrit6LlN/pnP/yR5KM+3Y63hR
         tJtdmbaJh1trLYfjIWc0tN26tfsK2cwwBPbAWqmScjdQSoTJm96FRHrSrvimDSBTeMMC
         3rglWQXLSPJUe+if0VAMCU7w6+G+rCVKQdp3gFjPyWa0FBsSDrIp8QnFML3OvHZUGnDJ
         znbV9ouJJkpH/l6TSar64MIlXJ/c1GXvsAhJKHfAJMIXbqH3mDd0ALPeahD44TBhbUN6
         qDTg==
X-Forwarded-Encrypted: i=1; AL+hErFYg3W1CNniEnUPNjw/mzKQoJFoJF5LzlOIWU9NqBG3TUQLTpezGhqAK+IrLnHzKoyJ7mgge6E0NnweEL4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5HlqWIBHd4Q5kimdPHIyVua4IEbHPhwpMN8k295SGR2qsL3cl
	ri0ijGuvUWXy6l1Yxe48t6FhgkuSfynKxidX9XLStAkvz1E+/hVAM3ijq+VK4RNGu/k=
X-Gm-Gg: AZFdTZcabJM2nPqzL27RXGk7ee8RNz0FB7/J0itokGXx4Yte3RnZLGWTf9HnIQ8lhwj
	ZjQeT8Jk0ql7+AnFtPUoOi9QJchDIidURUOLUhZz2lPmJAK06U3xkXYDOqgCKxK8UjOxy/rZ/MR
	fFskKUnS+ANdHuBW8/ZXvU/zsUwLOV31cwINMPEbYCkMszQ96IVb7m6i+sGUBLBaRkKNXAcsVp+
	eiIHm/AEO5zhnuZCsHC6bKg/Hwebww4SqemNCo0dAVwwJppyuJWtyEcxAWn9gcdvij6rCt21oHS
	2flbNLcTLtJVoqG61LhAlqOMJNaTabvmXTweLKS6IfL2BT/yoPZTrCOzLJe9lOzCx3bq8Wpy/nt
	Q4YR2B2GAE41VJ84QDD/qKhQYZ1XKNNNV/JdoPOFmXBAqKP3BhM79nzV498trlWE5PGwNrRH0wp
	nAMlR4o56g1eDzcWZk6F3T4F+IWgeGeL1zCXfxllr1ygqCTUrPIzSHLZs6sznDBARvPtyUD2HMS
	MMndxpbyod39qviiQN8BxDmh33jib6L3pDGWcFWELCkkyRPWRJgOd2pZ96TT0NsZUxxBFZm8Olz
	pTcMjAT9dU+s1RR80FtVT4o/tbMDWGCQUib7CjH6g0aAySG3/P0bbw/7IdAs5MT4ljSob61l
X-Received: by 2002:a05:6000:4517:b0:4a6:ad0e:6cd4 with SMTP id ffacd0b85a97d-4e04d625286mr8453060f8f.48.1796914907056;
        Thu, 10 Dec 2026 07:01:47 -0800 (PST)
Received: from localhost (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5d60sm14620656f8f.16.2026.12.10.07.01.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:01:46 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 16:01:44 +0100
Message-Id: <DNH56771HJG4.YXR5FS827LTF@linbit.com>
To: "Weiming Shi" <bestswngs@gmail.com>, "Philipp Reisner"
 <philipp.reisner@linbit.com>, "Lars Ellenberg" <lars.ellenberg@linbit.com>,
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
 "Jens Axboe" <axboe@kernel.dk>
Cc: <drbd-dev@lists.linbit.com>, <linux-block@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <co+4618907cccdeffa@bugs.sh>, "Xiang Mei"
 <xmei5@asu.edu>, <stable@vger.kernel.org>
Subject: Re: [PATCH] drbd: keep discarded packet size unsigned
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?=
 <christoph.boehmwalder@linbit.com>
X-Mailer: aerc 0.22.0
References: <20260927142033.297349-2-bestswngs@gmail.com>
In-Reply-To: <20260927142033.297349-2-bestswngs@gmail.com>

On Sun Sep 27, 2026 at 4:20 PM CEST, Weiming Shi wrote:
> Packet lengths are decoded into an unsigned int, but
> ignore_remaining_packet() stores pi->size in an int.  Values above
> INT_MAX therefore become negative; min_t(int, ...) preserves the negative
> value and drbd_recv() converts it to size_t, allowing the receive to
> overrun the 4 KiB rbuf.
>
> Keep the remaining size unsigned and clamp it as an unsigned value so tha=
t
> each receive is bounded by DRBD_SOCKET_BUFFER_SIZE.
>
> A KASAN reproducer reported:
>
>   BUG: KASAN: slab-out-of-bounds in _copy_to_iter
>   Write of size 32672 at addr ffff888027129000 by task drbd_r_r0/5002
>   Call Trace:
>    _copy_to_iter lib/iov_iter.c:197
>    simple_copy_to_iter net/core/datagram.c:521
>    __skb_datagram_iter net/core/datagram.c:435
>    skb_copy_datagram_iter net/core/datagram.c:537
>    tcp_recvmsg_locked net/ipv4/tcp.c:2846
>    tcp_recvmsg net/ipv4/tcp.c:2949
>    inet_recvmsg net/ipv4/af_inet.c:896
>    sock_recvmsg net/socket.c:1159
>    drbd_recv_short drivers/block/drbd/drbd_receiver.c:322
>    drbd_recv drivers/block/drbd/drbd_receiver.c:331
>    config_unknown_volume drivers/block/drbd/drbd_receiver.c:3624
>    receive_SyncParam drivers/block/drbd/drbd_receiver.c:3671
>    drbd_receiver drivers/block/drbd/drbd_receiver.c:5366
>
> Fixes: 4a76b1612f35 ("drbd: Map from (connection, volume number) to devic=
e in the receive handlers")
> Cc: stable@vger.kernel.org
> Reported-by: <co+4618907cccdeffa@bugs.sh>
> Assisted-by: LLM
> Signed-off-by: Weiming Shi <bestswngs@gmail.com>
> ---

Looks correct, thanks.

Reviewed-by: Christoph B=C3=B6hmwalder <christoph.boehmwalder@linbit.com>

Thanks,
Christoph
