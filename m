Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378099;
	b=Q1ecMarAHkYLX+pQgc9Z8bjlio/QaPfFwb3YlHKa1zkWvKqYbAM6ZLTeCXccWeYzlXSF
	 dwmMuCzxjzQqbP3RFJKqwOARIWqsniw7Zey9nyQ85NkG7Sm/BA4SHD81G9JDxZ4uksavl
	 HpF1ibku5vp71B2jZqTnJi2qC8csSBxI3U5j/PFXWH+GOu4qnFuM1mb7ZUj8bJqofCugf
	 u6bJ08g9r5Pob7Fu2zdxi9PnTkNqDqZ2z9JlT+D8+pWWfYEkgheW2/Fj9Vn8dgx2wTJ35
	 xhIR8BBmQCQscMm6GmN2m+nu1z3Z+41rdXkDptvQohG+a4vAnFalc6LedU4MbHxbp1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PjTXAp7obHCeuFeLORlTglxOX8Z2ij59pLfLUO8ip1Y=;
	b=1y7tNqD5I5yt71GKn2dm2TqXCLUgX5ApYna0zqzDfdico97xluG3TjWQ/8Ty7Siak+5b
	 Tb3vslBK/A3UAy7NWJzg5HqpkzAZlxR9TrgV/gNaPP942fYDrpSiivVu+4yvbny2G9hRN
	 WDHG3qmlLBR5bodP8BUbKz8sdgjpgfE1dvH25Uadb57xbBkdFcKo77VNUldQGPlh81njr
	 VurdTchFBEC4Q/Hj9FdFaCx61B2E3awdiBFzpTPa0e2OqG+g8fTrQPKLYhrn1Rema8tIM
	 qmhIEYRy41u2+GW0wlnuCdOhjvVM6OwfgzIbbkx590cvK7J63ARJY2AEMdLHpWMeFdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PHG/tS2m";
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BC85606A334
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:41:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BC85606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PHG/tS2m
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94c3441515fso150558685a.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:41:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378098; x=1797982898; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PjTXAp7obHCeuFeLORlTglxOX8Z2ij59pLfLUO8ip1Y=;
        b=PHG/tS2mD+rLXH9VlbwiE6qdlizyquWRUEJQPAPcn9JA7WRrhkMUlaCj31YvhncGKn
         x5+3O5UCgESWfEq2KHwukA81jJwJjgysKpbNVzZMdHneW1zRyBSIyC1LAMsQPg73eyOi
         YpCO0FL1+V7Xm1iRRPAqT4ynq4xba1b+RI1lpel9dXC592CvXUnOKCN48mHwmfQfN6EF
         qYtMkYseuaLuWiaH3toAihneP5JwGOhdckz+J5GnoAs2CK6BRdOXVN+t0WY3hc0sEp3y
         So8EocjcAhOisjXhC6f9/0gNRR+/6/JQENJsZrZSeiP8V4c3gOGfU0iKob2EiVYaUZG/
         dEvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378098; x=1797982898;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PjTXAp7obHCeuFeLORlTglxOX8Z2ij59pLfLUO8ip1Y=;
        b=VjS+diu2muyvpvGAVk2XVpgJy6DB8QI0tZxtcekG5Tge6uPNFwocbPKgs2mbl6/sq9
         +hv4oBOcKfeQjjOlwUCGmg4wzgcZc5xdNyYRO4pc9vYJo+vLyfGJ+v0RpvWb8YdxNOMH
         YQMvrqSmSU0pVqbwUF2yVyTy/ieo1YR3WdhSDQJ0A5h9qEsepwycuBrrvXCFM/pT4m/U
         nvWo+MulGvLFinDp+/B2RKu7IdXbnUsOMHdK8fmA9Ucdxy+bqJsEsZLeTd1B73v589bv
         HiDz6/fVqd8im2sC0go7R4Rs7ry2hwelCQ56vmtvK8srLxV9ah3EJyUw3GnwQI6gd2oP
         UfPw==
X-Forwarded-Encrypted: i=1; AL+hErEv+jk4AvE4qPD3pFl2FaAmFGP/EKHAp7BYTmIOLBbODPj44eenKC48AtgTnW8K6VdSg8ZufaXLcBnQKcU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6YWfQUjbRhB6a+ttjo30//zvxH78yD5SSHmSgfbqDlniK/t5c
	FeJfLkgGEKhYDDaGE1zOGuj5CPnUs+S+jqNb60G3BfY818aV1O8ztEHH
X-Gm-Gg: AZFdTZepdXyBYoWOsK8xidFk8MGHIUTNADFgze+zlYHXirD5sUF5JIMVBBGfcF89pzg
	pxgt1er/O03fdl8XiJ8ypL7YjIhx+eHkgwCM/9TTF7GuTm6wxJadi1r8MHphMKJQuPgmD2nU3VR
	yWGqeYVDCz6H40ICgreFLaJiLarKvqS3RPxNXUR1hq0f0TxrTAXgRb0pgj6jHfCTnkt6284dUeE
	mIDZr7ysqUJdPqsEPSnOQula4ZeseNI4z+9BiCuAMUgb8e/WNx5dniJ7zTeQIfHsKpHPBExcO83
	6TvNjeQ81EciZoFcy7HmbC70cfLgFgxxjBduIEoJBuaDp5HD5pRqFOzXkX2clXk22VSjrzau2PA
	OhokYnRGIxt/1YAeFBreeQiKs1eM5PfZnuihqIWkOSE9Me2BnTE6vvMo6ZUd89p+jelNwQXBP8z
	5xVqlDibSWgyUqnu7iWStOkcLoARJqBUWafuoxUUkib2darbd2hJtVo4FcVTPs9QEvZI9aZ2W7e
	EXk6hqeiQLX36S3xW61LsHtMbkWswZeOHU61JWWRkA0bDmwDSgoyGxWSpJ8typuRkNoDL5gtoZ7
	zyNLmd+olENRpKSlV8xumbwWIA==
X-Received: by 2002:a05:620a:17a6:b0:949:a6b9:25e7 with SMTP id af79cd13be357-94d8463fab3mr32729385a.38.1797378098354;
        Tue, 15 Dec 2026 15:41:38 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:2::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3ec831efsm58450385a.33.2026.12.15.15.41.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:41:37 -0800 (PST)
From: Mohsin Bashir <mohsin.bashr@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org,
	juanlu@fastmail.com,
	bobbyeshleman@meta.com,
	dw@davidwei.uk,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v3 00/11] selftests: drv-net: Test tc-flower police offload
Date: Tue, 15 Dec 2026 15:41:25 -0800
Message-ID: <20261215234136.574254-1-mohsin.bashr@gmail.com>
X-Mailer: git-send-email 2.53.1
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

From: Mohsin Bashir <hmohsin@meta.com>

At Meta, we intend to use tc-flower ingress rate limiting to limit the
ingress rate of containers. Each container has its own IPv6 address,
and a tc-flower rule on that destination address with a police action
limits the traffic the NIC delivers to it. This series adds
tc_flower_police.py, a drv-net test that covers this use case on any
device that offloads it. The existing police tests either need a switch
topology, only cover the software action, or are tied to a single
driver.

Patch 1 extends Iperf3Runner to send UDP at a given rate and read the
results on the receiver. Patches 2-8 cover the offload itself, and the
last 3 patches check that policing keeps working across channel and ring
changes and a link flap, and next to ntuple steering and RSS contexts.

A device that does not offload a rule or a configuration the test needs
is reported as an expected failure. Missing prerequisites outside the
device, such as the environment or tc support, still skip.

The series was tested on mlx5 (ConnectX-7) in switchdev mode. mlx5 does
not offload peakrate and overhead and has no ntuple filters in
switchdev mode, so those tests XFAIL. police_no_leak skips because the
device accepts all 1025 rules.

# TAP version 13
# 1..22
# ok 1 tc_flower_police.offload_flags
# ok 2 tc_flower_police.police_no_leak # SKIP Device accepted all 1025 rules, cannot fill it
# # Unpoliced UDP rate 200 Mbit/s
# ok 3 tc_flower_police.link_baseline
# ok 4 tc_flower_police.police_rate
# ok 5 tc_flower_police.police_isolation
# ok 6 tc_flower_police.police_dst_prefix
# ok 7 tc_flower_police.police_params.exceed_pipe
# ok 8 tc_flower_police.police_params.peakrate # XFAIL Police parameter not offloaded: Error: mlx5_core: Offload not supported when peakrate/avrate/overhead is configured.
# ok 9 tc_flower_police.police_params.overhead # XFAIL Police parameter not offloaded: Error: mlx5_core: Offload not supported when peakrate/avrate/overhead is configured.
# ok 10 tc_flower_police.police_params.pkts_rate
# ok 11 tc_flower_police.police_independent
# ok 12 tc_flower_police.police_shared_action
# ok 13 tc_flower_police.police_priority.slow_first
# ok 14 tc_flower_police.police_priority.fast_first
# ok 15 tc_flower_police.police_delete
# ok 16 tc_flower_police.police_channels
# ok 17 tc_flower_police.police_ring_size
# ok 18 tc_flower_police.police_with_ntuple.ntuple_first # XFAIL Device does not support ntuple-filters
# ok 19 tc_flower_police.police_with_ntuple.police_first # XFAIL Device does not support ntuple-filters
# ok 20 tc_flower_police.police_rss_ctx # XFAIL Device does not support ntuple-filters
# ok 21 tc_flower_police.police_link_flap
# ok 22 tc_flower_police.police_add_while_down
# # Totals: pass:16 fail:0 xfail:5 xpass:0 skip:1 error:0
ok 1 selftests: drivers/net/hw: tc_flower_police.py

Changes in v3:
- Report XFAIL instead of SKIP when the device does not offload a rule
  or refuses a configuration change, following the netdev preference
  for HW tests.
- Patch 2: Build the control rules before adding clsact.
- Patch 3: Drop -force from the refill, so both fills stop at the first
  refused rule, and print tc's error. Explain the 1025 rule limit.
  Reword the commit message to say which leaks the test catches and why
  it waits for police actions to be freed.
- Patch 4: Drop the explicit port and iperf3 check, as Iperf3Runner
  already does both.
- Patch 6: Skip if tc cannot add the action in software. Add
  _xfail_rejected() and keep tc's error in its messages.
- Patch 9: Restore the channel count and ring size only after a
  successful change.
- Patch 10: Turn ntuple-filters on with set_ethtool_feat(). Move the
  channel count change to _require_channels(), and restore it only
  after a successful change.
- Patch 11: Use a udp6 ntuple rule as in patch 10, since some drivers
  do not take ip6 rules with an RSS context.

v2: https://lore.kernel.org/netdev/20261207053305.1619757-1-mohsin.bashr@gmail.com/
v1: https://lore.kernel.org/netdev/20261204000521.3396802-1-mohsin.bashr@gmail.com/

Mohsin Bashir (11):
  selftests: drv-net: Iperf3Runner: Support UDP and server side results
  selftests: drv-net: Add tc-flower police offload test
  selftests: drv-net: tc_flower_police: Test that rules do not leak
  selftests: drv-net: tc_flower_police: Test the policed rate and its
    scope
  selftests: drv-net: tc_flower_police: Test destination prefix rules
  selftests: drv-net: tc_flower_police: Test police parameters
  selftests: drv-net: tc_flower_police: Test multiple policers
  selftests: drv-net: tc_flower_police: Test rule removal
  selftests: drv-net: tc_flower_police: Test policing across
    reconfiguration
  selftests: drv-net: tc_flower_police: Test policing with ntuple
    steering
  selftests: drv-net: tc_flower_police: Test policing with RSS contexts

 .../testing/selftests/drivers/net/hw/Makefile |   1 +
 tools/testing/selftests/drivers/net/hw/config |   2 +
 .../drivers/net/hw/lib/py/__init__.py         |   4 +-
 .../drivers/net/hw/tc_flower_police.py        | 823 ++++++++++++++++++
 .../selftests/drivers/net/lib/py/load.py      |  49 +-
 5 files changed, 864 insertions(+), 15 deletions(-)
 create mode 100755 tools/testing/selftests/drivers/net/hw/tc_flower_police.py


base-commit: a53bed0517b24acc34c90244e81c675f9afa6056
-- 
2.53.1-Meta

