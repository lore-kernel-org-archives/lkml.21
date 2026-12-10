Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796931991;
	b=Dw8PIKraf3h/WouXUGAQRP5GREF0cpfV+0fPRBmaWh6PMGXfpYrA1HM7gZoHw+CxUVUG
	 skhuZLKB/fO1KP2TUh9W8+Dh5MUg7uJmowz0638DDn6jnlwZfeM9xANQQoeq9I9ib3Iir
	 /w4l1th1J30t27TPtwi1qMo4uFFL16WOOsUEoHHqyJ3i/eRUP4Zv7nml5TxMsYRDhvfM+
	 wyn14X8O48DkejwZP0bZGASK4imGeNzv0sGRI0vnToB2OdM4xNpEYR2rSJI7rA5tS4gfA
	 lWv7gwztM3a6jggn0F1jnkq/B6I2CGBfn3z4I96KmIsmhb7PQV87GL0mfHb4rFlcUwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=L+7NOUHpw4dzgpYXufoQF9kLbm1v4xgilZB+fUPuslY=;
	b=pM8+ZDPgd0qGbtaJS6bgEDuhdyPrEcPD+i9VsrniBCrFwOTO1A7/qLHVka1j2IHo09Dl
	 uWlq0LkJB3QGeqQfBFbQmRdJu/1IGbMBZ0c7I0oUsAfgwI6wdZPEx5BIgeyKWRneb6iQC
	 sUvSDpp4eeiajgMsWFZZSJBdeL11Ddrxjp/WOQ0dMolEPk8nCuCrdb6WTflB3uhtyhmVJ
	 lBlSKji7AXfiqjfsj08m4lZ20dpuhv5kk9czlpDk0FwBdMPdqmlRKzDptBQDv2zpidXG7
	 bKFMxHDZzjWp/uhHsP67wCl8FYFeyWgYrrb+/iI/mswYez7PW799UwhLZ6mA/8SQfgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fkrd12MN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 107DF606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:46:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 107DF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fkrd12MN
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso118699f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:46:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796931989; cv=none;
        d=google.com; s=arc-20260327;
        b=XPbeuIo+zRoXhrqSpDzB4GCraykV00gCHBocLpNnI0o0LsX8Z3mb84ZWUhhtvOv4Bn
         RyU9Hczmjb6ZMnrsPCUD0Rh7w/Ew+4JOlxLs/vh1AOCEv8y0xonDrCQDfkI+5Cjhh5Xy
         7JUDZtdGZ1zw+SZM9UD4SfNiCVJa7DE6atLUE1vpuHFBMiuOv8MyRkGghA/ftK3U0x54
         TxuKSic/C+NPF6//iNAzjBXmwzH/UI28/nB81C0AAlJxADrtYuJFw7hQGBPm4RzDatYh
         uEhmNUUmVQXRRNPAADViuwntG1gUdEekYpv4ilPrmyLhOgFUsq3TrwoU/RXhf22XZleE
         43QA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=L+7NOUHpw4dzgpYXufoQF9kLbm1v4xgilZB+fUPuslY=;
        fh=geWBEqkkKHV/k21UU631htNB2xH6MPvNMwLQ4kTwaqQ=;
        b=frEOXEbi9u4BP/C0Fk2Ezci8edbgrpVYwwbusY1q6VHEDmDb7CMEnag4DjcnxQUuCg
         Aidq/nTRShR2nohrmG1dtvtB/vkhWddXevyMsLZNtmM4tqeunmmWFOoVODOp7nUQjCr3
         UlXQPSajgIZ5J7oMG2gtftnPO7mfmXCWJoypMSzUs8MTHdYyrrXVoInbGlDV6AUxOYi4
         W1BhSJ2lB+N8Lv9Pr+8zBnzdMSQRpGtGdqg5FcNhv/Y/TkUuMQhult4sZYJQSU3mEnW7
         w3WYb04fQft0UJOYUn4DxLS4VQtxfjzhq/b0ojd5DJSwvMSVQrgbeU517Uui3JhbLnbN
         YXew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796931989; x=1797536789; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L+7NOUHpw4dzgpYXufoQF9kLbm1v4xgilZB+fUPuslY=;
        b=Fkrd12MN9UOLpawRFvsyl5MN0Sz/+wn+Gy501pln1KM8Ws5koj7EsqY0c9+1HBLuM3
         QnkU60u4rszXA/555/PNPL/1NcJZnBGdSIUfFmp0BdWRozqHrOQZHBHIqWo+8rMhE4zI
         U69phXld4OXaFdrmkL8LvQv8W3RCV+i1eUAg9UPcyAnOI5hIO3HQaZvWDts7cw3dLXWi
         sM1QOQQ9v9zMdl6p9PhAHEncFFA5MqbA1gDc6zc1DHd1vCaBdj+yAjYUd9y5XFuW8Xla
         3cICS1zoHYS16+Eg/dIoTd4IJT7Un8cwZeb22HlraZDByN21t1r+G9BdD9DXlGuL68BT
         8UTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931989; x=1797536789;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L+7NOUHpw4dzgpYXufoQF9kLbm1v4xgilZB+fUPuslY=;
        b=aDNnf/0DY6CuWPwmXuE9Jvi/4bcEHInnrjdgAfB6xDltnpVuCAP/42jW+kXGUGEMpU
         DYgBIz7uBhvw1suSRpa6043xhx2lgYio32zrxD7uEQ69DE1ga2PZ79EgnPBr0W866khO
         WLVvkoBJyBs8FQBllzMXxEhImsSZmpMYZ+XfZHzyY9pK/XBzzaODZ1pdcbA7YO0JxvUF
         MDvqcuLj/MgQIRb/q9HAQokIzQvksMLSHwDplbCQ2AQD6TcTbIO9/L2JAMIJmCe7dG0U
         a0YvWD1aAhC5E9KGrSqsnfofpk6M6L1APiW+/w+TONffYKN8/onnIojYSw3k9oHIdnxl
         FyXg==
X-Gm-Message-State: AB4q+uHDPNuiJUF3K8e6nUR+IuSggC7bvfcYLAzOKzijrG+nnDLHBg5i
	N5naNnVCvYZHkqb4pUW+1Wj1BXAPHZ18ao+o+VGio6meYjxkRQ2SiNqy7sHn+jFWndiswQEUGJN
	MgY2Oi7QH1q33JSLg5+Al0BeIwTsHIa+EbDiLBa0HCMhv+sNUPeOGsAKywg==
X-Gm-Gg: AZFdTZde4L8IGZ367mqhbi9s5Lzm1l6e1xl1jUvr6uVFMsLhmtCXI6JQm43jxKfmvCk
	Xpiy4DhvSF2+Z/1XEMjR1cPpb0OkDc6AdaMt4CWaGU0oFu1uatG5FBvkMcQMkmRyMc1iAHhVvp2
	GtdGKyt6KQb63XDvyWvCRjtlk5213HaoGOA3kVlq46+nmf77HlSUyreqUUl3HmRx9vZXD/776BA
	fwaJko0HrKk0IHVFXXJW7EMMrIGziZ0qHKBWOh9yj8gme4aWPxsFvznBnHWDOdCrIxnJqewRJss
	C3qL2JdV0cdSTxnwXQnv6AhRqmeZ7K6qLXeOB5OrMmeNjDKfyDoDKKPHYzyT4bbyRu600PuQbGR
	P2lT0MUFlOUf6N8KhYbeHffgHf8CuLDa4iRrqOheWE4OgRBlMCM0ekARDVRu8j87SK9jH0KJ1/E
	y9QvyJYetyc72vhSmgY/9kguIdWJ9CCPL9DMhdofzjrS6wjMco/VE8TcKRVGNgZ30yx+kLP3HBo
	bV7QEb2yuWZklCtxLTe/n7wPzST2JrupvKLtuQKCG2BaD9gOUxrjZOjz37TorVtdZE/CHgzHw8=
X-Received: by 2002:a05:6000:29c3:b0:48e:6419:ddf2 with SMTP id
 ffacd0b85a97d-4e33e2bde39mr357967f8f.17.1796931988937; Thu, 10 Dec 2026
 11:46:28 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202035248.1210026-1-jstultz@google.com> <20261202035248.1210026-11-jstultz@google.com>
 <20261210090450.GH2668564@noisy.programming.kicks-ass.net>
In-Reply-To: <20261210090450.GH2668564@noisy.programming.kicks-ass.net>
From: John Stultz <jstultz@google.com>
Date: Thu, 10 Dec 2026 11:46:16 -0800
X-Gm-Features: Aa3M54o0iX7ZRLkio3rnWvpn1FPr1wH9j0VggDawAU9x5A_flJhX_SKay9Auj8I
Message-ID: <CANDhNCo++nZPK5m-8pqiv4ZbxFKg7eftCnNo+061bUTaJqhy4w@mail.gmail.com>
Subject: Re: [PATCH v34 10/14] sched/proxy: Break cyclic proxy chains by
 deactivating blocked tasks
To: Peter Zijlstra <peterz@infradead.org>
Cc: LKML <linux-kernel@vger.kernel.org>, 
	"zhidao su (Xiaomi)" <soolaugust@gmail.com>, Ingo Molnar <mingo@redhat.com>, 
	K Prateek Nayak <kprateek.nayak@amd.com>, Thomas Gleixner <tglx@linutronix.de>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Valentin Schneider <vschneid@redhat.com>, Suleiman Souhlal <suleiman@google.com>, 
	Andrea Righi <arighi@nvidia.com>, Johannes Weiner <hannes@cmpxchg.org>, Metin Kaya <Metin.Kaya@arm.com>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Zimuzo Ezeozue <zezeozue@google.com>, Waiman Long <longman@redhat.com>, 
	Boqun Feng <boqun.feng@gmail.com>, "Paul E. McKenney" <paulmck@kernel.org>, 
	Joel Fernandes <joelagnelf@nvidia.com>, Qais Yousef <qyousef@layalina.io>, 
	Xuewen Yan <xuewen.yan94@gmail.com>, kuyo chang <kuyo.chang@mediatek.com>, 
	hupu <hupu.gm@gmail.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>, Hui Su <sh_def@163.com>, 
	"Shubhang Kaushik (Ampere)" <sh@gentwo.org>, kernel-team@android.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 1:05=E2=80=AFAM Peter Zijlstra <peterz@infradead.or=
g> wrote:
> On Wed, Dec 02, 2026 at 03:52:38AM +0000, John Stultz wrote:
> > From: "zhidao su (Xiaomi)" <soolaugust@gmail.com>
> >
> > find_proxy_task() follows the blocked_on/owner chain for a
> > blocked donor. If the chain forms a cycle, __schedule() can keep
> > walking the same chain while holding rq->lock.
> >
> > Kernel locks are not allowed to have cycles (except ww_mutexes,
> > which we handle properly), so this logic isn't likely to trip
> > unless a bad driver has incorrect locking (which lockdep should
> > detect). However, eventually we want to have proxy-enabled
> > futexes, where we can't control userland's locking, and will
> > need to avoid wasting cpu time iterating around a cycle.
>
> Yeah, lets not do this. Futex gets to ensure it never introduces a
> cycle; then we don't have to deal with them.

Alright, I get ya, I'll drop this for now, but maybe will try to
revisit ideas on this later.

thanks
-john
