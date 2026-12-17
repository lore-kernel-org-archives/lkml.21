Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470312;
	b=PNcMj/zv7JatoP1PJRzmLJmHTEnLJVbrZXIjgo3bRjomV04ZLDlKUzufFdmxO8/frYlX
	 R+aY40iBebxNAAnXnSC02MV5Z1kb8q1/q57uW7tb5/YeMRuWRlTT6Y5DzgITRlma27btm
	 ikv80zXd/m9YpCqXDQlszmmzjDdre4ZVtKDDUpQCUFGT40d+W8CthCuKVitypMslSxYO4
	 dZFyCpgtWkG6TjjbFeOiaxTS9tkwaLD/nlcY42jcZzwmXFJpmX6owXVBmFnkDBCqZBq0H
	 1S1gItzu/hiiIaNK0syO3cJnYx/TzLbtgJNOZmQ/xJzvK98xccusPkPxCeTNZ86UT9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470312;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=fE/3T9tYHBd5Kv8gJwfIkdPXb8UEQlGuGPz8ZXg+fzc=;
	b=DJjtEx4OyTVzRNW/AYZaRvRZTKfTlKjMQ1z2u5CtfKhPi4F1XIZnGMxplH0EANlsZQXE
	 AxEYkixglVMAhhlG3ii76f6clTe3vKIDeAAYDeZHSXs/UR/tpWBqGfxDUxRBg7WiVXnY5
	 EzYwucgAQtvzIy3iBST1tswTGQuct4wk5BFzxqbCauqehVcLrFQo117OKXg0K+mRUg8Tu
	 mvuvPYTAvNjJrWPi5DKyJv2YB4qS3R1+yXUjClpM2E/8x2mGOeUBTkIYdWtrzwrRd6PWn
	 WDgn1tziq1PDKBbQlHxaQYarp+OtdC2zeJsoAa7FpOc9BrSQ8JXm0KBnwv6GOUkXesg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TnpVVlgr;
	arc=none smtp.remote-ip=209.85.215.226
Received: from mail-pg1-f226.google.com (mail-pg1-f226.google.com [209.85.215.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A15B6606A693
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:18:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A15B6606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TnpVVlgr
Received: by mail-pg1-f226.google.com with SMTP id 41be03b00d2f7-ccca948203aso78967a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:18:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470311; x=1798075111;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fE/3T9tYHBd5Kv8gJwfIkdPXb8UEQlGuGPz8ZXg+fzc=;
        b=km1FRS0IsnaVKbsnpA864JfAGVIfXidjnsEQ0e0gMKHHI6QRNjeFcyQWEbRR91vqA6
         8oCNPeUewgXHqpZHDg/BSMy4+gopmYtlTAB1ROjiiiLcB8ET9RWDNdwzuFVUa2IdfYca
         nTmdpZvx23Wbp0fbbr6PvUf3kjDMB+6kFSOiuLEjpIW1/rzAQ7D6T0VnZvAocD42yB7n
         8SmJIMx6pMoNCPz22+D1DfInuoVj70kO8m1YCEBhBdA3MbfDCbwmWkiuz1UmDHsGccVT
         on3AF33H3M1fKLVNdxz61LZ4/ebNa/uAHmZQOagHkOjeAlh9gJ9FzOcuNe5gMxyFdzZl
         fhfQ==
X-Forwarded-Encrypted: i=1; AL+hErH7sTSbNIGpl8QcxNzcx1iLZZtczYhDi8wp8H5iHXBytfy9mQI48hdPR3ZtRv/r44PHb2pp9+yH50HcUvM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZL75TwjOcS63zDtQe8QS4D4R+XaCRtjKxloKaHc9JCnEfRZv1
	NeK6tuD1hqcHKWDXLo5bm8DXBtHlCZES2J2lSUVrDPflqcX0qXqhHi4XuU1JC8NCMGHT4qjTwtc
	U702rA9o0PURdc2ZCXG2VqOW9p2Xu1EZoR5Cc4ski3Ir0KYyK/VkDTBx+xo2YqDeD5TrWjxJFiQ
	V13s+vP3r/3Q8B8N4+5zPxXs4IhtqB//wFJKsLSfu3KqUaaOP1zzKWMhT782gFjxrFwhHqs7E+m
	mslnm0OX5mH5yuHXfbeuA2N
X-Gm-Gg: AZFdTZdMD8k4E72eApS5E2siBDtX77FPFNvvVyeHx8cIg7P8gsO/Yh9w3dKkw2SwoCO
	TXk+P+HsbsGYpGvb+yM9G1u61kK+JPdaROgs6OD810cKIA1X33z/6RRTK4jXXO0rV3fbUH3pVTH
	BWJBtsEH1BQT6rL5mLZlyq8MQBGDSwUkwp/nSpZ3Z2FwCgBZdkwRNfuR6wugVIiGGDdN94EWO40
	TqwajDCMJnh0eaKNd1q1zb3qF1ZMxN1wgYsBkn5/+Otr9h79VCbeTMUV9vJtEtddEFqBqutoDg3
	WfBrxo13G8O38wx5NkDhkT2Pb5IE0Gy1YYRU9Tu6lQdP4KBgwKzVI0JieWb0NcjPRpEQWEW81F2
	tnsLbk2oqXtJa0ErQ1xYM4FgmVuPwwW5UM4YZTIudTFkTex7HOGvlB7fk75jSrgpPNv1v/Ody9x
	trFu3QYaUIs+/j2z1panct+SoTft7f4uWoLx/t/1pDM51mKtCC
X-Received: by 2002:a17:90b:4490:b0:3a4:ca46:840f with SMTP id 98e67ed59e1d1-3b9701cd593mr58044a91.8.1797470310877;
        Wed, 16 Dec 2026 17:18:30 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b94acc8905sm979235a91.3.2026.12.16.17.18.29
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 17:18:30 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55eaf4e4f92so4038331cf.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:18:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797470309; x=1798075109; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fE/3T9tYHBd5Kv8gJwfIkdPXb8UEQlGuGPz8ZXg+fzc=;
        b=TnpVVlgrD8BoNaTXpVfmdJGivn0XiUYRyhA7iCtbKgJ2GcELQ3aZb6HSHRpVQOrUf7
         Nq0cvEoYrJyC3xzQWsO96BJ6XekalG/7+WsSfSTjL4FxgcrMQ1B9iWRePVdadWZpM867
         zBedyig2wZbpRlxScyV4WQyk9gCP9+b0835Is=
X-Forwarded-Encrypted: i=1; AL+hErFa36W03Tybfvd7/r2hEjFjWkST5VQdj6E2aVSh+XSQWnyah6BYr0F8r8uehymVd7RlCNmUe5q4RZnFXf4=@vger.kernel.org
X-Received: by 2002:a05:622a:4013:b0:55d:3254:6253 with SMTP id d75a77b69052e-56050aa5e35mr1073441cf.42.1797470308569;
        Wed, 16 Dec 2026 17:18:28 -0800 (PST)
X-Received: by 2002:a05:622a:4013:b0:55d:3254:6253 with SMTP id d75a77b69052e-56050aa5e35mr1073071cf.42.1797470308003;
        Wed, 16 Dec 2026 17:18:28 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603dfd8a8dsm33078501cf.2.2026.12.16.17.18.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:18:27 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: stable@vger.kernel.org
Cc: Eric Dumazet <edumazet@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	"David S. Miller" <davem@davemloft.net>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	linux-kernel@vger.kernel.org (open list),
	netdev@vger.kernel.org (open list:NETWORKING [GENERAL])
Subject: [PATCH stable 6.12 3/3] net: get rid of net/core/request_sock.c
Date: Wed, 16 Dec 2026 17:18:17 -0800
Message-ID: <20261217011817.3157695-4-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217011817.3157695-1-florian.fainelli@broadcom.com>
References: <20261217011817.3157695-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Eric Dumazet <edumazet@google.com>

commit 7d2064eb731716f34677fb2627a4a1b5cd1f14ce upstream.

After DCCP removal, this file was not needed any more.

Signed-off-by: Eric Dumazet <edumazet@google.com>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20260204055147.1682705-4-edumazet@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 net/core/Makefile       |  2 +-
 net/core/request_sock.c | 18 ------------------
 2 files changed, 1 insertion(+), 19 deletions(-)
 delete mode 100644 net/core/request_sock.c

diff --git a/net/core/Makefile b/net/core/Makefile
index c3ebbaf9c81e..410a7f703c11 100644
--- a/net/core/Makefile
+++ b/net/core/Makefile
@@ -3,7 +3,7 @@
 # Makefile for the Linux networking core.
 #
 
-obj-y := sock.o request_sock.o skbuff.o datagram.o stream.o scm.o \
+obj-y := sock.o skbuff.o datagram.o stream.o scm.o \
 	 gen_stats.o gen_estimator.o net_namespace.o secure_seq.o \
 	 flow_dissector.o
 
diff --git a/net/core/request_sock.c b/net/core/request_sock.c
deleted file mode 100644
index e6c451e549ce..000000000000
--- a/net/core/request_sock.c
+++ /dev/null
@@ -1,18 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-or-later
-/*
- * NET		Generic infrastructure for Network protocols.
- *
- * Authors:	Arnaldo Carvalho de Melo <acme@conectiva.com.br>
- *
- * 		From code originally in include/net/tcp.h
- */
-
-#include <linux/module.h>
-#include <linux/random.h>
-#include <linux/slab.h>
-#include <linux/string.h>
-#include <linux/tcp.h>
-#include <linux/vmalloc.h>
-
-#include <net/request_sock.h>
-
-- 
2.56.1

