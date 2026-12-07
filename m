Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680661;
	b=S3KyL/iaQT1A1kfNRNKkQb+KzzchF89d7XKSXvWK1zsain/w8aak6OQUbZ91yhoGABKn
	 sB/utUZbxiaHuihqIt44fK2y214Vjry48hNw8zomQkuIuNoqUNUz8cXhrk8pu4dIRD7C8
	 AjgKQDJdQ2qZPUEpy92JpoCAdGguppcJBZiXkrdDHc2t118EuvD7j4VcpRh4LE//a5vqV
	 Yyy5sX7J5mdQPBmOzuimFy60NpMsyPH8ZZvwsa1XWXx9UUE/RPheOziTi3enZFF3DKvMr
	 KCQfoYUzr3AuCE1gVy45UA9fJV8Ad0V3whljlQYhIRK/nmUFC6YPMyIL8qpJx6g6PtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=I1fR9bfR8OIhPsxV3WGLu0uw/rFxdZjBRThHI58ACCY=;
	b=RqNgx0LqNIaYcPcTXLnCRW9RSz2VAxVSBBoq2NPnXlHvHzP9BzgHEn4/qKhgl25pEbDQ
	 0QwJtzYf1YyKZK2/EpUzyUHm6kVkuws+BGCMpxoejZmh7QQaGJDfNWsOztMNROk8yz+tX
	 FA6gPBnaNgDd7umu2ODxWuCRE32GRjWiVoCgZNjn1T1OH5+1Jrlj57hD8hKoOWmcRBmzo
	 Mp17gNZHQueS5yY5kxnkxVa6LqwICDqub5SPM8nXM6yojTrrKUovLFN3fpMHzjbZCs80q
	 VHczipDh4oJADCasBj6pOyNV2OTYpvwA/vKy7wCeoFgON3ZRorfRtcwbEXajGV+l+UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N53PRJwa;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0404606A333
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:57:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0404606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N53PRJwa
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so4768294a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:57:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796680660; x=1797285460; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I1fR9bfR8OIhPsxV3WGLu0uw/rFxdZjBRThHI58ACCY=;
        b=N53PRJwaAm4GZ3slFf8YRwecHcvaVSG/L3omyFh2RBo2On62FyMu/axvtFl9CM5Isu
         uhCa1oEQi+HWrTdgw/+L4UO6zGAzbvcnbSoZpwFmFl1EbdWO7KSqcL7Pgzk+fLIHC0jH
         VNbpeAATatroeeXC4cqC8KQVeDdhNvqmjO3we9afrubhpPOxkayjqpIx5ywAZoLEeUQQ
         ybWWRWpOPNjY6gkfGSu393F64b6Kei6zxi9KzrJxyfg45FOshJd52djlVjnrNUSUE/Yw
         v0JbywEEFHBIZx0YMaOUlMxG/uk/TVzTWBfilQbDQsG9UAPJQu4UDm9ImIbDXTmYLa/S
         3KgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680660; x=1797285460;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I1fR9bfR8OIhPsxV3WGLu0uw/rFxdZjBRThHI58ACCY=;
        b=uuheym29eB7a/e0nywVuh6Z7EMIUrwhRe6oGLUykZK4dKsWF8fcTyr9GqPSgP9NhXC
         J3Kkb6lELedJEEvgfvdyfiP/ZKQgyUuYuxvE32T+whUShz5xHX+bPewdY0uK9meEb8Mu
         gDd2aL34/B74zIxZxS6ezveekBFac4iqMBeOx3GTrc1CcZOC0bqf84ZRnKiwkdJkUPvI
         tQFIEvgX6hNozXFxpHlyqb9ttNGI9lPNP/MZ2RXOZUG/L2Ml6xcfmyTwW46t85QbM3gy
         cht3U3yqJDmflAnVbjRNtWIMkwwohuhNxu0qE9iuHyc3Yyn5MD4aLObQH3uHj7rREUez
         CW2Q==
X-Forwarded-Encrypted: i=1; AL+hErG7CsTiCt8ekbIDwug65VELYdk9KIgtXfW02NBQh3r+AiQAbrlJS/jsvnUsh5M/BdYBLKSAktVDm0lHfAs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjoENkII72Qvt+7N1St8QPiM1NGB+9D3h/djK7qU4UecBcKThx
	MRxzrFm9TQ8o2EBtZK6mGgoLNeevhXcaakrvJsSQAAqRV1WLAvmOSUaTZNnVJJwMPD9JSVr3Ryw
	APg==
X-Received: from pgc12.prod.google.com ([2002:a05:6a02:2f8c:b0:ce1:4ff1:71c1])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:4b81:b0:3b3:c44b:b779
 with SMTP id 98e67ed59e1d1-3b5e06859f9mr11328468a91.46.1796680660186; Mon, 07
 Dec 2026 13:57:40 -0800 (PST)
Date: Mon,  7 Dec 2026 21:57:37 +0000
In-Reply-To: <20261207215739.3458898-1-tavip@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207215739.3458898-1-tavip@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207215739.3458898-2-tavip@google.com>
Subject: [PATCH net v2 1/3] tcp: avoid spurious leftover copy in tcp_zerocopy_receive()
From: Octavian Purdila <tavip@google.com>
To: netdev@vger.kernel.org, Eric Dumazet <edumazet@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
	Simon Horman <horms@kernel.org>, Arjun Roy <arjunroy@google.com>, 
	Soheil Hassas Yeganeh <soheil@google.com>, Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Octavian Purdila <tavip@google.com>
Content-Type: text/plain; charset="UTF-8"

In tcp_zerocopy_receive(), zc->recv_skip_hint tracks the remaining unread
bytes in the current skb while mapping pages into the user VMA. When the
mapping loop finishes because length reached zc->length while at least
PAGE_SIZE bytes remain in the current skb, zc->recv_skip_hint still holds
those remaining bytes rather than an unmappable skip length.

Because tcp_zc_handle_leftover() runs before zc->recv_skip_hint is
cleared for length == zc->length, a caller that supplies a copybuf gets
copybuf_len bytes copied out of the next mappable page. That advances
copied_seq into the middle of a page frag, forcing subsequent
TCP_ZEROCOPY_RECEIVE calls on the same skb to fall back to copying. This
commonly triggers when GRO, coalescing, or BIG TCP produces skbs larger
than the user's receive mapping buffer.

Skip tcp_zc_handle_leftover() when the requested mapping length was
filled and at least PAGE_SIZE bytes remain in the skb, while preserving
sub-page tail straggler copying when fewer than PAGE_SIZE bytes remain.

Observed while investigating low TCP receive zerocopy rates in
throughput benchmarks with BIG TCP and copybuf enabled, and confirmed
via code inspection. Reproduced on an unmodified kernel with a BIG TCP
loopback reproducer and the new tcp_zerocopy_receive selftest added in
this series, and tested against both as well as tcp_mmap.

Fixes: 18fb76ed5386 ("net-zerocopy: Copy straggler unaligned data for TCP Rx. zerocopy.")
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Signed-off-by: Octavian Purdila <tavip@google.com>
---
 net/ipv4/tcp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
index 80de376a9d2ef..b94d5b2d77daf 100644
--- a/net/ipv4/tcp.c
+++ b/net/ipv4/tcp.c
@@ -2333,7 +2333,7 @@ static int tcp_zerocopy_receive(struct sock *sk,
 out:
 	vma_end_read(vma);
 	/* Try to copy straggler data. */
-	if (!ret)
+	if (!ret && (length != zc->length || zc->recv_skip_hint < PAGE_SIZE))
 		copylen = tcp_zc_handle_leftover(zc, sk, skb, &seq, copybuf_len, tss);
 
 	if (length + copylen) {
-- 
2.56.1.987.g2ec0ab4260-goog

