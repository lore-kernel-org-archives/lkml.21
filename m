Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366091;
	b=szxj0qQ7QGmQ7MTmCciwRI83nxah/PFdSu6nfofZ4NMlbbGKc6pBCabBPujWa8YT7lRZ
	 NPkL0YDigsUYSzvBq9rR6joYG/HM3/UEFrUuwhSQjbl9Q46rVV9NKUZ78eW3wli6yO5zj
	 z7uzgK8iBFQ8oVMcV9vBwUGg8H/SipuCREESQMjdzp+Q2M6oiU4JuYQQuLHWCD+dQ/8pg
	 hLE0r+I9ysg63YcyXyrpdJPgbPC03FxS1hKwDZKPiy+AtaxHtv33MOtN9kjFsg+9wFvQr
	 n5GrzgGYBwRDorvwQAxjEfSNtx6VeinoHmHKFGzh0KjKqlqKYxDr6vB92QNm4KImszg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=QBNDKaYA79i4awbeOxLv7kEgbZgiM+U3+qzYO+Y+0dI=;
	b=whFf7kksnev7i7GtCO6KYmjG3e+uVeClgzf2t3QIdh795UjN51tWxKnr6XVFrdjCpUwG
	 /jIdBtBpaO+DlNHvo1wIc7bE2ZOrhsdU0GZavL4e9atTMwTbLlhrh0cxyOIbU0wC9LZ74
	 HU/snfpEA+o52SGez5m0n2o/XWChEbOTiIt8qREAIC+R8s6sNSFhcY1vaD+cvjf/xuDxo
	 r/GUNVCPSa210w29pvMDEo4E6dJ0ygIVgazCIDDXU4/kGj4mQs0LkpAvub7LT+uDGq9+w
	 IMeHb9EXYPNSTY4MuWLorjmQhz7xfUGjv/bUtjUy28y5epDBFmI8kF5MbfBq3TsqNiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="nCM/FgqH";
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55798606A324
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55798606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nCM/FgqH
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce3cb325425so350069a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797366090; x=1797970890; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QBNDKaYA79i4awbeOxLv7kEgbZgiM+U3+qzYO+Y+0dI=;
        b=nCM/FgqHR39zGawGNQZlx1xFJCGujsI7UdtDMFwAp/QV10MCBT7AZwjORlkTaqIWqL
         b5XliUQ01Ybft/QR2KjmJ0zh5SOLlW9Fpa0hBXxpRMaLo0JQTUhpcdELkI9kLfTozF6Y
         bUSvhZB9M44oE0I2OvXp8YHmcuCjwYZKW0P4/EWwLnyV4SsayUp34mh5c2WVOPUSgZUk
         VOphDi1m0Avu/SOJ2vwHLH1G1rJ2IyJh9TV5RtGVCYtZ0fGk3TdwRT0T64WbAZvtZyRe
         HbITO22dFOTrvmsZ5Eq3Og74MxtqHcza1rA3nBqptzliKZejvUBsFL3T6afcfcaLYbji
         oDYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366090; x=1797970890;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QBNDKaYA79i4awbeOxLv7kEgbZgiM+U3+qzYO+Y+0dI=;
        b=uUaSUb/78hB/R4x6yftRhFztxuAZ3de/pNBLCxvheoptOmVtMX1owC8BNxTMGogWmn
         AH231EWq/fRwRqo5FOIBi6oUQf8j+MoTPo/8Wp/CE9kUHbL/KkXjpILgPRGHeZC46JJK
         iiKaESDrhfm6XeV/DtKkK9ttcrI7metejIsiYlcc5KiN6vczdKTdXO+IhGuaX2374uPo
         x6OIAi09BDfziMn9vxu1Rn5jVPUJmwIggzeT0mAhcMu4ML9lveXeVlksyK9srm+EemPd
         NVsTEeqakQsU9l69WooGoiI2XuWTxc95loFQdxHK6YiI0gJepoNRNCD+iV2rLis0+T/T
         JQXw==
X-Forwarded-Encrypted: i=1; AL+hErGW0+ksUO1Hzj9kCANjBIc546An/h3SXU8xKTVxZgiWSZmTSZlp1kFLjXDX1fySsp9+h+qk4chc6Vo40/w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJJ/0owRSzFiT+tqX/X+95KvDmLJhLSdTaHC0XidClRN3wNFhT
	gc4WG1Qy57lcVMjJsC+8ZvnEXlnuLSFE64tXwU9XPs7UQNARggf//bbTSEoCBm70irA=
X-Gm-Gg: AZFdTZfaljJGmZmhkvK+UCiCISl5vsuEN6mgAbBDPZJZIC4uA4hQRu7Qr6Y8yUUh0xM
	qiC3wS0vU1Ta1YfRovbBiJhfBRCOqueAYXxdq1a+/TWk+CG8CaJ2otJ8y+arqhSgxJI/O/pUgIb
	0QZzDlDGTtiauRokgOEz9K9QkPxBepL373wg2iqkVs8Byh5+l7DgiU7ZWM0aZacCuChnBU5tB4Y
	npXN/jO//H9aBa98TiVae58FFd6kWsJGsI6HNqy/4rCO723dN1MWIIit0/Q4mgl+9lr1acbqhSQ
	vPhOLGLYSECRMLw3LZlWpGWfJ6qvWJmvkf4evYtvQ2+YjMfHePjc0an3+XoY9PbWFZrYQXGdu8N
	jYFjeTr7jpFF/6gH9iIto9umE49v7HZQm/na3sokHS2w2Il8OA6yEreN3so64Nkgc9uQ8ESmR67
	6qESw/m12a8e1KYVQJTQcoeY1/huHCxOhtlljIcte23firNZPb0jQzBtYkNxzsZcNRrwCrO78/N
	nKaSmFJpBXJWtUakCB1EpzBRNXMBj+JMeT8Q0UAGwi4vcrJWF6QSvY0uRs0C4v9o8Z3CFMSlQE8
	vaHAbZMw3Vm/GXPIiV7ey/HXTsEBn4w9lqdAUx7j1g0sPFQ=
X-Received: by 2002:a05:6372:4584:b0:3eb:affa:32c9 with SMTP id adf61e73a8af0-428585ff141mr48200637.0.1797366089648;
        Tue, 15 Dec 2026 12:21:29 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 41be03b00d2f7-ce3dae66eaesm244496a12.8.2026.12.15.12.21.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:21:29 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Ulf Hansson <ulfh@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Sudeep Holla <sudeep.holla@kernel.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 Christian Loehle <christian.loehle@arm.com>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>
Cc: Scaria Kochidanadu <s-kochidanadu@ti.com>,
 Maulik Shah <maulik.shah@oss.qualcomm.com>, linux-pm@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH v2] cpuidle: psci: Allow domain idle states in s2idle for
 all CPU idle states
In-Reply-To: 
 <20261117-topic-lpm-psci-domain-callbacks-v2-1-744884105846@baylibre.com>
References: 
 <20261117-topic-lpm-psci-domain-callbacks-v2-1-744884105846@baylibre.com>
Date: Tue, 15 Dec 2026 12:21:28 -0800
Message-ID: <7h7bhal2gn.fsf@baylibre.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Hi Ulf,

In the v1 discussion, you pointed out that genpd needs to know about the
per-CPU idle states, since it can otherwise select a domain idle state
that doesn't fit the state of the CPUs below it.

While testing this v2 on a TI AM62L, I was able to reproduce that. When
the CPU's power-down state is disabled through sysfs, or excluded by the
QoS limit while a domain state is not, the CPUs only enter a retention
state in s2idle, but genpd still selects a power-off domain state above
them.

In OSI mode, the TI firmware rejects this state, so this series still
works as expected.  However, s2idle keeps retrying it until wakeup so
there is lots of wasted cycles repeatedly attemping a PSCI state that
the firmware rejects.

To address that, I've posted a separate series that lets genpd know
which domain idle states keep the power, and which devices (here, CPUs)
are suspended in retention, and limits the domains above them to
retention states:

  https://lore.kernel.org/r/20261215-topic-lpm-genpd-retention-v1-0-733b7cdacbd2@baylibre.com

There's no build dependency between the two, but the new series keeps
this patch from hitting the case above. It's also a first step towards
making genpd aware of the per-CPU idle states, limited to s2idle for
now, like this patch.

Feedback on both would be appreciated.

Kevin

