Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360918;
	b=hoDwPmM01lNc6M864nORRVXx1Y0OsIolAk+cxg3c3gO/vuc+xjT3VfxNsOvhqX+7h9my
	 eQYIkeHdzGn/4CT1qCV1d7R+2w9WIu6hXYo902qdiKpcYwUiJMISQeN4nx27KiXbeZa+8
	 WUIPE+Hg1daV08zOkCWfIrGvO6zVVQXlG9f33q2jMznGf1+TdlkJQkj8p0Af5Enztf7x4
	 rvOH6u+epQiMieDnb2yJ5DG71hoDFM0dQkZg10HtlwpzP5tDR+Cr2E0SBiFg8P+2+bEbd
	 V8J0nnkME94C4ZSyGqLFcKTCV6E943/Mw0A0lxOgkR4QpkOyT4jEL801b/J8b6Wu7+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Td911GW/RuVeylqJZh+mg3PMQ4kx9/FZxzP7fXWcQL4=;
	b=TG33420bMJDFiFurnd7ZrvPy1swdU4NdozCgiTezTJgDa9nLwpN9dNBDdIsZxHDrSVzz
	 T7sYhsVCdsVrx50Ks7hc/qSBwwLvR3/0AhXka2cdtTl7Yy7G0L6CdRG4sC9LhqgF3yHyN
	 sNsUB+u/KcNGOYNVDi7KOk3gMXWtz1d7gmlZ2na94bfUaaHbbEb2zkAruB+Mpfz6a3zjv
	 tF5q7IGjO6UhlyHBZLgEb3HJSPaJI6zwjFI12o61DeNfuiTZ36n1qB+q0TQrEKFY5O145
	 Gw6TKtY3tRWxYFdbVh4dnX8khJbAVucJJ7aQNEhbqrd+h1finltS3flMf6QT39Eks/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TgOJ3DHW;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6C8B606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:55:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6C8B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TgOJ3DHW
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e9fb9ca464so664152b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:55:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797360917; x=1797965717; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Td911GW/RuVeylqJZh+mg3PMQ4kx9/FZxzP7fXWcQL4=;
        b=TgOJ3DHWnhLRwoq1cJT8f0vWivXv/QoulAAo0SrlkX0y/rRw1AO5xBPvYrNaLSm+kN
         nt9umLKKMu4gLOI1JN8HLtOtt4nOaHHoSQyq4MRQFofTw4w4yWX9N/wMixfxyNgtTPIz
         2HRjABd+gzVm9W3PYzN5P9sDWeG7HgrAdJOzWwU773zPHoGs7lOfd9MBcjWIPhA2s4Wg
         5390rXdqBhMqjV3LPQ2eJ+9Kb+FmN9w6FncopRPPKv5jcB3pRHG1RKpy6z61ks9Kg9sv
         MPP5TC/J647iVCHBjwBZy5LxT2T674EwUrzJ7GWixwDQT19WVFa6N+B8lKOSLx80siUO
         vzKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360917; x=1797965717;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Td911GW/RuVeylqJZh+mg3PMQ4kx9/FZxzP7fXWcQL4=;
        b=LIxmRfvNhXncHj7L4ajMzYhUK9poJJ5E06qgHW8/TnTR1vw5hb9RFWCaLfYFATP9Bw
         zN/lDRM6tvNLrL4O5tz213JF7LPpaLVM1+C+/BGaEplqbcH2BQdzyUo0OhLAMVwFeAeH
         hEBQjdrG2xcHziyLdQ7cStEu/nM+2HcjGS41TJe9Ffao5y1zn0j6d4/YbEDxhH1NS7zF
         lZJeJtKuUWeks5WC+lc+kgCR2MTGIDITEgkn2Vu//wdiZmonXKGveSbAKbe+R6lssp/n
         zEx0TubiZXg+GO1pv3A22Am9dxlTYmsiGJS2mYiYqHd3Z9orXNOtJm+5o6VH60qhZGw6
         ii3A==
X-Forwarded-Encrypted: i=1; AL+hErE5UzbkqxUgFDmCEzkkRhq0Ut2R6GmpVVQdS5lOePEPzf9jkp7F6rVLYNK9P458ETteUMRQU+7rj7QNerc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkUBB9a+0UXSB+16G90rtoNitp35o3BGg9xAdIvYRrJYbwNNj8
	XxNqcpdui+duoRdd9c48IhRegf3zPCLuthJkEQDxOBbe7nUcjUoNT+veGLWnsV84
X-Gm-Gg: AZFdTZdg9PP6FRPPFCilGSYyYWEoFaqSLxbNu011EEtydFiY3RuzrhBwMSoGOlJSXIH
	Pzcy7jTqQQhztVUAwd7gmSzDV7EydzmgwmdNvb5puiFD9crffJInqq7ot9BPtkhbOtuKnrMDenQ
	fU+gV/ukcZv6gpe8gUJsJTYKrhk2sjeyED/Zjdra3N7G5R2hS2maypHGswvwcMSOPUoGTt2au0V
	Verz9NAjUd+z+umrcy6o2kThkpy2PlzrOGCt3JnQP2vMk+Q0nmnhR2TreenC/99oIJh/Ec8RzLu
	Ci8J1FaErO6mjn3fl4lgzWe1gNoSpQ8LLtH+fPR9rcLZQSGnedxbQ1l0vI87P52FRk20zsPLba/
	+laHhL5pAi2K99Xkia4JEPR7WZFxL9pAuYcUGeapOl4oYt3ucm7VcgVn7Y0lLjVbtyIYzWFlgtU
	Rgv2A/odIcqgLVJhRWrrtT4fngfY36SOW14GejzUbq1GCDzDDuyMYxUe1IDT8Jhp8dE1UcmnF0u
	UyqoOWyqSXOeTxeS5PsQRc4IsmZ4FUDxg178o3CS5n4CBYSrzup6CwxxAWmfPFH+1vmk360NpiK
	ElPDHCYIGNOBqAg2mtc3U9AiZozYhJwVZYS9iDPk5ox4I6kQ8PPFGt6ScD8GkMiVs34hjFIGuzy
	+nbMnlXnx3bNOFONoQv/q8b2tvar/hkrl5DkXOCR5bawe7UnxJQ==
X-Received: by 2002:a05:6a00:124f:b0:8e2:b9b3:594c with SMTP id d2e1a72fcca58-8e9eaea5571mr8654326b3a.44.1797360916971;
        Tue, 15 Dec 2026 10:55:16 -0800 (PST)
Received: from Inspiron-14-5420.. ([2402:e280:21c6:671:d2:60ce:e9d8:8ac8])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c3a3sm2874556b3a.5.2026.12.15.10.55.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:55:16 -0800 (PST)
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
Subject: [PATCH net-next v12 2/4] selftests: tc-testing: add fq_pie per-flow class stats test
Date: Wed, 16 Dec 2026 00:24:32 +0530
Message-Id: <20261215185434.389210-3-hemendranaik@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215185434.389210-1-hemendranaik@gmail.com>
References: <20261215185434.389210-1-hemendranaik@gmail.com>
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

