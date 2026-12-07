Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621588;
	b=VBeh7FV8k6N83sn7RP9YKY0q/SLr7jK14/FDZ3H/3eIe6Yt/z4UY6TxVrA8/U9sLz72S
	 4+UBUkLFpv744vkn5F1TFDxD/Jpl9tuMYOh1CwH+055lT8k9WdOyZY4yiFh6eZRjLxidL
	 yDJmiOTf+7b7Mdkd2IoYMcKoH/oKUQvtAMXleweutj8xYyqxxjazlxtep+b7EsJoSIC9c
	 usnai1Zc22/bmb+vfpuILc9OB43urfh0zJwFCtGgrYeAAiq9SXCa8wBBileu+7ZWGcfSp
	 g5uMXBKyID6N0I4jX5DWw8fxfO41EvSIKYSt8CDvzPOWsV37ff2ZVFMZXV8ogvCuCXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/bjq5ioIhQIpqxfRdAC0zszDZzgoHsykqseXBbhugNM=;
	b=fWhy4LQzKY5AGLj5aM1wgc+bSxDpvEx3ZszU9rgz848OJ4ZbyKzgdUm2A0/iy15CALAJ
	 mNErq4uFn69MarQDBkVJotCti6Hsm+USVKhqhEkfK33ERgPb8m7LNic5mzkqhE4i6Imax
	 zGAPoq0HvI1ENYtKl6WGKljdL7S3MIZi+y1egShTLYcsAreIphfFtK8LQOx1wpTXYYUPD
	 1tomWqjawSR6jl5McNvFcdIZlkjf3cZsI89mKMP6YPPfgCBvQYRMVcmKduuiChqSjT09m
	 PPRwIFl9alesYHTm+xyJWlsTn9nr25pDnXHU+q6XhYU5BNH8kyK7T3gOv/P6hfqL91Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E5S9xszI;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D57606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 05:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31D57606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E5S9xszI
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so1687530f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 21:33:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796621587; x=1797226387; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/bjq5ioIhQIpqxfRdAC0zszDZzgoHsykqseXBbhugNM=;
        b=E5S9xszIxwLWcJ8bd2xSZ+gAbHlYzeMbtFvJwPJpOPM900x36g5JozGQhOhWL2K8GR
         Nv5euCL1s6BQh7xILBAd0va7alAxlum7ePrpxyTekuwICQUe7wz6N0w1rKRESoIssR1H
         etVPTBQqLiuPZF/l+Q4QAFOsHGWtj5cZUQRSS868d0jdJBZQG1KpdKLmKvwl34lQqvKX
         9g+1jhOj64viGy+3WUcGFkVcH2TXXOyShjd/xi4oBwNP2ki2eNlHOtDpW4Dw1uh6nqUS
         /R1NyfzKj0djv5J77ewPlqDncTAm5OtnnQxMELlldzfu767kXAEjyTi2a0KCs6Gbw384
         7j+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796621587; x=1797226387;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/bjq5ioIhQIpqxfRdAC0zszDZzgoHsykqseXBbhugNM=;
        b=Ie8WbvCZB5+B4m8SbujpDWyvnpuBJDjQEpC1uYpXBB+ggG5PjZzBZBc3+BWrVLZbkm
         y6VycUyOcHFkDiiBNIqaAdkxqkHF7t22+XRapDfikExpvzevEEwn6Q69H29hxG7l7vho
         c9iRPGdrg7Z9KM3nsFKJvhp4PzSZ0Wn1MczI2/YqTzWiDjkWuxzWFr4QJhh3lly+eSzW
         JEnNM7Do9N0HVPYkVYGQAn6k6t3tTTDOs+IoLVpTJ9uFj7DsFX6pahI7wwXe39uRiJFa
         ij29vhbf9Iklvbme01KNz1/FTp6lI0JXc+xKsJSTZjWSRcbLPpxYpvkTIU4NiB49Qu3m
         nS0Q==
X-Forwarded-Encrypted: i=1; AL+hErFT5eFz5IVetSqp+RmqhMW7H1/IUvR3Y/8k8yglwpvdEvldalt9U9fesnPXPtjJtReSIn45Vbb2WH/6sf8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRg3KO2t50OREj5HYcsYBNbRp91CAzK39RUjjwQGOFrnGE9EoK
	gWbqDLDrH+K4yd2LPyzBINw2xgh0iaSBixyiJ9rr1d5N3kiSrxz8YJXB
X-Gm-Gg: AZFdTZciDLLFpdyreFuUlO+wIjnFObPo8jKZhDF09cHsWJLujoyUHHCdPzCG1LGC96D
	Fce8NiqEPncGFZih9qD4gutD6IjG0WlZXCdZnDHthtHy8HBEjdN3i9jRlTIIuadNiV8P1o3iog4
	r7C9RBNBiuzSw7O8KUXP9fom8CU5HxF9xyHnEmrQIyGfz5IY8JBi0K7JCjNtDkov8YiLTM7469L
	Fcyy54rRk3qQSme6jEQ75k58UsFaRqJ2mUjk5tduZKQ119II2KrStmJjHwaWZqGBlDcxZFbkUyC
	/6I3eNsn+X+sY2vpbiE+kLNjnDeA01OhyLkiWtO+83TBEQX0rtks0PgVC3QvW5/mCZPhbmsDrtd
	vqQ5OGd7ABAkj2YnD8suF3O8T/oriYgFST3bgZlJWb9Uy9jAr3Y1YWPnw32cIVJdue6R+/Ebvja
	I6CAco+HWs3D7nksUl1jdXV3MaYfAFo4snRRnvWgyq+JRvtU4dwViG6hjNu43XlZ6XUWU/tzsCz
	lYXpzATeZEfvpx4Cu6TYQuOw6wzWKNnNKCvVSwJQMVRyArFd1en1H6PpeIFs69ccsQ6V4dPQYnB
	KzU8Ccc+3yCUoigd7CpMzx+/a3CPKF+fEg7Z/A/r6ZOL+Ns=
X-Received: by 2002:a05:6000:29c3:b0:48a:f59f:8b70 with SMTP id ffacd0b85a97d-4d1ec44bcbcmr13095338f8f.46.1796621586540;
        Sun, 06 Dec 2026 21:33:06 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:1::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17426821asm21545091f8f.45.2026.12.06.21.33.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:33:05 -0800 (PST)
From: Mohsin Bashir <mohsin.bashr@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v2 00/11] selftests: drv-net: Test tc-flower police offload
Date: Sun,  6 Dec 2026 21:32:54 -0800
Message-ID: <20261207053305.1619757-1-mohsin.bashr@gmail.com>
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

The series was tested on mlx5 (ConnectX-7) in switchdev mode, with
commit 07d08c5579bc ("net: mlx5: Allow police as the last action of a TC
rule"). mlx5 does not offload peakrate and overhead and has no ntuple
filters in switchdev mode, so those tests skip. police_no_leak skips
because the device accepts all 1025 rules.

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
# ok 8 tc_flower_police.police_params.peakrate # SKIP Not offloaded: Error: mlx5_core: Offload not supported when peakrate/avrate/overhead is configured.
# ok 9 tc_flower_police.police_params.overhead # SKIP Not offloaded: Error: mlx5_core: Offload not supported when peakrate/avrate/overhead is configured.
# ok 10 tc_flower_police.police_params.pkts_rate
# ok 11 tc_flower_police.police_independent
# ok 12 tc_flower_police.police_shared_action
# ok 13 tc_flower_police.police_priority.slow_first
# ok 14 tc_flower_police.police_priority.fast_first
# ok 15 tc_flower_police.police_delete
# ok 16 tc_flower_police.police_channels
# ok 17 tc_flower_police.police_ring_size
# ok 18 tc_flower_police.police_with_ntuple.ntuple_first # SKIP Device does not support ntuple-filters
# ok 19 tc_flower_police.police_with_ntuple.police_first # SKIP Device does not support ntuple-filters
# ok 20 tc_flower_police.police_rss_ctx # SKIP Device does not support ntuple-filters
# ok 21 tc_flower_police.police_link_flap
# ok 22 tc_flower_police.police_add_while_down
# # Totals: pass:16 fail:0 xfail:0 xpass:0 skip:6 error:0
ok 1 selftests: drivers/net/hw: tc_flower_police.py

Changes in v2:
- Patch 3: Update commit message to highlight that the test only catches
  a leak in the bottleneck resource that limits the number of rules.
- Patch 6: Drop the plain police rule check after a rejected option,
  police_rate already covers it.
- Patch 7: Offer 80% of the police rate per flow in police_shared_action,
  so that one flow alone cannot reach it. Look for a free police index
  from 1 up, since some devices use the index as the policer slot.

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
 .../drivers/net/hw/tc_flower_police.py        | 828 ++++++++++++++++++
 .../selftests/drivers/net/lib/py/load.py      |  49 +-
 5 files changed, 869 insertions(+), 15 deletions(-)
 create mode 100755 tools/testing/selftests/drivers/net/hw/tc_flower_police.py

-- 
2.53.1-Meta

