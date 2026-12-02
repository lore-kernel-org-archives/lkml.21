Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796235203;
	b=YGVikT2hwjJkLmMcpmmzYFRSRgDuMo8mr0bZjDPZvWV1cKj3/iH2+kBFQ92Z/+clixDS
	 EaKxqQFsj77yWPltpnl0Lg7bKleroG5vo+RUA2efROZCd5ucVGrXMbWou+gAnC3yYqi3U
	 EJQtwAppV1dxY0bC6ugwK1IBE5Tew1hkJ4SQ+KFalWa/VzTUjo6okM0WT8TVky+8CK3wG
	 5eRwHv+ndhxFOTlH/pWqf2k5w66mUjUB3D+G7fESbsvmkejmK3YqDQ72GXyXB+P+lNead
	 N8h0bcq04ccrKRQwAHN09dxONTHvKGKxHb1zqKUXecS84/IW5CPaEHMZUJGivqMXsOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SdNnC8b+MTsE9XALRXJHoZf4GB2XvTY16Z6JHWKDvlg=;
	b=3P5SyXppIRUerPui9ykmJ2ObXLDS46CfcvtKoPUBZMloqW7yHLBsDI9lYBRILULdAcdR
	 o9g0hEKNpgKthlJ8nBgJww4Cc1pa40euuW2QbJPXeS9/3EzPXo5SNpHj7GYYmTzHJSNaL
	 LyVIcSpSJlZOh0/TB+CxIGkIbPIp0gvJvQESyrdazovOwHT+gXPRLhQ5yF34n/M5zVaMZ
	 4N+5WuwQIrvLeQvfXSpFFzmJOCQ77M6VCmvfCw0kBLp7sVG27iBG2NE9DY++uKPfSaXB8
	 YJnEaKtE+LRCtLVgGxoqFtNhusRkhCqXo3D/XNjySyvP7zKS0mP2xZU0zYM+dJEZUIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="hXl/fnK1";
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6205C606A69C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 18:13:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6205C606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hXl/fnK1
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55d3563e50eso127912651cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:13:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796235202; x=1796840002; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SdNnC8b+MTsE9XALRXJHoZf4GB2XvTY16Z6JHWKDvlg=;
        b=hXl/fnK1ahaVPXXCElpxmn31FuDl2gSdUVVY9oYMuqSCxVZBPmtSI1uvCRA2xqTPJR
         fdyi036cusv8UVyKdivA6oQsJTQi0DGIAJhhDNNmV7OwWrSdAlaWy9H1YTcmhxnJXAFh
         fayl4oJPraw9kvAS54o+kEtDihP6mgOxcDi/8vTPDAjLFiPsYyctxAgH8jKOcx5sWGq6
         GTDznNleoUZuGX0hXL7+oAbqpn3jrUpn3Ez8xow8jkY+1eLwIt+I6d/5dvUgzcuUak7T
         PagXJk93J7zIHuDB02APyuurtl4UNKwYRjkpYz65/DuzVN106HRZ/MQVW1xPfN8HxJbt
         ZQvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235202; x=1796840002;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SdNnC8b+MTsE9XALRXJHoZf4GB2XvTY16Z6JHWKDvlg=;
        b=aO4u34uHBfYZD71D8jnhkXOjFLNy0m+PlfaxZYXgYnbYr7UFWSBFh1JqbHXm90O0yP
         BvwCc+D9RJTEu4Sux+SVjkTewPjl6HEcWu+C3kXE70eliTkh0draPx8hqdLOZxtYNWPv
         An4l7NbYL6R0z33p6uqsMh/zIudkeHnnD3dCX38NjeOvUwTnAcFKhsBFjMfDl4Sg1EI8
         6e+phpAo+LDricdxsBwvsc5nxmC9jrzBSzSPK5FCWMXTRu7odlLz4k100YmBfK9rd6DF
         Qafr8eagQVLdiC7rjN29Zzxjgks6LdTUqZg7ha2IOID1dzHgE8gMB/nYDTSf/8YGfXkt
         o+RA==
X-Forwarded-Encrypted: i=1; AL+hErHHbFbDurOSGnubUA3k2rR5U5+1AT/5u8DEFVHz9QsfXusm9lxTJO6JXk9ESr1DXf+6TUMl8w0Tq9MBneg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/VhB6gvlyGbS1JzbcycGRaRgS5yPkUP24Nwca5DS5qxi9Nd+gr
	u8GcjAyZGOKT49E7oU32lLyAOLfmaa+Rod0Shvd63XbKiRZ0lsNvZeDRM1FI82NcKyw=
X-Gm-Gg: AZFdTZfZ2/dFvii4fLsaI3Jx3EtqoKxivX51Fkx6zoz7wdJjmQkatvLnL42JVdPhuXU
	2po2HCNzhwcELdWKDKNu6hEz+kl+Spb2CyIEvHbRrD1HIi9fMkZ/ks/E4wr8WCUVmOIS5aYhmej
	DVSggCwwHppYwaCuIUhR2MwU4riIBizlH9DBCWqUozIoyENiPWoal1HLeNkfyF57VUbhiCUkgFV
	XEpQ+c2+W3b4uHqAmw13ZdK8MSRAkb73H05WrHpkVQUuwqijFNs3G9GY5dAgsWwWaHofUdiDLL3
	V7MML+HJDqnAELJypjprPHSslRS/h2oPJdYHM9YTIKvPPJWsMwIGmYFeP2iu0Gt9ccsQpNnDd3z
	h2Z97PMnaYOpcrK7hypZT5sTcLfD3CdU/NKxNb8BD+b/edpsRivyX/ptxbXS5b/R+xBQE1QJNws
	FF8r7y77TVrsxuM8eY6wjnSDneUrVRvEcC98XTKT4tJ+OuHBfTALWkvTAhgZi+I8FvWwnh5tZPL
	3Q/YfeMNXByiRGxPdB1NwB08py0w4H8TIYI6DTttcAVz2ShW47POWgd23577N5Ygt/XXzKTYp/v
	VQiouaLzk/GIvY5WzgB1KJzlYikrnsFjQPOuxGz+qK8IXeJ4KypVZYCCZZ3yL4yzMXumIu1hDJh
	S
X-Received: by 2002:ac8:5d90:0:b0:55d:32ed:38bb with SMTP id d75a77b69052e-55d76a5af68mr789633601cf.42.1796235202457;
        Wed, 02 Dec 2026 10:13:22 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:9fd:9761:5b78:f32c])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55dc7a6700csm168145611cf.7.2026.12.02.10.13.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 10:13:22 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: David Howells <dhowells@redhat.com>,
	Marc Dionne <marc.dionne@auristor.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	linux-afs@lists.infradead.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] rxrpc: Do not return client slots for service calls
Date: Wed,  2 Dec 2026 13:13:21 -0500
Message-ID: <20261202181321.74079-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

rxrpc_put_call_slot() calls up() on the client call limiter for every
released call, but only client calls take a slot, in
rxrpc_new_client_call(). Closing a socket on which a userspace service
has precharged calls with RXRPC_CHARGE_ACCEPT releases those service
calls and raises the limiter's count above 1000.

Skip the limiter release for service calls. Service calls no longer
change the limiter count.

Fixes: b7a7d6740803 ("rxrpc: Impose a maximum number of client calls")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline 19cc08c1a6a6 in arm64 QEMU with KASAN, with
test-only logging of the limiter count: 1000 to 1003 before the fix,
1000 after.

Found with Quality Playbook
(https://github.com/andrewstellman/quality-playbook) running Claude
Opus 5.5; the fix was drafted with OpenAI GPT-6 (Codex).

A reproducer is available on request.

 net/rxrpc/call_object.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/rxrpc/call_object.c b/net/rxrpc/call_object.c
index 817ed9acb91e..11d4e37dbb21 100644
--- a/net/rxrpc/call_object.c
+++ b/net/rxrpc/call_object.c
@@ -281,6 +281,8 @@ static void rxrpc_put_call_slot(struct rxrpc_call *call)
 {
 	struct semaphore *limiter = &rxrpc_call_limiter;
 
+	if (test_bit(RXRPC_CALL_IS_SERVICE, &call->flags))
+		return;
 	if (test_bit(RXRPC_CALL_KERNEL, &call->flags))
 		limiter = &rxrpc_kernel_call_limiter;
 	up(limiter);
-- 
2.53.0

