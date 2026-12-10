Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935362;
	b=eTL6O2Q8Eto5n3lfF8fvJEu3WY8eRgG017DdJyFp9t+gIpqsRr553f2vbmvPsdEcyNzS
	 YT5qxxqkm822h3o8zw4IZ5kx7XIrQdIeWBdL+jSVJ+rmZ+vfXNLeC+JGnNpf5Ml+UwHVh
	 gem2OlGZ/xTjSq5fvbmD1o/pxi/mPkTrRIrxc5zx7JwdvdXYElR7TdHjqadDSrK0vltLX
	 3sNdCiyNJAJOiMt5VABOcwPHpG1hjyK4teznaUBYdCel+rW/BlAZE5x7BFQS6D8adrAWr
	 oHNKwXArhMTXddw/Y4ihD+fUQSmwedU1526Pd6xqdf8QJ89xSR0xI/D85Wx9QoHEwoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=SVR7xA199FlN1QMFxJVLQrP+Rle6kBxZaD3Opp4+TE8=;
	b=NETsJkqD0DpjfO/8FR8IPxA4Sp0r8DkT0niqqhpnusr0/4aevH0CWFnsoddfv+Q773qi
	 kSCjKarOxxlss8MHs72T8XtoKhOtByjyH0PJK82GVX4yILzCYdVZOBWfRRbz/RZEOBu3O
	 0XBtA1yP98UWQVB406YTOONHocSsyvRAxu9fJRUUlWjJCSktn2SPXa2t/5NHqw+JiiexD
	 ubT3RbqV3ZeL55y933TkhkMnSkcXJgsoTY3yBcxljqp13pYQaza4b4FDv/v2P9f8f5dlj
	 dS0AIJdVtyM5o/F/m/oHMRnFiZjZYUeCajHeKxc4OpLcTkNf+am8KU/v8IoT0sCgC6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZI3JIV02;
	arc=none smtp.remote-ip=209.85.222.49
Received: from mail-ua1-f49.google.com (mail-ua1-f49.google.com [209.85.222.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9037606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:42:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9037606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZI3JIV02
Received: by mail-ua1-f49.google.com with SMTP id a1e0cc1a2514c-99edbaa94b1so44808241.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:42:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796935361; x=1797540161; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SVR7xA199FlN1QMFxJVLQrP+Rle6kBxZaD3Opp4+TE8=;
        b=ZI3JIV02itHcdXklgPHLx7amkNsfDI8fxmyCQ1X7ZRV9x4h1RkbnTCOClSCsTsR+n3
         1j/NjLBqsf0uEVZYV50775q6ozPG9FNSRMEZhtQ3Jl4urFYGfH3cvj8Tu1nFVizExBrF
         OcXVikag1RJmjqE+AxVN68pDPGr0GZrrV0O5YoY6UUqz7AAlzNu+AKRADDGPRZXvrhUo
         Syz4ZRRJcLTIAz2WqjAUUFdUsdzl9VfEXV1vWuhP+zIls7hEGDtcu1deIEnB2UFMg+gi
         /SMqhz71EPnnJueyrLneVHcHFcj4e2kIHqD2FTODguJJdlmkgPWOwgGzjhx55YsykFtc
         C2+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796935361; x=1797540161;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SVR7xA199FlN1QMFxJVLQrP+Rle6kBxZaD3Opp4+TE8=;
        b=b9Shg40pGl2I2+wcB7xE8XnHStAsIBJFBokxZ9oMv4ZTNhwEnagzGs9B8MFzPp9Eb1
         5lV47ZGi8/oc9B1OwDUG2bCxmvjQqZFqBmPmITmcTtmpbDDrHkgRMECHad7CMCZCa+LR
         dqFlC8v6MG3fZ9LJs5jhYpG2R9ta0eAPI4Im+FWTxswQPd+Luf0TZYjVXIH69Wm0wKLC
         AnMfNLBLgJg00FJToPOt9FWKp3U7wk+gwPkrXzCgaTjOZ98LaGS015eEnCCJuaBByErZ
         Mhy4Dk1VKKYxgyBUcLvYM/hJINKMYPfPhOOvI790Ia8KNpprqCY2EPNDpds7fSB9Ulo9
         2zmA==
X-Forwarded-Encrypted: i=1; AL+hErEQxUXZyLl0iKDLmfgQOsqrnTza029nKzoKUntZQPGN3KnC8CHOSQd4tdrwBi0smobaLVKe1EkCjT2pTlQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvMDIa9xQ3Fa6BovI7KbKkf4uA2Rg4e7sgE/cvyS3NbhPPIN3U
	ZMc1QVJ5OVlqdxJOs9I/Dh+mQVmGk/SJSfZ39QXE4UOtbTn7hmc2gEce
X-Gm-Gg: AZFdTZc2hY8VaYO8I0xgbHKwh6BHJwJmJOF6xtUtFA4EPnnmEypQ4+bWUcRzCgbfHmc
	P7yZ99LQ0T1gQ3YCX408gGutehX9i+5wyLyc95X7cfPI0DReWk0y5ahJhep1UjI28Nk8kVfWNj2
	jDv9+RJ86VMjqjbI6aBMKyG1y/rlvkGOH9IuQ8c9UCUGho2CD9nlEZZoZ6lAviS5pAiuPJDLbdN
	KvT3fN5jPxQCtQRa9b4gUqFaSYkpYY3E1jmTpjGil6DSrdHojDLnwWfiPg4sDMV8NLqFlHf1ohf
	oxxo/7oLSY9svnf0ZWBC4iFms5JgZVieqxsn1ErA/ez3zAhNmBk4JxjA8pF6Wjd+kB1gFf5Atrp
	xjlDjxLsn/4oPyNHp70+QANCHNwGvIGous0YAHct09eHL5n5G0TXgGMe/veu7CxOEw6g74Pr1J5
	QRlUwH7qOKjnQsJK7E5vunQPE0EgS5yxvTCck6KsJQb4Rt81V44X5EQOosTYWNIro3kNI57faxa
	O8ff4bwEIMCNuwFfRVWAn9NJWdA5gVlAFpWIfJI9+OlXjZHS7W8ED21gCO+1qJ6ir9X9shlI+7r
	bQCwbt7zNQjdLNVdr0aJy830AKjMRBT1OyxIuDdOWZZ01j+x6/jg2eHP+IjNm0io7bbCQNTUJtC
	HIoEryxUOuRWJqhkL/OLFn1e45LPXamTPDg==
X-Received: by 2002:a05:6102:e0f:b0:79c:99ea:2c9a with SMTP id ada2fe7eead31-7db73067740mr323173137.11.1796935360629;
        Thu, 10 Dec 2026 12:42:40 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db72f12879sm134728137.10.2026.12.10.12.42.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:42:40 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 12:42:36 -0800
Message-Id: <DNHCF6T3UC1E.EYEELB7HPFZZ@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Emil Tsalapatis" <emil@etsalapatis.com>, "John Fastabend"
 <john.fastabend@gmail.com>, "Puranjay Mohan" <puranjay@kernel.org>,
 "Catalin Marinas" <catalin.marinas@arm.com>, "Will Deacon"
 <will@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>, "Marek
 Szyprowski" <m.szyprowski@samsung.com>, "Barry Song" <baohua@kernel.org>
Subject: Re: [PATCH bpf-next v2 1/3] arm64: cacheflush: Avoid migration
 between ISB and sending IPIs
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Xu Kuohai" <xukuohai@huaweicloud.com>, <bpf@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
In-Reply-To: <1cf5a326c24d15fcebd1821878f1cc6b90647df4.1796919881.git.xukuohai@huaweicloud.com>
References: <cover.1796919881.git.xukuohai@huaweicloud.com> <1cf5a326c24d15fcebd1821878f1cc6b90647df4.1796919881.git.xukuohai@huaweicloud.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, Dec 10, 2026 at 08:29 AM Xu Kuohai <xukuohai@huaweicloud.com> wrote:
> flush_icache_range() ends its cache maintenance with a local ISB in
> caches_clean_inval_pou(), then calls kick_all_cpus_sync() so every
> other CPU refetches the text. The task can migrate between the ISB
> and the IPI broadcast. In this case, the CPU that broadcasts the
> IPIs misses both: the ISB ran on the old CPU, and the IPI skips the
> sender. It can execute stale instructions it fetched before.

Not quite. There is no scheduling point between isb and get_cpu().
An irq can preempt the task there, but its eret syncs the new CPU:

  CPU 0                       CPU 1
  caches_clean_inval_pou()
    isb
  irq
    preempt_schedule_irq()
                              eret    <- context sync
                              kick_all_cpus_sync()
                                smp_call_function_many_cond()
                                  this_cpu = get_cpu()

The other CPUs sync the same way. The IPI callback has no isb:

  smp_call_function(do_nothing, NULL, 1);

A migration without eret needs a tracer in that window.
That's just sashiko dreaming.
Jump label patching has the same window.

Drop this patch.
Or send it separately to arm64 folks.
flush_icache_range() needs a lot more eyes.

pw-bot: cr

