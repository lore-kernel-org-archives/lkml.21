Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796177562;
	b=xIQxFMfBfJNv7WPXzcHgZFxq3WIlYSvdsK7Ab5f4S92U3+/Re8nGt3RSQccQ8tWp7K7x
	 rbLe0Ezm+AYS4vxe/AJ8x1OhCifSW80vXGZD1ez+RtdCB7Zho2nje1IGqK7Hex3lBJkhc
	 KxEEduL0hLkaZ+vcdAlqR8nq41ISw9d//ETwSqGF9Uqd0n4u4brnv2cdJ5WU0+pfHe4HS
	 h+PECp0gVQXPXMut2IJmjgs2VAWtYs9qG9AV/DhOirRYYd5cA2iFe2j6bvt7z/+t8K190
	 wB3JA6ukPcCrB/F8YfmBji9391UCpFbSKvM+IOp/5PLt19CEfgLSV0evKxpdUEuanXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796177562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=T419/zSFQlr0yX1HqbJseGqVC0x2sMW5k5JUHCmmcFg=;
	b=xJxyF1I5eumxqB4mtmDpmX77eYU0mH4rU7ptiD+zUJEC1hoHNZpELmwWYM0sdmfu5lv+
	 Thinz9++eLJId4TLQ9Zh7X0kKCK/i2KT2MUMNmUeG+KgsZQr5BEdwOHhnte6I40jhbLx+
	 gM3MjofVgdQNZgpFV62wmp2ofpUqybZ9QMebse15TldECrPZtGPnRaSXIigGyMSfe3A8s
	 EDUfLmm2wREsCEIakApQv/lAN41IG66hA9h/PAWynWGN79ihdbz2Zbq3b9raXx8SKebp6
	 45jFw0/CmQEMizylsq43eSYu7mIHJa5dVwF5uDhHfBNHQES9Odu9YYwqc7IP38717lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=aX3DANna;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D7F606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 02:12:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9D7F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=aX3DANna
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so2156737a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 18:12:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796177561; x=1796782361; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T419/zSFQlr0yX1HqbJseGqVC0x2sMW5k5JUHCmmcFg=;
        b=aX3DANnalXhtQLfFxb3rP3YZ3wNKDCJGWeqDR6/GkhZGHxCuS+YOBEhMwSJ+bZqqbk
         GXcTFuveVl7BuoErVM+ooiajJxz2NzWODVAD3YB1oSe1r5xtVTUttZ4Y2K1Nca1Zb9hT
         uX5DgQhACbvlLw3Wr2HUFrLAp8rVPf0e66FHPelPV3bLPtEhtnUHFuVr6prI8+Vkh7wx
         rVcBdrYQMnNjRv0CVgEmyJykdYA5UrpmIfRT8goLAsowCGlLRjvQOap7Fr2ZXUcQNEuk
         +XloAIdIk+/hpLapt4QyHMsis6VFkHGwkJhk04hjF/TzragkwwLGb2lXeEKocI8cTezY
         8DiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796177561; x=1796782361;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T419/zSFQlr0yX1HqbJseGqVC0x2sMW5k5JUHCmmcFg=;
        b=okEQs7dnizzLi1FT00mMBZqw3hGc0hfFpsbvXIQrbK8iH3xanEAJTEplqoUC8Cp31X
         ahpkFC0cUic/a8GA8WH91J+21DK1sIpCbmmtSaetACtBwmnWwP6ezr2ffuORBCUwWrAR
         8fx/8WgVUXIBOdg/hmRa8B6Tz6rK4oPRS/4YPfZGAbAl+U5jBlfjcqN15dSr0Iiph7i/
         LxaiMar/2EdrubVxd3dcXAwclcciDdjviu7akO6Mk/TaFrciUiIzU2BRyUxJBTN8ekz2
         uRN1nM2onU2XQ10g/2fj2Bqq/vyNyMjppvXIa9eltd1rIFUVwN+XyciUiukE31rzkKgS
         SiWQ==
X-Forwarded-Encrypted: i=1; AL+hErHgKNc9fxudgpvUvhkk5eBsGIN2p9eaIzGa04bHrhgbNylhGiKhgvKnc+SGwID1cQI2ag9toODXhVT/8bQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+2Ys/V8i64q6ROtPZwHKnsNlHse/ZC+VQdrMbiRRY36tqV+5X3
	Cl0YRu5Ub5ujHutHh+5cc9kF6W5Lk+5DAyZ+dW5eo6ejygItZTgemiSWvgxf8CKPLh0=
X-Gm-Gg: AZFdTZfWq+46muy1WbgXl076sLT/XuTn6gdgdVDK/V+S7ziVKMGHeoztWLIJeIgegj/
	IrQ8NeIB4wqRsnxy8zu/STL1ZSsdgXPzXsJjlhnulfDROVI7sFVJgYDNw+Un6swA/MD2XuP+/MA
	MqkqNmvgyMfI26Gw/CYE/yg3qMIaamB2+uHeLjVAqQCtVoL25A0aFCNWwkM2vz+cdjiokCwlUWT
	JaVyRq0o2Ef/xkzrs4zIgXMTZSA3mYwKlX5fCTk6Cq62h8vmAR9DWZY78TVXWkh70bwST7bnQj3
	40H6SLrKit/9bNiLQTqsYgnv9tNzgg4mqKhxBCvdb40ZdrGRenu+v3Ff9KY+iaDfzzrSB7vpbMv
	7+8jtduBHjNWI29xphWMMVzN/h+/HyIu8uwbxpSgUuNId99xgqFClq8PQDZUQhIYV+Wpa0xCPbx
	o9vY8Sdtc/jIWEFs9dq6kXH8B7GDWz7EKL+rnx3v+ck9FtqCGnPXtfXO/bzEL0coOvmt+h25fU7
	jAe5fHo0IjPqkhr+zkUe9jY62kdHGksO0pLJFf7I3Id4D8Jp8PvOY1lVcgfjyVplsV37K8M0qmZ
	8aNrU0rr/dLXwrMuXQ0NjIDjPg==
X-Received: by 2002:a17:90a:d2cf:b0:3b4:12a9:2dc with SMTP id 98e67ed59e1d1-3b41c7abf82mr40505617a91.8.1796177560961;
        Tue, 01 Dec 2026 18:12:40 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b5210be133sm28548899a91.11.2026.12.01.18.12.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 18:12:40 -0800 (PST)
Date: Tue, 01 Dec 2026 18:12:39 -0800
Message-ID: <20261201181239.f00ecd55d127@baylibre.com>
From: Kevin Hilman <khilman@baylibre.com>
To: "Kochidanadu, Scaria" <s-kochidanadu@ti.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, Sudeep Holla <sudeep.holla@kernel.org>, Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, Christian Loehle <christian.loehle@arm.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>
Cc: Maulik Shah <maulik.shah@oss.qualcomm.com>, linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH v2] cpuidle: psci: Allow domain idle states in s2idle for all CPU idle states
In-Reply-To: <3d3924f2-9fd0-4ca9-acc4-aa82bfb2f6e5@ti.com>
References: <20261117-topic-lpm-psci-domain-callbacks-v2-1-744884105846@baylibre.com> <3d3924f2-9fd0-4ca9-acc4-aa82bfb2f6e5@ti.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

"Kochidanadu, Scaria" <s-kochidanadu@ti.com> writes:

[...]

> The cpuidle and genpd governor select a domain state considering the
> next timer event and predicted idle duration.
> This does not necessarily guarantee that the composite cluster state
> selected is compatible with the CPU idle state
> requested by the participating CPUs. Should'nt the firmware act as the
> final arbitrator, rejecting composite states
> that are inconsistent with the overall system state?
>
> Thus I believe domain-aware callbacks could also be enabled for shallow
> CPU state in the regular idle path.

Possibly, but I intentionally left the regular idle path out of v2
because it's a lot more complicated, and I don't want it to be a
dependency on the s2idle part working.

While I agree that the firmware *should* act as the final arbitrator and
reject states that are inconsistent, I have very large doubts that
firmware does this today, and how we could be sure it does, so it's not
something that is safe to assume.

Kevin
