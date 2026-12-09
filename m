Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836861;
	b=u07GHTEstEWbCdKWej4Y1xxvAlQiAcDPYNZRFHz+njenKjCLwqyPkRAkCKDm0IdetaEm
	 B8HOleId/xgEQsVodGnf1AdIuHdom+bjP5fTIJBxYCfvmLMgFb0l/1TOW2TFu0pDpoe8X
	 wnxhUxa3dw4W40x5jbROCi1kQoXyMSr8rJgfv3PJmnX/nYIi+Oui6aCRV6f5BZRmK0dHi
	 l8y6lipYlTUpu350Vxy6UqrMLcRGanwnYAq1jcRH972N4ldEkwS/9FF1quMg4hWCY6Snb
	 pd+9XV/x9aRy1L8RYR3V7MOBzdAWPFpdPJTF+D1XEbEBjWDzreF9bxxXg0Ajz4sIelw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hk4xrbB5Z2KbXNFoNrNf4+rMuJ/y7rWGLkNWWFU7fuw=;
	b=5psZHK149x6XRXlmI5+KjdfgHBHv7/xqAMfHdKhHkpaRr9Prxukycra32QY6cHgXqZ9c
	 0uKJO1yxKZ3JOkmVPgWCSW3aFf6V90UgHtGsEaW/iTc4tTDNrIAIBF8L3mas8MI40qQfF
	 S6afJBjJT+WOmBKW1WGfEznwEfJ/hOQuwfWYhDrl8ApWc1/JhKGn5YvQh+fdZVz4QnOc4
	 DW0OFvxaxu/wqrwTuOETsjS57JUdvhU+Nt7ZhJqWvy8+6EusneD60d2aInnCFN3BhlTLr
	 M24LkrcYwiVg/UWKk32dPU9HRLazurNeTVuBtyGf3WcScQKsY+ngWNiBoHidMR2SapQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hTsUGx5K;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 317C3606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 317C3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hTsUGx5K
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-389b4de3b08so511518eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:21:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796836860; x=1797441660; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hk4xrbB5Z2KbXNFoNrNf4+rMuJ/y7rWGLkNWWFU7fuw=;
        b=hTsUGx5K3Wp7+MI33fVrTKWhsxTshyLrsHgyDIqIxhXyNPvf2Z15POVhIAmKVnb8RL
         DUMUW2DfbE05Jx0OcIXCfoUW+1JxkY+5qmeLiNX9jYhHnxRy/+DXRs3jO/iJO0LluKML
         vShHvOu697LQIsYXorjA4paoqXZQq2w+viMfwFsvSGvLzBdGkvzdzWD1ZUB0T9QtY/hM
         0HZ5hQtqjPvhHxAFUHtHoWSyUbvWnvsSr+6+SOXxbLYeKjwnK5F6euVJGeE2V6VVGXb7
         H9jC33IGaEQT+X1nVYBTcQMirineSai6ymjdR+poWkJznyX7+HMytscB8u5JNUkVCOpT
         dvzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796836860; x=1797441660;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hk4xrbB5Z2KbXNFoNrNf4+rMuJ/y7rWGLkNWWFU7fuw=;
        b=BtashefhqjpY/R4J/BVP+qVu03ZnsZiUekuRiVPe3WZw2VWfAz+YwxF4FK8J/0kwls
         3EqdZy4R5qoh3fh4ClPpxJTdtLeyefTFib83t0t4M9JMn2w2UKjV6JPJlTKi3sZwtzdr
         MGMtqkXrs1gzqqaTT4eI9XuBwRF7d+iyx3vkKfZISAhtXAx6pyUjbGoaMIPW14WsC/ZT
         VdAmdivf3G1LE5UpmLi6qvJn0Ft1aeYLHZ43Hb/Y3AxvrNb2uYIVjlC5l9oq/khRGhVt
         T7y2gCvZ4rCyk69h6GANiaFaSwUeOO1YvH1S/pXrEXZaV/64fr5cUG6bnVLZMImC7D0e
         0xCA==
X-Forwarded-Encrypted: i=1; AL+hErH8Ak44obqSQFGyI4RCZ9pH3s5UUlOILIenzASlKdwxekJusX+4RIo3i+W+aGwkJamFzuEzt6xO39bRkYE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgI12pDt3osCiBtmU2Pl8v1ZQDc63hJaYvKdbWvDJpbAh8jhwd
	guWbKW6WjgPueq3kcETJ5lY05akgGvLi3ERs+Q5/c6z29H2gvWyuoxEv
X-Gm-Gg: AZFdTZd3A8Ft9GLPgBnysXMY2BZpofTk383iWpPvY/+DCzfjAd4F3BelZZ0Kr3So0WW
	SeGC8CUxGD8ROVrvfWXM11d/rR1ymV8BgWSHKir2622GqpOLvvlkeDDe7smZomKSzuWaxkHRWYk
	aAPtl006aEe8bCdzTsMpwAjTsdwT+ZJQ8yw/z/1NYTm/YSF5RIHUL0/T3wIvD8ygeA6xoxL+qkR
	Y9D4NtUUT3n/+gbj+2U6WR+JRiZY5Vw+X/65QBmqynFzlLd/uhvj4VKEaVLdoCzBPg1u1lOwfMG
	2RrEvF3RJgUuglLhlBUP6jz4vuqbpRv/FqS0d9GNsSH8s3BVl4bYzH29GfA4jDx5x3N9Ss4nRYe
	KrTnEOUY2eGjLlXFK34WNSIhTmp72Op1D4D3wfXPCcDIWQPY3LuffCwUEk4l4BsZCo0zisq1GOV
	q8XuytXjmMll02EIPnWrtVzXMJf5bCc3qOSCNiQXW1NHSkzW+lJcNQ3s7dsVJN7gZi2LZLC7Nht
	7nzERDcwKCegPZ0t7Crr1w2IZlK/ztoIX3CZCbqg+hasL9Z2MP3cmg1CDvB4nzToBF5mvSV8p9R
	pB5R2eUiKIjQaNwS
X-Received: by 2002:a05:7301:2092:b0:386:aaac:7017 with SMTP id 5a478bee46e88-389bc5fd2f5mr3394492eec.26.1796836860202;
        Wed, 09 Dec 2026 09:21:00 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:6b::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befbcd8esm10600715eec.21.2026.12.09.09.20.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:20:59 -0800 (PST)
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
Subject: [PATCH net-next v3 4/4] selftests: drv-net: remove the iperf performance test
Date: Wed,  9 Dec 2026 09:20:45 -0800
Message-ID: <20261209172046.715934-5-sdf.kernel@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261209172046.715934-1-sdf.kernel@gmail.com>
References: <20261209172046.715934-1-sdf.kernel@gmail.com>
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

The throughput of one iperf3 stream changes by about 10% between
back-to-back runs on the same hosts, e.g. from 90.7 to 99.6 Gbps over
four runs, as much as a regression would. stream.py measures one TCP
connection with kperf instead, remove iperf.py.

Reviewed-by: Björn Töpel <bjorn@kernel.org>
Signed-off-by: Stanislav Fomichev <sdf@fomichev.me>
---
 .../selftests/drivers/net/perf/Makefile       |  1 -
 .../selftests/drivers/net/perf/iperf.py       | 23 -------------------
 2 files changed, 24 deletions(-)
 delete mode 100755 tools/testing/selftests/drivers/net/perf/iperf.py

diff --git a/tools/testing/selftests/drivers/net/perf/Makefile b/tools/testing/selftests/drivers/net/perf/Makefile
index b3f9dcac700b..898236833c42 100644
--- a/tools/testing/selftests/drivers/net/perf/Makefile
+++ b/tools/testing/selftests/drivers/net/perf/Makefile
@@ -2,7 +2,6 @@
 
 TEST_PROGS := \
 	devmem.py \
-	iperf.py \
 	rr.py \
 	stream.py \
 # end of TEST_PROGS
diff --git a/tools/testing/selftests/drivers/net/perf/iperf.py b/tools/testing/selftests/drivers/net/perf/iperf.py
deleted file mode 100755
index 53afe0e70851..000000000000
--- a/tools/testing/selftests/drivers/net/perf/iperf.py
+++ /dev/null
@@ -1,23 +0,0 @@
-#!/usr/bin/env python3
-# SPDX-License-Identifier: GPL-2.0
-
-"""Measure TCP throughput with iperf3."""
-
-from lib.py import Iperf3Runner, NetDrvEpEnv, ksft_exit, ksft_metric, ksft_run
-
-
-def tcp(cfg):
-    """Measure TCP throughput."""
-    result = Iperf3Runner(cfg).measure()
-    ksft_metric("throughput", result.throughput, goal="higher")
-
-
-def main():
-    """Run the iperf performance test."""
-    with NetDrvEpEnv(__file__, sw_test=False) as cfg:
-        ksft_run([tcp], args=(cfg,))
-    ksft_exit()
-
-
-if __name__ == "__main__":
-    main()
-- 
2.53.1-Meta

