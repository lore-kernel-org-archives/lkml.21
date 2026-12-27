Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798414091;
	b=q3mhKkbV+Tew0ipuTwaKCSfPWeUtyxZ3M8dadYQbm4pIynSSO/9TneaCHYumk0riNtyB
	 GI7MkgdIqLvBhe81sBVHenxxcMFPA4fMI/eHxLjITtNwWOmSwErAoqls+1SXU7yxlNCSR
	 f5R3rlr6DN7BQiipLCR1bWyqRq2mGGdAqvY+nSEET/xjMFXV8kBjyFgiLaCdZLjGX09Ko
	 6cMJT22epEgfwnOHolk60CjmbbVgJpmihu8ZgQSwgu6hP2JVX8HrFyT5KdWm0y1T9CmBI
	 H7NLXQ15IRA7EFYp48kGe0hZHJGUi++My5RVbXpVYQDOKhAE6I1EQk0NYRzbd2R0JhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798414091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=mCclrvXhl+H70wi0VxT4TWl1YrxHvjp3eofgvEkMURo=;
	b=mF+MPTT/uwHBVX9hwpJ8v48uGNyhc5ldS3Dzue3VahHGM5KPrHdic5nEKDKxn2v0mTJY
	 UUAk4gN7S6f1RETCFCRKw206BelnSRlWv657MCC+mxkCtHhD2/4TyslO6CBFjgMPk5ryM
	 5efjMvPj7HTDKs+RFQJ70tJBOQvaMidcJxTiBLXkdjiyX2D0LsKTDr3m2a/GzNKYLduZj
	 PwxM1czuWMrMRP72oROIX88a8jRtz3ytkY7OgB+thAJKTHSzHxgVPE5R85isiiihbaJzk
	 4HF+cE1G2TtiPrb5+FqLaX2lHlVgcJ5D1fpsDt1nhcO91+LUhFHGBiZ7/uLenMYyexw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=layalina.io;
	spf=pass smtp.mailfrom=layalina.io;
	dkim=pass header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hLI2i7v4;
	arc=none smtp.remote-ip=74.125.225.136
Received: from mail-wm2-f8.google.com (mail-wm2-f8.google.com [74.125.225.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D00A6606A32A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 23:28:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D00A6606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=layalina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=layalina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hLI2i7v4
Received: by mail-wm2-f8.google.com with SMTP id 5b1f17b1804b1-4bbae12ef5aso9406965e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 15:28:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=layalina-io.20260707.gappssmtp.com; s=20260707; t=1798414089; x=1799018889; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mCclrvXhl+H70wi0VxT4TWl1YrxHvjp3eofgvEkMURo=;
        b=hLI2i7v45vOmAHawMcMmj0MWEt/AgfAh4cxHC+8gGFj2eMNOr2OiIPpmm79tUOeZlg
         zV+VlQ2609wWzmJdOd3rmTJOywWVOEH9BA6Oawmz4S+iN5a4byJH1vb+RE4WEYvMUT0m
         uKCqR1Z9aG1l/yOPg9OzcjgTB5dDwCcZ2lOc0is+EuFUwhXbssltsDnEbu2zqMoosA6D
         ZggkpnQMuedOQPPmfnIzydnWjW3tqTphSesIXqBPaTscBOCqlueMMZDcwDfKkrQ26G5y
         vuVHq+EnMU6NCpV3pFxOCZRMuP6IZguVUfl8+kcArn1LaAxGF6/MQDbEea9i55avi0yL
         m1Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798414089; x=1799018889;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mCclrvXhl+H70wi0VxT4TWl1YrxHvjp3eofgvEkMURo=;
        b=B6VJNy1/HSwFa1bKqlaFUVGYFy/a3sMaGpKyzaE1VKa/fyiRt6AzRZIHgLRhw72MRk
         YTcJSLYVM7DY9QEkMEtp/DG776qf0d9QMpdxwj76zEuC5slSVtR/33hCk92GgPUNEH4+
         ynbp1HavbEbfSIRjMZDLPs+c/sOTdGzFBHFvmyDYri6CVnTXfG/S+q0/bFi3EixtF+Ow
         GECB5q9qt3KQMxedH+hoUSJrmE8twzscVLfi2W2DgHYzJ50IronTBX33naNsi5/82gCw
         +nG967fCrSeK4synC9SbGdLTONPgHR9JIWgBPacl2xcQfn82bfbrzfWKdBGUfC5sbHeD
         f8Xg==
X-Forwarded-Encrypted: i=1; AL+hErF8JD0DH9ROl7Z+WBNZX9c6ddtbmAQmr6IDwVDTYkcaQeq37w0PNz0hkN0CqW17y6tOySq0ucFvo+d8pJM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsT5v2LFvhQLAttvT4XRCOfU/PHa/zJtrp5drXvdMGPV5owch/
	RRDvgp0nTxR+JGaAJ36NTXEOOzgmdGI+V/VDLe7XNYeiLSurM8drVKwOwmTSzgcEYqg=
X-Gm-Gg: AZFdTZfApplmxVIAYtpQVguuY6V/RsGpFbPp3VkzkD94UrSnThCfEStPy/UfnnA9ig3
	h29qPdKjUvtSpeAOR+vScUIQVyFv6FcyAMgpqH+ZW/0yEfzuCCxrfrACysbnKmlbhVbUFazNBMp
	oG/iZdLmrbYD48d/GEs7IuvMI8hX3IpWK3aOc6Ll99/9qB/RO1CAJfjwMZHK1TfL5Qh594mE6yG
	wLYvrv5zsC6+MclJ3WJQ3E/3OUuhuOwBOmgR7XjmuHu06zk+7OAEGIeAFgfYkF1Fi2iRvwj/Im5
	5pNkqz1xDIUoj0hVEzc764KPGawkUcafYC7HTrpUXTVA4lNVkDRWXqGeK0cVdq+HuPqZr+lrln0
	qTYmmkSS/KwGZKjOSRdnvBlLEu7zCjbnM2m6+AzIRB8f+Tt/V39y/an6kbnxJKIq8/YA5gtOHIl
	FJfGSORu3OQgt1dxros346XdjbtEwc8IIyMmlZiLeuWh9dTiXcUnlOBmX+EWftQfkZu7W4TbsKg
	o8yCk6p/CEr4w+kddhxQROmPiq16FWOG9Z/QLzfmN6zyHfssUiIG/b8Z/88F91Shi69U1NX7x46
	AvKDmlttLJYvbQ+CzG1RbZ4FFBPjoyIUI12GqQQAL6s=
X-Received: by 2002:a05:600c:a00e:b0:4bd:98d7:bc3e with SMTP id 5b1f17b1804b1-4bdcf8b222bmr320522605e9.24.1798414089199;
        Sun, 27 Dec 2026 15:28:09 -0800 (PST)
Received: from aerith ([37.38.24.173])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm33880340f8f.55.2026.12.27.15.28.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 15:28:08 -0800 (PST)
From: Qais Yousef <qyousef@layalina.io>
To: Ingo Molnar <mingo@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>
Cc: Juri Lelli <juri.lelli@redhat.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	John Stultz <jstultz@google.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Tim Chen <tim.c.chen@linux.intel.com>,
	"Chen, Yu C" <yu.c.chen@intel.com>,
	Thomas Gleixner <tglx@kernel.org>,
	linux-kernel@vger.kernel.org,
	Qais Yousef <qyousef@layalina.io>
Subject: [PATCH v4 06/11] sched/fair: Add new perf_est to improve rampup time
Date: Mon, 28 Dec 2026 02:27:15 +0300
Message-ID: <20261227232720.37002-7-qyousef@layalina.io>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261227232720.37002-1-qyousef@layalina.io>
References: <20261227232720.37002-1-qyousef@layalina.io>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Utilization invariance can cause big delays. When tasks are running,
accumulate non-invariant version of utilization to help tasks to settle
down to their new util_avg values faster.

Keep track of delta_exec during runnable across activations to help
update perf_est for a long running task accurately. The new perf_est
signal mimics util_est (inherently an extension of util_est). New
tracepoints were added to track it similar to util_est.

Before this patch a busy task ramping up would experience the
following transitions, running on M1 Mac Mini

                            rampup-6338 util_avg running
     ┌─────────────────────────────────────────────────────────────────────────┐
986.0┤                                                               ▄▄▄▄▄▟▀▀▀▀│
     │                                                        ▗▄▄▟▀▀▀▘         │
     │                                                    ▗▄▟▀▀                │
     │                                                 ▄▟▀▀                    │
739.5┤                                              ▄▟▀▘                       │
     │                                           ▗▄▛▘                          │
     │                                         ▗▟▀                             │
493.0┤                                       ▗▛▀                               │
     │                                    ▗▄▛▀                                 │
     │                                  ▄▟▀                                    │
     │                                ▄▛▘                                      │
246.5┤                             ▗▟▀▘                                        │
     │                          ▄▟▀▀                                           │
     │                      ▗▄▄▛▘                                              │
     │                 ▗▄▄▄▟▀                                                  │
  0.0┤  ▗         ▗▄▄▟▀▀                                                       │
     └┬───────┬───────┬───────┬───────┬───────┬───────┬───────┬───────┬───────┬┘
    1.700   1.733   1.767   1.800   1.833   1.867   1.900   1.933   1.967 2.000

───────────────── rampup-6338 util_avg running residency (ms) ──────────────────
0.0   ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 5.5
15.0  ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 7.9
36.0  ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 8.0
57.0  ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 8.0
78.0  ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 7.9
98.0  ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 5.0
117.0 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 5.0
137.0 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 5.0
156.0 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 4.0
176.0 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 3.0
191.0 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 4.0
211.0 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 4.0
230.0 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 3.0
248.0 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 3.0
266.0 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 2.0
277.0 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 3.0
294.0 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 2.6
311.0 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 2.4
327.0 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 2.0
340.0 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 3.0
358.0 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 2.0
371.0 ▇▇▇▇▇▇▇▇▇ 1.0
377.0 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 2.0
389.0 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 2.0
401.0 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 2.0
413.0 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 3.0
431.0 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 2.0
442.0 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 2.0
456.0 ▇▇▇▇▇▇▇▇▇ 1.0

───────────────────────── Sum Time Running on CPU (ms) ─────────────────────────
CPU0.0 ▇▇▇▇▇ 90.39
CPU4.0 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 1156.93

                            6338 rampup CPU0.0 Frequency
    ┌──────────────────────────────────────────────────────────────────────────┐
2.06┤                                ▛▀▀                                       │
    │                                ▌                                         │
    │                                ▌                                         │
    │                                ▌                                         │
1.70┤                             ▛▀▀▘                                         │
    │                             ▌                                            │
    │                             ▌                                            │
1.33┤                         ▗▄▄▄▌                                            │
    │                         ▐                                                │
    │                         ▐                                                │
    │                         ▐                                                │
0.97┤                     ▗▄▄▄▟                                                │
    │                     ▐                                                    │
    │                     ▐                                                    │
    │                     ▐                                                    │
0.60┤  ▗         ▗▄▄▄▄▄▄▄▄▟                                                    │
    └┬───────┬───────┬───────┬───────┬────────┬───────┬───────┬───────┬───────┬┘
   1.700   1.733   1.767   1.800   1.833    1.867   1.900   1.933   1.967 2.000

                            6338 rampup CPU4.0 Frequency
    ┌──────────────────────────────────────────────────────────────────────────┐
3.20┤                                                    ▐▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀│
    │                                                    ▐                     │
    │                                                  ▛▀▀                     │
    │                                                  ▌                       │
2.78┤                                               ▐▀▀▘                       │
    │                                             ▗▄▟                          │
    │                                             ▌                            │
2.35┤                                          ▗▄▄▌                            │
    │                                          ▐                               │
    │                                        ▄▄▟                               │
    │                                        ▌                                 │
1.93┤                                     ▗▄▄▌                                 │
    │                                     ▐                                    │
    │                                     ▐                                    │
    │                                     ▐                                    │
1.50┤                                  ▗▄▄▟                                    │
    └┬───────┬───────┬───────┬───────┬────────┬───────┬───────┬───────┬───────┬┘
   1.700   1.733   1.767   1.800   1.833    1.867   1.900   1.933   1.967 2.000

───────────────── 6338 rampup CPU0.0 Frequency residency (ms) ──────────────────
0.6   ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 37.300000000000004
0.972 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 15.0
1.332 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 15.0
1.704 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 11.0
2.064 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 12.1

───────────────── 6338 rampup CPU4.0 Frequency residency (ms) ──────────────────
1.5   ▇▇▇▇▇▇▇▇▇▇ 11.9
1.956 ▇▇▇▇▇▇▇▇ 10.0
2.184 ▇▇▇▇▇▇▇▇ 10.0
2.388 ▇▇▇▇▇▇▇▇▇ 11.0
2.592 ▇▇▇▇▇▇▇▇ 10.0
2.772 ▇▇▇▇▇▇▇▇ 10.0
2.988 ▇▇▇▇▇▇▇▇ 10.0
3.204 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 85.3

After the patch the response is improved to rampup frequencies faster
and migrate from little quicker

                           rampup-2234 util_avg running
   ┌───────────────────────────────────────────────────────────────────────────┐
984┤                                                                ▗▄▄▄▄▄▛▀▀▀▀│
   │                                                          ▄▄▟▀▀▀▀          │
   │                                                     ▄▄▟▀▀                 │
   │                                                  ▄▟▀▘                     │
738┤                                               ▄▟▀▘                        │
   │                                            ▗▟▀▘                           │
   │                                          ▗▟▀                              │
492┤                                        ▗▟▀                                │
   │                                      ▗▟▀                                  │
   │                                     ▟▀                                    │
   │                                   ▄▛▘                                     │
246┤                                 ▗▟▘                                       │
   │                               ▗▟▀                                         │
   │                             ▗▟▀                                           │
   │                           ▗▟▀                                             │
  0┤                       ▄▄▄▛▀                                               │
   └┬───────┬───────┬────────┬───────┬───────┬───────┬────────┬───────┬───────┬┘
  1.700   1.733   1.767    1.800   1.833   1.867   1.900    1.933   1.967 2.000

───────────────── rampup-2234 util_avg running residency (ms) ──────────────────
0.0   ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 5.6000000000000005
15.0  ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 8.0
39.0  ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 5.0
61.0  ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 4.0
85.0  ▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 2.0
99.0  ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 3.0
120.0 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 3.0
144.0 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 2.0
160.0 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 2.0
176.0 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 2.0
192.0 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 2.0
210.0 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 2.0
228.0 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 2.0
246.0 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 2.0
263.0 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 2.0
282.0 ▇▇▇▇▇▇▇ 1.0
291.0 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 2.0
309.0 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 2.0
327.0 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 2.0
344.0 ▇▇▇▇▇▇▇ 1.0
354.0 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 2.0
373.0 ▇▇▇▇▇▇▇ 1.0
382.0 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 2.0
400.0 ▇▇▇▇▇▇▇ 1.0
408.0 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 2.0
425.0 ▇▇▇▇▇▇▇ 1.0
434.0 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 2.0
452.0 ▇▇▇▇▇▇▇ 1.0

                            2234 rampup CPU1.0 Frequency
    ┌──────────────────────────────────────────────────────────────────────────┐
2.06┤                             ▐▀                                           │
    │                             ▐                                            │
    │                             ▐                                            │
    │                             ▐                                            │
1.70┤                            ▛▀                                            │
    │                            ▌                                             │
    │                            ▌                                             │
1.33┤                           ▄▌                                             │
    │                           ▌                                              │
    │                           ▌                                              │
    │                           ▌                                              │
0.97┤                         ▗▄▌                                              │
    │                         ▐                                                │
    │                         ▐                                                │
    │                         ▐                                                │
0.60┤                      ▗▄▄▟                                                │
    └┬───────┬───────┬───────┬───────┬────────┬───────┬───────┬───────┬───────┬┘
   1.700   1.733   1.767   1.800   1.833    1.867   1.900   1.933   1.967 2.000

                            2234 rampup CPU4.0 Frequency
    ┌──────────────────────────────────────────────────────────────────────────┐
3.10┤                                                            ▐▀▀▀▀▀▀▀▀▀▀▀▀▀│
    │                                                 ▛▀▀▀▀▀▀▀▀▀▀▀             │
    │                                                 ▌                        │
    │                                            ▐▀▀▀▀▘                        │
2.70┤                                            ▐                             │
    │                                        ▐▀▀▀▀                             │
    │                                        ▐                                 │
2.30┤                                      ▛▀▀                                 │
    │                                      ▌                                   │
    │                                   ▐▀▀▘                                   │
    │                                   ▐                                      │
1.90┤                                 ▐▀▀                                      │
    │                                 ▐                                        │
    │                               ▗▄▟                                        │
    │                               ▐                                          │
1.50┤                              ▗▟                                          │
    └┬───────┬───────┬───────┬───────┬────────┬───────┬───────┬───────┬───────┬┘
   1.700   1.733   1.767   1.800   1.833    1.867   1.900   1.933   1.967 2.000

───────────────────────── Sum Time Running on CPU (ms) ─────────────────────────
CPU1.0 ▇▇▇▇ 32.53
CPU4.0 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 540.3

───────────────── 2234 rampup CPU1.0 Frequency residency (ms) ──────────────────
0.6   ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 12.1
0.972 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 6.5
1.332 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 3.7
1.704 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 5.5
2.064 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 4.8

───────────────── 2234 rampup CPU4.0 Frequency residency (ms) ──────────────────
1.5   ▇▇▇▇▇ 4.0
1.728 ▇▇▇▇▇▇▇▇▇▇ 8.0
1.956 ▇▇▇▇▇▇▇▇▇▇▇▇ 9.0
2.184 ▇▇▇▇▇▇▇▇▇▇▇▇ 9.0
2.388 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 11.0
2.592 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 16.0
2.772 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 18.0
2.988 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 47.0
3.096 ▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇▇ 53.4

Signed-off-by: Qais Yousef <qyousef@layalina.io>
---
 include/linux/sched.h        |   2 +
 include/trace/events/sched.h |   8 ++
 kernel/sched/core.c          |   3 +
 kernel/sched/debug.c         |   3 +
 kernel/sched/fair.c          | 153 ++++++++++++++++++++++++++++++++---
 5 files changed, 157 insertions(+), 12 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index 4b592b2ad58e3..b41b1413e52f3 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -517,6 +517,7 @@ struct sched_avg {
 	unsigned long			runnable_avg;
 	unsigned long			util_avg;
 	unsigned int			util_est;
+	unsigned int			perf_est;
 } ____cacheline_aligned;
 
 /*
@@ -588,6 +589,7 @@ struct sched_entity {
 					/* hole */
 
 	u64				exec_start;
+	u64				delta_exec;
 	u64				sum_exec_runtime;
 	u64				prev_sum_exec_runtime;
 	u64				vruntime;
diff --git a/include/trace/events/sched.h b/include/trace/events/sched.h
index 535860581f159..63f2a6321c16d 100644
--- a/include/trace/events/sched.h
+++ b/include/trace/events/sched.h
@@ -870,6 +870,14 @@ DECLARE_TRACE(sched_util_est_se,
 	TP_PROTO(struct sched_entity *se),
 	TP_ARGS(se));
 
+DECLARE_TRACE(sched_perf_est_cfs,
+	TP_PROTO(struct cfs_rq *cfs_rq),
+	TP_ARGS(cfs_rq));
+
+DECLARE_TRACE(sched_perf_est_se,
+	TP_PROTO(struct sched_entity *se),
+	TP_ARGS(se));
+
 DECLARE_TRACE(sched_update_nr_running,
 	TP_PROTO(struct rq *rq, int change),
 	TP_ARGS(rq, change));
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index c487ec6103e5d..5f82f08623149 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -116,6 +116,8 @@ EXPORT_TRACEPOINT_SYMBOL_GPL(sched_cpu_capacity_tp);
 EXPORT_TRACEPOINT_SYMBOL_GPL(sched_overutilized_tp);
 EXPORT_TRACEPOINT_SYMBOL_GPL(sched_util_est_cfs_tp);
 EXPORT_TRACEPOINT_SYMBOL_GPL(sched_util_est_se_tp);
+EXPORT_TRACEPOINT_SYMBOL_GPL(sched_perf_est_cfs_tp);
+EXPORT_TRACEPOINT_SYMBOL_GPL(sched_perf_est_se_tp);
 EXPORT_TRACEPOINT_SYMBOL_GPL(sched_update_nr_running_tp);
 EXPORT_TRACEPOINT_SYMBOL_GPL(sched_compute_energy_tp);
 EXPORT_TRACEPOINT_SYMBOL_GPL(sched_entry_tp);
@@ -4670,6 +4672,7 @@ static void __sched_fork(u64 clone_flags, struct task_struct *p)
 
 	p->se.on_rq			= 0;
 	p->se.exec_start		= 0;
+	p->se.delta_exec		= 0;
 	p->se.sum_exec_runtime		= 0;
 	p->se.prev_sum_exec_runtime	= 0;
 	p->se.nr_migrations		= 0;
diff --git a/kernel/sched/debug.c b/kernel/sched/debug.c
index 98fc26ea5cdcc..2ab13adce64ef 100644
--- a/kernel/sched/debug.c
+++ b/kernel/sched/debug.c
@@ -1126,6 +1126,8 @@ void print_cfs_rq(struct seq_file *m, int cpu, struct cfs_rq *cfs_rq)
 			cfs_rq->avg.util_avg);
 	SEQ_printf(m, "  .%-30s: %u\n", "util_est",
 			cfs_rq->avg.util_est);
+	SEQ_printf(m, "  .%-30s: %u\n", "perf_est",
+			cfs_rq->avg.perf_est);
 	SEQ_printf(m, "  .%-30s: %ld\n", "removed.load_avg",
 			cfs_rq->removed.load_avg);
 	SEQ_printf(m, "  .%-30s: %ld\n", "removed.util_avg",
@@ -1520,6 +1522,7 @@ void proc_sched_show_task(struct task_struct *p, struct pid_namespace *ns,
 	P(se.avg.util_avg);
 	P(se.avg.last_update_time);
 	PM(se.avg.util_est, ~UTIL_AVG_UNCHANGED);
+	P(se.avg.perf_est);
 #ifdef CONFIG_UCLAMP_TASK
 	__PS("uclamp.min", p->uclamp_req[UCLAMP_MIN].value);
 	__PS("uclamp.max", p->uclamp_req[UCLAMP_MAX].value);
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 21d168bc1359d..40c090f4eb5bb 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -1389,6 +1389,7 @@ static s64 update_se(struct rq *rq, struct sched_entity *se)
 		 */
 		running->se.exec_start = now;
 		running->se.sum_exec_runtime += delta_exec;
+		running->se.delta_exec += delta_exec;
 
 		trace_sched_stat_runtime(running, delta_exec);
 		account_group_exec_runtime(running, delta_exec);
@@ -1407,7 +1408,6 @@ static s64 update_se(struct rq *rq, struct sched_entity *se)
 		__schedstat_set(stats->exec_max,
 				max(delta_exec, stats->exec_max));
 	}
-
 	return delta_exec;
 }
 
@@ -6097,6 +6097,10 @@ static inline void util_est_update(struct sched_entity *se)
 #define DO_DETACH	0x08
 #define UPDATE_UTIL_EST	0x10
 
+static inline void util_perf_update(struct cfs_rq *cfs_rq,
+				    struct task_struct *p,
+				    bool running, bool unchanged);
+
 /* Update task and its cfs_rq load average */
 static inline void update_load_avg(struct cfs_rq *cfs_rq, struct sched_entity *se, int flags)
 {
@@ -6139,8 +6143,12 @@ static inline void update_load_avg(struct cfs_rq *cfs_rq, struct sched_entity *s
 			update_tg_load_avg(cfs_rq);
 	}
 
-	if (flags & UPDATE_UTIL_EST)
+	if (flags & UPDATE_UTIL_EST) {
+		bool unchanged = READ_ONCE(se->avg.util_est) & UTIL_AVG_UNCHANGED;
+
 		util_est_update(se);
+		util_perf_update(cfs_rq, task_of(se), false, unchanged);
+	}
 }
 
 /*
@@ -6204,9 +6212,14 @@ static inline unsigned long _task_util_est(struct task_struct *p)
 	return READ_ONCE(p->se.avg.util_est) & ~UTIL_AVG_UNCHANGED;
 }
 
+static inline unsigned long _task_perf_est(struct task_struct *p)
+{
+	return READ_ONCE(p->se.avg.perf_est);
+}
+
 static inline unsigned long task_util_est(struct task_struct *p)
 {
-	return max(task_util(p), _task_util_est(p));
+	return max3(task_util(p), _task_util_est(p), _task_perf_est(p));
 }
 
 static inline void util_est_enqueue(struct cfs_rq *cfs_rq,
@@ -6241,6 +6254,109 @@ static inline void util_est_dequeue(struct cfs_rq *cfs_rq,
 	trace_sched_util_est_cfs_tp(cfs_rq);
 }
 
+static inline void util_perf_enqueue(struct cfs_rq *cfs_rq,
+				     struct task_struct *p)
+{
+	unsigned int enqueued;
+
+	if (!sched_feat(UTIL_EST))
+		return;
+
+	enqueued  = cfs_rq->avg.perf_est;
+	enqueued += _task_perf_est(p);
+	WRITE_ONCE(cfs_rq->avg.perf_est, enqueued);
+
+	trace_sched_perf_est_cfs_tp(cfs_rq);
+}
+
+static inline void util_perf_dequeue(struct cfs_rq *cfs_rq,
+				     struct task_struct *p)
+{
+	unsigned int enqueued;
+
+	if (!sched_feat(UTIL_EST))
+		return;
+
+	enqueued  = cfs_rq->avg.perf_est;
+	enqueued -= min_t(unsigned int, enqueued, _task_perf_est(p));
+	WRITE_ONCE(cfs_rq->avg.perf_est, enqueued);
+
+	trace_sched_perf_est_cfs_tp(cfs_rq);
+}
+
+/*
+ * Update perf_est for a running task ignoring utilization invariance so that
+ * if the task suddenly becomes busy it will rampup quickly to settle down to
+ * its new util_avg. It has a constant rampup time on all systems.
+ *
+ * When @running is false (sleep dequeue), slowly decay perf_est like util_est.
+ */
+static inline void util_perf_update(struct cfs_rq *cfs_rq,
+				    struct task_struct *p,
+				    bool running, bool unchanged)
+{
+	unsigned int prev_perf = _task_perf_est(p);
+	struct sched_entity *se = &p->se;
+	unsigned int base, perf, rq_perf;
+	u64 delta;
+
+	if (!sched_feat(UTIL_EST))
+		return;
+
+	if (!running) {
+		unsigned int util = max(task_util(p), _task_util_est(p));
+
+		if (unchanged)
+			return;
+
+		perf = prev_perf;
+		/* Slowly decay like util_est */
+		if (perf <= util || perf - util < UTIL_EST_MARGIN) {
+			perf = 0;
+		} else {
+			unsigned int diff = perf - task_util(p);
+
+			perf <<= UTIL_EST_WEIGHT_SHIFT;
+			perf  -= diff;
+			perf >>= UTIL_EST_WEIGHT_SHIFT;
+			if (perf <= util || perf - util < UTIL_EST_MARGIN)
+				perf = 0;
+		}
+		WRITE_ONCE(se->avg.perf_est, perf);
+		se->delta_exec = 0;
+
+		trace_sched_perf_est_se_tp(se);
+		return;
+	}
+
+	delta = se->delta_exec / 1024; /* PELT 1ms = 1024us */
+	base = max(prev_perf, _task_util_est(p));
+	perf = approximate_util_avg(base, delta);
+
+	/*
+	 * Keep accumulating delta_exec if it is too small to cause
+	 * a change, unless perf_est is already saturated.
+	 */
+	if (perf != base || base >= SCHED_CAPACITY_SCALE)
+		se->delta_exec = 0;
+
+	/* Update root cfs_rq perf_est */
+	if (perf != prev_perf) {
+		WRITE_ONCE(se->avg.perf_est, perf);
+		trace_sched_perf_est_se_tp(se);
+
+		rq_perf = cfs_rq->avg.perf_est;
+		rq_perf -= min_t(unsigned int, rq_perf, prev_perf);
+		rq_perf += perf;
+		WRITE_ONCE(cfs_rq->avg.perf_est, rq_perf);
+
+		trace_sched_perf_est_cfs_tp(cfs_rq);
+
+		/* Trigger cpufreq update */
+		cfs_rq_util_change(cfs_rq, 0);
+	}
+}
+
 static inline unsigned long get_actual_cpu_capacity(int cpu)
 {
 	unsigned long capacity = arch_scale_cpu_capacity(cpu);
@@ -8264,8 +8380,10 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
 	 * Let's add the task's estimated utilization to the cfs_rq's
 	 * estimated utilization, before we update schedutil.
 	 */
-	if (!p->se.sched_delayed || (flags & ENQUEUE_DELAYED))
+	if (!p->se.sched_delayed || (flags & ENQUEUE_DELAYED)) {
 		util_est_enqueue(cfs_rq, p);
+		util_perf_enqueue(cfs_rq, p);
+	}
 
 	update_curr_eevdf(cfs_rq);
 
@@ -8464,8 +8582,10 @@ static bool dequeue_task_fair(struct rq *rq, struct task_struct *p, int flags)
 		return true;
 	}
 
-	if (!p->se.sched_delayed)
+	if (!p->se.sched_delayed) {
 		util_est_dequeue(&rq->cfs, p);
+		util_perf_dequeue(&rq->cfs, p);
+	}
 
 	if (!__dequeue_task(rq, p, flags))
 		return false;
@@ -9461,9 +9581,8 @@ cpu_util(int cpu, struct task_struct *p, int dst_cpu, int boost)
 	}
 
 	if (sched_feat(UTIL_EST)) {
-		unsigned long util_est;
-
-		util_est = READ_ONCE(cfs_rq->avg.util_est);
+		unsigned long util_est = READ_ONCE(cfs_rq->avg.util_est);
+		unsigned long perf_est = READ_ONCE(cfs_rq->avg.perf_est);
 
 		/*
 		 * During wake-up @p isn't enqueued yet and doesn't contribute
@@ -9491,12 +9610,15 @@ cpu_util(int cpu, struct task_struct *p, int dst_cpu, int boost)
 		 * The additional check "current == p" is required to further
 		 * reduce the race window.
 		 */
-		if (dst_cpu == cpu)
+		if (dst_cpu == cpu) {
 			util_est += _task_util_est(p);
-		else if (p && unlikely(task_on_rq_queued(p) || current == p))
+			perf_est += _task_perf_est(p);
+		} else if (p && unlikely(task_on_rq_queued(p) || current == p)) {
 			lsub_positive(&util_est, _task_util_est(p));
+			lsub_positive(&perf_est, _task_perf_est(p));
+		}
 
-		util = max(util, util_est);
+		util = max3(util, util_est, perf_est);
 	}
 
 	return min(util, arch_scale_cpu_capacity(cpu));
@@ -10459,8 +10581,11 @@ static void put_prev_task_fair(struct rq *rq, struct task_struct *prev, struct t
 	se = &prev->se;
 	WARN_ON_ONCE(cfs_rq->curr != se);
 	cfs_rq->curr = NULL;
-	if (se->on_rq)
+	if (se->on_rq) {
 		__enqueue_entity(cfs_rq, se);
+		if (!se->sched_delayed)
+			util_perf_update(cfs_rq, prev, true, false);
+	}
 }
 
 /*
@@ -15443,6 +15568,10 @@ static void task_tick_fair(struct rq *rq, struct task_struct *curr, int hrtick)
 		se = &curr->se;
 		reweight_eevdf(cfs_rq, se, weight, se->on_rq);
 
+		/* Update perf_est after entity_tick() updates delta_exec and util_avg */
+		if (!se->sched_delayed)
+			util_perf_update(&rq->cfs, curr, true, false);
+
 		if (!hrtick) {
 			for_each_sched_entity_bl(se, cfs_rq)
 				update_cfs_rq_h_load(group_cfs_rq(se), se, cfs_rq);
-- 
2.53.0

