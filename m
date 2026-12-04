Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387016;
	b=S/eXXvLKpJzjqBomDbODKUK8/qwGdfLAqTsi1DEtl39nNTAIeK8FCU5KIEkRuWEFqfLI
	 Y2X2GPcKK92ppQojd/cP0inFLs3OpIf6svfAu7oY0/bMv9SXdodiKpC6gUe2Q7D9vRrZ0
	 01b9woRt/JtLPk+OijTyzDYixJUhxOXH0d6aYla6moTZyxiDwMF1arjJPAOUJFsPV8YWD
	 FKKaG3fcVBUghJ5aUWOgu7PHk2i1xbVYGGg6ASQrkn47zhnQSeVoFBp+oKftDiZSuROQk
	 /EnGW0Nv/XSERZP5tfugtVTyN5VZXZzmniBTaQhZlM3h7QkuBq4LdXfIDuOiq6H7mlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rHLlOahHvweBkVnR8R4ZcNNcioGtHUgx9Zj4SUp+LEA=;
	b=mIa3QBukQHGYT7zKXBOSi/jqCnvxd2MA25IsGoBR56B0v49mKVMy4dF0lGYOnY7ru13x
	 VKyOA5n48BsunBzGBvWgR0N5FpJtq8xKrLCU9qz6NhWCQzZf/sdw6w+tHbk1CuhYm3XsL
	 h0ImKA8ZxC3THNgkjibjsBn9j9lBjzcDGF9gJ0rBiZn/QZJ7Taivj98XuPkFvunQjdbUi
	 FAA9HIVY0BrU112fojiY6qNSV8Z7ZtBG64/SeVJHQlUA08pZc9oIeHNaL1xqe3o8DGw+7
	 0KEceDfUEmM1tFeVeapaulUGS5ggCwBoVfmcd+/fWp30eTgFWhSGcQH2gI5mCoGsarg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wljG/pOd";
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD265606A332
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 12:23:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD265606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wljG/pOd
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1477695c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 04:23:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796387015; x=1796991815; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rHLlOahHvweBkVnR8R4ZcNNcioGtHUgx9Zj4SUp+LEA=;
        b=wljG/pOdHfMrAIVpb2yO4VaRzxyf5R8LRk7hBj9KcXjdt5mcePRQZmg8VNj1GLEAjF
         ATBoX+IAAjyansHjaMx7TLdEER/mICG+nNWLk1ijm6c2HoRrsK7whI+tgWArfQ+BR5h3
         TdzxpeOgLA5Kp5T2VNTyIqZRBCTyLf+bYWqg6EeJ+/upmvl1NBpR3u28hyif3T1Eleo7
         MqRbAqDXx2n+lHALf9rgRdF3Y/4eKst49wjacmGq7xkLi4RbbKNcFfxgDdEGgvlypiuc
         +2cUF0lo9Hljo/3wOgcYsuh+pSEezmy1y/QXo0vOjOpa0ah2HaXyJsAV6hlHNr809Cjb
         tFeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796387015; x=1796991815;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rHLlOahHvweBkVnR8R4ZcNNcioGtHUgx9Zj4SUp+LEA=;
        b=KEHRtqCFGUzZDCduav00Ry/WlgmOktXVUZq0SEL4ytkLAO4/xzm9oqWPedCl647fXh
         mkd/GGgLaf1tqBMirUj1kVuvpkyKBuVd7oJwLj3ilE4euNZaIKa/BMwQUUv1sPuOjPF2
         MBAQ/NVlIsP+ictS4rtB/umR2KJpQVSVDsnGqL5SBfUNyV8BOtsgxJHJlWox8JS1XBH0
         37H3YRCRiAbY8MXRvkTi7nTnTo2PPRg3ZzG9oCJGgeotVy32wLgrCNRONgkAZNmUl95L
         goaHwEFlyRi9gdQ1EAzrXTihwposF5f2dvPxjcvWNY6e2MMkDKxLhp1OZEXVhSr4VI7U
         R7zg==
X-Forwarded-Encrypted: i=1; AL+hErHHcVFu9hJ0L66e3G2hJf+87vK99ANiTYHb6ZJuh53wzRxLK9JRfsyoSRaAkWBEALlpywl1sIjEhfOnLp8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+bQOgzpja/VsWhcqrLCfA/MHHy3cuJnyaiu7eEW56WQyOVAtYA
	sIP0HcKPU6esPHakOGjNRsXMA2c8yK4IFKrvRtKrmdalivV6sG/Nd5KA
X-Gm-Gg: AZFdTZfSI1UugoXSER5l7THKtjNilhZlu2qWjT++ob8lc2GtQzwAxPDmUix4VY++jTw
	wRg2Skdya8BBpl2E5+bEgak4oP210ko5Wy4L/SsqywEwDujXAlYtDtd8Z4jJSFFdVVeXgmZaU3P
	DKfWDJKt1pnpdPuuNyv01njL0EXiVCvZJmNGBJmE0DCPVLjG9hBB7pI1Ha6AZsr7gbOjR1ZR79V
	Vshp5abApwV+/vVFg6GIEuQSel7+1MCm3A6I2r+AL/U1KT2YbEqThOkVR+MlWD5/5bNds7+fUfB
	DcK8Rbi/RWhpcfLmreYc+6B+54Ry7vwZCpPP3YsjYjn1fjPof9+K081vfaJN2uEH3uteCF1ccEy
	S3CPovK8dz3Ofw3bEMQDQPYHVtwGuUPT5HpKPwJOV5Q42PeLhGyDjfU4t98wHux1AYy2F/VNWP5
	+RZBZhGT3LMEpt9iwJfeAu6dv0uVvGBX4orvLdgigomv8MohPHhocjsN15NWlBjbdlJpRNNhDR9
	e8i8bAXlvUfF8kcnjIeobMqKwkydppLB5y4gB/G0Hem7EhQNUXbzjEVlDIGvMMfkndEHEgH3IiZ
	7tBqIun/DAtCBjD3gzZgXJDoM3LSRhKqZyx5XJl+oWaj8xRVb+KozAI0xgs+MhBgkw==
X-Received: by 2002:a05:7022:b18a:10b0:1b5:87b6:2906 with SMTP id a92af1059eb24-1b5d70c37eemr1890729c88.13.1796387014633;
        Fri, 04 Dec 2026 04:23:34 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642f101sm7336851c88.5.2026.12.04.04.23.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 04:23:34 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Andrea Righi <arighi@nvidia.com>
Cc: Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Changwoo Min <changwoo@igalia.com>,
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
	Shuah Khan <shuah@kernel.org>,
	Kuba Piecuch <jpiecuch@google.com>,
	Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>,
	Hui Su <sh_def@163.com>,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH sched_ext/for-7.5 1/2] sched_ext: idle: Don't stack a sync wakee behind a higher-class task
Date: Fri,  4 Dec 2026 12:23:24 +0000
Message-ID: <20261204122324.579433-1-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axJk5TQEcU73dz8O@gpd4>
References: <axJk5TQEcU73dz8O@gpd4>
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

Hi Andrea,

Thanks for the review. I agree that this doesn't fix the root cause,
but I looked at the callers and couldn't find a better fix that would
work upstream. pipe_write() and sock_def_readable() use a sync wakeup on
purpose, so that the reader runs soon, and at that point they can't
know whether the writer keeps running. fair copes with this:
select_idle_sibling() moves the wakee to an idle CPU when the waker's
CPU is busy. The ext shortcut picks the waker's CPU even while other
CPUs are idle, so behind an RT or DL waker, the wakee can wait for the
dl_server for up to about a second.

If you have a solution in mind, or can share the direction, I'm happy
to implement it. Or I can drop the patch if you prefer to keep it as it
is.

Thanks,
Hang
