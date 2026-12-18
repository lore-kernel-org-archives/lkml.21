Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797566997;
	b=AFopjEFg4Rmy0Vemsb0PRkystBq9aFY70bVkU6wLbXUHLlPzE7v5Ehc5fFJ8mM8bf+AM
	 qdmsNRpq+Lzlw9FpUc6upcr9a93DE0Hs+moaiAti9aOFYxoZsFdkfj6NoB6ZCSEyn0rsD
	 UtmjjGJZ/OBDc3dh31cZ8b1zrZHOdfvMQHVxDm4bIcbgGjuq4+EXRKAkCirAdEFTFpzst
	 aA5MjoE45gFjObsm86+jbmlV9NyoumZ093mTSx9TunEBwke7gdeyd6nJgnEAiDP9mUw2E
	 9fDU7Pn6Gj3haWeZUGhIEHc+ze4AR8HSJkBGaFrjPkZyjSvePlyfTcZ+Km4hjqZSY5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mSCTXdy8JgLanw2p3gFihjgxmCwLWrPtqhwGj584GLM=;
	b=xb+m2N8hL0Hsa52cDLzwzaIJ/i+wWlfL7qTG36hXmu1VE1aVV50mqk4GzZ+z0N0ZTCTR
	 MylGjzr6uRO+UGo+8pmPkOLc4xbrBwrHngdr0AWv4WPU4/LaILeba9BzyvJdtWDEqIISx
	 ho/rW23rAvdv8UYHQPivB5X+CMgk/3l6FOQjjJJvc4z3vzmI3mqr56qC+Ewe3Jw+1fcH7
	 Io7wh6pjwH/cQdLxha5EBx7sCZmWUdnOaA517xmhHQxZCpLpvlWlvxx1NlsLhgM88qILx
	 McfBjB0K0JS46I+eKeTT4761Q3OiQ66lmbCBQrm6bTh2HqruNS3BZYjw9lbc/71fHNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SenwyUYB;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D1E606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7D1E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SenwyUYB
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-8479f46ecd8so612086a34.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:09:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797566996; x=1798171796; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mSCTXdy8JgLanw2p3gFihjgxmCwLWrPtqhwGj584GLM=;
        b=SenwyUYB9nZBS+YdKGa5+JaG+YTNeGtia6t8aoVR3rj6QG2d16nTFvHeZHtDNNJf1i
         pjsa7wLBZEqeKIuJ+eRlz/Cuzlo2kxYKqa6tZUV/fKeu0I3TU5ZCzgb4XQ/TAPXfwpEL
         m2dk2oMZwQOVwDRjXfRH9wrWz0FF4AiJ6i3IpwjYpLTbBPis86DdBKEnG58CMTA/+tm6
         PyDNXR2eRIMU/vy0FTqOvjVY2nU1U6kb5APXqLhq5N27ypnbg2u3WhuZw5rW093SSsNi
         hZOJp7CCSbN7/MfHO3nS4ewH3QoUuqxaY5ILHZGblh70zzhtwnsg7Egh/s8YcJJiQsU1
         fSJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566996; x=1798171796;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mSCTXdy8JgLanw2p3gFihjgxmCwLWrPtqhwGj584GLM=;
        b=biQ4a8CiXoXCRvnY4NlaO5aNzJJvOF0JNs6TrNe2YGoDw0Xm0WV9R18zbTayJbDnpH
         vPwDesc0ITU60qyApBhD4AJvl5HHqf0DbnHRoxNQZ23+JZxjsL3xdZ1Pl3ejNRg9HcRB
         ks4Zo+lcrrXQroiygEr0YRMZvuXXm6b/Z5wH9ugw4mCtkaeT6XC8XwuDn7yIZxckTKp5
         fI4jBLOuTqkXQ8PnzMzBQuWIGBN3NFmospINAt5KosiHefm7w9JYq/drKdTiCg89IKUF
         M+69ySo7EH4u19nSGUHWJFeulFz4RZorfrX8F4sUO2qav4zaFrLeqoR/Fy2ih1b/fnwA
         ZdDQ==
X-Forwarded-Encrypted: i=1; AL+hErHy1z+m8sDypSv1kKnYhUVTBsypLjOVjFgKckA6/vWpQHTeEkOs0Yu4kKG1Z9csif6+VMtgebcvajgDwzc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGY63AJeYfphEuA6rpXOce6Zh3xdYJNLoJZc+T/ayZ+XXyuunp
	/nLOdGPFdZqkmh2okr1XOpKRKoC7YyBnJM8Tw7oFFhwyWiEZh3lsoaKY
X-Gm-Gg: AZFdTZetMgbPrGLA1B3/vRPtilX8zuNrc7ZmTMfHhc7M3mJk96jYPmGgmcTLSPP4kyJ
	9FRHqCJHSg2ATovPXCfqdv2MdkUL46rWXxtM9ibOSoys9LfIIHO97JNVnybcbhgp+jvPfowPN1h
	SOjHm7MIxnlZwHKxzfaHh3OAiiYhaujaaKsjel0L+II/5ySPhSwTAfB86wxeAnVeTGKCOQI1PF1
	D7poTgOVXjji+JmrjW5CU37x7UZ7MCveQA6uQSXDmOf8rjxsuR9Vv9nZkqMjDzRq2VVjRP5TSAC
	imqwEJbscPNVQU+eNR8tBKmxIkvAkKxlbW32Zhu87MNu5ArEi2dWUE7n5ZNPyFeGNVBWYNNy9uu
	vD8mCYAbWEOR2WXF7D5gS84gZm7/UUcc0Cs+UrG1T72Oh6Qi3pQVpxys5FEfC9RC+bYtUObatNR
	0gEOASLh+C5hLs4cgpgdmC594U27vFWw9XoK6z5Ns2oEhPy5rMTQ5M7pJ9j/oVxvNNfM+6b2GhR
	hAgSyqrRic6WTLu0vN1FPK+zAzWHDb5Db1lGZTH2YRq1zy9UKQ+u8LdxLenBpjin4pqsi5Si1W/
	C+jzgr4UpmuVcb2vOjTC0+NXR2KuqD+Nmw3wtjyGogdgLwqLXTKqIgjNIIaxIvAtkC/eHrCHiIH
	qnoU/UwpO/yGUnZalOogCc9DhohApw7F//C8pZgToY/OvcrTodERaQ9BsAewaw/EohCBgR3fvzE
	gfkORetc3CQht6
X-Received: by 2002:a05:6808:5086:b0:571:76cb:b4d2 with SMTP id 5614622812f47-58272131890mr3023259b6e.38.1797566995981;
        Thu, 17 Dec 2026 20:09:55 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5824b0dedbdsm4781526b6e.13.2026.12.17.20.09.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:09:55 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: kristo@kernel.org,
	sboyd@kernel.org
Cc: bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-omap@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH v2 4/7] clk: ti: omap3: Put the DPLL5 clocks after locking DPLL5
Date: Fri, 18 Dec 2026 04:09:22 +0000
Message-ID: <20261218040941.1617552-5-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218040941.1617552-1-oss.patchbox@gmail.com>
References: <20261218040941.1617552-1-oss.patchbox@gmail.com>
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

omap3_clk_lock_dpll5() looks up dpll5_ck and dpll5_m2_ck with clk_get()
to lock DPLL5 at boot, and never puts them. Each lookup allocates a
consumer handle, so every OMAP3 boot (except 3430 ES1) leaves two of
them behind. Put both clocks once they have been disabled again.

Fixes: 035a61c314eb ("clk: Make clk API return per-user struct clk instances")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clk/ti/clk-3xxx.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/clk/ti/clk-3xxx.c b/drivers/clk/ti/clk-3xxx.c
index 4fddec153f53..c4c94cfc199a 100644
--- a/drivers/clk/ti/clk-3xxx.c
+++ b/drivers/clk/ti/clk-3xxx.c
@@ -295,6 +295,9 @@ void __init omap3_clk_lock_dpll5(void)
 
 	clk_disable_unprepare(dpll5_m2_clk);
 	clk_disable_unprepare(dpll5_clk);
+
+	clk_put(dpll5_m2_clk);
+	clk_put(dpll5_clk);
 }
 
 static int __init omap3xxx_dt_clk_init(int soc_type)
-- 
2.56.1

