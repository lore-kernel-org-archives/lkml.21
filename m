Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796362897;
	b=BoKPnxEy4zagmqiL07Xp88350hnUntWSIJ33EZ0ly87NQCDCCjuk/o5/hFUziFsHW4O7
	 ZZRSZpDbOqHOcc4AAUn4GWb+vjulkdyux5Yu4AQCXEzgy3NtT7NPfTKjWrfswAqFusYhG
	 vxAqMOufBPOlbE9Y7RfGCv4Z7e3xlLZfnTNxmnQsP1Ng8hk0bTHgsiMtNRsG41QpcD5Hs
	 Lejivxt4SxGEksI5f1qVlBwaYFhmij+ylokQigBRUky/Bu8KGCO4ODw9k3T3lGGv2Ton9
	 Yldgij7iZnjhetkv7BwLGBlaQ/NU1dMYXNSscsgGzqELztIPdrGRdED33Uczi6lcdag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796362897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=mAOTX1O4yQ6TOWdxhrsdP7FpcVYoFYtGolyAQj91iL4=;
	b=vZQoblsr4XpxnllVhCgz5G3+YMpY2jAmIELc595Deai9IfADcL3SsdZ6OF2ScDxyGJLN
	 N/x5q/a32CyQKlafKEDxpQdgagwArJC9UhrfMhqBQV9C7Xj5t3KxAickz7jXI+2vCNm5O
	 8TJZ55dPL3WLWR2L4v3z6aYbPnhox/WIxL9kC/d6EupxdUnTCw3uSkkoqti3kEOeE3r0s
	 MLZHfO17WnRxuAfSCIWYBEBxjc5iw0QIQhTwz++EDQ6IS1mWdKavM8w6LW9LAr1t+B1lD
	 k0+0hncjM+0TnQ1i1RGeK5x5zw8MOEjA5so/8ole2obagJsRVbACNeNw4dKzu6sUaLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dkQne7dv;
	arc=none smtp.remote-ip=209.85.210.200
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD251606A696
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 05:41:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD251606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dkQne7dv
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8bfe396acb4so418796b3a.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 21:41:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796362896; x=1796967696; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mAOTX1O4yQ6TOWdxhrsdP7FpcVYoFYtGolyAQj91iL4=;
        b=dkQne7dvs7DsAYDkLgHH/tJuLB4KhR0SF8Hz7ZArf9f7IN/WttRIX3JaRmTViqZXZT
         wtPt3rwh4epkNMHMhmr2vxI/6pdsl0SHCLOQOIHAlS6vopexPwlAKYWjIorGlLOWfD5z
         kJOmUB8oQb1hjzifd9EE5Gxe16KE2fUZqO+RxUmKIrswRSPwZPtjklYcgIetVBV/pDa8
         3/vc6GtyUxuM+dbh6DI1bZKabyMua3cHldpqVux1KIfyPp+OwRnLyTcHcmEVmBVmVwo6
         pNmsgcgWwt1oLTuQ5rvFMST9n63L0/DbgHKDJCS5kV9obZfCQ+PdxA9SxmOO9kdv9SE4
         hnzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796362896; x=1796967696;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mAOTX1O4yQ6TOWdxhrsdP7FpcVYoFYtGolyAQj91iL4=;
        b=LfuiZoET9CV/lziYzYgLeCEAs8YgRbnH2T5iMS5Q9852Cr2S0cB382GBP/gcCqK2AI
         ukpqP/La0WVazwlYG2pgwO4mQV8xAA1PnVtjyXOvCVLcudPx+HVwwgG1XnCegWh+kYzD
         yQHq4EthHlTD5fMZlZL/xi0rFqQzICNIQ9vlenJkkUq7a/BpRJvO0Su371rzImHeDxZZ
         f9FkHDyQdY8rO7/QvDoeCTyFgShEqd0+PvtLCub9ODX/MjhouVU5s+0LyqYZdn7nyKbN
         2+qD0ehpAIZKaLUQshPid/ejEA33Vrsg20g68DfM/BrIWjOEcI6/1jPuhLpoQstndGbT
         rv2Q==
X-Forwarded-Encrypted: i=1; AL+hErGknahy8F5RWfJehcuRkaZUj48YSHgfqUoRIXakkeJMTxnOMwrF7vYeZconbH2bIF87GjywbL7RvOWUw5g=@vger.kernel.org
X-Gm-Message-State: APuU4Z/6vieWdq0U6gwFwxroQ1LneSMsv7ykLdVoCdkSLpWGdZYH8ClS
	hPP+44YTpsjMYk+ap6f67fkZolNmcOl2PSQBf/z8gwVfDnTyovKO2F0rQJGFp2h+UwRhdurXGny
	Ejw==
X-Received: from pfhc6.prod.google.com ([2002:a05:6a00:cbc6:b0:8a5:89dd:316])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a00:230a:b0:8dd:b37a:6e8
 with SMTP id d2e1a72fcca58-8de2a799e85mr1123597b3a.3.1796362895766; Thu, 03
 Dec 2026 21:41:35 -0800 (PST)
Date: Fri,  4 Dec 2026 05:41:04 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204054107.96092-1-tavip@google.com>
Subject: [PATCH net 0/3] tcp: fix zerocopy leftover copy and mid-frag recv_skip_hint
From: Octavian Purdila <tavip@google.com>
To: netdev@vger.kernel.org, Eric Dumazet <edumazet@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
	Simon Horman <horms@kernel.org>, Arjun Roy <arjunroy@google.com>, 
	Soheil Hassas Yeganeh <soheil@google.com>, Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Octavian Purdila <tavip@google.com>
Content-Type: text/plain; charset="UTF-8"

When TCP receive zerocopy is used with copybuf enabled on skbs larger
than the caller's mapping buffer (such as GRO, coalesced, or BIG TCP
skbs), two bugs in tcp_zerocopy_receive() cause sustained fallback from
zerocopy to copying:

1. After the mapping loop fills zc->length while >= PAGE_SIZE bytes
   remain in the current skb, tcp_zc_handle_leftover() still runs using
   zc->recv_skip_hint (the remaining skb length) and copies copybuf_len
   bytes out of the next mappable page, misaligning copied_seq mid-frag.

2. When copied_seq is mid-frag (offset_frag != 0), tcp_zerocopy_receive()
   breaks with zc->recv_skip_hint left as skb->len - offset instead of
   computing the exact bytes to the next mappable frag, forcing callers
   or copybuf to copy the remainder of the skb instead of realigning at
   the next page boundary.

Patch 1 skips tcp_zc_handle_leftover() when length == zc->length and at
least PAGE_SIZE bytes remain in the skb, preserving sub-page tail
straggler copying. Patch 2 calls tcp_zerocopy_set_hint_for_skb() when
offset_frag is non-zero. Patch 3 adds a kselftest covering both fixes
and sub-page tail straggler copying for IPv4 and IPv6.

Octavian Purdila (3):
  tcp: avoid spurious leftover copy in tcp_zerocopy_receive()
  tcp: set exact recv_skip_hint on mid-frag in tcp_zerocopy_receive()
  selftests: net: add TCP_ZEROCOPY_RECEIVE leftover and hint tests

 net/ipv4/tcp.c                                |   9 +-
 tools/testing/selftests/net/.gitignore        |   1 +
 tools/testing/selftests/net/Makefile          |   1 +
 .../selftests/net/tcp_zerocopy_receive.c      | 428 ++++++++++++++++++
 4 files changed, 437 insertions(+), 2 deletions(-)
 create mode 100644 tools/testing/selftests/net/tcp_zerocopy_receive.c


base-commit: 90ae4042bd9f35a9098d14b1a12a43df9b326e2b
-- 
2.56.1.915.g69d5ec7298-goog

