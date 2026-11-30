Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060776;
	b=DLYdW+8MMk70D6+6+Fy0UrY9mM1qT3iScldhC+DCtUmscZhl+U9VI1cRxZSoSj7lhMV6
	 JLpWa+vlvfr9BM1Qy9Z7gaddf9Ndzj5TOTxaMLa138oBVqKLt9EecVUHLTgE08pHMh3Ng
	 uxXyr7aWBjSf40M+FaBeKWC2VdLpMX6JGyXx/G6X1yjeYa5yoeKUnoCtnDYnw5avE6yFi
	 YDVPMrHpLVkBDhSBxQap5iTFTp9PEAatKj8fOBmN1+fiX8TKhIxhX4MJD/l6tmj0WJTN1
	 Xcv0zVho6OkJPEggm+tbjvIR5OwDxEvSPTeTOxiz3+qIZswOoh9iRaNJFle9hdWxcZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mvjPxK47ACSyaSIj90kzV0SlXH+s30oqUbW753dPpA0=;
	b=R8IKv5fyJ1F4PVKN0Sfa6hA29hp1oh1aws+u4gYrEjAFTJf3kKL8pWf6rZVBt6Ha/v4t
	 wk57TrassJebI6TYl/zIXOAXFjrbEkjE5mDkDsJp6HXrujtfV8Ov8K4ODnf5tpykEYuY4
	 dIppD0zmQSfzfnlTMmAUKvBO0MiAB116WNtpzxhrHvl3T4LJcQcQcw71KytxiCDISrENn
	 HhZ1B3NvwlWO1QXOTaKVA1mhDZNBvFR0dJjx+v/UjXPZIJK5V14I1GYpNPARRV1gQRU9I
	 agu4fop2SoW0yK8SISNoRO6zD80z/X3Pc55mx8ZyzcvHXXwjw3LbTVEobyiUW4OhuIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hPiDVBA4;
	arc=none smtp.remote-ip=74.125.229.135
Received: from mail-dl2-f7.google.com (mail-dl2-f7.google.com [74.125.229.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E275E606A69E
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E275E606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hPiDVBA4
Received: by mail-dl2-f7.google.com with SMTP id a92af1059eb24-139b659a45eso1189117c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:46:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796060775; x=1796665575; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mvjPxK47ACSyaSIj90kzV0SlXH+s30oqUbW753dPpA0=;
        b=hPiDVBA4r+2JGtXRcAA10dYsUH5ok1/lBTVTXYPPrsoIei2QTXSTm4hLxVsYy7kdZm
         D9MiLV7YctGqaLdCb0Csxs8K2LOj7KhLV81XgAmj5Q6+r7NHWNBXz1gR0G6R3QSbUIfm
         gaNVF3FgoXW5vEfcAyGNqxK63CSwcza8EzdHzKICiHFSzUdBEE24cx5EFWFC77eHOy1N
         1wRr8RBRFHYk4rsl1XGbB5wZjHvRwqgmtMSAKfu7RRZHx+HWONoJe5xmUwJofQN0FF5j
         omnvjao5xmU/a1yJAywDS4kw6BGSQI1utIUuoSj5omK5VPbITuLlDhBFy2nalAPm/nOf
         RqLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060775; x=1796665575;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mvjPxK47ACSyaSIj90kzV0SlXH+s30oqUbW753dPpA0=;
        b=LZ+ZGQEqRvEMoUgSOecPNoh9eeYcFctr3eTVjzJcgrdqn5zu66B4CwoYguI/i0NlMy
         JuifMTYTUf5L3g4KHJ7QitmKFy3Qt+6o/VZz6sBjKYNq1IQa+NhH5xPo7WfSGmz3A2Rf
         cRxx13QmlBxkLkOb10YsBGR4qK8le0LUzS3IGXM6Vhdd0iOGUMOXSOnWfGDxq9SA/D6t
         IR3Zag/qQAtqy8dJewpXQZ+B8ToFGZ3XGwR367ImYxjITjJO3YTLS8vrAbuU7rBSLy5N
         XRecGyCpFM3P4Q3p+nQFzqJE+0O/HDc+hm2FAZQcYSSnMgsacfOAiRZehowtA88rw0hg
         GO8Q==
X-Forwarded-Encrypted: i=1; AL+hErHHLeD15twt6gkyiJZJ3m7b5HTaxliSbTaYlWI5fxbcKk4JABUg6JQMtE6k9MZDVWW7xPw9ZCE5QdB4mDk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/etCutnmLsDsQtiWzvmIkLIYTdGYWS9P2Lwc7SMWYacS7l90sM
	nzKHUTS1BF/862mf4jpMlNzM56mwU760sVcixNEav4pFDUixbdGDII7N
X-Gm-Gg: AZFdTZeH7JeKh2ehthyDliWxKOYythnkmTT1UFLLdLaKLZZfy2TnY8mtE7V+omzF9zN
	mah/d7KsC8uYvruwWOw59uIrXDZGguUj/0nyI61g35UjUqzugVRdO8MYC5SYK3DEnmExz2YfaZ5
	Za41eXP/73xjLUtGENvYCIaOQIO5YyHdrLXfCKbH18TsbTAa9gXzaorYdN4/6kgXqXhXRtwDTUK
	ZIs8JboHnnIESaNiOyHZPRS63kkbxn4au7xzce/ahBUOg1fpJbaFG/rm+pS51n2AKuT7y2uhqkd
	JjMVShzlCpcnR/F78sJoTHaqYo5t2fz416l4u0bcSxy8+msROc/SvaKHOUjcdrarBKoMlW3UIuz
	OFxVaILFGfDHhuG5PQDY/rnIKNFLgWH7TqtIcqFcT5CzOHzQnY+cRZ2zN5glMD31hfIw3KvJnvB
	TR3uLvdRWKF+03OMTMBotfiTLXfUnxiITZSeQXD2C1ZJcVsIFSt0hz9dw7jTWz6yfkjyulDEFfz
	Fc2BzO5+aj2uE7oXVBTcRINhN/XOvBzMaQsJQpeiWzDC7TaYRiz36kY/c1dZ9dhL0TQ1ShnWxL2
	GutrLEAe7mGBxAnF
X-Received: by 2002:a05:7022:f516:b0:143:26cf:8615 with SMTP id a92af1059eb24-1b5568ded03mr29008089c88.25.1796060774770;
        Mon, 30 Nov 2026 09:46:14 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:72::])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm79631620c88.8.2026.11.30.09.46.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:46:14 -0800 (PST)
From: Stanislav Fomichev <sdf.kernel@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	edumazet@kernel.org,
	shuah@kernel.org,
	sdf@fomichev.me,
	bjorn@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next v2 4/4] selftests: drv-net: remove the iperf performance test
Date: Mon, 30 Nov 2026 09:46:09 -0800
Message-ID: <20261130174609.314114-5-sdf.kernel@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261130174609.314114-1-sdf.kernel@gmail.com>
References: <20261130174609.314114-1-sdf.kernel@gmail.com>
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

From: Stanislav Fomichev <sdf@fomichev.me>

The throughput of one iperf3 stream changes by about 10% between
back-to-back runs on the same hosts, e.g. from 90.7 to 99.6 Gbps over
four runs, as much as a regression would. stream.py measures one TCP
connection with kperf instead, remove iperf.py.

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
index 5b6f0bce2a03..000000000000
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
-    with NetDrvEpEnv(__file__, nsim_test=False) as cfg:
-        ksft_run([tcp], args=(cfg,))
-    ksft_exit()
-
-
-if __name__ == "__main__":
-    main()
-- 
2.53.1-Meta

