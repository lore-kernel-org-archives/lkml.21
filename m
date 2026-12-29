Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524242;
	b=R/6Xis5Fr6lBFojNqTw5fgtDbIIIdv+/yad4kjWeuaeq3lZs7xvwoT+zzRai4SeCm+1p
	 kkX8C8zoYNSKgPNl0yXH98V1H6EV2ACzZEjroH/X/VnfCkPX/0kxfRGY+u9+VD7xnUm2B
	 d4N7IEIXfPxaQYls2a8IR6hMMRke9fu/zRUopdzHCARQS24Sb4HRY+Z0DY7JdxpRFHcRE
	 +pwLe3H4OuHeM0hBe8xxGP8SYMlz9L6raMo1S2Wwywdenpn7GStqOXpgntRZL4hmDxR+/
	 Giotor88JskCNfSj8ArOn7M4xb9EcB2iWoeaZOxrWmbWOfRbN3Wx0tYh/tCKYLU9ORA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:X-Status:X-Comparison:X-Evidence-File:
	 Content-Transfer-Encoding;
	bh=nb14B4uv17Ollvuuj7cvEyKlsRuWeTL6M5okj/bvcEg=;
	b=K2F0LxdYFQ0Nw7lSOhvSa0/Gw++7J+ff3dYYbNbJmVaEzg7LyjrBwKIpWVafavAEUAZ1
	 tfXoMPGuvzpAgB2sJ9a/fULoPr1lF5JlbBybN6bIiNeWtGJkMh7Y8JFW3ykZeg9i2zYny
	 /U+BJmzRynW9jkar9PQHPGnUb3CY1nymeiO46EKqoeXRHHI5l2ZGbykkBQlUnyvGvmewp
	 iNDK4SHwcfO5uMEpHS06Qbj7Ezke3FlDfD71rPnC6boleSBp968+dw8JQSN6Fqkk7fghR
	 eHJOnnTcEwMIx/VrGuSiJYsSUJ90GbW2Wrgq/04cZIQX3EcGWBNpEZ3O6Q8RATAafLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RsXJtlw3;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 62002606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62002606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RsXJtlw3
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce3ef8368d2so3433085a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:04:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798524242; x=1799129042; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nb14B4uv17Ollvuuj7cvEyKlsRuWeTL6M5okj/bvcEg=;
        b=RsXJtlw32/KwdMuijhJdU2UpjA5/+tAN9cw/aqUmgHYkCkNvvDpZzJWDxBDXVbPwZM
         pGPx88NGvieenb9suLQDE+PenjFrHj3XQwPR9uzIZUUGO4xbA8KWUGX+CfG5g0aT4Ezm
         REdGzwzCbpTfbiHE8aIqDiFDygtZ4vA9iHTaFgUTrUEB1sDNX0YnEf1F1V29lVQ02QF9
         Qt3fp4TmINB/C7Qs30bC/ekCAs9HBv7ZqJjZ+k1IljFXhuibc9rrxXYVIWOdp6AQcWbS
         nZmevOi4m3o3uhuxy1dfwvC1gU/g3yoK1uHMbPxAqosjLplsTubN58fi8rJnTOtA1uto
         CurQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798524242; x=1799129042;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nb14B4uv17Ollvuuj7cvEyKlsRuWeTL6M5okj/bvcEg=;
        b=R2j0kyV/BRk06rjdXScElVCzocUioX3hZ369ipOxZhQGVU5UCLMWdWI+04vi4NLD8w
         gR/10RBRR/RkS2aNTpLCkTorxYwDztsZlaAdoZ0deSkyn4FGgVFCyPg8PeZX9tjQYGts
         +6Us5MqPcgxiMYiMoNtNvlkYVbUDrjYY24TlrhOijA4VtnbeFgssGuS4kveWSlBWPHlI
         1fpRyUSakNoD+ZX6L427zIlp+9Pr1CqyORkNxpHQ6jMYj8iATZGfJJTGnigW0WuW9+4B
         3DB24pf3WfvyXC7fcEU61s74HQoaVwVuIe/rBBK9BG6htlI5NpnO3yR/d4QG8GO6bHCZ
         d58Q==
X-Forwarded-Encrypted: i=1; AL+hErEqvCbbNJwW038yGmxD+f+4cxSs1fzQ58sKzQ9wYzbPhP6hGta80lJjWEnLs8n5J1t2gR85eaa/HpJgy0k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbCoHYMcp+93kSaiQdF7MIZAthieIUsG2NjYQQNxeduwJ/dYB3
	6Z2o1M2BrhJzmA9bJhaXWB5MYcd2+LgQjvEoDCJ0BWSV5kBdlPEUAyXc
X-Gm-Gg: AZFdTZex4qM3axtCUPjqBsOMcTSvdRat4WhgOkfF2jfXDEjJnvrxYr9pYHMtncxtI2g
	mWWR7ozNS7tylm8J21p4TcGbxxFwCdzSIrmNdDFuvkw9KAAkRswS2p4KsQ0E26Cq64OUFo586C8
	dLtJqHaIlXf7s1yjp+sNtOOd2HI5vmZsN8hFL188VRfeOrA+1Z7MeC9dajJ+RPLTHiPm3wPhYzc
	1pzvGzhTNBSq0O8P7Zj/MnzUhiyiSOqOgOPXdSm0OONi5tv6FiFPw6oT1l/7DuCn4CjRhpcYRnW
	gvsGW5BLOhfPzF3hfLaFpkP3TEJmNHsbiWlZJ45V9x0qWyQMTZIWBX199/4HXje7nlKIV1P06yX
	uLMmNpqQFhAq8HRV/MWGE9qTW/sYUOpTnbPzSGWeXQge5cRpa2y2sgnh+IVg/SqbX5qVYfM8BIa
	IctPPMn8C1KauD95T2NeI7O7icxPIKeWyc0k5+hRCncoHe/67YMi0jG/V1AT+4HuUjHwoefXwzM
	4bfYOnZjp7l9AA/UL5Vfx0SFXGpRtp57WOoYiQKVL6YEEgJnSBe3pwauS0j0lTTERkrcVcaMdBy
	vvft3ZOjt276yH30qEJqbmhbXopMshIofWq5qSbogVqeu41KI1H426sj2c/+UonbbwBh3nSAB4M
	hmNoMW3LNhevUpt7ai4BrbfakfTjW
X-Received: by 2002:a17:90b:39a5:b0:3ac:9ed8:f301 with SMTP id 98e67ed59e1d1-3bbbb7b4640mr11895120a91.30.1798524241570;
        Mon, 28 Dec 2026 22:04:01 -0800 (PST)
Received: from mi-HP-ProDesk-680-G6-PCI-Microtower-PC.mioffice.cn ([43.224.245.226])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb75416c47sm47073136a91.13.2026.12.28.22.03.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:04:01 -0800 (PST)
From: "zhidao su (Xiaomi)" <soolaugust@gmail.com>
To: Xukai Wang <kingxukai@zohomail.com>
Cc: zhidao su <soolaugust@gmail.com>,
	Ingo Molnar <mingo@redhat.com>,
	John Stultz <jstultz@google.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-kernel@vger.kernel.org,
	Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	sched-ext@lists.linux.dev
Subject: Re: [PATCH RFC v4] sched/core: Separate task selection from donor
Date: Tue, 29 Dec 2026 14:03:54 +0800
Message-ID: <20261229060353.2437824-2-soolaugust@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <e2826dcb-ef0b-4553-849e-90856939b6c8@zohomail.com>
References: <20261227-sched-proxy-v4-1-0c32caf2e939@zohomail.com> <20261229031240.2368545-2-soolaugust@gmail.com> <e2826dcb-ef0b-4553-849e-90856939b6c8@zohomail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Comparison: resched_idle retry (RT donor committed as rq->donor with callbacks skipped) vs migrate path (source CPU re-picks the ext task, no callback yet) — same proxy_resched_idle path, so the following __schedule trace adjudicates whether cpu_release() belongs at idle or at the final donor
X-Evidence-File: analysis/proxy-separate-v4-idle-trace-evidence-20261229.md
Content-Transfer-Encoding: 8bit

On Mon, 29 Dec 2026, Xukai Wang wrote:

> idle in those 12 cases? Did the RT donor always take over, or
> did some of the retries end up back in SCX?

Both. I traced the next __schedule calls after proxy_resched_idle() on
7.4-rc6 + scx_simple: 10 hits in 240 iterations.

7 with why=resched_idle: the retry picked the blocked RT donor as rq->donor
(next_class=rt_sched_class, execution task the ext owner) with
released=0, and the CPU saw no cpu_release()/cpu_acquire(). Later
rq->donor returned to ext, still with neither callback.

3 with why=migrate: pick_again re-picked the original ext task (donor=ext);
the next ext -> RT switch did call cpu_release(), then cpu_acquire().

> resolution be transparent to the cpu_release()/cpu_acquire() pair?

Yes. Skip both callbacks when SCX resumes; emit one cpu_release() with the
final donor as args->task when a higher-priority class takes over. That
matches the trace and avoids the pre-patch provisional-pick callback.

I might be missing another case. One correction: deduplicating dmesg
replay, my earlier number was 8/240 hits, all 8 missing cpu_release().
