Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720061;
	b=1F6+8PxE4+lz5N+0cvwt2IIDq5iUT/zyT4sSy2wDU+xByRrU1MchdXk3aOcvPNEqVQsr
	 htyYpJdRu2skSKhjvOWVkKcuSvW1sU8yxN0jwhRXUB94XvKiGO6XGwdilNrVfJxj5/ZrI
	 HCwMTLRJmrD4QGKM7tbELwALjS740pq0Izf6HTJkPV6EjqVM74LiTlsfaG7FkYwZqmHMK
	 trMtK0mXtl/7WjiHb8pRTnkUYXSPWD7NUuCI16ibGlMekaIw1yGgL5REFEsQOJWS9jHnh
	 4kOMFf2sP1QhG2R7nTGNdJJjLiaUGLedD8wDBLnNWnLgTtOwKNcv4ei6HD6zaXChGRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720061;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=W5MHLLZdrCzQM+xJ2+DUxIJYbrGNrbCLVacJVKeIt2g=;
	b=bd8w3aWlIgZFlrxHS0P8cFVyFk+BLB/Fx8qyHR5uYAlifyIHC8xUczgg6cV13S8bP6iE
	 WW7WjP6gHrRUU3Swsi/Kvz1UVeI3FTpdNWOeL6Hhor45saLeJu4dA1KczSnmM7TodMOlP
	 2Og5aptrTm7t0QeM5VJHNju8gpMO49LqbpM0B61wyAv+C8X9zxwVj3FBdpRxb/aKmFUAA
	 JzITxbPDVq2tZEPSM+FyOiSYsQad8IQO6/hfkBTd5Sdw3vt4DgNyRjHMBgb0aX7HFdoOY
	 MAdC+Gddmv28f9JDWbGQjbPz/1rLjhaIh6MRNL1mnR15Wy66mIrBkBibssFnAeugcFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Fw/6HFaq";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=T33cCpSO;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3894C606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 08:54:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3894C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Fw/6HFaq;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=T33cCpSO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796720060;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=W5MHLLZdrCzQM+xJ2+DUxIJYbrGNrbCLVacJVKeIt2g=;
	b=Fw/6HFaq7/TS6Yhk+d2APmCbAorwva3+PFr2N/nyPEeGVu50sb1ukyrP72zJRpA/NKM89B
	OV5zlUFlYixblprluTyAxq7KQ5YrLJgbGlM1dDco+GWAP3LlBfuouyAR8ENQ3RZW0PNk0s
	20rk348Z3U79CQr6jUlSGJkqO9YtNRw=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-662--2zad_iHMcuHff36EIfqaw-1; Tue, 8 Dec 2026 08:54:17 +0000
X-MC-Unique: -2zad_iHMcuHff36EIfqaw-1
X-Mimecast-MFC-AGG-ID: -2zad_iHMcuHff36EIfqaw_1796720056
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4915ba023d4so352552f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 00:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796720056; x=1797324856; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W5MHLLZdrCzQM+xJ2+DUxIJYbrGNrbCLVacJVKeIt2g=;
        b=T33cCpSOw9DWguIhd5N+vKfMCQPVry944B/8ULL+k+Zzyy2r9ogdMWnukdD/A9gJxI
         /TX1371i6SnHB2gjUh96qcMlyX1pNplt5YftTSBdNp/Xcm+61tbWt4v/6qAlg2U0rMb5
         Ppv7GueRc5i8aTmXMzeTG0g98h0oIL4tZe/euiLp17gNt+Sp/ND9iiyvdGMtVhmSxedI
         nXRHmC+9R3d2BEds0kbmYFQsuIb09xcjeNtgkRZ6n5fOK/vwuw6PjjgpzRU+c8oekboR
         4lIO1zzzMD90CML0N1QWI4DaO2XphmNsXcO8Jz7Nn6dVJONQWF3DhZo+4D3sTv44Fqox
         i0gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720056; x=1797324856;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W5MHLLZdrCzQM+xJ2+DUxIJYbrGNrbCLVacJVKeIt2g=;
        b=Op3VnXMYx40hQsNxm9ei6YnziJc/vXoIb/hYFp4JuzGWovh8GAUbcgs6zHcxEWWo5Z
         xmvMc23S2lW/kn1+yCUN7niu++eL1ZDRSYj/USPWfNHC0itwCbBzFxb4XTJz0uQyLofZ
         /EuK3hpKZ22+Yc1+5wvVlHmKtg1Q1iXfZnCQ/FEROLyhb/+Dm3B1+Vi5xiRdsEhsHZUp
         DIMBrfGXxlvOU8Vrfi//swx5uEs8U+stQvlKe+alo6z11y25Y/9nQ1FfBlHQk09JwGms
         yfKCZeyXKeLJ6Q2PivNgTAPwoVvuNbxqxSlfZru7slK1E+krV5ACmoh5MRzLcCFjPDOV
         RU3Q==
X-Forwarded-Encrypted: i=1; AL+hErH1eWOe1YjYWGAOjtek94E+y5yGv76u5Q4caYOwMQ5bzjcgX5j7ekqKSXoKnlX9+o3oUdZ3PNyq1xd4Eo4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7aoFrsl252j+ZyfpYZN8U+8QGsqDK3o+QLosMDCUpaeRSfBxk
	oHPfopSFpuzJExA4maTffIV9+nv2TKP6nHWeP6/MM9iJ7B99005RH2fLi7+n+bf2s2faZThDjyI
	VPpuwiu3e8P1o/oduY3E9xnOxPOakfApobQ7yflnkVrDTOfppAxyzKLTD7TJSZ6eG5w==
X-Gm-Gg: AZFdTZc055Y6HPqG3w2sZq25dz0AYVCa0NCalwDPYBwM9ObHluOoXDnGH8RHm0BdP6i
	ORqjrBrRcTby7XMIHeBluZI42JwYVcIan9qHBwNQ4cOUgg8kcFGdRPI9qapPjX98Be5hSftrOG7
	zjQz9rKYvAUjl2RJsAIz/38GcN1BC9e8lWG1ANzJq1iGYte9OPMGlFQhp0zs3vJjd6Cl6X8nNAD
	qCQiMGc7QnsvuGcRqGNQqYZnkwV1Gjaxx3//jB+fOEdC4IleuFIT9y9P0apB7zp/LPfi/Ta4hdH
	k8Cwz9NfNg4aCUI+AhrAhbcZq8UDUlP7yeKLqwZM7KBqPrVTUS6qepj0jyIdg6U+g7Tl/mUwyPq
	d2kW3PyUSl+5EeQEMC3YzE3S08nKU8nKfRVDNHKpGbwoDTnvkoRtvYsLHgVaiHj6EyMCIl+fxhO
	J+4REGJmXEW1C35DI4kL2fY0tdSfoN/LICnZmEATL93vc=
X-Received: by 2002:adf:e189:0:b0:4b7:80c1:11bd with SMTP id ffacd0b85a97d-4d1e9b209d0mr23320362f8f.35.1796720055984;
        Tue, 08 Dec 2026 00:54:15 -0800 (PST)
X-Received: by 2002:adf:e189:0:b0:4b7:80c1:11bd with SMTP id ffacd0b85a97d-4d1e9b209d0mr23320325f8f.35.1796720055526;
        Tue, 08 Dec 2026 00:54:15 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d2e8886eb1sm23787940f8f.1.2026.12.08.00.54.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 00:54:14 -0800 (PST)
Message-ID: <5ceb8851-e599-4e7c-90e9-beca3dbe975d@redhat.com>
Date: Tue, 8 Dec 2026 09:54:13 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2] phonet: do not autobind a socket to port 0
To: Andrey Misiurov <amisiurov@cloudlinux.com>,
 =?UTF-8?Q?R=C3=A9mi_Denis-Courmont?= <remi@remlab.net>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>
Cc: Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, =?UTF-8?Q?R=C3=A9mi_Denis-Courmont?=
 <courmisch@gmail.com>
References: <20261119122127.1708071-1-amisiurov@cloudlinux.com>
 <20261201064121.2113989-1-amisiurov@cloudlinux.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261201064121.2113989-1-amisiurov@cloudlinux.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/1/26 07:40, Andrey Misiurov wrote:
> pn_sock_get_port() walks the local port range to pick a free port for an
> autobinding socket. net.phonet.local_port_range may start at 0 because the
> sysctl lower bound is 0, so the very first candidate can be port 0.
> 
> For port 0 pn_find_sock_by_sa() falls back to matching by resource and
> usually returns NULL, so port 0 is accepted. The socket then gets
> pn->sobject = pn_object(0, 0) == 0 and is hashed into bucket 0. The next
> lookup that walks bucket 0 -- another autobind, the same socket's next
> sendmsg, or an incoming packet to an object whose low nibble is 0 -- hits
> BUG_ON(!pn->sobject) in pn_find_sock_by_sa():
> 
>    kernel BUG at net/phonet/socket.c:77!
>    Oops: invalid opcode: 0000 [#1] PREEMPT SMP KASAN
>    CPU: 1 PID: 6883 Comm: phonet_bug
>    RIP: 0010:pn_find_sock_by_sa+0x3a9/0x590 [phonet]
>    Call Trace:
>     pn_sock_get_port+0x1da/0x4b0 [phonet]
>     pn_socket_bind+0x312/0x580 [phonet]
>     pn_socket_autobind+0xaf/0x160 [phonet]
>     pn_socket_sendmsg+0x4b/0xe0 [phonet]
>     __sock_sendmsg+0x1ab/0x200
>     __sys_sendto+0x1eb/0x300
>     __x64_sys_sendto+0xe8/0x1d0
>     do_syscall_64+0x102/0x2d0
>     entry_SYSCALL_64_after_hwframe+0x76/0x7e
> 
> It is deterministic once net.phonet.local_port_range is configured to
> include port 0. Skip port 0 when searching for a free port; 0 is reserved
> for the unbound state and must never be handed out.
> 
> Fixes: 87ab4e20b445 ("Phonet: proc interface for port range")
> Acked-by: Rémi Denis-Courmont <courmisch@gmail.com>
> Signed-off-by: Andrey Misiurov <amisiurov@cloudlinux.com>
Applied to net-next, thanks!

Paolo
