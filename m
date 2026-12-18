Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797601911;
	b=mDolcZTJk2SmEz9bfm81sWFbz48LQrpo17YBhhitHS+e6ibp/kftmTCuSC2YHFQyJxsm
	 6oJnPMUN9/FtEUecAcE4eGIZQJK7MNzABGjdXUIMEfswvMrxvrBXzvR67eLVHvitpaPgO
	 7pFFH9ayjBIdUwGb+xvRvm1lfs7lHS3UMeTylZifxM08ILfNJuxqrR1Xyf1E+kFFAWtuh
	 ef8RUoDoAQqG/CNfcwBMOTJ4xeRm6/Ndof4TrLKZrQw7lD7NwysyXS2oXGd4lboovRSCB
	 psVckPkSiqlNrhu9cmCWorGE7zJEgp35IkfDmndtAzJvkD5b5ZahNw1tohA/NKz6Fxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Hf6XWZRTaWrIzo+pq5BsQRf2iHWv462CEpv8iH6q37Y=;
	b=llev3AamDT9pbBzNLll20ZhHuDWrboYJMMg2TUzrH0iMrMKLuoXe8/pzyeimVUNJfcpB
	 XND7m9rU8w9mUqyjXmFEq/YF0Eisn/eFo5MBk5qReBoBa28SppZyrqjtctxx22O+zUSiP
	 AkYIKp/2WzIMbNNxrH63xj63agQv8YJD77G7i0YWZrj7VaRMFxV3r5Ttfe6/hU3Q+KU7g
	 IiAOcpxQPz+SIYlFO7VAmI4HarwShzmJB8FlABT4z/T5zc1EhhTMra5VPFkdhuELUzwLp
	 sqWIoWggh8OfT5autnwQfLxLn7fm20JiHCdytz1II4ffM14j4D0yQritIiWOPPF3CYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NptHDxVO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E4EF606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E4EF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NptHDxVO
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d60183f9so1782893c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:51:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797601910; cv=none;
        d=google.com; s=arc-20260327;
        b=B+YrLplots3E/U7ApqrQwJVodOerldsO75oaFYFl9DjYumeIqyIXuZslWMQcM+9ezI
         QHm7fhM1KklZzacSvzJIRQQN/x9Fyric5j8PhZ96xfVQW94S//cGGEbnx3ULuPYgcd0Y
         iviG0uqhEg7CE5YCnlfB6a+blZ5EWYII+dikv4RwmPx2HeTtiPhcEJ2cqxQIGCnm/nLj
         sp+ZTssv5r+IkwcYPpwoJkoqv+cUiXFRejwhMMFFJCx+IkWxVcbnkMAi75Q0ABpYSzzj
         8dp5rMJnUr+mX/0jWIzNcrqKI8ttnEFpKage2BVoDJOez2LOeMV1Z1OUl+mm8CmwV1vk
         QzIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Hf6XWZRTaWrIzo+pq5BsQRf2iHWv462CEpv8iH6q37Y=;
        fh=+xvKHyrQenu1sN8TDS8uWCUWP/yKy38mdRyVovVDgGY=;
        b=mrqIqQNoURI4NZDqYpToBBv3GreSrW1HYInqQM18qEdVbmmn0v1+ctSMYxBPyKmsKV
         qdR1ExfSinX5+XX7Rm1EgxccMsrWGiypdXVu0ljj6YwClmtp3MG5flooWttNj6mKJEpd
         Hpre2ezaqg9GsAgwObMk3mQMCYWk10t/J5fI+s9lONuYLBXetzksfOsVuhIHk9p8nqXO
         n2rv7pqcnjRH8GVFyASEvaoGqHRllROBlesTtIl9yWULUtru09XqiQe/ulTsHsbANcpH
         9eQbrG68pfgbR75PVDkHvykfNIEfSSIAmVXPC590giOMmZ5kPhY4UIiCnzwKO0otZYIO
         oZ6Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797601910; x=1798206710; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hf6XWZRTaWrIzo+pq5BsQRf2iHWv462CEpv8iH6q37Y=;
        b=NptHDxVOvso+dWGMLVF56GMTusS174bHS5OIqqKCID3GO/wM/x6Gn0SqBD8QEMKUHk
         c9o9vuOK3+r8hn60hLWiaK8cua2ZmTSbZRn+87eTG3z+EtpffzZj4YSu222A4kZxKpKg
         bJWb0WAWAsD+rhNPmoThvzNeDP//OfGyGLqVIJVfDYeqKpDHcO/N/HK3fd25WXlZZu9h
         ZRaEKKKAuL+iSOBZCbm+v34bO9/0QZBlbkuBiwx3gkj3DCW67FVE8LtCTnibJbMl7wAc
         TdXu8r3ssPKKY460IkiE1e1B31oIwrqc943TZ9+k2QMOHe66XYRDKz8i2pwXbiRsjczn
         +2/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601910; x=1798206710;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Hf6XWZRTaWrIzo+pq5BsQRf2iHWv462CEpv8iH6q37Y=;
        b=vG0bzFrIHN104QITPOb0/aXGNpyuOY93MHct0GuI95Gy5mIQSUObO1mmGfjmmWdRnW
         L31+EkKdRU2rgTt1Ivf4v8Tb2UX43ZHCNHyfH3SnfZ/oBCHN1WRP1MTYrxnp2vjZ9Ar7
         T5EGOz8vKW+7TY1XeSmTGZg7J/Zrsyil5NpcXV3VAtKWltnZexMvstSBywFQ+nbyG3Dg
         vTdJAsXINNgK4C1OTAAArA3XD1n7K9iBdJXiphmt2Xz6RSZIgUIvBh+wla9PQB4tG+Zo
         sS+4yxR8DnCBPhJwItKxiIfpDOIJfy2Y+FFalSdICuTmkIDMWSQ3Lwn+YQ+RSNgX7WC3
         Q1Hw==
X-Forwarded-Encrypted: i=1; AL+hErHH9fWT468SatN1WYqE8Ft6LTo1Sow0UzYgrZz2Uiv9sfitYLqEhWELEuWvaG8xWKtO7bG0DD8CpdjTHxQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDwLZsnxJyeFFlBFgCH/W2Ze4H4qES9A93NBU8DgGu8oWfVvge
	ephtG+DG8W7gsPqtNDe8AUIWvTJW3TTy87ugyZckr+7Bz2r7kApz8nwZkRZdgFoR31kf/JTTg1n
	0UnOUdMTg8ffgUb00hi31DBK4zBlNqaNjjuuLEpzr
X-Gm-Gg: AZFdTZd0TSWZs9JiLyGvoFbi6igPuJiumqjp5r+iH1MWQ6tLcui4XaWTHrFmkvvpjYA
	y9GTvphE5FbKIAnmTN8bet5axW0QeLHEsWzO75RC1h5+RXrDC4hy9FkKT0iTPKdZ+K6Th0W7Rnl
	umOFWtoUHieMWAlVnCndBxips7oawVi2pybLjg9mT9N/76wRyHXud56x3Iph+3OFnGJ6YJh2c0U
	304ZyJNZ9dJHFtWJk9DnAyeUdFxbUCQ3tXPBuV1rGsauvs/+m1J+0Xy9uMgos6+KDlTlUXw0ayG
	QiniN7CRfik5lC4QEr0eMaXYUqtHQNmrM5/rBAeDpuPugadFBiv/8iHtetes5FJ9NNaMXpCbH9l
	VpOzW3Ik91zMu2TleM0EhZ195bGw0llM5xfcP1WmIZvCPmHD7KP9bnnXioPYo44X1yA2dWOjh7O
	KG6xFY+qjdD4z+wHN248stxsiUk6F8O+0S5Q==
X-Received: by 2002:a05:701a:6948:20b0:1b5:25e:958d with SMTP id
 a92af1059eb24-1bc07b705eamr4812994c88.5.1797601909587; Fri, 18 Dec 2026
 05:51:49 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261107131710.89264-1-kmehltretter@gmail.com>
 <20261107131710.89264-6-kmehltretter@gmail.com> <CAG_fn=XViAi0zWayELdXeYCSCMZmGC3KwPUsPxArxN5QZ0bP-g@mail.gmail.com>
 <20261218134425.YxiU2oua@linutronix.de>
In-Reply-To: <20261218134425.YxiU2oua@linutronix.de>
From: Alexander Potapenko <glider@google.com>
Date: Fri, 18 Dec 2026 14:51:12 +0100
X-Gm-Features: Aa3M54oPBmi4fnf-sIlFzYxpFl0o5sqcnb58eXJ9pyr5LuXMkPCLzY3MFo282RQ
Message-ID: <CAG_fn=VkGk0w+PkvMPP6tVrMAeaG6CD1LDgQEotvnTfHpASjeQ@mail.gmail.com>
Subject: Re: [PATCH v5 5/6] sched/core: Pause KCOV in try_to_wake_up()
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Karl Mehltretter <kmehltretter@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Marco Elver <elver@google.com>, Bradley Morgan <brads@mainlining.org>, 
	Anna-Maria Behnsen <anna-maria@linutronix.de>, Frederic Weisbecker <frederic@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Clark Williams <clrkwllms@kernel.org>, linux-rt-devel@lists.linux.dev, 
	kasan-dev@googlegroups.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> > Nit: I couldn't find references to ktimersd in the code, was it renamed?
>
> kernel/softirq.c:       .thread_comm            = "ktimers/%u",
>
Ah, thanks, I overlooked that.

> Sebastian
