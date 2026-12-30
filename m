Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620058;
	b=Z2o85dRADxUVcjCfTLU55pYxjtIDXjzThEKt1zmhYHzGY0l92btdCm6wqzoHNaSFeat3
	 WcA/OD5dBu5tgL51r7OEnXjaLtRIz+ruuOz1FZerq2h7KVbp4Okp+azsKxOFEZmqf0VDT
	 BErsRcnSeuROsrk4NbBEiBbRZRX2JAsOWhkpAw5VC170UC7NubJveOM+mhjgG5qTlpaLs
	 UbJF8++AJsBQcOOr7y7w9uB57VRoVtT5pEsMQ6iebs8IMl0hog8A8GxZNY2MGWehPrxyw
	 DcfhW5mxnBi1sA9ULoBCRwudzBZMpTQrRVnxjkl8lFGKwgngXkXyq9+rztz5qCgWW4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620058;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=cQqyVMuqzuGLd/8LhwVE3IlvIoZSvTjPQuFus8XNK1c=;
	b=eoyLf57fGThymrYnNlWYWkJn0LZ3TFaUyefPLNqWYqDzcImxumfQghAl6sISQBT5MVl4
	 qRng0eG4ECOSAEzJNm9w+E6RROwky8s6iHcUwQr+y390u3wIkHAwSkrpM9b+GzrkRcyC7
	 lumkgI44aTfjpFjh4gagt1aPAhoIhTJO1tfCp3aYY8FR62Sazs3gUvIQzeqNJ89BP/rqO
	 9NvwH3HWEZAB/fVUBPOZmHO16MC6J29wNolmK99+2bby5cqXtLSlQ9NhwexgWA1FFqAlv
	 uEuUcpdDgdg3cZmF2E5eTA9wm/ZnwRsuJKBL3q6ta9OTO9JSzWmKhdqH+UGQUb+nKQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=yO9Kxxm4;
	arc=none smtp.remote-ip=195.10.208.55
Received: from mout-b-110.mailbox.org (mout-b-110.mailbox.org [195.10.208.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3159D606A689;
	Wed, 30 Dec 2026 08:40:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3159D606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=yO9Kxxm4
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-110.mailbox.org (Postfix) with ESMTPS id 4jzk7960JvzNn9v;
	Wed, 30 Dec 2026 09:40:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1798620053;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cQqyVMuqzuGLd/8LhwVE3IlvIoZSvTjPQuFus8XNK1c=;
	b=yO9Kxxm4H0QBXG+ZSGEyU0iFBv/LBe5EGUWzMtf4NYSjl6y8VEpTnsjD9/bHF2rZN5Kich
	faoE1jGwKzYh/Q7QORfzNv0ilfup1Y294Uqg2MN9TuFGe4jwrL1roshLmM2b5QMwd2yGno
	Q9GVbBmeiu7FlVgtNdHeacmtlldcldM6+FMm5T1yn+lF5DvYnc5D7lz+dASdFz1GM+kz54
	5C7UiZDdKpxW0qmRtNuukwo48Xqfxv1THkAI91ux2dm5NrkwNG6fG92/Z1WH+331ZDNHl/
	7ACisSeRqWUhKyydo74eMmzKnon4o9PtT/oo3rnAE+uPHpxV2RmxOKAFDKh8JA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: Bin Luo <luob87709@gmail.com>
Cc: Antonio Quartulli <antonio@openvpn.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Simon Horman <horms@kernel.org>,
	Rishikesh Jethwani <rjethwani@purestorage.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2 0/2] tcp, ovpn: generalize no_ulp flag and disallow TCP ULP stacking on ovpn
Date: Wed, 30 Dec 2026 09:40:43 +0100
Message-ID: <20261230084043.149480-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230043921.479-1-luob87709@gmail.com>
References: <20261230043921.479-1-luob87709@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jzk7960JvzNn9v

On Wed, 30 Dec 2026 12:39:19 +0800, Bin Luo <luob87709@gmail.com> wrote:
> This 2-patch series replaces the v1 ovpn_tcp_setsockopt() approach with
> a generalized tcp_sk(sk)->no_ulp flag, following the design suggested by
> Ralf Lici on v1 [1] and addressing the module-unload race flagged by
> Sashiko AI review [2].
>
> Patch 1 generalizes the KCM-specific kcm_attached boolean introduced by
> commit 746dbdc5fa60 ("kcm: reject TLS on attached TCP sockets") into an
> unconditional tcp_sk(sk)->no_ulp flag checked directly in __tcp_set_ulp()
> (returning -EBUSY before ulp_ops->init()), removes tcp_kcm_attached() and
> its tls_init() check, and updates KCM to use no_ulp.

nit: Documentation/networking/kcm.rst still says "TLS cannot be
enabled..." instead of "A TCP ULP cannot be enabled..." but that's
definitely not a blocker and there's no need to resend just for that.

>
> Patch 2 rejects non-TCP/UDP sockets and TCP sockets with an installed ULP
> early in ovpn_socket_new() under lock_sock(), switches ovpn_socket_attach()
> to sk_is_tcp()/sk_is_udp(), and sets/clears tcp_sk(sk)->no_ulp in
> ovpn_tcp_socket_attach() and ovpn_tcp_socket_detach().

Code looks good and I verified that every reader/writer of no_ulp holds
lock_sock.

I was thinking whether a small interface for setting and reading the
flag could make its usage slightly nicer than manually toggling the bool
(for instance, the helpers could assert sock_owned_by_me and sk_is_tcp
in a single place), but with only two callers and one reader, and for
the sake of a smaller diffstat, it's probably not worth it, so:

Reviewed-by: Ralf Lici <ralf@mandelbit.com>

-- 
Ralf Lici
Mandelbit Srl
