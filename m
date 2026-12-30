Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798605571;
	b=AZ4h3UJpNP7hTVL9bQ9If7kENoHfzcKej9zex7jctDZ/L113QmS3PmHl5zfX6+TfC64M
	 BdwTLC1I5W/WG1QUWmCirWyU9jKnc783VlyNiZ+OmG7DtqWY2tCTMLwq32+mJf+uIVLpl
	 swx/MfTv+As0FP10EKNx8Kn8ksppTZqgCwwiNJf9L6enNZTHsTRvfCslpCiccS1LhX0cU
	 bMpZCs5RqBGlruVS4EXFCnjeEDkSFl8YrwuQAgVXps7SOcuvG5hph1gJ9TAUuqON8ewyV
	 B+5828lw2gfRi3i8m4iHiETXO1M7+W0/AyTDjz0e6B8oErcrQpi7G226saQ6AJPrhOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798605571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/63D4H5LI5vHGImxRvzhg9rko1UURclWUUiQZzpUhA4=;
	b=nV7o+JMpeeHK+UNHRuIDgRim5zodN/7UQ1PhOwyHsr4xMraIxttbiUuXpDGF8SzUfG7X
	 yhQgHOQrSAGpH1dX76JgNcNTAVHB3GSyDzZ5BW97bxu2xto3N5RcOIBdUYGVyo5+HlUcl
	 j8wQp4PNoRIFo4dGOZmv9WCh5XeT9ZXDcojBSx+VfJ/ixl4+us1s+4lS/fv/o6lueBm8t
	 HpgjQMTsh2ncX1FSmd49jdZnnxqlbMKcNBNTOSewKiHKQhA/rOI3rL60U5RVQJlI9j9mh
	 TrqK9uOWwiFzkgzd09N+D/m8Gwnz43YOwwubS8c0DlQy2UraFD9el0wEaTBrHfa8szw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vgk+b3zj;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A9A9606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 04:39:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A9A9606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vgk+b3zj
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so3091472b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 20:39:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798605570; x=1799210370; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/63D4H5LI5vHGImxRvzhg9rko1UURclWUUiQZzpUhA4=;
        b=Vgk+b3zjWvuC/akiRY6cAgI2Nsgc7U1KaCVzFtquEvdLBFbmKohj24Ac3NHkgECuKm
         L3uH6CWQI49UWr72UqvS2T1Kv2zaY17ROGaUjfOjGZPB1JSiKnpKTyR9jR1C2uQ6ZdlM
         G2uPyUqyqEZNuA4l7lqMiSfdxhA5+xg/kCtYjyJpBWp+JrsFemEKkO7yR+LL1qedPRI4
         7MrGKdw1EJmA7df14e4dgk+yetY79pMRL+rZrXJrn94mm7Cj0+fcsrCGdLY772rmEOi7
         5cVDK15xStN5d1sOudwpiyMm6MyWQ4ix6i3RJF4bhQ0TyFSnK2vvefqk7Gl0kKYRqr0F
         0jEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798605570; x=1799210370;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/63D4H5LI5vHGImxRvzhg9rko1UURclWUUiQZzpUhA4=;
        b=z7t9v1cQbv5izP/yk7JxlwC5QkWic/crd8rKgbNy4tBQr/W/Et5em+fDdJHBWtIZXS
         kZxTqQi979DMUOSn+4CeWNZKFBT9mGCEhOpBeXr/BbuIoGqpzwbJALX7aCMd9GhJxrp0
         spOqb7xAbnUVbnePpxkBPCBvjESR5N2ZKI6JtvpDQLec929BJv8IaEJbgAW1w62tzCHi
         aQN5yeex0r+FuYVdwfNdbOfEeKeZCJ121vuyFW9u/+ogwnx4DljgyYkUkd51X63963pk
         K8yj6Dx/mNbBKct16EE0nZB6V2jGMh3UD4FjpjieHm4e6ri51zlRrxUBHP5/Y/gmL8T2
         pG4A==
X-Forwarded-Encrypted: i=1; AL+hErFv+a8/+S9YUQTlWNE+HWo5CHTB//QffoVHbRAJNnTLUHX4xB82Lyz4KRsUyRPR9e4TB77jNRvNok2yDRM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqTkn5Xi3ZAgiiW4iN8SmidTfpJWcYlZFPPOpmgKgjfrheS83y
	iKFBhSAZ/4xp+nmlH2eIhPDdMsREeqTu/bwBYVVJOeoxjYWjG11j+mpb
X-Gm-Gg: AZFdTZczNcUH/yqrPBr1PbbR+T7fQ7Gy3INgWB0eFWPnDKzFJLiZtuyKzUh1ASbAAvM
	VvHDCT/Lrbxv1DqhNHjXxyXc2EJhEfBqQdK6w7MKFax28BpN5KvoPiOKZ+FQRbaVGag8rJ7NsX1
	z+aWzTvLApK5O6MYgTtHh5fvRqeZGWrG2rym6EfRjZegpAjTTXNH/yJ5VXife1jRxaHouD4b6dS
	B0D/mMb+yAbUidOOL+lxHuxJIfLfvQnwaWhI0clMePdpz2ZwhW/NKjz3H5mKMQ0vrXheY+ncEhI
	4JrlO/QrFITL9jOhVtqwLmgbsrJmBU4uWKU06l5wrmvBuVkQs5nbGozTl6hTu1SmVawuBNhI8ns
	S5e3VxdOPCZDx2UL33O9D88bqysuwiJ0vPoLVET+6H/1PI/UPvPFat6dJiHk64RwOzqyj/j8OaP
	lXOWBdz3vP+UWGDF8Tr3ASTgepgkO9mdGXLi+lFjVKj7OfiJYXWjSzph0AIlau/tn1IMYQgpm/h
	ajWFvph96O9yYra3JUqoi7FAOtotoOFIk82SpbPlzQGrhuqzzwg6lUVO5XQ/KApCOnLVVEov9P0
	XsYhQrfOqre2JV0W3lNgvX2d9wuIQbs5AAbgcZMIGzgUc9rQ26RfvkhxmCDR+SvA340iotooH00
	BK4xH/7ZYkDAefGbPmmK2jSKQPScqFSPvpBROk96PNBKaQAW0H2jZvWV4+iPsUuEjiKps9cFgde
	Ujm8UgfBEcnoqDKjQEHjkvzfBmbzGoE5zC6YSzKgE2LXDi9kZ0UVKCvirYITejm9+VvVI/VBugp
	2ltJHZZ7+nHWCFEpeXFn85vM7tOPaw=
X-Received: by 2002:aa7:8885:0:b0:8f2:453b:5b72 with SMTP id d2e1a72fcca58-8f274e05239mr18530010b3a.42.1798605570276;
        Tue, 29 Dec 2026 20:39:30 -0800 (PST)
Received: from desktop-ukjw9at.dns (ec2-52-220-177-19.ap-southeast-1.compute.amazonaws.com. [52.220.177.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm23654944b3a.12.2026.12.29.20.39.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 20:39:29 -0800 (PST)
From: Bin Luo <luob87709@gmail.com>
To: Antonio Quartulli <antonio@openvpn.net>,
	Ralf Lici <ralf@mandelbit.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	John Fastabend <john.fastabend@gmail.com>
Cc: Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Simon Horman <horms@kernel.org>,
	Rishikesh Jethwani <rjethwani@purestorage.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 0/2] tcp, ovpn: generalize no_ulp flag and disallow TCP ULP stacking on ovpn
Date: Wed, 30 Dec 2026 12:39:19 +0800
Message-ID: <20261230043921.479-1-luob87709@gmail.com>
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

This 2-patch series replaces the v1 ovpn_tcp_setsockopt() approach with
a generalized tcp_sk(sk)->no_ulp flag, following the design suggested by
Ralf Lici on v1 [1] and addressing the module-unload race flagged by
Sashiko AI review [2].

Patch 1 generalizes the KCM-specific kcm_attached boolean introduced by
commit 746dbdc5fa60 ("kcm: reject TLS on attached TCP sockets") into an
unconditional tcp_sk(sk)->no_ulp flag checked directly in __tcp_set_ulp()
(returning -EBUSY before ulp_ops->init()), removes tcp_kcm_attached() and
its tls_init() check, and updates KCM to use no_ulp.

Patch 2 rejects non-TCP/UDP sockets and TCP sockets with an installed ULP
early in ovpn_socket_new() under lock_sock(), switches ovpn_socket_attach()
to sk_is_tcp()/sk_is_udp(), and sets/clears tcp_sk(sk)->no_ulp in
ovpn_tcp_socket_attach() and ovpn_tcp_socket_detach().

Changes in v2:
- Split into a 2-patch series generalizing commit 746dbdc5fa60's flag as
  tcp_sk(sk)->no_ulp and checking it in __tcp_set_ulp() (Ralf Lici).
- Dropped ovpn_tcp_setsockopt(), eliminating the module-unload race on
  blocking setsockopt() calls (Sashiko) and IPv6 tcp_prot.setsockopt
  hardcoding (Ralf Lici).
- Checked sk_is_tcp()/sk_is_udp() and inet_csk_has_ulp() early in
  ovpn_socket_new() before allocating ovpn_sock or taking references
  (Ralf Lici).
- Updated patch 2 commit description to clarify that "either order"
  applies to kTLS (espintcp already checks sk_user_data) and to note the
  global tls_prots table corruption caused by tls_build_proto() (Sashiko).
- Dropped Cc: stable@vger.kernel.org per netdev guidelines.

Testing:
- Compiled with W=1 across net/ipv4/tcp_ulp.o, net/tls/tls_main.o,
  net/kcm/kcmsock.o, drivers/net/ovpn/socket.o, and drivers/net/ovpn/tcp.o
  with CONFIG_AF_KCM=y, CONFIG_TLS=y, and CONFIG_OVPN=m (0 warnings).
- Verified in QEMU KVM with KASAN, PROVE_LOCKING, and DEBUG_ATOMIC_SLEEP:
  * ovpn: OVPN->kTLS rejected with -EBUSY, kTLS->OVPN rejected, detach
    followed by kTLS succeeds, 40-iteration concurrent attach/ULP race
    (both_wins=0), IPv6, and double kTLS TCP_ULP still returns -EEXIST.
  * KCM: KCM->kTLS rejected with -EBUSY, unattach followed by kTLS
    succeeds, and kTLS->KCM rejected with -EOPNOTSUPP.
- Based on netdev/net commit a522a9955927 ("veth: check NETIF_F_GRO in dev->features instead of wanted_features").

[1] https://lore.kernel.org/netdev/179828446712.377.14245712116673847307.ovpn-tcp-ulp-v1@b4/
[2] https://sashiko.dev/#/patchset/179828446712.377.14245712116673847307.ovpn-tcp-ulp-v1%40b4

Bin Luo (2):
  tcp: generalize kcm_attached flag to disallow TCP ULPs
  ovpn: disallow TCP ULP stacking on ovpn sockets

 drivers/net/ovpn/socket.c | 12 ++++++++----
 drivers/net/ovpn/tcp.c    |  2 ++
 include/linux/tcp.h       |  4 +---
 include/net/tcp.h         |  9 ---------
 net/ipv4/tcp_ulp.c        |  4 ++++
 net/kcm/kcmsock.c         |  4 ++--
 net/tls/tls_main.c        |  3 ---
 7 files changed, 17 insertions(+), 21 deletions(-)

-- 
2.43.0

