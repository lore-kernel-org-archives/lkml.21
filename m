Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798691565;
	b=YZFpYpo4OE8fTc/C3P2Y3uDxItc23JCuByz7uhxwmN6rNyLJctcKRbmaqdV54Jts5miv
	 uZnwOAGGlR69egp0xZeJEzIuTx/q2AoFrtYfK+45tTFtUIMfxbmngjULTmalWtsTQZS+b
	 eXqaWAsOu1j+D5FMrLy076/nsJWkMvkUdo3ByYHEiDQczrhQ9j5K8gLQaHYMZi785LEEG
	 zTmYwnSkA9JOWsC+gFA6ijbivcGFE/Mr2SATDd/YHb5R5e1sri1pkvbBLtG7q69fOTXLw
	 bMjm+yzsAb1AJtuXKO2sGPh7kUz0tYFgrekqVKrP34duILsW5oGfudsX+iq3oupZhFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798691565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=IqoD+3dZVaETQDK7hLdAMOFAnNh3rY2au01ov0Dzqn4=;
	b=SRVqb1JBJFGphMbeL6gXNDxpAYqThat/vzuRbSbOikmdSNQssCc2lmSP4kbw9DWjBogc
	 tED9BvTBHhb7a9bbxpbAcOYGCALWxyzpS83hW20xqoumfhnO4GW4Zy4S5hcuBikIjsRiv
	 wucdzpcsBZexum9A8gw15O3oxnpX055rQNVlAuPozq789Z/+0aU1LeJFF1Rlk7uJVe9Ql
	 JiH1FmhuwQhTQD6QIzmvYcuieD6E2fZrTgmVzkyiB7qcPvRZa1cUtoYoe+KONUFuLay+t
	 9aqXaXFGc6oqFIPPFWDYoe+Go29LbNo/k7qqKtybBQAsHR+ioQ7pZuNTaHdWcqwIYDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tS4E4unZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 472DB606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 04:32:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 472DB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tS4E4unZ
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b90fc39805so74343687b3.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 20:32:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798691564; cv=none;
        d=google.com; s=arc-20260327;
        b=deBSoxrtHPRt7kiNRJq0YDAH2o5npRS+sgkyKhYqIsWJJqRDKUkADGrE4e3Ealxqbe
         gHT0iHjCZczdfywnR3wyX0tcY5jvr65qWS7mgVdQ0gKihd7Yq7Z9/qe6yJdZc7ASKRJl
         GUfycGL/rFvUPrry6YCO2Xt9RsZFPjsqrWNmNAzPdPC3jxyR8qUpzOMJPpwF4TQmh6Gy
         9oVltReNskvqiGGe047pPMB0y5EmApmLQK0K6oPIdIWDZWDYjWZa+vRd9D+W9RA9KCc5
         Yjo9qjmekrKJY4G5gyL10lrrUYdr3+8NJ0NSMYxIpmnIe3wJDDpufi3nxf73BPvQt65o
         zNpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=IqoD+3dZVaETQDK7hLdAMOFAnNh3rY2au01ov0Dzqn4=;
        fh=cnF1SfO2Nyog8Iz0HrnpIeVDeqa9CgwqVFMfZTy1JqE=;
        b=ErMa4SmGGiBIBBbTofvZ/iR47V+SzyKMGCHCVxfdvlJhAZ+2JoPUlXE91p8dF6IAmu
         1QYZN7/S1hsF3ekhGc/Y5THv45Fpune0lreq6f0Xodo88rkoAG3L3lo2BSIdSqc3eWmw
         TGyXkA0X0Qs+HpEaBqF1bWXtT2p/O0fHUdnWETGSeqvb/RFPn/KFOL4gSkVQ6/0EXPYG
         Tl6Sw+XsyZpkcEp5x8b+GX0lZ6JSdzCO8OJlPpK9BB+6VMX6o2mabBM6CNUiREOk/ADY
         p1RgpHmwYS20Zs5HqC4XSAim2TsLTPdMOdrctbiIR/u+ZQh0opuPHzTTcMQxLPrtyI7W
         XI+g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798691564; x=1799296364; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IqoD+3dZVaETQDK7hLdAMOFAnNh3rY2au01ov0Dzqn4=;
        b=tS4E4unZPJj0Cl4Gf4GV+HbVilSc8sIdx1E7F+O009DFr/m5ydYwrOj5gs+dRhor2O
         QtaXsH+QR4EV68JsvyhYyKNrTUpMwy1Am7PFBBkK69cwE0C0rlLul8/wc71sVmodCQ3c
         DIvv3WpCW6LwYN5ksGD7ZfC7ucql6QI0CFBwMdGxW4fFKWcqC+TTO+HDsJU3lWkBT5ki
         zPTXo5JRARpAe9FHcd20ChUKs8xRPW6pQGn9miI66lPg99CVJFeERKduRy8ZLwlHq/k8
         4/3h1+NR3eN8HBB4uATLoae+K3IQCUEMCG4+SbJIfRqJvCFjsoQZ1FF5V99PIVlHwmM6
         uWHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798691564; x=1799296364;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IqoD+3dZVaETQDK7hLdAMOFAnNh3rY2au01ov0Dzqn4=;
        b=HMofHvI2AulWuIcNtN4AmKMgL/JTFx/I27K8UCobH6syBbBE/JeW2Y36kvl+TFjul7
         jSpUT8EBNbCMYS41ALfMtVQiiqT9ppCyUBIk2E2jfMdjVu09uq11R2ZtS4H+xYC/HO4E
         xgINW2nB/+tn/89iEYoKwYb1wDufxcs920JPuTTMWSxM/bFHApoeeLwnpGvQfKJ7vMjm
         uodO9qnmwBSNSdiCdoVWCbj+Xh5QLXTW5xlwWLBwD/GYXML8Nl5t4IWSC5keesbeulAe
         5XTxJfPgw7+WjIrxAHVNm8Bgnp0ZHBfiHKEZNQMSFAqsCYKXoGN6byvXn9kPT/+eCqz/
         PaBQ==
X-Forwarded-Encrypted: i=1; AL+hErHxUrZ0bQ1QIEbyxGwyDU0bDcSMo4xtdH6xpgCuOhYvYEGGAAAxyHRGHsO0ypjFuS/VVtzE6cANuQN9VKY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgx8bpEjaQIqZJIYUQQGrWetBOP93Qbqfa/Enj2nP5LedbDfKe
	VAdJsPLBcsIaXvppItg71R4QXYkoLcp5fVzB8ZwfcWqaIwIo4wFeSLpmzwZL19mn5qadlTRqxR3
	xvHj4nyxmeyiqc5231BsQJCidP9u6jOA=
X-Gm-Gg: AZFdTZfhot1ylEHya+IWJoItTIOh7m/Ge5g++95EAs7i9XkjNOUiMUEp3XOFrsmxmSh
	9sMNBIAyLyABjEP0NMpqIidEJVzpm6YGaysgc6GlYt1pcaI86EWDDUzz8eeZcQRizLt63Ptewyq
	G6Zzl0jJDYMMK8IFXrvr1H7juyMZ0Bmc46nlBr+R2Em9kekyDPn9Om7PSclJk69EkPUE3GFIoKd
	97dzWBRWAN1PG3sOXFmRrJ7xujQizj2ZBJKbcenAsTLnPSwKUlOLs/mutvNiDS3S2xQwGLpJUTI
	frhZ0KYfuR7+1My4qKh84xwHaGWEUb3SakhF4Bvl+CGZG59umCTm1hmLYdCIxUTe2ZV3U1d2ix7
	Z643e/ObC+CoYifSbffSalAQiPQ6XQ2UqnboIxJLD55JH80fCym0oInTW3fsPieIjly6mJL6GHs
	EQP+L6WUBc8yQ0ZH9LoCmxES7KxQXO8TG9Vv0EAU/wppshFeuomQf7x1p6eRLLN1tIFfBiEIoyd
	uEvSSWFFPa/me5lpxUeTI4PJRP2XcsY4IPDuoiYb/pCFQ==
X-Received: by 2002:a05:690e:a46:b0:682:7f89:45bb with SMTP id
 956f58d0204a3-6827f895593mr2040726d50.104.1798691564036; Wed, 30 Dec 2026
 20:32:44 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 30 Dec 2026 22:32:43 -0600
In-Reply-To: <179860588099.3287.537947483751780316@kernel.org>
References: <20261230043921.479-1-luob87709@gmail.com> <179860588099.3287.537947483751780316@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Wed, 30 Dec 2026 22:32:43 -0600
X-Gm-Features: Aa3M54qcvkGYGcXH2Cj-HrnbRe2EHA3tuOx5YqKuKOIcir6deZGBdaSAHRgJWR8
Message-ID: <CALa7h7ESGZnywn_DNi_qErFHaDX-UoiLXf2aDNEEhn_OrdqXHQ@mail.gmail.com>
Subject: Re: [PATCH net v2 0/2] tcp, ovpn: generalize no_ulp flag and disallow
 TCP ULP stacking on ovpn
To: netdev-bot+sinfo@kernel.org, Bin Luo <luob87709@gmail.com>, 
	Antonio Quartulli <antonio@openvpn.net>, Ralf Lici <ralf@mandelbit.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Sabrina Dubroca <sd@queasysnail.net>, John Fastabend <john.fastabend@gmail.com>, 
	Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
	Simon Horman <horms@kernel.org>, Rishikesh Jethwani <rjethwani@purestorage.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

This issue was found through static analysis and manual code review of
ovpn's sk->sk_prot swap/restore lifecycle against TCP ULPs.

It was reproduced at runtime on v7.4-rc4 in a KVM guest over loopback
by attaching an established TCP socket to an ovpn peer, installing kTLS
via setsockopt(SOL_TCP, TCP_ULP, "tls") with TLS_TX/TLS_RX keys,
sending a payload with MSG_MORE to leave an open TLS TX record,
deleting the peer via OVPN_CMD_PEER_DEL (which restores sk->sk_prot to
tcp_prot), and closing the socket.

This bypasses tls_sk_proto_close(), leaks tls_context, and reliably
triggers WARN_ON_ONCE(sk->sk_forward_alloc) in inet_sock_destruct():

  ovpn0: deleting peer with id 1, reason 1
  ------------[ cut here ]------------
  WARNING: net/ipv4/af_inet.c:162 at inet_sock_destruct+0x5d8/0x7e0,
CPU#0: ovpn_tls_qa/95
  Modules linked in: ovpn
  RIP: 0010:inet_sock_destruct+0x5d8/0x7e0
  Call Trace:
   <IRQ>
   __sk_destruct+0x76/0x6d0
   tcp_v4_rcv+0x333b/0x3d00
   ...

With this v2 series applied (generalized tcp_sk(sk)->no_ulp checked in
__tcp_set_ulp()), both stacking orders and concurrent attach vs
setsockopt(TCP_ULP) races are rejected cleanly on both ovpn and KCM
with zero KASAN/LOCKDEP/DEBUG_ATOMIC_SLEEP warnings in QEMU KVM.

Thanks,
Bin
