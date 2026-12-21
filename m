Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897426;
	b=Ez3YYahLv8Mz8CHJVt5V5XaH/z2TRXVc+sk2QFp37d7xF1GWEETLluuloOdD+mF84K7v
	 qOJCLwM0QdRTi0tocfYd1dGklj+OGm+G2L3NBnpemt8UjZBXp/MslIpNMdfAmJtUaEz4K
	 46NTxt6h3bgn2fl4YbK8RPfbs3oq0U0qxO0xqTAXZaa7qdpVs9FvpX47VfA7rgLivgJYf
	 7ryU/ExnIdgEgyWp5rZnJinh4u+n6LvTUtoZ1Mkae4cb2YSpTXpcD0OHHAm5+abKlRNt5
	 zy3Ia2APukg+Qi0B4JFlQ99A8gsQ3YreS+cqEsGyHRCaPMqHMP8R1A/eI+si/KghRHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uqO72aSdBGbW0y6W4oaIsdEe6lFC4VvaXhPis3bslyk=;
	b=w3Q0DkbKtS34M35qcbPxXO/fH4ATNHcfWFEbB/DGkRdv16K0pT0hjQgC8IukwjodNK8z
	 abtOreNoek1FywVPDQFK8y+Lu5twy3uyTsVZ/Bh4vTBu9CQLdZdmCYd7jOe8hel9dQns5
	 tclb+3Nvy2lS+Y7Vsdm8cBd01i1lqX3ZyP9a0eVZa8Wi9C4lmQtGk2aP8GXWGJAWDqwql
	 9ELaU88NelJZ6sERSkzqzMpTDMKaMiyRseqGAjKBJQ6Mr744hO8fEzBiyrv6UwuXeCRig
	 mTi9x/coh/oOrdmRgbdkl8/NR/04qYic+Bz/QDHEUd2oGywgQB9kGAz2yBTuAhP56zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JyD3R7rC;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0EEE606A33D
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 23:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0EEE606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JyD3R7rC
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-86672d0adb5so167825a34.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797897424; x=1798502224; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uqO72aSdBGbW0y6W4oaIsdEe6lFC4VvaXhPis3bslyk=;
        b=JyD3R7rC//j13E2JnfnHQp04Q0Zu0UDFqUY7UNRPO2S13UIvH11IVxHuierojwXQ8n
         aVD82rOmvE/DcOa6HJltxApIG31QkhO6vtALCSi2+30yxw2Jrj0L7RoHysdmiWAzmTVT
         lla/kxRMKyvBfXKrXFE0b4Xq7vV/zalrnZ9Ck2hMZ5vcBi/P2AkdZP3oqX1IX65mCZYj
         2IKmYSRUUwSDb3Wg1zZk7u2YPiRESWxAuyPZGjt0Lvs4Err9odXk8DBvSr6lQ60wiXd+
         THfgmRoHLE3pcUmRnHtoQvxi/stiN+qTpTXkqr2npCM9g+qT5CZQFshtnUzoeKIQZj/N
         JeWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797897424; x=1798502224;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uqO72aSdBGbW0y6W4oaIsdEe6lFC4VvaXhPis3bslyk=;
        b=CcRS0caicLHw3S3vH68pktYljftKwjvW8UuRVLcalZ2TpeRVF3YYr9IurgFWxWg0No
         BuRbA0F62g3JN2ixAYL1sn+RAeIGBOkYaeFU6xg5pdz+yezg8pov9c1s9hqEtwvj6eep
         D1l/lArTY81uI+uhySCUpICtnBaOFVpL0hxOqXE1p1L+QqoRy3LrfmT7GlpueJyFLgDi
         mlHpzo6S4gX30zhw4/pxBdvm2jpTWTg04U1Mq+vC6/SVqVZiFPTJupZ+6Q7Cm1NQnPqP
         mhV9TDMdZePorOy1l65zi8Tzv94H9llpzWMn4wyHiMn9ZCoalRDs6ouFRaEuVf3l3/ak
         PtLg==
X-Forwarded-Encrypted: i=1; AL+hErEgE0u9tsfQnJapa1KO9GOxibc7UTXh0Z71B0Ljpqm0AUJPRRsJ+s3PyVkmxoFAyonWFPicmXgiPYOM2hc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/45DgtNGHw9XGtADLmqaGZ0JyAEfvaFdGF5NIzhRKJvSfZRca
	mMNwP7xmQAR2tCFBCzxscyWU9fW3k+NpeJL33eUbvlzOetQKUhNo03Bb
X-Gm-Gg: AZFdTZertTE2Q5IRwTUegfKPCH2geUdfVAj5+O4tko2Qa7qck4GCX3/IJKM0rqrnBdg
	62+J/NmWSdptb/XTfY7DDMG6A925KzLyaDK6M3zvczEVRyLPGZG5e/ArKRmuKDt5MCAr6mWopTT
	L4YjnSBwCfUWCS0EnNDyJgTiPtDaYmaQ3lDPeACbGMwHVnrqYK+UFrO94lXV7XEqka7hf1CXzJg
	+F6pdE7aCv0fzWjCGRbSHw+QEL2MV1mYa+4lm0Imoh86+SPdlkEyKcnTYccNUHREaOkajM+MJAv
	pDNJ6ZthH5bS4jyFS08Zi98KTExGa7XvZzKZlxhxGuc6l2hCduFmvw9jfOFlqdf01IO23KHALPQ
	W4GArcmHohdIdEFz3H9/exifft9J9tk5uAeSUbnZWUbtt4sPH6g/z5CVQoZRQT8gUm/gMPuAvX3
	7ApmwPgjW52vB5//rcLLCwCyY4NWB2oT9cz0lzaPbRaVxlrnFzmpLy3qCIavnD0b5VLSP3m1+iM
	c4Lzz3AhnGwwu0HN+lHoSLeWQXLObNyu3T6+JysgetLAA192aWmv37/oTxL2ClcaMQOq3HsQXB0
	01MNc5IjJAeHiP2PcsxjTtnOw1VPyF5m3ojowF0g3vkAQrZs+b6Wmc7fNx/ejP58DMUVUBTzTxR
	tu3qahV4ar3eH/t2gKCs0uYZow12IHejHoXU2254=
X-Received: by 2002:a05:6820:1387:b0:723:9bec:388a with SMTP id 006d021491bc7-73ac59021fcmr287149eaf.47.1797897424639;
        Mon, 21 Dec 2026 15:57:04 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-51204326681sm7967039fac.1.2026.12.21.15.57.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:57:04 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Antonio Quartulli <antonio@openvpn.net>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>
Cc: Ralf Lici <ralf@mandelbit.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] selftests: ovpn: fix socket leak in nl_ctx_alloc_flags()
Date: Mon, 21 Dec 2026 23:57:01 +0000
Message-ID: <20261221235701.1021323-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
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

nl_ctx_alloc_flags() allocates and connects a netlink socket before it
resolves the ovpn generic netlink family. When genl_ctrl_resolve()
fails, for example on a kernel without ovpn support, the code jumps to
err_free, which only frees ctx, so the socket is not freed. The error
paths before and after this one go to err_sock. ovpn-cli exits soon
after this failure, so the leak only shows under a leak checker.

Jump to err_sock here as well, so that the socket is freed with
nl_socket_free().

This was found with an experimental script that looks for error gotos
that skip the release of something the function has already acquired.
We wrote it for a research project that turns review feedback on
earlier kernel patches into search rules. The hit was then checked by an
AI code review agent, and I confirmed it by reading the code.

I tested by building ovpn-cli with -fsanitize=address and running
"ovpn-cli get_peer lo" in a QEMU guest whose kernel
(v7.4-rc7-58-gdb76e4b3b62c) has no ovpn support, so that
genl_ctrl_resolve() fails. Without this patch LeakSanitizer reports the
64 bytes allocated by the nl_socket_alloc() call in
nl_ctx_alloc_flags() and the 224 bytes of the callback set that belongs
to that socket. With this patch it reports no leak.

Fixes: 959bc330a439 ("testing/selftests: add test tool and scripts for ovpn module")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 tools/testing/selftests/net/ovpn/ovpn-cli.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

The fix and this changelog were drafted with an AI coding assistant and
checked by a separate AI review pass; I reviewed the analysis and the
change before sending.

For the test, ovpn-cli.c was built outside the selftests Makefile,
against the UAPI headers of the same tree. The build and run scripts
are not part of this patch; I can send them if that is useful.

The nla_put_failure path of the same function does not drop the
reference it holds on ctx->nl_cb, unlike nl_ctx_free(). I left it alone
because I found no way to reach it (the message has just been
allocated); I can add it if you prefer.

diff --git a/tools/testing/selftests/net/ovpn/ovpn-cli.c b/tools/testing/selftests/net/ovpn/ovpn-cli.c
index 00b80bc5157f..ebc1d694e932 100644
--- a/tools/testing/selftests/net/ovpn/ovpn-cli.c
+++ b/tools/testing/selftests/net/ovpn/ovpn-cli.c
@@ -204,7 +204,7 @@ static struct nl_ctx *nl_ctx_alloc_flags(struct ovpn_ctx *ovpn, int cmd,
 	if (ctx->ovpn_dco_id < 0) {
 		fprintf(stderr, "cannot find ovpn_dco netlink component: %d\n",
 			ctx->ovpn_dco_id);
-		goto err_free;
+		goto err_sock;
 	}
 
 	ctx->nl_msg = nlmsg_alloc();

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0

