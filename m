Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796116757;
	b=c56UJydqIwiado21fXZQ7AUQyO/xY7/Q1byQZdSQ3C9c3nZ92tA8AmOT41Gnpbs5l5DY
	 KfJtVd5jUgbp8Yw6hieA0TaIN6s4eF3MRjM+ld88R61fQqLLXGsL5kP9bokq4VjiAj5DQ
	 P7NXW/0lcLFAN2QVP7QPawsct2QS1JYfLTKzHEN1Vwn/C54E0ztd1YSIsBieLt3c8Okme
	 kcNZJJZSA3gHUWdxs8NcrBHWSF/qdB8qubvsG89OjFybLvXn192lrWtgsSEjoRsYEz8q5
	 veIEfCc6LKUiGDynG0p1A68Y/5ZS8cojFqgWw89CEbhj8D8r/55Kz3BJ40zama4G9uw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hBKq95LVHHOOK9l6w6YM0HJfs6QqPaQuDjo7PjDQqF8=;
	b=g/fl1dTwO9YNeFMd2ov0Y5Kjf6yQl/qvrI9aAagbDOdHj+PJtFIBJCAoqVW4f9XVhfW2
	 K5qk8y/jZi+fNBYU8ycVGUNKwkPYNfWwCVY5B9ISxsKhVa/m+YF54S7Q5ov38weyfwfpU
	 FIpyx5VBj61hn3V0neY7SmArWU2khDFncR/zX3GjZTF7SXEFckiJ+aZwfJvsLcvxGz0GW
	 dO96cxxOem808zLcwdSf1+Lbig8JtBFY3QmL76upvBsDj8+zruWGeL5w88ZZgHHhonJmb
	 XJ73KNWLWtaJJHi9amR9+b7n94teUPof3Uhx1i+z4BeOvOHMilhCDu88/ypaDYxBVdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b="a/b3H7pl";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AAD3606A329
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:19:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AAD3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=a/b3H7pl
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8ca6a12efd9so4448574b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:19:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796116756; cv=none;
        d=google.com; s=arc-20260327;
        b=XM6K69Y1/8pTcKHGC/LgmHNql5d4b0A/vDHsi0X2M76ChQpeQB5pWq1a3VqMKD4kIS
         BTZ4O8Yc9hBkCLI/Y/ZkL/xGytNG7ro+eBFnJh0KJroNzqepugxt0nUuSsmkYWSOGXB3
         NR/IXKi9vAE1iU7zMBYQvtDucGBlduvW/Ae6K/Va3VvsrHe8ytSkX2qpdm5Xp0nHN9q6
         CwiImOfjNqsXSIb6Ke/NPRNIFSbP4uqJ2RLudjjc3FDUqrcdXGN4GR+PhfatVJvocUOf
         +wkBD0G1Qw/Sue2yo8qWNM0etxj+FvueG6gGKefBtZjgxpY7DLgPEXR4TFwxTG93QTSv
         Eo1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hBKq95LVHHOOK9l6w6YM0HJfs6QqPaQuDjo7PjDQqF8=;
        fh=GLFKyxvgUhV+ccJDhwfgOiSGscvL1YdvI75SVsxubco=;
        b=MiLBbblScyp14UKXweL4mNkjBM0/VTEpYTrEeK2es97Rj2w2G+hOoOaFEEvy+4vEqF
         fd1JnfikLcJaYPdiuOBUVh8ZUL42Ht+EAtHSjHBgaCITCSkNqm1FVQG/qMwXl7KZXSI8
         OJ/MkmGARvxPsbBaRQ5q7vm9E50R8yR5BUBy4f+r0bVtIV1QnVyUP9Gjod8qVpPhAVae
         CsHzn+WxrM/FhPcsPj4vbXB9oCyVEtKbeEJoVwzdC0NjEifyXfqRQ4wUmz0AZ/bTQ97D
         u8FrQNF7NxIxKjE46Vc9965jgwndU8XP8dBn4Onj90OWe12ByIEji4bJ7hZ3ChKnhxv/
         Kdjg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796116756; x=1796721556; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hBKq95LVHHOOK9l6w6YM0HJfs6QqPaQuDjo7PjDQqF8=;
        b=a/b3H7plTZ4oqt5UxQSfea/46LpH4FLX6mhWAH7ljxVMBTMDHPJuUndByAOZ2YY1C3
         8mvJ6iffolB0AUN/GztetTbZPW4LpFqAdwppz9yt98n+1ULQ9O1xYRRMR8micEtUNZR8
         l+NO7E0OgciCKBuzdviDAN/fPYK2hAyA0Y8RQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116756; x=1796721556;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hBKq95LVHHOOK9l6w6YM0HJfs6QqPaQuDjo7PjDQqF8=;
        b=GvrHtvf/Uco+EUq6ECVDRz9muNU2SqgljGc0r0l4+xkM6Stxehk0FLtatcA/c80FW2
         4MSQUhRW4QNWi4PdOWaiKKv6T3RMP+0IxCWByibNe0FtNx6D2ltBdNzHlYTomg7PA0kQ
         eaFKu6kiERpKMjhdX704sJJyeQKY+G+XwjkEL6wM0UEivdhjLePR75glKztr6/OXmTEB
         gPiTN78hZy5nLaklTTsMAlgB+SHoD+wWF9kpKK6g0dbhKMSfcIVOsk4+rHSD5D1ygeY+
         shTVXOAKKFTy1xXt0mCKrYNPFOpBWvjFbKzghV34GCZSc7sKCgwIwXsUM9JZK2Afx4fJ
         htTw==
X-Forwarded-Encrypted: i=1; AL+hErFwZtTuIVBgUE+NDW2wVOnSPZecFN/6s17Qp2kI3Hhfz0Y9HE0FKWLlD2rb+HMEIx7mRYrjkGmKHpesbNM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8hOv3g5zGTdWcuSgXz/uKy+odOBxB+X/phKeBREtI09B6GPYha
	M/Xu8cEkt5ErKBjD5eFI5829Dqia7W3ii6IVHqHu6XqRydD38fQ+U61Iol+WMuG5vFVqRprXUbS
	CosC4woLCNNh9ebZpKwZIBeZbgVTqrw0JtD9UrdZH
X-Gm-Gg: AZFdTZfZk9M9LBJcGmSF1sNfJoJXQtg7RPBayO0d97vbSukWIT0yRofFDxTpfZq6FTX
	Fp+i9HvxS8aOTr7G/2lgCYK7WXzzC/ZvGZv04NJoonFrNq+0dnXxF8/1JjP1AfXaLyDvLOzl9cB
	1HrgV+yn3bdxmck3Q3LV6Px0MQXrjyiCqbCUBNw/f86VODwbNOgF4gYxVJD8z1igtsVXDc5sDU1
	I5qt5V17ATWr5VqIyWgWuZrWyqBkyjYnbRSrjzEovj3T3p3IARjAQNSkZ40DxI1LJGvaLqQDPkG
	WIQbVqB4XSy1CatHfYuumx/pjC4p01Nw/9UjNFRvzLjb6yBt3Vu1zrOIjf5EIkiG/Ag1jhl/2kR
	pmNZxybzN/myFmWdRsq8HUOqryNctjhKwS2IT2hKh3hDbfh4mkSFtI9zSOytIGzZZt8qhKf+ESe
	Ir04zcDyHcYBPRWo8atE62JcG1jziPx7utQDl/PHsv7ty+yki+Jvryc+PA5e9cbo02uoxFgNHJ6
	gpfuqI9hdcjI1dOWuuO8uLaMTbeiYA=
X-Received: by 2002:a05:6a00:a908:b0:886:773d:a6a with SMTP id
 d2e1a72fcca58-8c87c199463mr33383937b3a.28.1796116756335; Tue, 01 Dec 2026
 01:19:16 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124040208.13282-1-ljp1205831794@gmail.com> <7ecbb59e-d985-4b75-9240-ce83bcd87175@redhat.com>
In-Reply-To: <7ecbb59e-d985-4b75-9240-ce83bcd87175@redhat.com>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Tue, 1 Dec 2026 04:19:03 -0500
X-Gm-Features: Aa3M54pcyAZIgfTBLgVUAqIfKNtpeaxGjmP7b1bzv2ydkHD4bnJ0TLf8RcboJec
Message-ID: <CAM0EoMm=K2m4V8LmAG_nXSDNiBgn9jVfKntdMBc4JE3CbbcHBw@mail.gmail.com>
Subject: Re: [PATCH v2 net] net/sched: sch_qfq: bound backward slot rotation
To: Paolo Abeni <pabeni@redhat.com>
Cc: jiri@resnulli.us, netdev@vger.kernel.org, 
	Lin Jiapeng <ljp1205831794@gmail.com>, Lin Jiapeng <jiapenglin@tencent.com>, 
	TencentOS Corvus AI <corvus@tencent.com>, kuba@kernel.org, davem@davemloft.net, 
	edumazet@kernel.org, paolo.valente@unimore.it, linux-kernel@vger.kernel.org, 
	horms@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 12:22=E2=80=AFPM Paolo Abeni <pabeni@redhat.com> wr=
ote:
>
> On 11/24/26 05:01, Lin Jiapeng wrote:
> > From: Lin Jiapeng <jiapenglin@tencent.com>
> >
> > QFQ+ keeps aggregates in timestamp-ordered slots and rotates the
> > occupied-slot bitmap when a group's start time decreases, avoiding the
> > need to move the aggregates themselves. Insertions are capped so that
> > occupied slots leave room for a later backward adjustment.
> >
> > A stale aggregate can make the decrease larger than the slots can
> > represent. Rotation can then drop occupied bits or alias distinct logic=
al
> > slots onto one physical hlist, and a later removal can clear bits in th=
e
> > following slot-list pointers or leave stale bits. KASAN reports a
> > slab-use-after-free read of size 8 in qfq_choose_next_agg+0xd04/0xd90 b=
y
> > task repro/92 after the corrupted group is selected, followed by a pani=
c.
> >
> > Limit backward rotation using the highest occupied bit so every occupie=
d
> > offset remains below QFQ_MAX_SLOTS. If the decrease exceeds that limit,
> > move the activating aggregate's S/F and rounded start time forward by t=
he
> > same slot-aligned delta before rotating. This preserves its service
> > interval and the logical-to-physical slot mapping, including repeated
> > rotations, while leaving representable rotations unchanged.
> >
> > Fixes: 462dbc9101ac ("pkt_sched: QFQ Plus: fair-queueing service at DRR=
 cost")
> > Reported-by: TencentOS Corvus AI <corvus@tencent.com>
> > Link: https://lore.kernel.org/all/20261116121710.77403-1-ljp1205831794@=
gmail.com/
> > Signed-off-by: Lin Jiapeng <jiapenglin@tencent.com>
> @Jamal: could you please have a look?
>
Unfortunately the OP doesnt include how they actually created the
issue; otherwise, our test environment could have vetted it.
The code changes look sane. The sashikos are complaining about
commit/code doc (not code) which should only be fixed if there's a
respin and the only reason i can see it needing a respin is to
essentially answer how it was reproduced (which also answer your
question below).

> It's totally unclear to me how the aggregates become state and if
> the issue could/should be addressed flushing such stale entries
> earlier.


cheers,
jamal

> /P
