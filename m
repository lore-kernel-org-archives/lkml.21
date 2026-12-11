Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017225;
	b=YLLG5QDyTSdfgNZ71PgfYCVLTw/bKGetEJQGkyqCZ+Ncy+QC0oD0K3GZOH3vami9hy2L
	 RK63xj94USZvgYRrDJdtTEpv6B/AQbjTtCxloi5HzqTW2ru8TzIAOmAjD1anLgh0CYus5
	 7f2JFXR/3O3eMpUTzRKLQOFev2TF2oKNAEPPjjEi0181t9pdYdOFntK0c4URt2wkMQTfh
	 Zc/DcuLgnouS9xVitNYkyNyUJI9Jy0jeNAIxvFGUitmnzbo0TLFS4eTrj/UBtH39Oj252
	 YEnNuPWuM1ASsyrzEc6Q7NJZXnqC1lmdQjZPdxnqMsmAVZJ8q7NO+yIbsY8P1Fy9ZBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9FzDpZNH0Mne9nzKyAqjW6/SqCzM9ZJlo27C3IQ+tvA=;
	b=A59jPhZghzOqLMW9yaNnkT+O5w5O5cYiGcO9gTIz8fUaGUfTeq3Mdgyu+tJmwIMyBiZM
	 5fScXOcA0gyTaLvIlNwpVX1HViMNMobzcFRJLQdrbEHprIubQI4IrkMwwhSXXfS1b71jR
	 0DphrocXeHaEy2aYuOqyACWqKabS9JD+YvUgz1oAlzmuZy4iMM46VIQmpTStkuiorjJ9c
	 Pxf+nTydMPEO/1aAwC/+S6+kI/m/VzAWWP4cGL+YPE1I2fsyMz1++lSNiwSQaxTCuPgZo
	 AAEqsE+NH9d8XbXp+ipViV69SXgw6t3WDa+zRbrrjq8Ze2doibSlZhUb8+wSupkZRHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iL5tDx9u;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE2D606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:27:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BE2D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iL5tDx9u
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so5768485e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:27:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797017223; x=1797622023; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9FzDpZNH0Mne9nzKyAqjW6/SqCzM9ZJlo27C3IQ+tvA=;
        b=iL5tDx9ulRj/uT/zxKvGakVNVR3b0mWUwxioirOUi3UODrjnGz5ePrqFuB+CLd1F+6
         cS8emUIKUkK2fBPaGxOXnVdYNzsmsez6Hifd2vTfktawMdKNrCxJu7pwCClEn3l/AGEL
         8ysOAW6N8LnZuKYhnhVrf0309tcq/r/VKw/dcw/RP4CFwTKtt46qtYB3dgRT/6Stpd8G
         HZ3+tmNfH14hFE4RzsKUOWYSc4pic3e5QxY5a83nSJ4umtEuGaGQP+IIrCBboG6f1YTv
         N7Bt3+0a/mne9se4J8K9seRb0lMUyLHr+/l4MnruSijt1Z2u9749D8J+R3bvSWm1WnL0
         8T4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017223; x=1797622023;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9FzDpZNH0Mne9nzKyAqjW6/SqCzM9ZJlo27C3IQ+tvA=;
        b=aIiBw8/awM8nc/f1Y8Xr8R2/ltJ7Cwt+cubhIRbx+lY1JoerqZy99muoS/qz3LUHPS
         GF5MtSgm1AEnTpqCOrk2NYt6JU7P9Z+yD59Aj0KNTsWwQlq816WXNY/6DXuMQuZMSmA2
         8a1ZtNHLiocaZ9MECCnBsNHTEqS/282dz0v6tXhGxBlD5DPl3D7hsFcDUcYJMzJWNnAj
         hBvhILGk3w48SQNTWgmmhOGrUCYMoS+7aKIiwsZHovJpI7Mg4C3lY0z0Fvy+KYHg9NTN
         ZsYJFFQFm5R3AeRlHMFhVLhHW8vLKWRwQIVQVZxJF+OR/XQNbsCj64SAmkyAwVcYekSW
         fB3Q==
X-Forwarded-Encrypted: i=1; AL+hErFu+aoOA5DPJC6aPeuTRnsKaFtHXRtQ4jsGosK58hS56sM62lVsbao1KXeAH+ejiytvBvZB6/W6cI6PJu4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/5/X/bhmoP2EPy7JTDJUKG2/Sxqprr5GyRu1J7EoHZpwpHmibB
	K9vAwL+bjhaZoU0OCW3q18JwZ0QZNMk53pWw93DbXa2zIzBE5OzlkIso
X-Gm-Gg: AZFdTZeIIRdyLyT/bJUB6bj4ehW7Sdk5frOAzLL5PjCGcLzr5gDEfsL7e7IiSDTKIPp
	4XO30J0Epqa+erINdCbgDcGE/NT4OUFnMkwA9QxJ0bwWC5EiM6iFCy+TgAlVJyxdXriiEipk1Tz
	PDGddmtsuHs7tdInF0Bb/H5464jvTzhrOe+kPvb63EzwvO3UsVZ3upx3RI3r/QHEkyjouIgFugm
	5wStLMtBJa9FxV+2N8XU67eQ+xCAcc5MA1Wd/gZqzFHhPsShNlZx5adnBBOwduDH0AF/ldVdp36
	WvTICNbspjtWwCJKlyXbsn2WGUr3TO4xny/feQ/cg+DMFRfbGVsYrRT+skoNxvmXCimH/wIWJWt
	jkBxd4k24Lx7tftxS0uApaOkPQnanqah9JbkwIGsDQ5preoHDn1ouYpG+bUg2qENzJ3mtMI0NXZ
	v7hYGR3Tk3QfVzkkguyw8PCpTHF0n44VoNpeiUpXgNtlzZnNwrcHiu1BUE0ZqaScTJjTfrCVXpX
	gS+btGgIgBY7OmcDTcNv7IO6EVVDzMcn0kDYj/mgnse97kGsmwsdm3GUxTUfMtWKYXF8rP0kkjI
	G8gh6wk03kpeYqZO/2L58XrgBZ14et9YJL99zjjclvx6Vz3uPcHoOTzitZy08aMo/GIozn8XPU9
	0w9yhEaGgC3yLLdHhJ1Ht7bMnwPx0TJbRAYMnVt885PPqXBoRtYeWlhuzPjwwAtitFo+8Vjm2Af
	8WsM3IQR9Z50LTEgQuot/y+JdykuNIQULjggKu7K0AKl0wEQgariNb
X-Received: by 2002:a05:600c:1e22:b0:4bc:1e57:f884 with SMTP id 5b1f17b1804b1-4bc27a05f2cmr74437565e9.8.1797017223099;
        Fri, 11 Dec 2026 11:27:03 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a02-3100-a836-1e01-5d72-a69b-091a-58de.310.pool.telefonica.de. [2a02:3100:a836:1e01:5d72:a69b:91a:58de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b3661sm7653130f8f.20.2026.12.11.11.27.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 11:27:02 -0800 (PST)
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Yuri Andriaccio <yurand2000@gmail.com>,
	Luca Abeni <luca.abeni@santannapisa.it>
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	Yuri Andriaccio <yuri.andriaccio@santannapisa.it>,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v7 10/29] sched/deadline: Add dl_init_tg
Date: Fri, 11 Dec 2026 20:26:48 +0100
Message-Id: <20261211192648.62914-1-kmehltretter@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261109163616.195264-11-yurand2000@gmail.com>
References: <20261109163616.195264-1-yurand2000@gmail.com> <20261109163616.195264-11-yurand2000@gmail.com>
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

> +	update_rq_clock(rq);
> +	dl_server_stop(dl_se);
[...]
> +	dl_se->runtime = 0;
> +	dl_se->deadline = 0;
[...]
> +	if (is_active)
> +		dl_server_start(dl_se);

Rewriting an unchanged cpu.rt.max gives the group's servers a fresh
budget. tg_set_rt_bandwidth() calls dl_init_tg() on every write, and
__update_parent_runtime() calls it for the parent's servers too. For a
throttled server, dl_server_stop() cancels the replenishment timer.
dl_server_start() then replenishes at once, because the deadline is 0.

In an arm64 QEMU test (HZ=250, QEMU option -icount), C had
"2000 20000" and E "80000 100000" on CPU 0, and E's task slept 1 ms
every 50 ms. Rewriting C's unchanged value every 2 ms raised C from
10% to 86% of the CPU and cut E from 80% to 13%.

Alternating C's runtime between 2000 and 1900 did the same.
With P at "50000 100000" and its child Q at "10000 100000", rewriting
only Q raised P's own tasks from 40% to 59%.

In Juri's delegation example [1], the container could exceed the cap
on P this way, by rewriting P/crit.

Mathieu's "sched/deadline: Keep the debt of a task across a change of
parameters" [2] looks at the same problem for sched_setattr().

[1] https://lore.kernel.org/all/awfe_r5McCTzr84x@jlelli-thinkpadt14gen4.remote.csb/
[2] https://lore.kernel.org/all/cff3e8c36268d9ce47e4b1a4deaf0d8076965ec0.1795771148.git.mathieu.desnoyers@efficios.com/

Thanks,
Karl
