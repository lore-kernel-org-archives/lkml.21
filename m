Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410945;
	b=WA78s+t+3uiBKk3XtW9nmP6iK9WxqAlRlH+jZsi4CBExuVDEtVe2oXKdU5vpiDVG2E2E
	 +Yl+HNUXbBn353bt58mzAnZPOdETu30ZA46AgLcxla4JzX2XvQLBcMS8TjwXv+7cqb/vq
	 5lim4UYKyx+eGOl92iDRqKjcSXM3ulnOmeIKnf9ONPFzKg+a9gpTRcPbDa9Y1Llj4tvnw
	 2fBq3mwxjnlm4mgLkAa4M/PlsC8Y25lL2giQ23JVJQVxXT4auOXJMiT1A1quqTC9xCJRh
	 15/9Ejz9G6TwAC36yEmj3gF99hrZx8izUkJ53z6hpxJuL0Yy7swjbUGUbM1TxOfWKOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Td911GW/RuVeylqJZh+mg3PMQ4kx9/FZxzP7fXWcQL4=;
	b=CAEb8IOoXjVW/RbJUrRvBSi+IcvTwnu4kUrnScEPJuqfwOJsJ6VcY6yd5F8hSUxbhQI7
	 FB3W0Oyg4n4IKTxAf5QvIM9inVKkmioUK4lq87pu9tcKvrfdPJLXrMUYpmcMIs8lSRCnY
	 aVjUD0U8syFLHwPJoPRMr44MbiiObg6SsruxIzBkvOpsZQlc2cd2yMDtQTB1rWtgI+yNt
	 eklsKsWJrqiuTqNbVehq0F+ea1X6n6xHClG57j4xgSFYR+GAGv0hmWPuDHo91ZAty7xHx
	 KMiPiF+MIFOHQP3/Sw6qDhch0QrM+19zxdzKQb3LXykDGpaUH3VewHthlPEmkcj/KqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uthccVQn;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9425D606A685
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 19:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9425D606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uthccVQn
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5adf7eacdso314214c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 11:02:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410944; x=1797015744; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Td911GW/RuVeylqJZh+mg3PMQ4kx9/FZxzP7fXWcQL4=;
        b=uthccVQn0hFqHh7LOoHGCpy+JAtevkZSZt6rx8gsV/FIp04xZdQ9CFMohUecVoKhIm
         y43eZtm0JEATp06zddfg3MCFhLn+FetMlJ+PFV90vFLb3O02nw+ajtUNnu0rzZo4gamu
         AxZ4G9gfwQ+6LjxqnjhiSj9o5OtVMD7o417oFbcAltWRv2+jlwNCfxXDQkUA+09rp6xv
         Q1I/XUVCMI6SLAgdo+aaaMtRoOqhpWdbsdi+u6JIkLiAWQEqzGlAaewN9svGbb0eM6eu
         bpazYpMQ7/FUY5q329RTiJftN4cbmlAJCDUpfeCZzV4l7OxZKaDFZK7litZ/RN0XUxKu
         H/Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410944; x=1797015744;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Td911GW/RuVeylqJZh+mg3PMQ4kx9/FZxzP7fXWcQL4=;
        b=na7WzFaFyMlj0Tbdzuxeum1pa7F76AIfjek8FMy0W2KzsAxcsfVXjYUtuiGQqupsHu
         0+4PL0kHOiMqPHo5tnpQtThBr/xZQ7fyidEgzHItwGfSH9D4gHAS56U6R5eNlKKGBs5K
         NFi888Es0ZQ2uKAqXu/YVeHMYFV7g3QR+qWK/Ci02gGGm4R7EqRRyHIrIoQPUaZz2cA8
         iKkhkZMhY2iojFSq78c0KLltQZ0D0FAwyh/J7zDR+9RAHRBxCT7qW3InXD390YicPVzV
         JS8Gb97BuC1npPAemraEHnu+6GMVa+raf4RUjzkfBVCqUl8LSqWCfiY+xvhLfbmioymN
         sgHw==
X-Forwarded-Encrypted: i=1; AL+hErGsTR95UWjK68qsOcThorNHIavJXjXCFEsneXD9hRJkDBimZyq4VHlzOvyy3B/DvZae7n2qa/ROj47v/h8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKSoRxucVsqBc/jokoplqg80NJ0X8nypYdiUtZEROkBSGKq4B4
	DAxhiJhMfJzSoFEQTBMblU0FyAmhIQFYdh3C6oUe0aNfDQxqzs9YBfqe
X-Gm-Gg: AZFdTZf4RPlc97SCumcwF5FbCOO61lXIRG7q+SZdJfPogBuTgdZ4lL12T0jNon5k7is
	pV+cHns/5vb1Yi3obb7ZfOWl4NfHCyApX2nT+TtchelTjPztv1FdKSxnZkYP73zagtp763iyL77
	+52gJbaARMA/QnM5BNJPFUoWI/0z27A6gYRDzVOu+D5mU3i0nG36WbuKoQiR79NojDKzqEJ71dq
	3+4KFZKfxMV+M6B4nzqH1whLzEBy2Y2xS0JeQbRPiH7P9i71TD4NpSWfyGg6tCHU5L+c7x8RJmq
	fbBhyiPJVUkrT80j4DiEb+arWjf0lLM7VxYn7pMqx+QfUc5lYWeLr7fZnw7Rdc2nodiGla31u3U
	I5Gxo6g1b60LWZ6UW6e9ZyjMPg4c7yVn2aw5MWaclSQOKGcmKI4hVbUmQuEVxNbTaTMVZdyHWhm
	js7GZPrYFFwvaiTgtyDR4KQtp4Rks9cFQjqjvhwl2MDtgnF7dZOk1MeGoE6jKcfI02l5vZs7HsU
	dvaUNhwcwf8JhMsnXYrLL6Inml/C24ICJeUoI83l+FtYDeuZexURSLqO2K7XDUpW4QC63srx8kI
	HWdxPepOPQa+GWHdigX69p9qYpLmtXP/1pNxqxElRPhfv8wRla/gG9n3ZVTkIn97PEjN2af9obI
	emzdVwR25tzST9JF7gYJl4EZffAPN
X-Received: by 2002:a05:7300:7c02:b0:387:4a97:57a7 with SMTP id 5a478bee46e88-3875214224dmr3815846eec.22.1796410943543;
        Fri, 04 Dec 2026 11:02:23 -0800 (PST)
Received: from Inspiron-14-5420.. ([2402:e280:21c6:671:ac2:3b38:fcf4:51a7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm10616966eec.25.2026.12.04.11.02.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:02:23 -0800 (PST)
From: "Hemendra M. Naik" <hemendranaik@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	jiri@resnulli.us,
	jhs@mojatatu.com,
	shuah@kernel.org,
	donald.hunter@gmail.com,
	ast@fiberby.net,
	toke@redhat.com,
	liuhangbin@kylinos.cn,
	j.koeppeler@tu-berlin.de,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	vishy0777@gmail.com,
	tahiliani@nitk.edu.in,
	"Hemendra M. Naik" <hemendranaik@gmail.com>
Subject: [PATCH net-next v11 2/4] selftests: tc-testing: add fq_pie per-flow class stats test
Date: Sat,  5 Dec 2026 00:31:41 +0530
Message-Id: <20261204190143.633361-3-hemendranaik@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204190143.633361-1-hemendranaik@gmail.com>
References: <20261204190143.633361-1-hemendranaik@gmail.com>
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

Add tc-testing case 83c0: build a TBF + fq_pie hierarchy on $DUMMY, push
traffic through it with ping, and verify that 'tc -s class show' reports
an fq_pie class.

The per-flow counters themselves (prob, delay, deficit) are printed with
the companion iproute2 change, "tc: fq_pie: add support for printing
per-flow PIE statistics"

Signed-off-by: Hemendra M. Naik <hemendranaik@gmail.com>
Signed-off-by: Vishal Kamath <vishy0777@gmail.com>
Signed-off-by: Mohit P. Tahiliani <tahiliani@nitk.edu.in>
---
 .../tc-testing/tc-tests/qdiscs/fq_pie.json    | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json
index 229fe1bf4a90..15b2667285eb 100644
--- a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json
+++ b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json
@@ -40,5 +40,32 @@
         "matchPattern": "qdisc fq_pie 1: root refcnt [0-9]+ limit 1p",
         "matchCount": "1",
         "teardown": ["$TC qdisc del dev $DEV1 handle 1: root"]
+    },
+    {
+        "id": "83c0",
+        "name": "FQ-PIE class stats accessible via tc class show",
+        "category": [
+            "qdisc",
+            "fq_pie"
+        ],
+        "plugins": {
+            "requires": "nsPlugin"
+        },
+        "setup": [
+            "$IP link set dev $DUMMY up || true",
+            "$IP addr add 10.10.11.10/24 dev $DUMMY || true",
+            "$TC qdisc add dev $DUMMY root handle 1: tbf rate 8bit burst 100b latency 100ms",
+            "$TC qdisc add dev $DUMMY parent 1:1 handle 2: fq_pie limit 100 flows 1",
+            "ping -c 50 -i 0.001 -W 0.01 -s 56 10.10.11.11 -I $DUMMY > /dev/null 2>&1 || true"
+        ],
+        "cmdUnderTest": "$TC -s class show dev $DUMMY",
+        "expExitCode": "0",
+        "verifyCmd": "$TC -s class show dev $DUMMY",
+        "matchPattern": "class fq_pie 2:[0-9]+ .*prob .*delay .*deficit",
+        "matchCount": "1",
+        "teardown": [
+            "$TC qdisc del dev $DUMMY handle 1: root",
+            "$IP addr del 10.10.11.10/24 dev $DUMMY || true"
+        ]
     }
 ]
-- 
2.34.1

