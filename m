Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009114;
	b=MVQWDzIV50+hsnzQEz4nx+SuAAyd2aKzlbnwEM6Ozx37QizCDWYqp4umndhtHjpo2vsB
	 YEWA8ghmyWC85hv5c1CmPIPIRvU1cDxaewCPfmOKLdQAHDlAisrf7ehlWMeZQpGJ22gmY
	 6O2oQovZ59Qij2GWw3UsAfkqaiGwGlsvXMKAZqcZFl2GyKQ0ac/K15u2vlpB76RQEZ1xU
	 VKGXPW1UQvg3HhwvA/fn3Gv31DIV51TZQj71IFa84MKIcEJ3/EKVArl3Kl9nR8+LQEyUg
	 dzzJB6xym+mneI0Mb+IdofbBSKnLNEdT/WJf0JS1LAemSqCX1lspZYf2ufeB7WF+V1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4OmkJp5UjQAZFvV2mcvSdx42PJKT1IFIV8/YKSm43ww=;
	b=czUTGxUStUQE4Ds8KhGz5zHNqJs/H7URuJAz8uronOdIcVOiLH9tDifDmvcJHiSjeQmJ
	 ZtQtfrujH2L+jFr7OfqAJfV7X1b7VV9jHWcsTpcfrL8tuaW3M8MAmB6QXx3g7GRzw5xCX
	 ZGhaMSXC7mPZwNdmpdGF+oT30l9naToWD3Rj/6sQMJbrWR/7SN+fwAkXGsvfdkqTjoVls
	 sOEpyYhVPD6yJ8nqzsNoyMrEArGKgAf9O0h4SKXetgvZKIKLxfVJXoIhgGLvsGSV991Wb
	 fo9mF+ZkHbF/fYo8NFNklBrdQUMSrajfG4I14vMdBIK6TB79r4QX85QK0yLYbnuUkGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FeV8Fd35;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C7F60A2606
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66C7F60A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FeV8Fd35
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso11542305e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 22:58:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798009112; x=1798613912; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4OmkJp5UjQAZFvV2mcvSdx42PJKT1IFIV8/YKSm43ww=;
        b=FeV8Fd357UNetfW0rV1+kv8qpGr/0ieKAP9x71o9mx/UKDn0OKIvZqSSMAcUCIWznX
         iYbi8zClXShe1XVCiIS1JoYyKdUDQd0Jb502e/LA973DNoq7Rozds6JHMrZakVkjr35q
         gpX4Us4ZkODvwuT/v6docIB7guCfS2KpqzQQM8eV6ctBKXNivxNtsb67/RK586Qt99m+
         dp1s3W3E+DdwSxQBxzbvlyNfPBPK3a6/JIkXkgV9UuF83gJcMLqtsf3Jjz+Yv+gaUrCB
         xnKhE0mjNoAvPEyXpKkDdOUxdBo/EuVZ1ISRKneAxOVY7vkPy/wKR9aQJGBCpwwkQPER
         DuEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009112; x=1798613912;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4OmkJp5UjQAZFvV2mcvSdx42PJKT1IFIV8/YKSm43ww=;
        b=n/opVbj7OEWEe3ZsuTuM+LZvqDFyOXujNpP8iQD3a7/XgrFePygwVH8MmQWuVlybmK
         zKfMVRtfSJmYmEgrz9r004rTm/KF5d/ECWZas23225r/1XMtfZwFoY3AkVqP7alI/QM3
         D3TJgk+HcKFGJQyATSc0QKDKcKHiRsX+za7ZlHPrP1EvM9f/FAixvJDUj235+57cr1Ps
         DwK5j9O+OtB5SHz/8VzeSzo3oUtgtUTmc4sUQbWamwouASVljr3QifpQ4loB+zaBDsWQ
         rMFVWBkspnWPGLN4t3AN7tgE96m/6iUZa4dimZrLyQHhCUeeCLGIp5mKWpu9dW8FHeCi
         IjiQ==
X-Forwarded-Encrypted: i=1; AL+hErETfVS4DV25E4aAIHldUOioZE25YWM93IxZ4fbc1u4H58DRiqvVCPLPQEYWWIB1gi+WjetRQLypHTO/7Ck=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuEFjJD0wiJDpleYV46xZHECxsnqvI07J7t1RLpG3lZgO9Ksqx
	gXgeMKgKZChO4hEoWzzZppwHQ0FalSgO285dsiJLTbLqlLa0Ae+LKESs
X-Gm-Gg: AZFdTZewrJqyB2nbjLCI/WtJtv1wHPXAvSDNAO8KHwoVFPKW7TZIGaSbiDmVAfyyksg
	kgN5+Yew2UXnZN9+WCjopEJ6+uS0DfbB1vdY1yhHRQFcQLdQ+sNw67EgPHlLy8/TvvJqjglE5Mm
	bxHY72YfAtOBmE22oeWqzjxkliOuqW9KgmkidXZJqIdNh19+xB2R4GHqIpO9bn/7RaWUE/hiC+V
	S1mvxB6Ig9qoKLDFK6BTwqSNZsAWLM8tCKsfjLNDVrxGpx+AWH2vsBeNCkHMeQYsIEjaWxEpNZR
	n1LbPPJJxleUWfH/8Ngctz6TE5CPLK3y7phU/L4MTCsPgt4q3Y++R6UCLXr2P8ojF0TofS54NRz
	RCuu6Xmy/85VZqPf4/qY7UZAJOPliQHGXlwH40/Bls6MT0ze/iLAj3W4Zt3nbQpgautoSPxeknu
	iBHzNO9wWEN+RKEKjtCYn2wGqjjEwTTWoQn1+OCcH+XkB99ZV2yifpDYeVwiqsa5O+aLDloe5KM
	Qipr6qLppTFbS4S+0/rpxMKgjRW6Q03jSFFvmrc3f7Ye3XaQ/v5gAl2by/zAit0LlnuTkmD82Pc
	VXpOhjCY/Ll1XGdbaRG47qUwcuLAOnFJEYPIWLqugAnYITdWQWzuBmO2uT2krKzWcVFpu4Z89sL
	Z3uEPIOHIaYmoHaBIN74ToSprdG1vSxLJNGB+EZxFXjSE7dw=
X-Received: by 2002:a05:600c:37c3:b0:4bd:cc46:8669 with SMTP id 5b1f17b1804b1-4bdcf8d62f3mr87679525e9.22.1798009111725;
        Tue, 22 Dec 2026 22:58:31 -0800 (PST)
Received: from PWS-DIONISIO-SW.powersoft.it (host-5-99-65-66.business.telecomitalia.it. [5.99.65.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm24504339f8f.12.2026.12.22.22.58.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:58:31 -0800 (PST)
From: Michele Dionisio <michele.dionisio@gmail.com>
To: netdev@vger.kernel.org
Cc: Michele Dionisio <michele.dionisio@gmail.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net 0/2] net: arp: let broadcast ARP replies confirm reachability
Date: Wed, 23 Dec 2026 07:58:05 +0100
Message-ID: <20261223065811.94575-1-michele.dionisio@gmail.com>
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

A Linux host that resolves a neighbour which answers ARP requests with
link-layer broadcast replies never gets a confirmation of reachability
from ARP.  The neighbour entry goes STALE -> DELAY -> PROBE, the replies
to the unicast probes are ignored, and the entry ends up FAILED and is
resolved again, every few seconds if no upper layer confirms it.

Such replies are not a misbehaviour of the neighbour: RFC 3927 section
2.5 [1] requires them for IPv4 link-local addresses.  The problem was
found while making our embedded devices compliant with RFC 3927, and
verified also with third-party embedded devices that already answer
with broadcast replies.

I also tested Windows and macOS as the requesting host: both take the
broadcast reply to their own request as valid.

Patch 1 lets a broadcast reply confirm reachability when its target
hardware address is the address of the receiving device, that is, when
it answers a request sent from that device.  Broadcast replies to the
requests of other hosts still do not confirm anything.  The check is not
limited to link-local addresses, because the target hardware address
proves the same for any IP address.

Patch 2 adds a selftest.

This was patch 1 of an RFC series that got no comments [2].  I am
posting it on its own because it fixes the receive side with any device
that follows RFC 3927, and it does not depend on the rest.  The other
part of the RFC, a sysctl to make Linux itself send broadcast replies
for link-local addresses, will follow separately.

Whether Linux should send such replies was discussed in 2006 [3] and in
2015 [4], and the objection in 2015 was the extra broadcast traffic.
This series does not change what Linux answers: it only affects how a
broadcast reply is handled when it is received.

Testing: the new selftest was run on a UML kernel.  Without patch 1 the
two broadcast cases fail (the entry is in DELAY after the resolution,
and FAILED after the probes), with patch 1 all 5 cases pass.
net/ipv4/arp.o was built for x86_64 with W=1, allmodconfig and
allyesconfig, without warnings.  The change was also backported to a 5.4
kernel, with the rest of the RFC series, and tested on aarch64 embedded
devices.

Tool disclosure (Documentation/process/generated-content.rst): the
selftest, the commit messages and this cover letter were drafted with
the help of an AI assistant (Claude, Anthropic; see the Assisted-by
tags), which also ran the UML test and the builds above.

Changes since the RFC:
 - only patch 1 of the RFC, code unchanged
 - commit message: describe where the problem was observed, why a
   pending request is not required, and why the check is not limited to
   link-local addresses
 - new selftest that does not need the sysctl

[1] https://www.rfc-editor.org/rfc/rfc3927#section-2.5
[2] https://lore.kernel.org/netdev/20261211074049.10123-1-michele.dionisio@gmail.com/
[3] https://lore.kernel.org/lkml/443690C9.5090500@avtrex.com/
[4] https://lore.kernel.org/netdev/55AE5958.3020009@gmx.de/

Michele Dionisio (2):
  net: arp: let broadcast replies to our requests confirm reachability
  selftests: net: test which ARP replies confirm reachability

 net/ipv4/arp.c                                |  24 ++-
 tools/testing/selftests/net/Makefile          |   1 +
 .../testing/selftests/net/arp_bcast_reply.py  | 146 ++++++++++++++++++
 3 files changed, 168 insertions(+), 3 deletions(-)
 create mode 100755 tools/testing/selftests/net/arp_bcast_reply.py


base-commit: 52ea7895c537e60cb3b6e15831ab729d3f9fac2e
