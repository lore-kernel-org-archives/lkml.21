Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089047;
	b=Yaw4EGMSdhcyX5ltPsDsXQbihdoYyCwHlgXcixidepeswcFNgRwKfuQ+s0VmiD8S03Ia
	 Fn7R82AbX0vVnAlU/EnTM9BouYUYsAa6e0ktVxVDH4osBE6XAizPIzV7F2eqkWNZDibX9
	 GjdwwLO7/1UK9A2rwZ9rQ0u1j3tn3pcS8cR5UMWWM0hKk9EpoNqdYxhdsWOEFXMoUG2NK
	 mUQfyu83GiBSToxwGe0JGxGaUn3C4+0vROdrq7wz7cpn4jLhwB2tBiYTc3NzoyL7+04ce
	 xwC7zE4eO2z0i2sPiSc3MpwggBU05biHJDsoSbK6hCoOeeJ30S1IOJdexTQ6AmfBpTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7mayiscKn0TB85Be7b3aXStTtSaSu7Agbo7/ORjH8Do=;
	b=EGkotIBPCjcBqLhWCC8gKnMUxvUgyyU/VHBjNZlrWvZiPAJ+3g5SSNM4LIviSCclidZz
	 dFETsRsObMiTvYi+v4sojqAAgXTKD7jUnKtWoTyugoKOBaa+aJQtJWL/sDDVckfu7228l
	 2gkgtAJB8dman0qx7sH9YmWwHiMVHmcqFXQOh1ZMCG4aTMTThTIYZha9FFxz+XpsYJmS1
	 s+ZNcd+/IIYLjszOnvr+KOTIreYTImcFX+dFzYx2MBQxjBhbgUCK6h/J71DeIKDYJb2mE
	 CEME004gZYKzQm3Dtt7JVxaCasrYqfMzUV1b/ZoHHOvxgCLmYF7I2gVM5EyJThrsZyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="WB/k10Mj";
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C22BF606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C22BF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WB/k10Mj
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso1771045a12.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:24:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797089045; x=1797693845; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7mayiscKn0TB85Be7b3aXStTtSaSu7Agbo7/ORjH8Do=;
        b=WB/k10Mjd2WSiHcbtM0KESDjzWoxgdiFVhRoBfJw77Uk17E/vM7caHYnZeYfp8dZVP
         LTUyyrtaybmaMBdT9as+i7POpoYrdepKTXvJwknLsVJM1iloAVeL/OF1RVtv6JDCZb3K
         S+PeteMAAUjB31MNroVMiTt6NZBMupSp2WugIN+h+70S2d8Gybo4r3TYjyYrmasuowyt
         jg7unrfl7K7VX3Hlr2IAnRL4bZT/OMrlldSfd2vswxZcAzfMnlcVsZZvynEKt8GMLoNu
         g3asETc2BoF0r+tGkwebqelTG7lMptUELn+JejGWrmKr/ktPxKgL6NrhyoEnZnGhUZP+
         3Jsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089045; x=1797693845;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7mayiscKn0TB85Be7b3aXStTtSaSu7Agbo7/ORjH8Do=;
        b=lrXZBpdKr20sPxZ8kf/F7fj9Cj96zMe3OC6KDFVDkjzZG71mbcA3pb0MPPc+q8yhag
         +PzIC4P+Pdwjx16gNSKS8OcLEOk4BE4WAoW5x4M5tuRHHKDVb3lRGljhQQdUa1ogUmd4
         CkEwkws7MJOJaN2khSdYdJJd3GjEFRlodGppm8ExyYK8zbgYsNZAXwBfb9F4Qxhs7nyH
         t8a5k+1OdpVh/LShtBLBcQir1Q4WlFQVh5apDqGsPWOfThIS5AsUsPc0CeGSMx8PzjES
         w7P0+0Xvt8bHqinow6nC2V/sDtbpSIMvcbQLBDtnKJBqoqnJNWZaaRRMaOylsaymqRIa
         KbGQ==
X-Forwarded-Encrypted: i=1; AL+hErFfrzg7m1yxTGSfCdtmUBVjRsnyapZMJQnNPas4wbt+j25BjP/uUoUtfWM94mam+0vv3K4I5IRwuVHhLAM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDFtgcoixyU97B5v1LAipvyz6IsL5/pEc9axbZmSNVpQuVXL93
	HWtC0tZVFR89wAOvSNnaPqUl9gXHFnpmR8sO3MsUGOjpeSGBZzR4472DLLjobjGvVQ==
X-Gm-Gg: AZFdTZcb4txa3Lr8GYaHr3BR80jYymIcpvjiu26YC7GuPsaXrZGS6/ys1dpIHKSqtgz
	+i4RzKoDWZPG3GTlGr3XEa3dGvESgcVEcGqLHnCQYK3pWaWJho0+p6J2Pf3w30KaAfsUQy6kwxx
	VRcMj1LN0BcwQDnz1L8FEZ7wbtRDMNYnfm18HRkwxTgCNDQTi4TiqfEWCdCZ5tID9XokO89k2ey
	mEz8vZpueugAdkaudIvOonUlu4ZIdFzNlV5D9qpmj1FR47fCvKt+fXVB1Q+Y5TSSIxVZvAbYX5H
	Ve/ePhCRPl2UPl7uiKV4+PtafzifBWRpoj03jqMKn9tPCL5NYs3llW/kdLBlB9D6YsJcKtayG/z
	Ot9zIdx3CR7dA2yvRPBo9NuXX5/LPFaIOin/hZSHPzqSwHRg9JdMlhDfBDKDPW1xu4kRqvWNYN2
	pZmc04ElHw/hsJxv9eYx8xZIeJ228Lay4adVmUETSTKGvCSm/OMajPL2hg1S7C0FZIjnLD/BBhh
	6wmeKNssVXMWArZUd+O2qNeN6ZrNlZWwvV9E1o0ewpSNXAvxJ0FrTK4h4E9D25lpcNI07NLQXRx
	vRTCPvDNejn+xQTuCvst03hDP4EGe5FX+lcp66r3IEKZQ33uxwQ2McsIYAEDtcxeYlxcbZaaog+
	q5TwPiqh2jAXs63I1GCVtq6fbjLxcimIxghTdErbTVnlkfKHelI31x/ui2xqBRaZQ21ZlK/kfZa
	P5QXcjZ1rH7kvQYaEfjiCQ5j4GNw/3CBUFquyJ4j8rbiZxbvTCtOw1rlUysLddA3EqdhpydGn58
	dIELGgbfGXWrg9m9O4nb2O8f1dWpxcDmjgu3EcyxQM3tDS9fCWQm05hNsMdUQHW3qqquWB/HGsX
	by3GQ9VLANl54yHMDBeIjAedgABFfdDm7WOcvQ71eA==
X-Received: by 2002:a05:6938:e042:20b0:c55:5121:cc31 with SMTP id a640c23a62f3a-c55e96a5087mr117782866b.13.1797089044959;
        Sat, 12 Dec 2026 07:24:04 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513e7a.dip0.t-ipconnect.de. [217.81.62.122])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0656a69sm199273766b.6.2026.12.12.07.24.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:24:04 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shuah@kernel.org,
	qingfang.deng@linux.dev,
	gnault@redhat.com,
	bigeasy@linutronix.de,
	26031212468@stu.xidian.edu.cn,
	linux-ppp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next 1/3] ppp: transmit data frames without the unit and channel locks
Date: Sat, 12 Dec 2026 16:24:03 +0100
Message-ID: <20261212152403.1186542-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179605359638.3146.9210576638379871377@kernel.org>
References: <20261129144319.1489366-2-julius@bairaktaris.de> <179605359638.3146.9210576638379871377@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Mon, 30 Nov 2026 15:46:36 +0000, netdev-bot+sashiko@kernel.org wrote:
> Can ppp_xmit_lockless() see a channel that ppp_unregister_channel()
> has already torn down?

Yes, while PPPIOCDISCONN or PPPIOCCONNECT races the unregister. That
window is the one the cover letter names, and "ppp: serialize channel
operations with unregister" closes it:
https://lore.kernel.org/netdev/20261119084333.371234-1-26031212468@stu.xidian.edu.cn/

There the unregister holds chan_sem, which both ioctls take, across
its disconnect and the clear of pch->chan.

In a KASAN guest with a delay added in ppp_disconnect_channel() after
pch->ppp is cleared, closing the PPPoE socket during PPPIOCDISCONN under
UDP load oopses on chan->lockless_xmit without that patch, and five
rounds run without a report with it.

> The locked path survives both, because ppp_push() checks pch->chan for
> NULL under downl and drops the frame.

It does not on net-next: ppp_push() takes downl and dereferences
pch->chan without a NULL check, which is the crash that patch fixes for
the locked path.

Julius
