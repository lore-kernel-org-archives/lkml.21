Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894256;
	b=EPout+1w/+XFAZJ172GqAuLW335bjF+geEX7b0h8VntUsePlTDo8Hg9au6MA8vccIMkw
	 SNKm+bkZWyMlswlXCf3KU3qAh4KM8AqbGqyUkrE2uPzI5NI5ojTyRcu0AU4kuxt3v4tly
	 9iFkHXUcgq09LLC037naItziMgAUXzOUh3+aapeZHmRRVdXZDxr2/FKL7nljAee6uXQC/
	 mLuGduXntXa9Cyp7bF/xFnQEJ8L/tpOgKTnB1PgTVHMEN12YIOGQA4DD066HF1xYDoIEY
	 NtySY6nNsDYn1uMphr6m77EtluATGHXDzNwz/mNPSiO7WUVtRLe9uUS/1V0L9jO2ozQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bzVXEO0Em27PJl0MWratj90rFb6+//jDM5p3Hwdi6T0=;
	b=hwZKjnz8rjVvugJNHQxQ59dPeYDVWCquk86klb6adnhxM0pd/3vHxnVWOKJgihtdE5Z3
	 ggkVp+gFJuTJv9FuWa8l89YxoHFv3PqVcSPF2Z5MFdTxWqSe3ViYgm1WVMVsNULOfgI7i
	 65eKUW4RZXFPMY2SydZduu3rQiYK86XXAtpjzpz//HlxtAZ197f+++py9bq029MS1pYfx
	 s5XqggyDPIF4EO1TBQxRYXwQcWrXywfokljXvqku0rVZkpmA5fWwEZw1QqpQiyPSl6nah
	 FkEp/Vuy99EpvGoizn0xRi5V6D92zWQVyyTZBXTihiyuR+Dq0fhjT+4X6BSQcKwVCDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=aT92Zc7e;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E52B606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E52B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=aT92Zc7e
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-389b2887035so505309eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:17:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796894254; x=1797499054; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bzVXEO0Em27PJl0MWratj90rFb6+//jDM5p3Hwdi6T0=;
        b=aT92Zc7e2S54etXwKav7ZCACgNOtHrXPW4UYYNnisNWluIY/kRKOmmTeagpbZYA454
         oE/+y6ouNXWczqNQHw98KBEYWrEeLKO+QfLzyGqQOzm20FWXjz0vbNHNzbkrHiDN4LEv
         Dy2+J7R4Rde6XrXMHNYCoB4CzacqGoggQVLoGFdn3IJCDhkjRU2Y2n2JCCkvUQCr6yY0
         qkh7oU34cktoy3oEKtqo8dqcJoEOOLsrKVWX+O0K6O8YHpoNiWJIcxpXoCMIKFhAlV99
         3nh783/Fh4NZBRUnQqGS9UNcPbP3a51wJbc39Y0hOTBya79AkFVfXjqqlpjYXl7Hd+T+
         S9yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894254; x=1797499054;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bzVXEO0Em27PJl0MWratj90rFb6+//jDM5p3Hwdi6T0=;
        b=hWNGhCEM6de70fZBwykwfR7nYOSjphclQAyrSM7Nj+T2glZtMYLJK5SDcIMCpd0nYn
         VLSbN1bvwSpBToOXswpCiE8919Yiw08EO6ZnmUvCrxOXwCK2ejkX66zBZZx17bWe3aVN
         j0O2ODA5N4vnTogh289yfCweSQqXyHvwILDmgSprQ4FFeQhhhgVvW24/n3bVNrT+zxGi
         J0ai54Hci8+jVZ6fCzfwy89x5KvfjK1YjCsqa6AdHlBVGwNt9yjWUigUnU7YiO7g3MlR
         /8/Pt5Lmit+HC/GC6T2+KDVmbbxJjEo+UaiwKWUSjsuazoPV1ibmd+TnMKXWjtX4JVA5
         iV0g==
X-Forwarded-Encrypted: i=1; AL+hErFFxzo0HKWdxlIi9ZIEVM5EbYYzwPL4SoucGdu1wSUPYnY2yan/qYMvTgXlUW0pRn4L3LGsuIgVOO+vBX8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzT2X+4wdQr8UGPsjsr2SozqrPPxTdQoQ0qU01rbu+wVdN4ix/
	q24o7WSuWb/7gKlSJETWAP3kwSM6Xeg8SywAJJw65Un2Mw2Jmt6/3TgeOX0ZNkt/HI8=
X-Gm-Gg: AZFdTZcHjny9Z7EuCb/V2FmTrILV+qJg7VauVi685P/9TAqoVeodCeXyvRjZjiDuGlk
	OJjjaFFWr2RBPtqDMsv/vGnnBnKfh6uBUp7+aFHZCwYDSJjEBJ5FGMoyD9deUZ2TX1kGgJiLC67
	f3cI1sVxtyFYw4foFL9T/tEVeV1yHllk4J66cb+ikHEs06uNbC8hrSVcUD91CvC9g87gTatnR4e
	jq2rQxE4+I6CYjEUye+Lqv2tcnLjOCtQ5Aya94hFwwxBDOKWFilaS5YlWKuEvqPWl4WqU41YKgZ
	aoZsWlLBa64dAdrZpObtrDrkDILghU0HkIKLys5l5ndkfr6GQllkhtQolaqf4r8Uy8biV9l0FKc
	0/4gfan2OrItUnIruv3iPSLngq9BpSBo94d4KSHS1Z+eomSnwFAuVo54RaSlclxkmOZkF6Mb2+m
	s9EwO4qemrqILuz0cbj1SHAinYPvACHuKZ+VznZvq/LsXBtsxk2/KKDYZZlgdIj63vXTTzogh7i
	6PiLhNnSjklXNaoPpNe3i74XSJLgfcu0lFQgo/BDQMHTip5hVxiib5DLdO7J40B9eZIaxMjDsk7
	7u27AQMfQXI8/IALazOOJeAcOW8EMuoGppmzF3L2H/C92oBW1G1iJTmDLCHeL3lRVC1mr66ylbm
	gIIx9ESmADzf0gQ0pVZ6SUbhisQt1
X-Received: by 2002:a05:7300:fb10:b0:389:abd8:9f74 with SMTP id 5a478bee46e88-389bc57feb2mr5590486eec.21.1796894254209;
        Thu, 10 Dec 2026 01:17:34 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc42f3sm15643309eec.24.2026.12.10.01.17.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:17:33 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: Taehee Yoo <ap420073@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH net-next v6 0/3] amt: configurable per-tunnel limits, with bounded report work
Date: Thu, 10 Dec 2026 09:17:29 +0000
Message-ID: <20261210091732.4091243-1-omar@blockcast.net>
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

A relay caps one gateway tunnel at 32 group and 128 source records, both
compile-time constants. v2 made them configurable [1]. Sashiko and Paolo
pointed out that at the new ceilings a single Membership Update can
livelock the host: records are applied under tunnel->lock in softirq,
and only the packet length bounds them [2].

This series keeps the processing in the RX path and bounds it instead:

1/3 makes the A-B case of amt_lookup_act_srcs() linear. It used to
    compare every source in the group with every source in the record.
2/3 charges every group record for the passes it makes over its group
    and stops applying records once a report exceeds twice the cost of
    refreshing the tunnel's whole state. A record for a group the
    tunnel has no room for is charged only for the group lookup, so on a
    1500-byte link a host joined to more groups than max_groups keeps its
    refreshes.
3/3 is v2 with the group ceiling lowered from 1024 to 512. The hashes
    keep their 256 buckets, so one tunnel at the ceilings holds about
    2.75 MiB [estimated, from pahole sizes]. Since twice a full refresh
    grows with the limits, it also caps the budget of 2/3 at what one
    report as large as the device's MTU can cost: a host splits its
    report to the MTU, so a report names at most mtu / 8 groups and
    mtu / 4 sources.

Changes in v6 (Paolo [4], netdev's Sashiko review of v5 [5]):
 - 2/3: the charge block the IGMPv3 and MLDv2 handlers each repeated is
   amt_rec_cost(); declarations are in reverse Christmas tree order.
 - 3/3 (Medium): the MTU bound took its group count from the relay's raw
   MTU and its source count from the Ethernet-floored one. Both use the
   floored one now, so at the defaults the bound is 120,320 at every MTU
   (v5: 60,160 to 119,296 below 528 bytes). The bounds at the ceilings
   are unchanged.
 - 3/3 (Low): the amt_report_cost() comment names the units it charges.
 - Messages and comments shortened.

The work one Membership Update may cause, in bucket, source and
chain-entry visits [estimated, from the code], at 32 groups / 128
sources and at the ceilings of 512 groups / 4096 sources:

                          defaults    ceilings
  v3                       120,320   3,850,240
  v6                       120,320     440,448 (1500-byte stream link)

Measured cost of one Membership Update under tunnel->lock, in a UML
guest (KASAN off, so slower than native; compare the columns only), with
the relay at the ceilings. v3 and this version were built from the same
base and booted alternately on one machine, five rounds each
[measured]:

  one Update, relay at the ceilings         v3, ms        v6, ms
  attack, stream MTU 1500 (64 KiB of empty
  records naming one 4,096-source group)    5.8 - 6.2     1.3 - 1.4
    records applied before the budget stops 119           14
  the same attack, stream MTU 65535         5.9 - 6.4     5.6 - 6.5
    records applied                         119           98
  refresh of 512 groups x 8 sources in
  1,400-byte reports, slowest report        0.15 - 0.25   0.12 - 0.15
  the same refresh in one 64 KiB report     1.6 - 1.7     1.2 - 1.7

At a relay MTU of 65535 this version does not bound the attack below
v3's: the first bound, twice a refresh, counts lookups by chain length
and is about 3.0 million there. Without 2/3 (v2), the attack report held
tunnel->lock for about two seconds (measured for v3's cover letter, on
another machine).

Deferring report processing to a per-tunnel work item would also take
the work out of softirq. I have not done that here: with the work
bounded, the deferral would add a queue and its own limits without
changing the worst case much. Happy to do it if you prefer.

This depends on the net series "amt: relay tunnel lifetime, validation
and request-path hardening" [3], which is in net-next; this is based on
ccb81d5e317b, which carries it.

Testing: tools/testing/selftests/net/amt.sh, unmodified, on net-next
24630ff92eff (drivers/net/amt.c, include/net/amt.h, include/uapi/linux/amt.h
and amt.sh are identical to ccb81d5e317b) with this series applied, x86_64
under virtme-ng/KVM (4 vCPUs, 4 GiB) with generic KASAN (inline),
PROVE_LOCKING, PROVE_RCU and AMT=y: all six tests pass, amt.sh exits 0, and
no KASAN, lockdep or WARNING report appeared. amt.sh does not reach the new
limits, so this covers the normal paths only; the budget is covered by the
measurements above and by a userspace sweep of the kernel's own charge
functions against v5's: no difference in the per-record charge over the
sampled inputs, and the budget differs only for relay MTUs below 1500 with
max_groups below 187, where it is larger. Each patch builds with W=1 C=1,
with IPv6=y and IPv6=n, with no warnings in amt. The struct layouts are
unchanged from v4: pahole gave 200 bytes for amt_group_node and 168 for
amt_tunnel_list, so with 256 bucket heads both stay within 4 KiB.

[1] https://lore.kernel.org/netdev/20261015231825.2852054-1-omar@blockcast.net/
[2] https://lore.kernel.org/netdev/361bbccf-6ce7-4b1f-bd55-4d8270423320@redhat.com/
[3] https://lore.kernel.org/netdev/20261110210538.217936-1-omar@blockcast.net/
[4] https://lore.kernel.org/netdev/9ff975a6-5416-45d8-9715-a0050cd0e1f8@redhat.com/
[5] https://lore.kernel.org/netdev/179611882597.3146.3123004918131302457@kernel.org/

Omar Ramadan (3):
  amt: make the A-B source walk linear
  amt: bound the source-state work of one Membership Update
  amt: make the per-tunnel group and source limits configurable

 drivers/net/amt.c        | 138 ++++++++++++++++++++++++++++++++-------
 include/net/amt.h        |  21 ++++++
 include/uapi/linux/amt.h |   8 +++
 3 files changed, 144 insertions(+), 23 deletions(-)


base-commit: ccb81d5e317b0ae2cc66ca1c628c0ca907928f94
