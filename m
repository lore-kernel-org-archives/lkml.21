Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183084;
	b=a/yH7RAq+zDPQVlE9BThsYejY2YYzqAO+KfS2nMK2WnsRdQMAnGmyMzKVD4rezmDb4wY
	 RZucoZ+DpcLWJEb82EfJczBwr5AOn88j0E7fiL3GwCtboGXaiMA2VE9s2VkUqDhI/zom8
	 ofZH13UL/w3xucaF6bGhWL2UzcvCXHpGKGSBut+3KtIbWD2zpzyWwAkR6EcDrWf131y33
	 P8W3NyBlpNmTNYnJOpJ5Byxj2IfM+MeE/BOfWGHkYoWRykVc914b7nxnUwH/mA1Vcjf0o
	 3uh/j4bmzU/rZQJRQH4Q7pJ0/9q1nNTfa6iSC1nDREM3orvkf4JzjzjP+WURq49TGYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2ajnt6dCraem2fYvRFqQqWOc0b+bTZqKCtzsQkE8F3I=;
	b=hAV3D9IAtcdQjRqf1vFH25KWyU+zg1I0Ub/1vt3h1kr6gES03R3UzJSHIMj8Q3LnvY/u
	 H6ZjyQO+dzeT6Wvq40u+Z7Fnp+ExlYbrFJu6V7YOOTkNAxJk0Gm5zxUo2KbwD3ekZS2/W
	 00W+KyZkhdPbYD2QufEWJ1l97OH6fpVpgPQXNwV+N6I8Mi3ARcq7bM6D05hUPiWYPYinS
	 cDNnEipvfqnX82QmxnaRRdgjPWe3XM3ZoHxKYN970cEw86IHxS66UZVPRil4aDKmvYS0r
	 AaPiepEm9NIASI+gbhZ81KB48d485fkQBtoDqTBLdLd/+VgeaOWL2VpHlQK67F3FyNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m8rPtty+;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9DBA606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:44:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9DBA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m8rPtty+
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b360828905so118706747b3.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:44:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796183083; x=1796787883; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2ajnt6dCraem2fYvRFqQqWOc0b+bTZqKCtzsQkE8F3I=;
        b=m8rPtty+HjczKOu0y/8upjANy6GB9tOfl8Ucpy+rJ7DAqAz+0C2Atc5VQUe++JDVRy
         wxxLkrCYSXKZymMXyCSE06avk4zEn9VrrJpLKrTIXR5QZp0UC+4MrXf7ozjhvUorSzRC
         QaJ92wfe34KPALEiZXhUcsMrr2TRfVJJ7RGGl31SmDd/6pd5oJfM7+453AmGeiEHXGLF
         pSnoouj4nNyUiP7bkqxTKe65n6s7AZmb39jli3r3GRgOdVRmoa5NhXJAumsQZbju3pXU
         1JhDCIQ+XfMMEmh/5AUdll6q26Ih65ZOJLdOOnHXd2UXbGUgpXlqA/w0C7POwTsdX6EH
         dm5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183083; x=1796787883;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2ajnt6dCraem2fYvRFqQqWOc0b+bTZqKCtzsQkE8F3I=;
        b=bKqZX9P5sMi9TVfSwGlBcKfhMb424LQaCS06xgBaYSssOweD3MFiARzhVqHCIYQi/y
         l4cqpa9Iz0B9/YKijHYb8Wp4Mn34oqVfDJTnI79vnHlWoU+P5CXLNobKcwAUbdlzvULv
         0lg6UaAvjPHimib6jipKff3rZe5yNViXLl1IwTTz2mpS1BDOK2mgTC1qouYYA4y9eD6t
         J/vgfJ0Irkwd7mUuDa7m65CmAnK1XNFVOnYd4iRkZjYCrmrjbydKd053PT6cgOoDSnfX
         sRWiUbTsE5OmhmAJ2V/PRwG48zBDRoiFKKWGzZZr9rmtDhcU2jjQA6lRMPPeUJnSSHV5
         21XA==
X-Forwarded-Encrypted: i=1; AL+hErEmffpfMLpqheQMu9bcuC+I2186dZFQhT6G8J3VMOt7jHnbHq/1dbc5zVieRue/OW81BK/HWnqEYTPt/EY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9EZE2jhS1+WEwo5F5yxrgbvGvLqTo0DUaD31DbqInbx5TrGIth
	7Mgc8/O9/0NbCV0pKr9TXzJq16KbVc/y53uRTlIPhndAMQ0H6ES0gRl+
X-Gm-Gg: AZFdTZfpgd03pCggnLDa2CZYKyn/UhmifESoJVrdwTc+D3L6VMWf6nc4xZI/Cxu33W5
	+8faGeh+VZ8YjsD/Orxp4Xa3h3F+JO0prMua5+49euh5AB+6LWy1MyPQjfHtI+GeDA1NPOXAffN
	M2vToun0uQKfyfVngdnj8yeC63uTrdpR0+mOMklFbNIg49IAZnnkrdlt/gqU8bkwyGMt47igx8n
	pf+if9Q5GQidpbZe+NHxc9bU8n8cxlTtI1WrejDwzititTy9nE39J6LEK/7LAPrGY0l03oaPHe8
	2436q56CXIyNZcukvSgpA7EgoIPG71UFAHnlNnYerSKBTx/uO/eyodZs7dNIjRYPhXTQB74wjMT
	i+SFiNqmI6EJ1tjbMbhQVTmk8kSeTD3l/WftE3TAqab+CFwUfXhYm3UTIFEW6Km8P4RB05Ba2f1
	0gzBnFKPSQsTswQoDdX11Tmtth1krgtN3JMpw0C6iyQTIL+Ra7YGtvr5cFgyvaStBgLetTItrxs
	y19se6sXlN+3FXUU6ARMXgW6Piy5D122OHcm1UHVfWkeK22TKYGXmN9E1uj4Nf7GSCizQY/muuY
	I3B7a9TQv2KTyrHlChIYfrXHa5kyNV2ocATaPSZ5WHPUiXGeO7DJBBRKhriEesPyR3IsPR2rUpU
	eaSYiU2QL5D4/gdqtc5geU82dISddsnLoZBMDVDafnQtnhSZ2
X-Received: by 2002:a05:690c:448c:b0:8b4:d84d:cb72 with SMTP id 00721157ae682-8b52047e764mr144041507b3.54.1796183082927;
        Tue, 01 Dec 2026 19:44:42 -0800 (PST)
Received: from zeppelin-x.sky (dhcp-9-244-177-183.gobrightspeed.net. [9.244.177.183])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202cb0b0sm155679487b3.23.2026.12.01.19.44.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:44:41 -0800 (PST)
From: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
To: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Cc: vincent.guittot@linaro.org,
	sudeep.holla@kernel.org,
	gregkh@linuxfoundation.org,
	rafael@kernel.org,
	dakr@kernel.org,
	viresh.kumar@linaro.org,
	zhanjie9@hisilicon.com,
	pierre.gondois@arm.com,
	linux-kernel@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-pm@vger.kernel.org,
	rafael.j.wysocki@intel.com,
	okerixx@gmail.com
Subject: Re: [PATCH v3 0/2] sched/cpufreq: fix schedutil's boost frequency handling
Date: Tue,  1 Dec 2026 22:44:35 -0500
Message-ID: <20261202034437.39897-1-felipe.infante.de.castro@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260929-schedutil-boost-frequency-handling-v3-0-68de169498c7@oss.qualcomm.com>
References: <20260929-schedutil-boost-frequency-handling-v3-0-68de169498c7@oss.qualcomm.com>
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

Hi Ananthu,

A data point from a first-generation Snapdragon X part:
Microsoft Surface Laptop 7 15", Qualcomm
X1E-80-100, scmi-cpufreq, kernel 7.3.6.

policy4 and policy8 list a 4012800 kHz boost step above 3417600. With
boost enabled:

  - schedutil never requests more than 3417600;
  - the performance governor requests 4012800 and the firmware grants
    it: a pinned loop runs 17% faster (the ratio of the two
    frequencies), Geekbench 6.7.1 single-core goes from 2518 to 2839;
  - cpuinfo_avg_freq reads 3417600 throughout;
  - after boost is written back to 0, scaling_max_freq and
    cpuinfo_max_freq stay at 4012800 until a reboot.

So the symptoms match what the series describes. I can test a revision
on this machine if that helps.

Assisted-by: Claude Fable 5.2

Thanks,
Felipe
