Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360927;
	b=2wiIZR7e9YQHCKpwH6I35vxoZDEiTzm+IRUZUlp6eppe2lS57m387QXAIR4ceSWhscFX
	 lYnb5qprL4dLjKouXQvV37u7T1ZEADU2N4oasifNggAXpc4WyYAXQUL9bHPQPlJ+NPefc
	 CzmLN8OQbUBM/xetSzcMUpP2eZECCHodSVjhzpfVsqEG2eZT3Ip/zrfwSEu1kaA1760wO
	 3QRn36NVmh83DklFvwu4Wpi9AlM+t8uN5q4ic3xxCUY5NZ3dttapeFoHxDtAacZWMGrMq
	 dJn3GLJaLBKfZCGWXJmIOrVADQsvadx70Nim91xBQIOIeHENUadMbjm+LyMGiH4qyZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q3VR/klpwhE4CcvkpTnMJ9H7vCk8WZJ/yXHwuUWWBIs=;
	b=JTGybHOpZo6wf0wi4EIaEvWIAdqUyAWiyzJfhNEOMbAUOzV/X1J7FpIpzAiXvfb4Hnkb
	 c8a4ohXF5/sCsq+bOLdU1T93HWQuwJQ5wFaa+LSMuJ2wOVOsxD8USbkuSUUlHKMTj7hUq
	 mS3UejuFoNC34Wk856992zNMMCefH2I24CSoy8BZlnB3UTz4AEJvx3geWsVaQk5R3xDQ3
	 CHkpEjVFJvqjR7JgNGFYkPzEz5/kgmeXSAKq9AqXwVswrPfeoQeZ0u/ShsCf85k5Qv0HE
	 kEDE6pQSf4k3+173vBJV/A8+Om3skgPTgEgYpWoaK0IRb2p2WyGP33m02TqFcNrb2GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g7NQqnbt;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E4EE606A32D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E4EE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g7NQqnbt
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso586838a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:55:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797360926; x=1797965726; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q3VR/klpwhE4CcvkpTnMJ9H7vCk8WZJ/yXHwuUWWBIs=;
        b=g7NQqnbtADvQ8Bn4eSmq1roaPp66A4v4mdEzd64O+Gm7e52ApuHlPLh8u6N5NFKx2p
         qyQ5bdxVBOGtsc0JFzTgwGxEkknmXMljihbY8Xs1mry4pGHTB8+o0sqom3hvs7pAGY4q
         7K4lWMcwMz+/kvH63+btf0cJ21fURfFBTp1N6nKifYJxq2Pq2Fv9nYAWXepSYX/smO6k
         BawC+IVVk17jT/jUd6X2M7fPG5c3ZB/rg3+nmh5bm+9xU643fjrSF00Ij5kgYdzNSlC6
         zpMtUC2/REPxM5lWpVR7jifs+SylG7ZOacQRH4Mn18lDbfJfP/guAX+bpUlmgC7uQLZf
         SCfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360926; x=1797965726;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q3VR/klpwhE4CcvkpTnMJ9H7vCk8WZJ/yXHwuUWWBIs=;
        b=G+qn2aKiQzXeuDRT8CXK7aj3fUBYxoJlDmn1AI30w9f/F21TbFnzFtV38iNU6336pb
         +WipaeF5dZwSjv5ow9vCQwof6ce6QYf84di/XLQKxcDkf+tsLsV6B5jdkGQ4WChjUbZG
         Xj7PpJFxyec1Eb5xOZTbEQR1OWG2pqZz+q7lLJD0gfCzLNsWPOMfGC2izq/xMrHBXX2f
         W9Vg0mNjpsxki2Cj1J2HAhNlFXm7ibEzZGvy8chlrOcjPk5XqIfY29FDdttAlma43+aL
         3V6WaAIhEHiFM77NRLcNDRALL/xGpTmG73ilEddLrKlJ58WLjShjOv98WK9iWmI2qR7k
         INWA==
X-Forwarded-Encrypted: i=1; AL+hErG5ouUYYA9JKJhRu6vZwg+1ZRZHYUePxnpyAFm6ldKFtsslgUJOhty7Xi3hmrm0VLUCRxljfwb4ZxGuEUg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmkQle4+G7SPkWKZIcaKYgRPpLk/5QN66zRBSDKhmI3lE4azmw
	/l1SX+f8AKih+VZuoSz3z7ShhPRjTWCqxS/B1nZ30FCiRLeCgZ9ewutMslzgkRkM
X-Gm-Gg: AZFdTZfV3mlzYNsbSehgUvpwzbz6cprG9jgfFnBiM+DRo2qx8Oazs3ewAS3QUOGhLSe
	i6B+mcssAPyQ962kNTcsbwRBB8NvEDsfeJw+JwXipDEc6MQQYVRx4RGrRJbWH0kj40ALwT3MYH1
	2RtFuDrMUlL78TJSLCnDyLzViEvoQxjDMuZcZIO2kRjGjFa5NqY9Met84z0Pn97cgAe2h8fZ1Uq
	ILbnHVKWB5WL0bD4p9oGtNRwKQPuD5v3MfH1B+maZBmRaOGaxwnj+T/7LpeR3bSPP8HWuTh7rNP
	R2FjLTXYWtCOTBuiXPqxaOsBjFar13li/Tsl2Y9N2Of7BqTfya5EBGdLDREsxx0AmQqMWIyaMMD
	Nl+Q1bKxmF3S4CYk9zQATAtQKIgFCW9RPhcgqt/keJqQ04Nk8wqEcmF3RTaDIUHUUHUV4mm6LbW
	kwAnwXnDkSiuvY10xeLr06fjAOt4RFVk9fN0AbcfH3pChfFcQwp+adUxa+G7Z2Nr3fd9NlDaKKN
	YPaouR2p2kaAXr+FLwtycxg04gXNTk7P7PCGPfMT9ELX3QFp85+QF/23jLMtlFDUQLzAtBhRxdh
	JAhRZ+8lR4QF0EOjJ830r3nh81sWEZbdMj8Xu/j7a3gIUrCeLsTveXIweNdEvzN62kadkQlxwCy
	phyOzwMjc9l3i2m4uc1fOwxYrQ6w=
X-Received: by 2002:a17:90b:3948:b0:3a8:a1f6:3b32 with SMTP id 98e67ed59e1d1-3b94607e48cmr339015a91.38.1797360926338;
        Tue, 15 Dec 2026 10:55:26 -0800 (PST)
Received: from Inspiron-14-5420.. ([2402:e280:21c6:671:d2:60ce:e9d8:8ac8])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c3a3sm2874556b3a.5.2026.12.15.10.55.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:55:26 -0800 (PST)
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
Subject: [PATCH net-next v12 3/4] net/sched: pie: correct tc_pie_xstats field documentation
Date: Wed, 16 Dec 2026 00:24:33 +0530
Message-Id: <20261215185434.389210-4-hemendranaik@gmail.com>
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

The comments describing struct tc_pie_xstats do not match the values
exported by the kernel.

Update the delay field comment to microseconds (PSCHED_TICKS2NS() /
NSEC_PER_USEC). Update avg_dq_rate to bytes/second (avg_dq_rate *
PSCHED_TICKS_PER_SEC >> PIE_SCALE).

Documentation-only; no UAPI layout or runtime change. Touch
include/uapi/linux/pkt_sched.h only

Signed-off-by: Hemendra M. Naik <hemendranaik@gmail.com>
Signed-off-by: Vishal Kamath <vishy0777@gmail.com>
Signed-off-by: Mohit P. Tahiliani <tahiliani@nitk.edu.in>
---
 include/uapi/linux/pkt_sched.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/uapi/linux/pkt_sched.h b/include/uapi/linux/pkt_sched.h
index 257c78013e12..1705f8ed7eb2 100644
--- a/include/uapi/linux/pkt_sched.h
+++ b/include/uapi/linux/pkt_sched.h
@@ -920,9 +920,9 @@ enum {
 
 struct tc_pie_xstats {
 	__u64 prob;			/* current probability */
-	__u32 delay;			/* current delay in ms */
+	__u32 delay;			/* current delay in microseconds */
 	__u32 avg_dq_rate;		/* current average dq_rate in
-					 * bits/pie_time
+					 * bytes/second
 					 */
 	__u32 dq_rate_estimating;	/* is avg_dq_rate being calculated? */
 	__u32 packets_in;		/* total number of packets enqueued */
-- 
2.34.1

