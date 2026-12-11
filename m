Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993646;
	b=qshxcsITl9XCp08TeqcuKW6TsOmh2NER2x+7TRTFqZ/L63cr/hXnh2nDH4QtOD3iIjnV
	 OvxL55evhma3qQUuTdopUkM2DrmPpT4R+G+wot8e+40k8OsfaXELRHvmhAlBb8fAucLel
	 77dBEgQpiO1uv40nIZVxLV1x4Muc+GGYg8WhXg2pu/d7/oehvP7KfCQHTrnbunUWNeBvF
	 7vEBERNp1NJCCResrZIv0x9R0FsRY9e/svUGyi54S9H8XpX6mR8uWBJOXiR9KiNwawGTo
	 HROIM81lKSlA59S80djoR2uMNJuwPEC8ou+kaolmc3H5EgEP7IDONyg8LYZKnDSD5Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DXvwMt/jisPxr50KQRL32b2fHV3CJg05+fVg8TL4iyk=;
	b=FJOnyeHVSZltZ92p+km3AMyxIggaRT5fxnoYJhu4VilLWViasIeNmwl7QlHPRQZQYGRx
	 1zpmuKBtVgQkLdt+dKPLVwG4KVT+cwp196jFtzTsqhSw1JcEakMd7YpkxSFKgNuJLQEmR
	 rIvFj/G9Bd2WSLvGifsBHT7u95LbgZSIHFIlVk9qE5+qoWVonqifSysoCx3MNKPaKweqD
	 y+hJ7L3ntv3CKqqtIFA2ZHrEonKWl+MERKHTDSgaEQxy8Nm2Y9P7kRUGszBhHjFsffdRv
	 N8OxpOzKxzDqs/eu7Cm1ceKgHgGahdXz/PvxIobvPbOWCcGJvU8YJFidhYs/5WJOhZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ti57uv+H;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEBBA606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:54:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEBBA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ti57uv+H
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55ca0025c1so168429966b.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:54:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993644; x=1797598444; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DXvwMt/jisPxr50KQRL32b2fHV3CJg05+fVg8TL4iyk=;
        b=ti57uv+H8lVXWm+qYzL6sx1RVl655xfIx7Cvn8hee2IomMj2yYSyAypdrWEPwenR2x
         NCuNRXkKTbL0Bhm1owWtrcxcCboVOtceySH/Pzz10wuc2R7Hd7Ma3Nqn8kzLPUOEMpFp
         snQPdKu6eS5oPDZpKkwrZXRU6fPkA1WKaDrEI+eZ7nk2pYNALCvltTSXeHdnFteRKYUy
         6bTmRHKq9yWuLPUn0SGRwnqc4Cq0M/ZC+4CNbNscOrRNUO9Klz++oR2WedZ0tG1zd/7a
         0IBnoD1aLkfKnk89MEK9m0qlzsScFRrGeXAhMIE6Hkh1rGt8C22ocI5enDjGUd8mB6DJ
         gUOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993644; x=1797598444;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DXvwMt/jisPxr50KQRL32b2fHV3CJg05+fVg8TL4iyk=;
        b=U/5dXEjI4VWXuGhSbWyMrxTxB39gCoT1H4yo0Ukz7mzz02cKAq95u4i6supmEZtKhV
         7mXwpXOowPS05lEoeo8lTSlTPBMyxQpgpjhbl+0uWGd7w3eGjRnP/SNp23uLMkz34RGz
         Ou5c0JXSUeONt19dal9kAnzm3XkeykPpiE9xEZkQZfRC6Ey9twT5i0ZiIfi8MApHFbqD
         T2A6/N+yUAkAp2SStowqyX3uIWH1Jd7yJDHvZ0gu0VdAmGO+yV50CUALWjpSChriFFz+
         bhh9fnU/k79xVMzTbVK2sMyKlKDoEdfp/Swh+ylzIgGvv023z6VcnvcRiC/+3WozkQG2
         XxJg==
X-Forwarded-Encrypted: i=1; AL+hErEIJw07D6U8r3CumhVYXfHE9wy7t/vB5zLJMqFYj2jDwhhqVEyLXW8cQHe/coSCn9ldE0MHias3u7Mz84s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuUAuVX1X9+BHMG1eyETSejAFNPA7GeZl1SUEZ/GWg29RDir3Y
	Tu7/bMedZWryi1FjTnsSOTrsAj+0YGxnXSnWeNicKQIJGHDjuiT3N3Sn
X-Gm-Gg: AZFdTZet5x7gbFpcpa7HmoSZM2BN+tM4NdPGmZDEDDPuj3FO6PbAPcCeLpK2z/kwv8N
	cwBGgFWEMzdMIYa/657v8qI8U54FyiJRJk5HkaKj9jgKJZKejEBifMcKnVuIvYgYB7MPT3/siXq
	cZSbyg4JcTxQLv+qGgN4nvZh9bgWzasszWP4dVUylH6tVR2UbSRSMJPPEC7EvDq+Uftten/6Vb+
	TLh4W+se1NE2cUq+mQHOJ3IYuFrZfOFyBq84rSKjR0N36psDtck5Ule+x9PqfRZgRMcy8Auxwy8
	UaAJq9w3F7ieEQPF0Bpgr+6ycblo5ELMulxsdYZpTbohpIilJkkKw6YCsLkPMWSdIhZpRL/KqaN
	qjgVAW1VR8U6dgZ9p8ZcbGcN2yCxI+5+yBfgloEXuMs0YgPMlwzHpYNJn0U3SUqVIHbhCIRNbBt
	BFu47e3/fUqNnHw0Str4dz4Wt5uuEK+otb+B3dHEch7dqfZ1b0xHHYNe40j7EomQq5iDKYggmLD
	XgECq+2ftaJDWC9urlw4kQ/37f9etS3+MQ2FLbMsyq8EYqeE1sPlkVtmvEPGCghQwSLpl+VlDyU
	F3AZL2y1fvtXdoDd5Ut7K0xFgFmkJf6yPxOOYteEcX6aKaIl21uBS5Zj1l7p3wVuJGGuXzJcpdH
	XSHsOvJVA3by9A/Iu6MIo7jbZnXyZ6vrqIampeWUJF/fClPC3kxNb+WALBxUgCeTsHsa6vkNtJO
	JDQOgUsGHofkSPJvUIT5IWTw0kysvmHbXNQL03VYcFuZaXBcsIo/onjA==
X-Received: by 2002:a17:907:944b:b0:c55:4409:71b8 with SMTP id a640c23a62f3a-c55d1116703mr179741566b.20.1796993644015;
        Fri, 11 Dec 2026 04:54:04 -0800 (PST)
Received: from Ubuntu.lan (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d094f9bcsm78248066b.13.2026.12.11.04.54.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:54:03 -0800 (PST)
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net/sched: taprio: fix race between taprio_change() and advance_sched()
Date: Fri, 11 Dec 2026 13:53:59 +0100
Message-ID: <20261211125359.1125315-1-krystianmkaniewski@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179699055065.3307.2322898148962065747@kernel.org>
References: <20261211120117.1091586-1-krystianmkaniewski@gmail.com> <179699055065.3307.2322898148962065747@kernel.org>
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

On Fri, Dec 11, 2026 at 12:02:30PM +0000, netdev-bot+sinfo@kernel.org wrote:
>  - How the issue was discovered, [...]

I was reviewing syzbot report [1] to check whether it was a duplicate of
syzbot report [2], the replay of missed entries in advance_sched() that
my commit 7a48731e43e3 ("net/sched: taprio: do not replay missed entries
in advance_sched()") in net-next fixes. It was, and the report is now
closed as a duplicate. Together with AI, I found this interleaving in
that review. It is a separate problem that the reproducer of the report
does not reach. I also used AI to check the corner cases of this patch.

I did not send the patch on the strength of the review alone. The
interleaving was checked against the hrtimer code and reproduced at
runtime before sending, see below. It was not hit in production.

>  - Whether the issue was actually triggered, [...]

It was triggered at runtime, in a QEMU/KVM guest with 2 vCPUs. Two tc
processes pinned to different CPUs replaced a running software schedule
(two 500 us entries) as fast as they could while a ping ran. There is no
splat. The symptom is the hang path of hrtimer_interrupt(): on
unmodified net 08d0d57c8b4e3 the nr_hangs counters in /proc/timer_list
went up by 298 and 292 in two 60 s runs, and they stayed at 0 with this
patch. The taprio tests of tdc give the same results with and without
the patch.

On net-next, with a test-only delay at the start of advance_sched() and
single schedule changes timed at an entry end, /proc/timer_list showed
the advance timer at the head of the CLOCK_MONOTONIC queue of its CPU
with the new expiry. The tick and a SCHED_FIFO sleeper with earlier
expiries were still waiting behind it more than 100 ms after the entry
end (100 ms entries). When the entry end was not on a tick, each hit
also added 862 to 992 interrupts that ended in the hang path. Neither
happened with the patch applied.

[1] https://syzkaller.appspot.com/bug?extid=f8ccdac0a7eede0e1ae5
[2] https://syzkaller.appspot.com/bug?extid=e044a9b6370ed8ca9737

Thanks,
Krystian
