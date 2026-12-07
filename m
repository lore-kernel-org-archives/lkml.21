Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680660;
	b=rUobjdHUDcWTcTr1ytopljHp4ka/wrpYyOB4uZZdiGz6vrvdDZZoZ5PdViFfn+WYd1fK
	 K+roACA+Kcwv91yinmOLh1VSDimTjoBteq0NqInqgK70LPc5z4koAOijbShYUKMMsg79l
	 8olIOa0T+wbduTwwJE8CGVqrAOEsvdDDvOd71wcsN3dAb2vH1JJChIWlwVj2jvVgnIUdP
	 0OePpHLFJ0thIl/vqg32+vcfECP/2HQGNBqpqedXJvr5rIzRBfxVHk83Dr4gUTDyeQ3cb
	 99yViLsTYabB/IE0/B/7l2rxq3SCEi9dy6UM/BvlCux/MkNWzVsu3ax/y70Xs6tPhzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=XDFeVbwItNykEKwZlk1dfIZ/Phl4CygKOmlDJGmijTI=;
	b=OVhGmX98LdFxFpkTekc1tgAWxgViRRpIf39A9sy8LF51fXYnPOgjb3cgNdUvCAiY0aQE
	 BrrqiPrfSCqIVSpKA1oW956jL9CEn//6XqL9zWOqzRslOUz6Di1NGG/YIjjKRKJZD9uts
	 Q7d+pUzjGSX6MbC7GhEuG/gz03nHM3hCFacDFNZjXpIwjqF1QL+irIew1URjSqQ6EqPtd
	 ebojDD5l7fw36nWNGpn2zz40y9VQzcFxZbg5easDGGVDtvi+z9QcnOjoks1BxOhooJPy8
	 YxSjkwHl1IoMsT1A78aAB/pjwqSTvDuphTBoWcyWK//rhTN7nyAZU79deW5/HXiJMSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WS6dlYx9;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E0E3606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:57:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E0E3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WS6dlYx9
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b574438300so4604220a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:57:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796680660; x=1797285460; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XDFeVbwItNykEKwZlk1dfIZ/Phl4CygKOmlDJGmijTI=;
        b=WS6dlYx9nAcykpUgR45r6NQVmK9NmOYcnB2/yyD+vqBeE951KKnVMh3NfK0Zq9DPGa
         ehU6OWBWFkNUw99bdmPgVIRqO3sIG/JulXG7R7oaYm8jem/qOxUj+qXCq198i/ebAT6z
         1FSWOfHti9rgrEHqi3EE2O2zHFQfW6KxafTZuPMdvQGE7sEE8o9/IAVOnhdLG8pA+9FU
         5DjZJeuBFWm7wiaUyP82++ylFVoqW2ymtaOGZVeTuiZ1QdSwnj3NmjdLydAwt7NIbgp2
         CE0A44YYEeU/my0KX/7zZzzsMT2VBHl7XrLSzq0FUCGjLBQQmPRK/fG5tZO0S/SzJf0g
         Eajg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680660; x=1797285460;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XDFeVbwItNykEKwZlk1dfIZ/Phl4CygKOmlDJGmijTI=;
        b=viFokafoDFxx6sxYhs8gwk5yNU+ugaefGM25i10UE1g+gUpsf0oz+Ptex1DhdJmO7q
         3BcmuesvG90Dkv4OSax6cEjOag0JYabT84b71i5oCMcw9BakaEq5pGi/QABCO9haNow8
         6e7iVcxXGL44CTc332FEUUu8GIe7xn/Wz1DAxCqKX3FP2frWatS4bPVPHwOjyilEZ9ct
         Cq4sfUcCU0sDvN+oxdBVwn9JF2Layc0rk4OHIGk4jIcRL1KAUrsETGHYlp4pLu32wqQx
         MS24/9dFEQDvLS1Cd80HQ5hae2EMxxrzzWqrkzITMvKfZmSA/VYxpOS8w0U4KynBo9qx
         zL1Q==
X-Forwarded-Encrypted: i=1; AL+hErESFIj+Pg3+mUDDl1L5OoRfuMHaaumXA069QLWAr3C5RbFMENXqj4XToRKnPdFA7hKGZwL+1JQDcV1LlMw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHya1fMgc8vz1/3XiPwBDgwYP4rUoos2uZOkc2v4N5p0MHWflXq
	I8kyvLn5qdhfDQdCfF/Z8PfHEb3yPiAEiL2Ml6RG4S6Dzgx77yPGF6537snpVCs3f0v/uxR1CNs
	dhg==
X-Received: from pgmb2-n1.prod.google.com ([2002:a05:6a02:6ac2:10b0:ce1:5095:5532])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:57ce:b0:3b5:35eb:5e94
 with SMTP id 98e67ed59e1d1-3b5e0684b69mr11702377a91.41.1796680659453; Mon, 07
 Dec 2026 13:57:39 -0800 (PST)
Date: Mon,  7 Dec 2026 21:57:36 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207215739.3458898-1-tavip@google.com>
Subject: [PATCH net v2 0/3] tcp: fix zerocopy leftover copy and mid-frag recv_skip_hint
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
straggler copying. Patch 2 computes the exact recv_skip_hint directly
from the current frag via find_next_mappable_frag() when offset_frag is
non-zero. Patch 3 adds a kselftest covering both fixes and sub-page tail
straggler copying for IPv4 and IPv6.

An AI coding assistant helped with code analysis, drafting the fixes,
the new tcp_zerocopy_receive selftest, and commit messages. All changes
were reviewed and verified against the new selftest and tcp_mmap on a
locally built kernel.

Changes in v2:
- Patch 1: Carry Reviewed-by from Kuniyuki Iwashima.
- Patch 2: Compute recv_skip_hint directly using frags and
  find_next_mappable_frag() instead of calling
  tcp_zerocopy_set_hint_for_skb() to avoid a redundant
  skb_advance_to_frag() walk (Kuniyuki Iwashima); update Fixes tag to
  05255b823a61.
- All patches: Drop obsolete Assisted-by tag (Kuniyuki Iwashima) and
  rebase onto latest net.

v1: https://lore.kernel.org/netdev/20261204054107.96092-1-tavip@google.com/

Octavian Purdila (3):
  tcp: avoid spurious leftover copy in tcp_zerocopy_receive()
  tcp: set exact recv_skip_hint on mid-frag in tcp_zerocopy_receive()
  selftests: net: add TCP_ZEROCOPY_RECEIVE leftover and hint tests

 net/ipv4/tcp.c                                |  16 +-
 tools/testing/selftests/net/.gitignore        |   1 +
 tools/testing/selftests/net/Makefile          |   1 +
 .../selftests/net/tcp_zerocopy_receive.c      | 428 ++++++++++++++++++
 4 files changed, 444 insertions(+), 2 deletions(-)
 create mode 100644 tools/testing/selftests/net/tcp_zerocopy_receive.c


base-commit: 654084d994427e8c77dad06a906f851b4c1759c3
-- 
2.56.1.987.g2ec0ab4260-goog

