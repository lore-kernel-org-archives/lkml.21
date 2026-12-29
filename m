Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798550047;
	b=5Rhch+zq+ZJI4yI9Gb96tvStiVmuVB5UnKBNfUmMnRgdwl9zxYzwKyF0hxnZ+tYtRJvi
	 eu4/d037h7OnBk9Q5i5tR+7W1VtU0/dy2EF3qhZpzVUtjQZyXAJGOiIN8YuJ7EaU1Nt87
	 eoVplTSDWqjwAWBLjVm5pkJuqA/1pmBLAxaSOLT9NPKf7nU4AXP5ejvK8hbLStyNUH4tB
	 uLQk2D289ofmJv0BDDBc8cv9YRtBVAEGR0rC84JsC2+5CdR6GR2qm9IOcrGTZXPkG/7eZ
	 vhXLphvll8j8qDUwyYrMYQJNWyT3NeElnGa9IBrgvjTbWCM6s4PaauYuNjmdixQhNpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798550047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vP1ti1PB6QcPn5izerSn8C7f68DG9yHp1CH6zqn28+c=;
	b=e4ptdrrwznqADX2ravYwUA1DQkBPkNv6tdiGwd5n8FZYtTbFFaxbyAw8bLT4aAJEKsmC
	 7OdKK6KGd7/eiV7K66S83AfnaV5wFhMKRtd1ZJzQIc6n0X8VxcXJUrG3xwGEpiESpIII8
	 sOsmkqCa41R8ZjylsbuErEIef9GPDk+E20jhvmMY/I5nDct3XfBiUAYFJZjeheuTNknkL
	 J8+FvC8KUYkCA0fi4S+Hibko0oMey3fZGJWwrmXNNhan8O8oxIeXhVStTHhw3Eh66sIhL
	 Ix6bdPhKgKf8k2Vji9FUDl/1NpGwc63v9tYlMW1m3ajx7A6qCa1wbnnn1XiEitvqS2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WTq1JYSc;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39A27606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 13:14:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39A27606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WTq1JYSc
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f72cbf9d45so42821735ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 05:14:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798550046; x=1799154846; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vP1ti1PB6QcPn5izerSn8C7f68DG9yHp1CH6zqn28+c=;
        b=WTq1JYScIG4BajL5CHPZsuS1lYO4PTPM9i7FefS1/rJ/1KVl/mPBbOlsspSL7LCmIV
         d/4seBlgvLj7P8psNDweoDiQ7tNsXUo4QMkTN06RfXsAKrK+b3WEyT1fSh6nfvF9HDAQ
         SIIrcThcvivFCR/ohmUHwVV0LEXpIrToKTLyAxsb+i3Ht9IVZ1yzE3D4cDxZMwvEWZqP
         ptohG54OxQNRH3i7gvBLyTcvnkx8aJqL9DVvx5zCPD6ZOyLXQOMYvWAEHQPArfYQwmBN
         Dga7Ppe6VxsVi3KdEymitDhKlRfulJHpCmy/gvkfKbboT5byLyVoLHsVPWZr9mPyOIpb
         EElg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798550046; x=1799154846;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vP1ti1PB6QcPn5izerSn8C7f68DG9yHp1CH6zqn28+c=;
        b=MuLRRfbkwqGFeF1pIEgVsv9n3ZhqGF+lgiqoaT5zluoobtOxNsOs7LbPNghdx4AGmw
         xWft8fm7uBsMVO4//c71d31/D3exzadzbGHn/g0Ti7adjoyHUn2yGyUZedbjmCFi0SGR
         wjvgRG8KaO47YAcxHTYiK1Tw4sbvi+ZhOgZWfj+9CBsfhTMG3Zco8Tf5K4wbB+YmSp1G
         yUt+A9wvvPMAsrm9wTJfSBPfP/7fuVPHeTdjQHtf2X19QzOovUsyFTO7qrkLru1SBU+v
         jRPYXDtRWC11dZOagz4RvCLQ9nSWrc14EOR/WRLrfMMIxTEKC55W4IiW9s7K79Ojk62W
         TdxQ==
X-Forwarded-Encrypted: i=1; AL+hErGIUWppFVw4h/kvgwNDOtH1DeboGuGbyN0Ln4OQR8y7yow20Q9h4ZLcXZS6ocn6MqZXG8Mxt4uWxTgj48c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdJudAjYLpQ6q+b0oQbq9ZjQ/wcm4Ml9dCDgLHIaSAejqLk2KK
	EvIU8giObNFG1/7MjAtZFAiJBV0wPD9B+CdRpDrcdytePHlCxfCp+cfl
X-Gm-Gg: AZFdTZeldbi/GxnU8EeaksH78McRlClZT719vOFBLgeMcikDqnUTImuU5QWB6DLlHcz
	4+ty161xVGP7n8JorGNMtPuKDTo7ZIihs2/61kuXlgkg0l5zAazRgWW9yQ6IILMFYV2Ecg3mB2x
	P4myGOxEahMURgtWNHe+fpLOrlcWN/Xj7IbHnkOF/k4WbSU5JxThaKMU8OrVTnOeAayDwEca6Bm
	dyuxhMR9VDJz4+qL6pS/DM9JpHQc2kInlME8s+yA1bcMEOGYtRqiC5tTlb38FQCyt+LO4as/OY8
	ISrumrW11mQFHyG1WlFJydlP3d0CcFigV773yoMPu/1p3gjKJxfcigVckTnYV3FtbbxOLrah/BD
	lTs+91zmM+Bi15Mw6F88xDudc32w4ZzzYnMBKC9/Vuv1ckEV8O0ea5nv7khih8tlt+h7rkbazzT
	13CV3vs4N59K3W2iCcQ/YOn2BYv7bTAIa9o36QlcWhmY35dzTkcpP1zittYi9saDc7P8uBA3fGR
	W+WQEylestv1ZaHiZgkDMrUA85l6Iq2BckZCXjWG4wrD+lcC684y9SriPjlMsJcyKEduVrQvD3u
	qfCITyh5r6QE/ZMtsqI2FzUpMPdZZZdu1SgRfxnz6pbxMkZXBnsKfvjl+s858b1sRmvu7cBydWm
	CXPANUwNXFdZs5582UnUs0jp4m/Raobv9F5lwrhHNfVtjn1/+8xQPLAZ4d9+685BiQJWfMk0v1G
	scaNIdRouh0EhSr+iM+edlM7jcNO7lReO8X6U=
X-Received: by 2002:a17:902:ce8d:b0:2f7:31f2:4815 with SMTP id d9443c01a7336-2f772159a1dmr178338025ad.51.1798550046296;
        Tue, 29 Dec 2026 05:14:06 -0800 (PST)
Received: from spider.bream-herring.ts.net ([103.6.151.236])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm209083585ad.19.2026.12.29.05.14.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:14:05 -0800 (PST)
From: Matthias Goergens <matthias.goergens@gmail.com>
To: baohua@kernel.org,
	chris@chrisdown.name
Cc: akpm@linux-foundation.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	david@kernel.org,
	ljs@kernel.org,
	riel@surriel.com,
	liam@infradead.org,
	vbabka@kernel.org,
	harry@kernel.org,
	lance.yang@linux.dev,
	hannes@cmpxchg.org,
	mhocko@kernel.org,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	kasong@tencent.com,
	axelrasmussen@google.com,
	baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,
	minchan@kernel.org,
	oleksandr@natalenko.name,
	bgeffon@google.com,
	steven@liquorix.net,
	suleiman@google.com,
	yuzhao@google.com
Subject: Re: [PATCH 3/3] mm/mglru: wait for a memcg that is changing its generation
Date: Tue, 29 Dec 2026 21:13:57 +0800
Message-ID: <20261229131357.540658-1-matthias.goergens@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229115703.295309-1-matthias.goergens@gmail.com>
References: <20261227122107.169580-1-matthias.goergens@gmail.com> <20261227122107.169580-4-matthias.goergens@gmail.com> <CAGsJ_4wh-n6Yx=wYu5zHZWp3YwiYV1sQsSOoNpd64-fHOz0Mhw@mail.gmail.com> <20261229115703.295309-1-matthias.goergens@gmail.com>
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

Hi Barry, hi Chris,

On Tue, 29 Dec 2026, Matthias Goergens wrote:
> I'd rather
> change patch 3 to what Barry suggested than keep it as it is.

I have to take that back. On its own, Barry's idea doesn't fix the problem
that patch 3 is for. I'd like to do both.

lru_gen_rotate_memcg() takes the memcg off one list before it adds it to the
other. If the vCPU gets preempted in between, the memcg is in neither
generation, so walking the young one doesn't find it either. My test of
Chris's case didn't show that, because it had no delay there.

I now added a delay of 10 ms at that point, in every fourth move, in an
emulated guest with 4 vCPUs and only the root memcg. Guests that panicked
within a minute:

  without patch 3                  4 of 4
  only walk the young generation   8 of 8
  my patch 3                       0 of 4
  my patch 3 and the young one     0 of 4
  the version below                0 of 6

This is what I have in mind for v2, at the end of shrink_many(), where seq
and reclaimed are memcg_lru.seq and sc->nr_reclaimed from its start:

	if (!retried && sc->nr_reclaimed == reclaimed) {
		retried = true;
		if (!found) {
			spin_lock_irq(&pgdat->memcg_lru.lock);
			spin_unlock_irq(&pgdat->memcg_lru.lock);
		}
		gen = get_memcg_gen(seq + 1);
		goto restart;
	}

If the first walk reclaimed nothing, it walks the young generation as well.
It only waits for the lock if the first walk found no memcg at all.

I haven't run this version under KVM yet, and I haven't measured what the
second walk costs. Does it look OK to you?

Matthias
