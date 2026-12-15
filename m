Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322672;
	b=M4Eg2mmS2icbS1XVpmTUvENO7q70t7pj3d7/D7n4YjP6FkHRvLhZr182iPVUbun0JN0Y
	 dgJMyC6+bQwTGAyFfYd4/MjT+jxE7rQ35VxcIXDv28YXfYDUr+A67+gZpqikuebv+WgzK
	 OZwPRPy2l1k9LjIHXHJIwt3hXdGInhIPVNpeoxBbW0AVaAHogK6G0rBLXnn+gETt/M/hW
	 0MOafn+P+bHxbaWpG4nvufQyez5vuJMAwpARIzNqBwpkg9kGVQB9bJWM1Gb2+UY3w9SpU
	 5wpJwwUXUP/rR+UxgP4QynaXxxVlBRegHPxGgoRxMmhdQSr3acPOtTXGDT1vaiK36lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:MIME-Version:Content-Transfer-Encoding:From:To:Cc:
	 Subject:Date:Message-Id:In-Reply-To:References;
	bh=uEbSzShvg99hPUM/zEpE52+7CmGYsbAluiTyu3iP5ho=;
	b=dGPKsuzkuwZOyTI1fs66ca+zo6SMfUim0guh04JMrvnq57kEjCKfAHca/ExPDcyFghVr
	 K7GkHhkwsP5Z5lcLHRfI/MQNGe6I5Ml/D8+WkEQYaoAshhYszsCyraVZyVmDMpzKp292/
	 33q816odFOafwi73ppeTrlPEKU4HuE0jAo7I6QkwrCQH3MH7PGHLSqycO0uD94tpNFF1l
	 DUcXixkMNbP7m+u4zAdF3XYUNyAngRtrLNsLpKc7CDp7hvLFbI0GGwAo5HVFLaaRwKaX9
	 QEWYmUQu+TG+a3h9kPI7nvuF5BPJFORTSwrv0mPJHikdEtAplNjalMIUnWxYA0mPTsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FFmLz341;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD559606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:17:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD559606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FFmLz341
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f066274caeso3303725ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:17:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322671; x=1797927471; darn=vger.kernel.org;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uEbSzShvg99hPUM/zEpE52+7CmGYsbAluiTyu3iP5ho=;
        b=FFmLz341WY5WRVqw9SvB0yLSgoQNOFRXp0sm0NgtFuJCWPCDykAe+pBWoTYIfTEwHS
         FolH0ucSIAzyoY+xJUNq9XzFPGLX0IC+HukNYHWbDBEfrHkpwSPRMOqH6BhZAqUdM/hd
         kRnESeIzvHrCO75QkEcCv5khH4pantrQDB6fyNTkYlPACIvjFfr31dV3Yr2PM7pmzWxl
         2s8SE+qitRegvDbWaMd5w0I13RmHAa586M2b0T8ddJ1rR2XCoh9IXh8zjt6UDMl++FIz
         dZc7RVvc7H39VibHqu/XwP5c7tINppSLhbCMbFXpphEvXuiIduW6303trS1JpRQXSrrg
         2zow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322671; x=1797927471;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uEbSzShvg99hPUM/zEpE52+7CmGYsbAluiTyu3iP5ho=;
        b=C+uozzr+BRanFuSHExslH5AAqTMN0zdE0TSH6Knrr/P+ki3HOohWYYpA88vcTBzbMp
         fnQ6h3UloHL4i2AAXAfdBlPE7YGsiO2D5sO8hRn9whGNfXaOQpQdQpj8fI1kMnWU6ROe
         YV4DOPxC1syG7C1+sp5S+53RlTvX6RDebT4f5E7bXHBdRvOMJVXn4TDg3GC/C8DyCZg4
         sR2DicGrUyNAWyHfDXqbYwrDclOqxyiiPOk6Ic/iJBeuca2as3Wpg4jgaCCnv3ZW5Wf4
         6Sg6DH2TMAfKQyWoWqKVP9G5QFFadqMbbhNk9n34DnovqWpKgna/HKNs2YsFl8WTH9kD
         8B7Q==
X-Forwarded-Encrypted: i=1; AL+hErETmo5rOPtxprV9WvzVoG4aXQoY1BjnkKv17t1ni8I28oJosQp7z0UYlbRhcWoUQIlG5/GCVZrXwyP7MWc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqqPA+/LNIziNj0+UuCsof0fl8K3uOwgQyJj1mZfdhuxr1nanm
	+soDdaOhCif2pCoBBEQ5Mm7QnTXbzBC1p68X9SgOD8fE8EjgYXjCY+alTVDIDsm8
X-Gm-Gg: AZFdTZdG1nSQE8qtu1uSVyOyqHgKU0c5FWEHTKuYU7np9E/ZhZIhve04tohH0c4MwqO
	xUSf7pMtdjTwAsTHZG55APX4VVg3MALKLNSJq81ZJQsVdiWPkVxzIw6GQEOnSx9MHm8Os3u3ykD
	sXsQbA3K2MrQGiQmNG0JGrH1AVFm82H1+DhZY0KXHrXPkai7I2y4RR+uFPwiOwi81pRiNYuwZ/W
	blaBwNCG9h8+YemlTGIPuZGL30o3QN4Hu0k8QYUg9ABnHTmC1G2e0SPdKT40jqm5bKgSxFTg67a
	ENHpYhOwUhuX8tS2OjwlUqAlJPd7TZSfb3vk7w9p7zervzsN6QtvDMhoV+uUxhtciMWMzCWQlQ6
	iHzXOrZ4VZRBh24MT7heTgX/wMP0DH1YEAMPUDTIWKnnABf3Ompzrz97qTx7RofEecBmK09mS8d
	9anN4KbuWH55VkrNfd3ATVHjGaodUGirFhMykBmKk+nA83zGG4aZXXbml98P3VjGXtlMhk33TAg
	rCqFfaQ0lTE4vKxQriyyhqGHbVQVXAJ7L1x0ByzE06Wg/XD+tUFHrpPYUaEumkDRH4MoC+26uMM
	R4sP2Ahu42tEj/ANxjtb0TkH1TEcU+32WoAmJbKLL6TCVVRAwge7
X-Received: by 2002:a17:902:da86:b0:2e2:d09f:d770 with SMTP id d9443c01a7336-2f4a92cf467mr79017835ad.26.1797322670871;
        Tue, 15 Dec 2026 00:17:50 -0800 (PST)
Received: from [127.0.1.1] ([43.224.245.226])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509baeff3sm10947765ad.54.2026.12.15.00.17.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:17:50 -0800 (PST)
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
From: zhidao su (Xiaomi) <soolaugust@gmail.com>
To: Vincent Guittot <vincent.guittot@linaro.org>
Cc: Kayra Cizmeci <kayracizmeci@gmail.com>, K Prateek Nayak <kprateek.nayak@amd.com>, Peter Zijlstra <peterz@infradead.org>, mingo@redhat.com, juri.lelli@redhat.com, dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com, sshegde@linux.ibm.com, tim.c.chen@linux.intel.com, elif.topuz@arm.com, qiliang.yuan@linux.dev
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU has been idle
Date: Tue, 15 Dec 2026 16:17:40 +0800
Message-Id: <179732266065.1841082.8404506970906315811@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
In-Reply-To: <CAKfTPtA_uxpTfm_F8rrhBL-yypKOukyyCU_OMWm0U60MtkvRNw@mail.gmail.com>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org> <20261211141119.1442608-4-vincent.guittot@linaro.org> <ayAUZrRcVaOU1I3L@scheduler.schedules> <179731929377.1744988.9621805405919453119@mi-HP-ProDesk-680-G6-PCI-Microtower-PC> <CAKfTPtA_uxpTfm_F8rrhBL-yypKOukyyCU_OMWm0U60MtkvRNw@mail.gmail.com>

> It was the easiest and also fix the case when there are scx tasks
> waiting to run. In this case, it's "idle" from a CFS PoV even though
> we don't run idle task. But that's might be acceptable to inc the
> idle_seq when setting idle task as the runnign one

Makes sense that moving the bump to idle entry would miss the scx case.

But with the vlag_seq assignment in tg_unthrottle_up() in place, the
rq->curr == rq->idle path in patch 5 still runs before the vlag_seq
check and clears se->vlag on unthrottle when the throttled cfs_rq was
the only fair workload on the CPU. I reproduced this under QEMU with
cpu.max=10ms/100ms: the task unthrottles with rq->curr == rq->idle and
ends up with vlag=0 even though vlag_seq == idle_seq.

Should that idle shortcut exempt the unthrottle enqueue (or only apply
to new wakeups)? I'm not sure whether dropping the lag at unthrottle is
intended here.
