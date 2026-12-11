Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979652;
	b=bt7v/DMnIvMHKZyDBUkI70W7SlYq0q9pxZeyrKauCwHLsVKeXQlA+UZZNl2pJaNEmtg7
	 NMYEjzIRLjdQ5EjKtPNLEtoALjFMKXNltp9v7oNi+RyF4iBz0LUvV+WWE0W+5oLP5NF0+
	 EolrSUgZ7zDRnky5jwq3QmlHvgsH24081ivZ1YZ5CRRrxSZcnUuVKAqHj7J3l0R0m/33g
	 hbTCRcOOS5gK3WP5JEBUJzOURBs66Vwrld6C98KaGkvYygIztHsyn5JiNByuh6lNeQpNL
	 kQq7q5Fj4QASyPFvo6wznItmTDl6Z128MF0XkQcBSNhoNGklk1s0WezyhCt5MY63jRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=8jRT4PeczISuaAKptqFRA/B2E0yZbmZu5tIQFk/c5PQ=;
	b=di0IGn/CfU8c3drEnnKwUPf3hFml9dXFAY1GyTyA3HApjMluOPppd3EE/gLeaObhPvmv
	 LzBnXuQhd1Q/j+TNx3HOcPn5Tl2SBrX/3tfsdyB6cMRnZymOf2hJNuWVbIAY/tErVHBJ+
	 HK2jkqStQrfv0xdNqHLV7PHrd4+c4iJAhVRXWjmP2NdzfImPg+4ED1V9ofYnxXopb2Jxw
	 wThKJfeHLo2bnk8J7mN7oINj8akP6ZtemnVBzF7TAEcJe5casc5eE6IrtleMVQ7jmmKn8
	 lAlA3mo0MI0uOxr3IKYMvtZOXqqZZKd3QDEKFd1OPFN93A0OmC7X22VI8XP4KdJWYkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RMqR4INC;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EABDD606A33F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EABDD606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RMqR4INC
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso363777a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796979651; x=1797584451; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8jRT4PeczISuaAKptqFRA/B2E0yZbmZu5tIQFk/c5PQ=;
        b=RMqR4INC14V9Y+ZAYu7C4+UV8wl+rwsHGH0QBN3eAqaxLOLVkvpVTwZy0172eCIbmh
         I8VWJ8nTfaxw/m/fzz3+1BFgm7WFscNoBbk8NItTiB2c7lkYzP1p4h8XQdsNGQojMk/S
         EPM/964JIzDAxx8RWvhemUgKzKTQ6oJ3AZBPYj976G7b28d3pm7ntj6whiQI42dRgNXP
         x0szZK7R5u9QG8YgoAho8ZqT4JWJ69Uiz88trh5e79SCf07Qa9TwCZpvCCOwBWh3wq6d
         1Qr/EwNE0H7ZMRiILh33ggzPUoVvedZ4Ooe2sUTOm7Do4S3YqU8NoEStUqnVKn7cId5z
         CxlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979651; x=1797584451;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8jRT4PeczISuaAKptqFRA/B2E0yZbmZu5tIQFk/c5PQ=;
        b=iqdVFT9N412QwFbpJB1MR6cqHLPhW503NouLnHsS46Ssrj7fkE9uIlz/Y9xaXntz6S
         GUs7k7a30DbVeuQU9pVtA5VT8MTr8CzCVDagBXGA+agYlsgs7uCQKGd9EhMOBt3Q4kOX
         AuokSOATcUXOCvTL+q3AlOfshA8bMSj2qo/EmHFle+wr7VkOCFTkgGUZAS8FdF4CKG1F
         sIeU1qVIZxFL1vmumCKZYxLtZSVLjtIbgTQVivB1XtH4+42+ucXwwTvaSiugn2NGFXlf
         4FbgodIv+1Cm4n/pFZq4aScEskSr04aY29tY/zSuT1BCu8QDwcUbzRGCQo2YaEskJ6LQ
         q1Xw==
X-Forwarded-Encrypted: i=1; AL+hErHw7Y7LDbHZmyPvZ/jWNE0MX3A9fLHIORKELugzgzWNIXwNquZ58f9BeilnSSPNejOXihgN7IPxrz5TtK4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdq2DVFkRf/eL+TL8NC2kDCUHE+0uOlWJcItY2rDwo4ePRx8TL
	HepL6oehwiWPp/9dB/BbqmF3QnFXMotqirSHDT0/dxOboOL1T/Aq3i7v
X-Gm-Gg: AZFdTZdrigLBJKdKxs2s3kVFSw6aov6073D4OLT0DwhZZoBkJZPvlYd/ma0wLM0DNdL
	FwuFG5MMkGFDJkipclFcSTmIwvZUTSYLiMwjQkYo4roDCCpd/cKSYyMM76886TSry1/t1Ittiwp
	0sJfo8MCsmxWah0yeu3bP5La+Feb6iIV/97rzpgQav49KUtwOmFuXS4Qcx/cy6jbU+B98wdVlXC
	dvz85JyCeSw+W1C/b57H8G+Z7hnTPF0Bfu4GlqoSkQw5T7i6OOGSS6GirEQqtP5BxmjHMgltagd
	aQc4xmUYLfyfog6SnohSuIZwzuPeONsUCMRLhXt78P7DcNpCJgOBlCe9VEQIJNDNrdbw1s1A7xR
	n1wu2TRf9mYABF+pAULGOQHY19rzNFA/tw/si9X7sI0+KEEViQCs9xMo7UoerLZ1h4UbotWMdsx
	uiOt0gN95RLSJFWfJadqGysiNCdm9Wtb2IiHtglKM/7q9suJ5mbR4jt0pu3IRT/XAtcDAdfprwm
	odu0WaVUgP2Np1yxF7/WYgZLiavNQ30+pdtJwtLAeflh59QwSdR3YP7mVm7+j4gV1HoXIwGtab9
	jhSMSF9GERaqdTTE2uk83kE=
X-Received: by 2002:a17:90b:164d:b0:3b5:460d:eb80 with SMTP id 98e67ed59e1d1-3b8ba41fd10mr1672266a91.5.1796979651304;
        Fri, 11 Dec 2026 01:00:51 -0800 (PST)
Received: from surface-pro-9 ([1.232.94.44])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0024c1sm2535668a91.3.2026.12.11.01.00.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:00:50 -0800 (PST)
From: Joonhoe Kim <26rote@gmail.com>
To: Robert Ijtsma <robertijtsma@gmail.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans de Goede <hansg@kernel.org>,
	Sergey Lebedev <lsa.uz@pm.me>,
	George Neacsu <geocausa@gmail.com>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] media: i2c: ov13858: clamp minimum analogue and digital gain to 1x
Date: Fri, 11 Dec 2026 18:00:43 +0900
Message-ID: <20261211090045.12694-1-26rote@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207-ov13858-min-gain-v2-1-ca4c3bf897f2@gmail.com>
References: <20261207-ov13858-min-gain-v2-1-ca4c3bf897f2@gmail.com>
Content-Type: text/plain; charset="utf-8"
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

Hi Robert,

On a Surface Pro 9 with next-20261210, both minimums are 0 without this
patch, and a digital gain of 0 gives black frames. An analogue gain of 0
gives the same brightness as 128. With the patch, setting both to 0 gives
128 and 1024, and the frames are fine.

Tested-by: Joonhoe Kim <26rote@gmail.com> # Surface Pro 9

Claude Code ran the tests and helped write this mail.

Thanks,
Joonhoe
