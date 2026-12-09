Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836849;
	b=NfiEW6gywLoW3XxTq7X39OnuaiSU9GAaH9ZxCUP9FGtvLXHTsAO0UDh/3u8yOR66NSiG
	 RBYufzbUprU/RpLiv4peYCCmyNkCiyRsSfyrqL0R7M+EhlRhjlUHiS1Skevkyn6lfUuzd
	 xz0dawMcolmf7nxmIe5ODDhtWbzbgnGNdIxsOCVU8HuRG1T4r+XQUU914PdQRdKYX9smD
	 cnLNzV+D6Ob0QXWZhtVnDxhcmW7RYZyDeLT8OinWs4PBMB7vb416PC6r9uaIfTEVq2ml7
	 EhSsI/fuIVVM/4U6JOzHTBSM6Rg6zL6b2PqOHg2hlPDAvVHgVvg0eZww4kZ5xfea0nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=TVuLxbMW3ApZcTIQoI8w8QXW57kdQT9w96UTXIBK3Mg=;
	b=erlNvDHztjCAGOhg/r1IbqDkciZABWvJIrQ7F7Lq07iZMhkOSyi2xmaDWEa/hxET2IYl
	 k5/nfxUeOla/ezznzbS7iYy2sdeT0hCIRYYgzhsOFV+Y47aE42KUnzDdNZpMwaP2DFgos
	 ToyFyN4toq9+oys1o8uP6DVErgcpwY5zMXJ1QxH53qSb2CgAMI7dbCK5w7SHWpDxNX7OI
	 sdBPC+OFidWq7EPemkO8HymzHlzoit4oC8BVdnrhKF9vhcV0+5JHCC9AGqq56tjfKcirt
	 mLpQlk92wQcslCEK+afEW/c+rthfdw0jdHw6ckmKOfjT4tFUZwIKvn9qAUGZjcxDo0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VUxzpAMm;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E65A6606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E65A6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VUxzpAMm
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-33e5ae86ff2so163467eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:20:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796836848; x=1797441648; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TVuLxbMW3ApZcTIQoI8w8QXW57kdQT9w96UTXIBK3Mg=;
        b=VUxzpAMmaWmuCVaynE3o/gU1X50BaQuNcXcROlkihkOZY3fxB3+ZBhBtLXmBtwPLG5
         ljA7gb+f/qt81kdtApZk/vZxinGH2hke2E9ADbGZ315nhHNPsnpKyv6G5ByzXk9NCwFU
         hBc9TH1tOg4XiINS1kgYbuBBhQ2Tv2AqU9Y6VcWBBtbka4WDJVVlzkJWJYkZCBE5ZVaC
         ZiVZ+jvZFIgf/h1n2Q7kW0URU0R2qHweDOvZBOubC91vhoaHQMS/La3UizTucR4z9ASI
         K/OZiv8u0vmLl6Gj/CbpBM6EvYeQmx70l0ZehpQHKoZbjzSjXPY/md8mSijzN8qRyCiW
         xd1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796836848; x=1797441648;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TVuLxbMW3ApZcTIQoI8w8QXW57kdQT9w96UTXIBK3Mg=;
        b=deVM5RyKdCBZVuZ7ElrLnV5pTih5O4BJDdSe/UgVf6sRUKvZR5d2URLJavb/x9e8U8
         gfn08nGlnkvvdDW7b6dt2+xwFC/bGWOIBpoiah/WbKOp9+yJ6b5xqg8tf2QQ7AuWUoCL
         p+kQWx8m0pIPFRV61eVE/zE818n/evv9VBFZjAuG84uQG+5GYzB0NgWiZWgaSZLFGsRa
         l2MLAIsb+ObigsMBJiLuGyHfz05IpEhUx8aFiTHpFb6O+YK2f3GIEpIHi9LiunPKFnM1
         lHE7MWo43dhcvRIlzJK2jVty+nap8LNrw9QxMiDsjIfl+Nga0wSk+/NQhDX7uF/yeRRd
         vyMQ==
X-Forwarded-Encrypted: i=1; AL+hErHSvsJ0FlDVZRpyzrA5NZLiZiJ+ZTb4jYzzEJQGVei5piFXQqwZmpMuev4z7Z2WiJTEJjFVd0EGWRSYVHY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPqtDKuM4dxcaDyTl6RA3m6bgvwTucbbIo0LxD4G/GLHloYCKn
	6Tl1M01LgF4w9UT8dn9asZlUo1UCgip7CyWm1bgQDP/yGvGrI5La8G97
X-Gm-Gg: AZFdTZdVFE1+rFZfNfAnFqQdqET3Y34Wr+fn9OrcSeq38PdjHGwor8UDmVd1dV4H8by
	UehznqSswn2YPoDBo6PkVfqZimpKJkO7LuvfiGcTb5Ei6CgKfeGesmuHOusHw0FF1J7Nwg94njU
	euvI67YyScJ9XoZxPyY0LI4OOk9GWJFYkc1GcfTFSMAeQY3lUzzYpK4P0IzQSshy6/jk+UlPe5z
	svyMGorlfluMgJRMxmg7wu6aFiCRAB/e6ToPgvSWP9jaI7cw+x91KwGGFtzULb7YM7JPQ5iDGGd
	KhbFjWTYBTKGC06O0ihuny7vD9ovBbm/UpVJxCgqISdcWida6VFRfkTNb703ozRy6ntaJvMFKoS
	mgLjbybLfvhagqtuG7DB38dVEHKrdTCq6QITYMEbLrZ1bI4dP2nc3RsHThew7r/RL067Wi3E6/W
	wKCaEWs3Y1osK9KArlaPjxD3WFgjR2Ap7goqp9grS5le75cAazrVt+cuCm0aWgVBYraPc5d1TZI
	DM/Fm+YGk09LfT0FZXmtzxzXDt+QbqAObpdRpB9c69FbYbRaUlPV2KNH20GSYiHMQITecz3bsFI
	cETACa8tlFRGuihv
X-Received: by 2002:a05:7300:e58b:b0:387:43ad:1d4c with SMTP id 5a478bee46e88-389bc32fbaamr4984542eec.7.1796836847864;
        Wed, 09 Dec 2026 09:20:47 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:43::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm21892872eec.3.2026.12.09.09.20.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:20:47 -0800 (PST)
From: Stanislav Fomichev <sdf.kernel@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	edumazet@kernel.org,
	shuah@kernel.org,
	bjorn@kernel.org,
	sdf@fomichev.me,
	maciej.fijalkowski@intel.com,
	willemb@google.com,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next v3 0/4] selftests: replace iperf with kperf and add RR
Date: Wed,  9 Dec 2026 09:20:41 -0800
Message-ID: <20261209172046.715934-1-sdf.kernel@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Stanislav Fomichev <sdf@fomichev.me>

Recently added iperf throughput runs (918696-924166) have not been stable:

  ktap-metric-json: {"goal":"higher","name":"throughput","value":99.60508305201279}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":90.65816851430006}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":92.02795621872379}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":98.78863365714747}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":103.38157195808748}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":93.64137239021106}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":101.73578035463773}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":78.15304223077422}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":103.79536587818043}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":91.48843017237692}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":75.27885187718259}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":103.5323033205535}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":92.04284599832805}

Compared to kperf devmem:

  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.588}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.63}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.606}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.594}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.54}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.594}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.552}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.561}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.616}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.63}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.532}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.62}

This is most likely due to --pin-off we are doing with kperf. So replace
iperf with kperf (add regular and zerocopy variants).

At the same time, add closed loop RR stats to estimate the amount PPS
we can take (so I can follow up with open loop RR).

v3:
- rebase on net-next, pass sw_test rather than nsim_test to
  NetDrvEpEnv in rr.py and stream.py, as commit 4a8b57fed52a
  ("selftests: drv-net: rename nsim_test to sw_test") renamed it
  (Willem)
- add Björn's Reviewed-by

v2:
- fix the ruff UP045 warnings (Willem)
- send with matching From and Signed-off-by addresses (Willem)
- say that the first value kperf reports for each metric is kept, rather
  than the values of the first flow (Sashiko)

Stanislav Fomichev (4):
  selftests: drv-net: kperf: support request-response tests
  selftests: drv-net: add a closed-loop request-response test
  selftests: drv-net: add a kperf stream test
  selftests: drv-net: remove the iperf performance test

 .../selftests/drivers/net/lib/py/kperf.py     | 33 ++++++++++++-
 .../selftests/drivers/net/perf/Makefile       |  3 +-
 .../selftests/drivers/net/perf/iperf.py       | 23 ---------
 .../testing/selftests/drivers/net/perf/rr.py  | 47 +++++++++++++++++++
 .../selftests/drivers/net/perf/stream.py      | 40 ++++++++++++++++
 5 files changed, 120 insertions(+), 26 deletions(-)
 delete mode 100755 tools/testing/selftests/drivers/net/perf/iperf.py
 create mode 100755 tools/testing/selftests/drivers/net/perf/rr.py
 create mode 100755 tools/testing/selftests/drivers/net/perf/stream.py

-- 
2.53.1-Meta

