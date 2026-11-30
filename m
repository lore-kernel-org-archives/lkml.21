Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056033;
	b=1gNBoDSEwJivB95n5bi+EA/v1UqPW2++fvy3DMmDa4/agFozTNUfpf5WgmfjEUnfPvl7
	 lb7DyLfGSe73mzr3wZhnk5aQIRjPWgt7WNAzV1oqc4OGhuo5cq1djzo0ZvH/CgDHLgUvF
	 sVN+wGxR/qyRpY8OFYg9QDCcKOUz5cujR5X8fLs7sZJy9fm7Bqfr5W2q7b9VFT+gR2Iop
	 2qN9Ipo4ZoT3QKWs7/ljiyVLJiMHmegm+bipGtWgkMThCDmGvXNfW5A6wFBFOsVQ+JENO
	 hTpem/cvn/Gnsf5kIjmxx3kTnMYtaq1/azdrpXyN+nDF823fZDdNeVXX5rGvQoJVl0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9n9xW+OUl6Vplkd2T5WbzFUPf9QPwP4jREz2h1xomgo=;
	b=vI6NGb6FMIQGfP1Ko94DBdlqsoRzMScBVByYg6kRzB9+lj0M3PZHuU38L9zaSYKx/BxN
	 Ig9I3xH/PN6b/QhCtyJwVQF3ZgED0hdr7bCZqLhlesiYq8ynF5YAcuMX+rFrJcgFsZk1F
	 tbd+0pGXx4od8pRRzc5Be2so3l01PFNWmB6oCEXQvzfKKGjy7AJyqcXgccY0DP9NewOJH
	 eehTWpqAAqfUp3XaWiG50hT9bmKXP7foLZI1hyaAgJ5mU2Gzg8JPj3bJnFBm8I+zk6Qux
	 cdIXftB+0mIa5+ZRKK33ceM+s2R/7IK6KeBRijYHIEIMjxbslesTYrg/gmQv5aUboYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XgUA9ug+;
	arc=none smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41577606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41577606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XgUA9ug+
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3ab4354db11so105504221fa.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056031; x=1796660831; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9n9xW+OUl6Vplkd2T5WbzFUPf9QPwP4jREz2h1xomgo=;
        b=XgUA9ug+Oebn1BWTwrJKf/t1tAD+C97yIUEIMKB9LPV5iGvwnbSdSLmyMAa4QoSsr8
         TJv9VuHWdGuAft5rl3S+aZ7EJRlSYuNbmtjKBTcGQyZ16/zsMnNvhML0EQ2/28iK3Cdb
         KGe/iK2A6SXQETWtNvOYlL5GRH9dgIPhg9BL12krGQ34RlTbg8cYaXfT29Exqrtc5Aj+
         XH3IDdlTX9ZRZ1F68KrulI+jWKVB8K8RaFOp5XMtfXQs1F/vpvw2RuHanw9oKQXrwzb7
         qWnKk7Hp38QUJDDyt3xu2AbGzUNJ1or4SUMhh5Rq40sIROhOsLzkO7zyDhjHJHFUZ10c
         yymg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056031; x=1796660831;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9n9xW+OUl6Vplkd2T5WbzFUPf9QPwP4jREz2h1xomgo=;
        b=oRKpEfwYtofMVFbwOBqmZXwVBIp3IX5OALVVokK30t4OXI33gYO9dE4hWIDNGBsFxa
         UAkeYdZdZm6p2P7xpAI1DeiLtBcDVgh/eXpnJHYlcnTqGjpjTltcZpXA0p8k5c+JeUC9
         xBD0cLvIjnvUqAQmoWpedXJtlYLePHGN8lJX9J8u1R5bSCDZjImqBp6rOUN8azyOBSZy
         SmwpJVCV+JdxKTQ1BxSzSsqThHQ2oWjbNcKLRbDFgg4s91SOQwvroKsL9dSjlsuGrRn+
         1T8UqMePjxe/7rte1qQyt7mU5FTfsFLxmCITGS3pB9ujJOqHjdAzbc9E5UHP7d+2z+Ed
         nvFw==
X-Forwarded-Encrypted: i=1; AL+hErFvazbggljwV2XMcaFY+vaqEiY5498laXP2x204bSye5bMmuNH/w4NnpWxABxgsUIAHUDBd1ixUPkGiJh0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qqrSB4JFKZGScTEZTASN1Q7eDekPCI8oqo3BO3WyDyhr5SjCe
	8S6jbJqhT54DhSJKLgHIgbAz5jZ9mwmEdIvkGUgjgs97dWOIzg0leYwN
X-Gm-Gg: AZFdTZdwO3y+MAR0JOm0Gbkf+/GFKximhahL7DI6jiEztRDunE9+Xq68YQ+Gzx7GLki
	pPUT3AIpZM+fGy9gEH0Kq+oljmgQJG+HNRE3hXHx0yuL6+m+a+A8aNwRPVy8gN3YRbbbYmHJvZa
	TgvfFfx3Qgc3wnLQvImKpwhtYI3RI2AwkaPdxTcB4CBvYu+mqhmEtwiarKQEAZL5CHl/P8lv0Cs
	aLXQzg3wkKTbzxL/7/meeE0UYCeet8/RWqBEdgmOedYkTnID5UhUfhTDxvn2vnHFax53wstCdcl
	Z0pBcssfEMHfxvoeuqaqxLCzYTzlNhkUANem7EUIOhb8hZ65clZ2GPC257H8lFZOb3ASuJCsIAf
	19uBErTbPhtgeRMiu4+U0fLjCFJb5RD36SXw3d6Xg3aSn9DySrSj9cHdkXnyNRvJN0uZdc8JM2F
	xUHIBIc5jFv/HA/ek2XxwCO3/QpYcws71UrGJEkes08aaDUStkWmYo812RwZdAsi6WKZ8TpxzJN
	ZWIU7iLszUOZPPvy3mOf/xbH8tXDM6ovl0ksTNmhgbN6FTa5hpXOsxC7h/vhG6bszM+ViPmu2QP
	7rzcynW8c5qR3EK+d6qC6wm0dTEaDgzy0hyi3kB2zsa89svvKhtZsIEfgQ0CsZq44lXRcU5ispF
	EAGTOeAlYGZlUSB0TTj4uCnrvr4U/LC9Smq6fQzTiJBUq5SIQ6Y1zjX3Ha1zj2A+rXhpXxGiwft
	PQin1jSyos6D/opG6RiqRW1Kc4regsv18=
X-Received: by 2002:a05:651c:a1ab:b0:3ab:2a19:8624 with SMTP id 38308e7fff4ca-3ae7f9b1f9emr83820031fa.5.1796056031334;
        Mon, 30 Nov 2026 08:27:11 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae8050fdeasm90175201fa.15.2026.11.30.08.27.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:27:11 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
	Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
	Casey Connolly <casey@connolly.tech>,
	linux-arm-msm@vger.kernel.org,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm PMI8998 haptics driver
Date: Mon, 30 Nov 2026 18:26:56 +0200
Message-ID: <20261130162656.1178045-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130161634.1162156-1-gabin278@gmail.com>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz> <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz> <20261130152157.1120287-1-gabin278@gmail.com> <527f2976-fdd2-41bd-8fa1-f6f155520d51@ixit.cz> <20261130161634.1162156-1-gabin278@gmail.com>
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

Same on a second PM660 (Xiaomi Mi 9 SE, stock Android kernel). The
vendor driver sets this register to 1 (800 mA). Writing 2 reads back
0, writing 3 reads back 1.
