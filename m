Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342725;
	b=bZtoFiWlUIwpjyCajmUYYsp5LltGSBCI6N5wySuGPeN1IC5nCWpz7z3fhdWPt0yF8Gte
	 OHnaJsaPyNk5IgV6NYv4rUxz7evljpnndfqYxkspYCBLSVxkpeMJK63whX0yojPBNKcmV
	 DRGneY58VBtF1QscHeDdTsUny6xJ4Nrh5UfF5Hej+lCO9WsCkDaWl3mTMYSMDI4L9W12c
	 zi3A+/e4PWhmt9vc1xPPsJVrU3XONihljq0sID/s3/8dfKGgsOxqnITxbdr4SyHqOcRIN
	 sDZNik2XUywG9qP9DTtF7HetxL6428ni2Sjf85Nh8J8DI+hUlgL844VZ0+yHvDLE7nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0oyI4rT8TNlfPA4bK3+oB7TRaCml70yxWzywhLtXMaY=;
	b=BAbqXKXbvm/571RMZW6pDHPp/Cd0/jqbQuoM0xXdiib28GqHwBBx61PHqxMIATRL6l0O
	 E0wFgz3/7tZMuCo36D792IGEMZCR0QheiZzXnxEta8/BS6NxglJZMPiXRx8MQlJ9RlwGW
	 snHypTPk1eBQWi+sJAAAiXEaQn1pwzjw4dbnqWttWPL+AfTeeYJlQawoH7E9RNJdqIBE+
	 rqQDK3XrgAipjvWY9IkFe1en2vi0ZhvW+c/7B2cgn4ePIsutNTtCLcDa/Zq9WtTSmgt1i
	 1ezV9a13EzwepEMIPQVya3y0f8UJFl1aR9B6BAWUNT4hbAgj+b1o4gUWXEOM4BuYeuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="g/d4XX8n";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F12B5606A32F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 00:05:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F12B5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g/d4XX8n
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so359826f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:05:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796342723; x=1796947523; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0oyI4rT8TNlfPA4bK3+oB7TRaCml70yxWzywhLtXMaY=;
        b=g/d4XX8nQ69599RzVsnp+mcLtWdU87T5s4mOaCBIxE7dOsa0dVTZrlK7Zqg0VscBMI
         DUuf657+ri3e1mLYCM2TjS/4zsNZmER8OPqkLgRifFEk+63CkcJ/CrsgmoD3gGFsUlI5
         NdaFixlqYIGpbBxYzVxqsXKou8+NWPoKbirXK7e6v/2pKQ1HExfB124RXWxPmd4md7DU
         cZ9Fq6H32eMelD4O4gPAjsSayfh1bpLOQ7+brqKlOKnEJtOR1FXZSABn8g/oZl8D+Zfu
         1pwuCok72VqKqWzT2UjzC8ewWVz2EYguKfZlgIKqcJfgfM2j3GT0IFkJiKUycZbB3gsp
         wjVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342723; x=1796947523;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0oyI4rT8TNlfPA4bK3+oB7TRaCml70yxWzywhLtXMaY=;
        b=yTCt2Fs7oDvgCbKhVv3pmTVavlF+1a0gssL9CoMrVcuLA9kwSpFkWoGrShvHF7ysTy
         qAbhalCpFZlTGi4pjMdCIK6fNV7lrat+wbyq6+lwseTTaqvF1ucDwAfKSrImH0XBlx9M
         FGDVNCVNMHXRpr1+u87u1PHLBiPrn2Q6vOcQMqFArmhkVhGnhDxWRGLTApnlR2Tt97uq
         FYTg/Iz3UpVpEPJUM+qEmtN+32WTzr3sJb8PHkzec0IKo2oDM+ozZhpFHgNCds7ulRKK
         BSNgpWLOv5dAOnFNOV5qzWrauEtJUpRS/BVIZhs9pS+wuRSyl0cE3dqLdLwjssMdi898
         qQYw==
X-Forwarded-Encrypted: i=1; AL+hErHN3rAIOBXIePFyfzrUNjrJjfhKZNSWQ7hDp6mFDQZNgH1FnFZVu3Fk6rTjiIAQ1uKJjCHh40TAbLbKURY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9TIG/8Q329mjtIKgB6uLZqUpR8ItKWxlKDtj6gw9JFFBrfsAxy
	iBaijbq+gi2fzgrp3rb1dOpxrjTqjpbsCgh3d9PFfcWRzThlDs8yH9vj
X-Gm-Gg: AZFdTZcn79aFhOzFSKWQmLYA9cUwFJcRgD+jNbrx56nGe9R7i7WZHIM2SWY2Dz8dHiv
	wOL8Glq/bxZdtWOR1AiLpznmZHQxkIaMk8zKbBxZ2tBqEFctDJzZI9Ozi0uav17BZjKcZRHjQ4c
	ifcVHtah2N9Y4igFBNNyaNeEZpVHU2Xs8jnRqf1x61IUIsMfwAaiZSFeLapzahU7YOEK2w2lP68
	Gl/VWoZlpxMmkeYlNHnuPVo8Q6THraWjCSrrG84Tc9UxfGNG21EI7cKyPtG+f5mhIHLvQpgFjvT
	O2WkF15rUDiAyHcyUVyv2+BytQR8uBliuWD7U5xkSalLo8jbIrz7qQB4Vu6/zPfs6pWZCi4XNcf
	DADr7BB5PASmbzrsOCity1HqLBxCTtDf0fciq+h4ioE0gveaGUCRPeJAcyhE7NcEIJrw5W/yaaJ
	CtSoWCT+GHg1uElWJTn1OUNDF1glee77iMPgZwqOwwk9B6liAU3Gzk5vTxFpnGHjfO66Bv8Z2Jx
	JvU2Ua93AADl9TiLRBsYtLBdUqRZRx8RaNtdXjAqDLSZqMiGvED2OavuqlJARe2ElLYJTQ1XVb8
	cDkHu07SASu8ZbqgYfhN7glA9Wg=
X-Received: by 2002:a05:600c:a085:b0:4bb:c0b7:6cbf with SMTP id 5b1f17b1804b1-4bbeb6eeddbmr5092575e9.2.1796342723143;
        Thu, 03 Dec 2026 16:05:23 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:51::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe008d0c8sm120376505e9.6.2026.12.03.16.05.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:05:22 -0800 (PST)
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
Subject: [PATCH net-next 00/11] selftests: drv-net: Test tc-flower police offload
Date: Thu,  3 Dec 2026 16:05:10 -0800
Message-ID: <20261204000521.3396802-1-mohsin.bashr@gmail.com>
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
results on the receiver. Patches 2-8 cover the offload itself. and the
last 3 patches check that policing keeps working across channel and ring
changes and a link flap, and next to ntuple steering and RSS contexts.

The series was tested on mlx5 (ConnectX-7) in switchdev mode, with the
fix that allows police as the last action of a TC rule [1]. mlx5 does
not offload peakrate and overhead and has no ntuple filters in
switchdev mode, so those tests skip. police_no_leak skips because the
device accepts all 1025 rules.

[1] https://lore.kernel.org/all/20261201212455.2836814-1-mohsin.bashr@gmail.com/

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
 .../drivers/net/hw/tc_flower_police.py        | 833 ++++++++++++++++++
 .../selftests/drivers/net/lib/py/load.py      |  49 +-
 5 files changed, 874 insertions(+), 15 deletions(-)
 create mode 100755 tools/testing/selftests/drivers/net/hw/tc_flower_police.py

-- 
2.53.1-Meta

