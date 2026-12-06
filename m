Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590881;
	b=nI/FpBAsSKsdUSMDTFMqfDnC6l9G7mqv0vkM1JuJe3oUrYMxuXRXgnBZ+OK76REW0EEX
	 RSOazx84POmeDkySF0ac6T5JBopJbcyDo16ginCG2Jva/m7OuQRCIhhtkxC70GQHEwDl1
	 vPkU8JANt5ZYoqdqe2mMZBmKn69Aa1t0BFTUrJfVcEqAxULGTdbEjkVHL7d0ko+NYEFIX
	 aMEZAF0DxWo5EaT92ssjlGclTun/fywskNWvMDmsA8jZxAikT+jw8UTAXW7eafQSt0wJC
	 u+h5h3EdQHGUE3X4oiGQmFy6bJ8DkE4m8yUmZ8hVoTiMOa7AJo/uycr8ErxFIjOv4Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bYil0Xojo487B8VJ7Q1rg92BGOsDSwaMygywphcCino=;
	b=2+99RWYjJE/oozyVogLtLd79tKxmveMxegSCteD1XHj1hHT3mlR6WfjJh4PLLST+9LN5
	 /aP9F0bdH+QWeplUG65CWf01fvGQ4vgDvBdhaU6aYf1/QKsdA6TG76pnmy7yKqvzR9h4N
	 vNpOBezTJp+xcMBHTLOlaKO/bUZxK4Q/tmW0dA0ESfm4Zaov+R0iZksgn7Y5zWba34c3o
	 F/tsA5dVkCqT85fQ2pqbyXCG5vcaRSKGl0qKwA1I4VjeHtYrhdZ8eg4/9k6h6Q2cgiWE0
	 lsLotwdWV6u6+fzAf/uI2FWslOOKDr4QukccKBsDvcCVfRog97qEDErLLMPiV+fxouw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=uYl3RxcC;
	arc=none smtp.remote-ip=209.85.214.225
Received: from mail-pl1-f225.google.com (mail-pl1-f225.google.com [209.85.214.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F197606A332
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 21:01:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F197606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=uYl3RxcC
Received: by mail-pl1-f225.google.com with SMTP id d9443c01a7336-2f03f3631b2so16485135ad.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 13:01:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796590881; x=1797195681; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bYil0Xojo487B8VJ7Q1rg92BGOsDSwaMygywphcCino=;
        b=uYl3RxcCQXBbyEb1XluWn/QEXFdOlfzhW0SsFnLqUQYAUdatTjD0gnxsy5at4MKwLB
         MA2plLu0JHD87LfakH6U0badOzYgsk6sBx6RIFZaSi1t7I+kgscq95SmOAsnczoOoz6e
         qRvkXIrz39Mq5TdX8aFlCdmNT5Z9kXpKHuomlzhYWDWikaLfLlrhypo/YCR0JnDVqBvT
         U2qm6ZWT28LO7MtZfV87jEJkQdUJfghAVlODRCOLaTXPZIUJQTqkIqH3NWkRTRJ+NxWZ
         MgQ1YI4UYbqclQpQYWJXCj0TLCXxB+EcXYPDnbPHqxcnfxvC4TjfWBbPei23S/wQUx/9
         Tq2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590881; x=1797195681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bYil0Xojo487B8VJ7Q1rg92BGOsDSwaMygywphcCino=;
        b=p+B91CF7qmBS6ZFfrbO5ExWxEPMTMzmhlneqbpzkfYNkVR8Rx9OOlIQRmc/QaybEKZ
         ZKXR46t43WF0NHWwPcrRB05PkvueGI35KWxMrwhM+nnbkpTnlXX7iG5bpTzSskE+JtfP
         5X2tRMCvWjP+EleHmCyr/Eg6ieiwnsLBxw0u3qa0619hHbrcS2lCfoYXLRS8kwwKqEXj
         YyOCfYpyeSzWsCqx4Ks2jKfNxy0Z1SbkrZwqvmWN/d64EmDcf2IQ5WQ0W+M4jBozGX1w
         P5eDADoXFTyCYnpoQFGnYkzyH1CzeMNlUODr36R8fMlFVL+ZrZczN214UGtu1djgfjrE
         jbUw==
X-Forwarded-Encrypted: i=1; AL+hErEFix4+CFbvO9nwU9cJM61XSS6qZmx3wfdIOxGPdyj0Xqq1L4qAV0XhpkFIZ0BT5lgJhq82n4bdJWxeFAQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOExP1+jP3BQsM00aRIeMy+sOiC1zUDfEAT01oYJGeTQjv+yHQ
	MFJsf1ot1zL3XjC8wG+qNSb75gfVWQIiqJntP3Zg9EZ2NiyUMqT0wRP5+YethQW2nxKK9BcdQwg
	Tg32Rr3WDZgcGGMqbQNbG90Y/GYDsmSAaPlau
X-Gm-Gg: AZFdTZc45dDepxdz9SXOzNbGBAxjGCihhM2xjDdhbrMqy75Lm0yoiLHcCfqgAKM1f4U
	Yx+01nar5zZTa0TLusBj5Ry7Wsrb+nS8iLBIeZ/yUab/FPH0E/lvCUyundPRPDdYZiN2lsQukSa
	QDGsxA/GbwPLJ+YXEM7SUy2rj72Hcc2O98Xw4Ci2K0Ry//I5lSzXyj6FfYIuBkzQuuAp3BZDfwP
	Vt8PQQrjhCRBqSB3q/y2HIFKjbcjJGnKHlHdN8bjPxnceed6+0aRvUTzemFWBiKoNwPLYj1QKpQ
	pEQrgojoD4bm4j7m4XOooB11xyZsTKPyJamU1zhoOt/NlbUdBA5jOhtpxqyvUlXOdR4bMXOdN0s
	w9ntjooqC+1Eb2HRLCCFLBsZQIZJNLuafCJr+2rk=
X-Received: by 2002:a17:90b:274b:b0:3b4:d22:85fa with SMTP id 98e67ed59e1d1-3b5e0600e4dmr6984807a91.14.1796590880723;
        Sun, 06 Dec 2026 13:01:20 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c72ff2b4sm8237295a91.0.2026.12.06.13.01.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:01:20 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id DA9BA3417A7;
	Sun,  6 Dec 2026 13:00:48 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: leon@kernel.org
Cc: jgg@ziepe.ca,
	bharat@chelsio.com,
	dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	slingappa@everpuredata.com,
	rpatil@everpuredata.com,
	linux-rdma@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/3] selftests: fib_nexthops: Check the IPv6 multipath source address
Date: Sun,  6 Dec 2026 21:00:48 +0000
Message-ID: <20261206210048.1022579-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-250816@kernel.org>
References: <sashiko-outbox-250816@kernel.org>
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

> Setting rc=$ksft_skip and breaking out of the loop so execution reaches
> log_test() would record the skip and still run the remaining subtest.

Will change to breaking with `rc=$ksft_skip` in v3.
