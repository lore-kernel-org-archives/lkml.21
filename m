Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405700;
	b=wMEjg64ZWeWuzbVvoGdOXuTDjAcNIS6z0RTGipDetfhlmV4NpDa0HMFepJneeEXcFyw2
	 JBp9DVD2qkl17AYZOR/EhUUvmi22iZ1pm2MiMk6Dy/hdDcocBjvA1IVafx7uIhpvGYrmS
	 ThnJ9k/ijc2aiUxeUmZXm3A+hwtbIqSCB+0T1DTBVMBYBgvCsmhGEfgrgH7SfNyaYI+sK
	 YvQ2k8GMAIU6ipqFHiNN+KevOIOClWygp0y8qhWP0MMl1/gWBT8yXlH8XzmdlNigezCe6
	 +nZihaLZp3CB+zLSVlRx1rtsWj7I5Qb49ls+hIrt0svPMoN7TyjpftDVOcZTlH0xPjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405700;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fS2v4t3S/+o/vPiD6xVLff//mJ/GKxBqqt11KZo8HVo=;
	b=I2tgV+MyQ+2EivCSBY1WnMcxNgA+qjOf4DQbuQFsfYkHr5JxgWx6TO+ZEebaD2kskaoy
	 yDbwYXQnhiAPJ3j9ZgbIczNVR5n1p8hQMWNy2T2b/emqDDOCYn9jVWlm0Fwx1FzxkEP19
	 xo9McemD9y0rNIMIFVAtzkRVDo7d0O769xIrNCPnPbZrILdka6DxexbhIjjC9AroGSmP2
	 MI1SGplwWz3AWEzKdK5Z+oV9cTEgJk1SsTZZEfQsfJOz7U/7qpAcUxxItXzlEpONFqVuz
	 hwJXQoCvUQ32ayL9t2K/BBNXtUSItJVLw0RqzKAeNCWm+te1SeDjGIEBCcofI9Cm9vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=Q6Uf4UKD;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56459606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:21:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56459606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=Q6Uf4UKD
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 775313F85D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:21:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797405697;
	bh=fS2v4t3S/+o/vPiD6xVLff//mJ/GKxBqqt11KZo8HVo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version;
	b=Q6Uf4UKDAO2sk6ZUzYcRylH4+d/sS/NXoUaNBB5IEFsUmsKfQPbs/e/ArdzfJ+6P3
	 M5SL1H3lQ8Gah3Ku1Dmw1CzJyaS84Lyk9jqIhBb/De2ybgWKK0QaSQZL+GcgE9xuP7
	 ZA2iZCB1QBiZkVel/z4XwAHKKZaygTFH/Yl4gPSnAi8ugGGLjMCVLkKtmdxl0gEDM9
	 48/EUhO1nffQio8to5YUwPt8uuC7BslG0KxujI9ZZxhT58YRqUoCTH+AwEw0TJNyaZ
	 48+h4vIPVoocP9cmeyFU0X2U6FWIQubNZ9ZF47Y1xHWtt3ZlmQSfeZzCVmBppLrx+K
	 7eyS7y6ndyEB0GrnWH8rmSAaawLa2ylIEg8HsakbVmp3MEycR2WBvNnz6+3llRg28s
	 72WsoVZhrhcEWmII+d9ia5QF44UhBZdpIVuE/4YiCYaLnLI/aoPGkexkd9yd5w2FzB
	 gk/oAWiSDoNOXvnr6yXmkEqz4GUPIhRNPcjUqkulkhLaqwZioRqmlKE1KsHFFFesde
	 95QHhoYttNFrOWOLTqTGku29CPYF87wngP7SD5R3CcpfmPad4jXEx4x2CbVXRzZ62G
	 ZRanndfLZ6oJqPkYjhVaFibQ0XfGlk+9sx5vDedEg024u6OhJ5tIQDtu9GlKh1zzCG
	 UUeM5D59BMn6GCOlLqJ6ch0w=
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b44bcdb096so1590693a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:21:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405696; x=1798010496;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fS2v4t3S/+o/vPiD6xVLff//mJ/GKxBqqt11KZo8HVo=;
        b=OEsUoTQghwriJ9nkJtEv/6IniE945vvs8aadl+EPaTCWLp/qaBPz10SmlisvEpsIYt
         1ZTf73I9eYgAaqnKPpNII9o/7aJ4X1DDpzyl2+Fq1Zrgqakp/upuLwOnDuxwLLMAiBPa
         Fp1bmEg52oZbbG7csxnk+6/q1D89PMVuZqOMX2kVdpE/JhpSnYZJ5rDjyZOb8h2omT08
         FbDE2AldSDcdvDKcnREDFtJLMRwUXdlZprxYO4rMbhs3U7P11+O/0rv7UEavJatwvHo8
         96WlzxdqL0E9Hsqb+rfDSoqZbVrGzP+Vb2o7yG0UHIAWUZbmjcn0h2lXp7BC5oSVi5hV
         vKEA==
X-Forwarded-Encrypted: i=1; AL+hErEChjqIGfKudE6FBw0KkT5/eAPxMyWdvCKdDVfIT4EQKprDyuRbGMCIZVrzcfVSx2hOtP1XYqOQdivaWm8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEagQ4Bj9ZSblGb2EFIPkxRvf8OfOiYA7JeCUiShuQMOsU22nm7
	sosJ5LexE+SsjKBZT4QN+ZtrYgEJvjdXzAhiot/aGxtTD5pi9OcDStFFx0HoydUjNDsh4ykc8y2
	T5nfa96RIqTjLwxvnhksaSwYqD8TPChW7DZJr1actkU9BcpV+e1otWSl3S5HZ5AxWxwD5xamUPT
	SBMAZiiQ==
X-Gm-Gg: AZFdTZf9tYCdN26lyKVf0palbOCtd6t0Ib1XAwRY+y+29oiY/ENZsmoArMHjm8wC7rd
	I5g6Un6R2P0jLFA13x4HFwPOI5+3X0WCfS4m4LFft4DItsRqqyYxHJg9Rgi8jThdeK/r9+nz5SG
	T7YGl6+hUdVAcV0EAfv/YVuvf3r0Pw0HfWs1fBFryHWpl6lGZaD2i//M8semFEvRRgeGlox4by8
	6ivUd/A6GLMprdjR5sSKdgaqjlHbw9FjEu9P/zXkEK2WQKHAgPyEgm07U7qTmp5UoEkQNSacKSW
	HqKlrq6muorUvWnP7sF5FRGPUTrJuyKpwR0iguy1Ih7309mlvsvM/5ovnZhKzJECr8r1psYFMdx
	H0vw6YJTUncQqf/YXNa4/GXREwSv5Bof5dB7WtSAYGA3rw87WBX/7bQJNITYwLOBJXPaV6Q==
X-Received: by 2002:a17:90b:398f:b0:3b8:b407:3e2 with SMTP id 98e67ed59e1d1-3b94c9d3383mr1037444a91.56.1797405695985;
        Tue, 15 Dec 2026 23:21:35 -0800 (PST)
X-Received: by 2002:a17:90b:398f:b0:3b8:b407:3e2 with SMTP id 98e67ed59e1d1-3b94c9d3383mr1037414a91.56.1797405695564;
        Tue, 15 Dec 2026 23:21:35 -0800 (PST)
Received: from ZBook.gateway ([123.208.39.53])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a59fe63sm4045020b3a.51.2026.12.15.23.21.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:21:35 -0800 (PST)
From: Changwei Zou <changwei.zou@canonical.com>
To: cminyard@mvista.com
Cc: alexandre.belloni@bootlin.com,
	changwei.zou@canonical.com,
	linux-kernel@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	nmydeen@mvista.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v1] rtc: m41t80: Fix the time written when kickstarting the oscillator
Date: Wed, 16 Dec 2026 18:21:28 +1100
Message-ID: <20261216072128.1787446-1-changwei.zou@canonical.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ayFK6BB9Hbd8AN2u@mail.minyard.net>
References: <ayFK6BB9Hbd8AN2u@mail.minyard.net>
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

Hi Corey,

Thank you for your review.

I have sent v2, which writes the time after the oscillator has been
restarted and OF has been cleared, as you suggested:

https://lore.kernel.org/all/20261216064220.1777049-1-changwei.zou@canonical.com/

Kind regards,
Changwei

