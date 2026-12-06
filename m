Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796569016;
	b=POOPQbDJlMlYprw9kj0KX3sa4vlitgeBs/fipy2Qu0ynotkblFmqtco6zDyonH2l7FsC
	 i9PQJnM8GUWYWlLHIBPfPYRketeu0Hihz3sPqxEEpKaSGSAiDfFiLL5CM7FIblHgEXBld
	 EuOfRmw4XPBFnqZrfz1ASjMIkG41zjEiW215CLGxV30zN2ek8YhvjqAGE3/A6GbWP55IC
	 gP+ImGZ8dCxSB84Y3hyjFKD0FwtzZFRBwrfCJoJ70aeX2mUbcW1aM1pjj7owQ2d72on9D
	 KvMXoIz7gJZZ+yPwtTeUBBlpkASDtGTg6Tn/+yDDVV0TkeIV7xL2RtQA8Vll5qr9MWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cDOGgtDsDW2jd3Y4GrCnmliQk/qVndK/8Kqg113h2Dg=;
	b=VXsBNgsAqCRoZZfo+0QNTSUKJ+keagXk/bjhMUgKJj9965xiVAFMWXqUpc8d7Bmd3Ccb
	 MCchhbrjptO7k+f78ebjKF4aw0Befv9NvCLVE3o4fBJ2KUILU1OOP0zT/n0/bvHXPUzDe
	 ZLkZjecdldH6TdfJS71cPgV1wQhNPWDraKqr/3LwMJ2uHWYMEugJoLpWVPgowaR/QslB7
	 5C9s5EoPR9aCBtJ/R8ClUeVkWRhJg7Oth89xj4fq9i0l0H5QdUOsgDKbRniilgB0qcow6
	 sRxjVHgu8UktwHFIEStunmKsSO2BRhdVG/s4UMsGsHDUTN32BiYtjG8Of23BMt0V0hQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sHEyRrmb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E687B606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 14:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E687B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sHEyRrmb
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67db89857abso1877354d50.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 06:56:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796569015; cv=none;
        d=google.com; s=arc-20260327;
        b=EqZqbm2rZG4vYVCctq7OcsclxgW+eXQF9X4TjpNxcaVNgg2WeR096GKfLyxY5fhqeZ
         6Z+5syVIAjSf1lcc/VEa5gSyoYvuSRBMEVJA5zkVTTxNjWSP68VSSM0J++M6jWwQZ1by
         DEcrlwpbXlvUSTrLQ1jRs2Sb9CTdtdKhrTGDb1+BRlMjOgmC/9E2zRZREq28PJHjWuyy
         sy4Ad0Bp4uFY/RtYWRu/oiZ681CLjjNN+0dVerQmqAaDdUbmMH9artkGK+I+BS47TcB+
         qQnd0UtOy7+56Vo7vSqS9gpsKqM5FAQerBU9T9m8EFGqxM6Np9XR9l4ZBGA9ePJgzaXk
         IeXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cDOGgtDsDW2jd3Y4GrCnmliQk/qVndK/8Kqg113h2Dg=;
        fh=YCu5Z52vs2IhHYNKAGIJOBa1ohSyLx+LRnszwlevzg4=;
        b=rCDG7WqFh5vMV7muNjKKgwHsA52c3xr6cc5k/J0GdZtLPFO3SGf+plksZL2CEyPg5m
         TSAmqWEh3hrm76XlbeN8Y1hpV2dXE2RCCUAcWuXQWCJM3dm9EzyVis7JCnl+1t/WVc+t
         lA8TUBaWX8nfCoaeXKc4qQpvr5M0naJWRzmAwCR5cstZXAJ45inDBXiSTbkYcqUaPDqc
         0qNrfg629Lmv0Tl/XIvMRFgHrFIXT3gXYtMNIpdp8LBeE35rwb/g6Wtp9GtkA/MsRrci
         NyTqbyqyA2jkPKRXlnDqK3rpJu1H5SzznzFPwdxdgS6eU2yZKPSGhf7bAJZ7gyRryKWt
         qtGw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796569015; x=1797173815; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cDOGgtDsDW2jd3Y4GrCnmliQk/qVndK/8Kqg113h2Dg=;
        b=sHEyRrmbqLbktMOmezGvvynuefCetnpqpKOAHrq5Br+g2tc9kl32kYfKr9qQc4w4IG
         sf7Jj0Sqy9wU/5h14IGn4IzcgeaxTyaUOr91XJS4s0R7Gmu+rl8yiYxIAZlQqdjcFUzN
         jA5L071CQCrs4jXrDtkGa5ymCSIh8bmI3wVMhg3MY8evUvZ6oIOfDZphJVBnSFeU8LSs
         95Oh707M0psE4D0VekDPp8feEVaE+xg/B5YCA9zINi16p6cna2ACyF7j87hy/xt98hZr
         BiAJSfEPs6aVGiNjGdS5nl+TSlqZgx/vai+HrtVUIRl8w4O779F6/crTeRgnTW+BccNH
         BqNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796569015; x=1797173815;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cDOGgtDsDW2jd3Y4GrCnmliQk/qVndK/8Kqg113h2Dg=;
        b=znZNCPc3DMqmELxxDR/1iMg4k2cd5TgvdqCFyLUONTlu69AlmZnHbYeYppRgcBhQsj
         ZlhetR9uB8XpWHC7o6L0Rw60bIC/dXdcCMCNT727R4g06APz/I7qfjGm6B23r8E/5OEF
         67zHhHZw7p8Tj/o28RaAYGf26h35ElKVY+OApHu6zXwoSELWmxqGMxhxezSdqPAe4fgP
         QxxtXqUNt7zspJf+4aqYLnC2c9six7f+q4JJqxK5tLtralorCwXjYPFJQNQgyYDpeiGV
         Wo4+uDzRiXEqMaWPrl3wRHERtDq88dwIOyUjqp/sEP+667cPkx8DUQX1IFPDA50eUF6e
         T3kQ==
X-Forwarded-Encrypted: i=1; AL+hErEyJVQARhpDdsvthzssQ4qdmKkWdNotceYSY67kKXWI4/3LtR9/ZfXYQaodj0r8e9RjBMJj8CXH1hMY3fA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCNrft712aMir4L0wdYRLfU9G4Ca9JsDmj7NYDgxRd1UDMtNdh
	ILw7uDHH147dZzcKTaS4QIUT8h8bdugbxBDF7MZsecsQvcD/1kxXLqyNf2iToboVbNWKePmRFg8
	pBe/ckvl/YJErqOYUtzCNvNFebmGzBDk=
X-Gm-Gg: AZFdTZeESdumJK8pSLjUCrx2IOhIZLO+xw4NYE+dQSO8hXmNxhOE9yUiUON+kOMDrD2
	2mQLqulNiQT5u6Z44kidMd5PZ2Gj/bSRya1jpIdi1w4dxvKR5CEfig34G1rStIfXmHFe1W7nFTn
	IgQvCAuiQ+cVvHC99Qu+T5Y7TuZBrcbw3VYfKjYtF6XiPJb0hdcZnZilwoPP2N4EJODvqEhg3Jc
	ao0oV+25avjmXK1F6hBGMaGGwKNjwGW2X+LLTG2DieavQFvRNyGb+a0ilCY925xjphFeVTWzAZM
	ye5WSPaHMBjpE3Zv0WKo/2bqw0/OGbAwsIswXKR8JWpPhSIXfePp7M5yQ5DWzkAmD7WBYR45f/k
	DY18Dqo/BmnpLOlh9ykYTCtv6WdFnlsBW0IadBKuD7dRuu2igAzZ7w7a3yAkUeqjJSdeG7+sQjy
	0Z6S6Igqz09wl0GjzW5/HrvxUm1a2e79iGzZFKuv6G6qnFFdiI
X-Received: by 2002:a05:690e:4791:10b0:67c:54a6:90cb with SMTP id
 956f58d0204a3-67f72479b7cmr1883491d50.73.1796569014965; Sun, 06 Dec 2026
 06:56:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130031927.557229-1-hanguidong02@gmail.com> <b416221949886cab1f7c27ad2b5831a0@gmail.com>
In-Reply-To: <b416221949886cab1f7c27ad2b5831a0@gmail.com>
From: Gui-Dong Han <hanguidong02@gmail.com>
Date: Sun, 6 Dec 2026 22:56:44 +0800
X-Gm-Features: Aa3M54qHfObD41gUoxVusYMc4qiv1riOMqhTEOKXVwmW2QihNNhyo40Fl-MIX1U
Message-ID: <CALbr=LZXQSs0E+Wfu5sZSrLeCpZ+L-wWFJSqMEH-ZzPZrm6gYA@mail.gmail.com>
Subject: Re: [PATCH] Input: cyapa - publish PIP command state to the IRQ handler
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Dudley Du <dudl@cypress.com>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
	baijiaju1990@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 7:45=E2=80=AFAM Dmitry Torokhov
<dmitry.torokhov@gmail.com> wrote:
>
> Hi Gui-Dong,
>
> On Mon, Nov 30, 2026 at 11:19:27AM +0800, Gui-Dong Han wrote:
> > Add smp_wmb() before atomic_inc(&pip->cmd_issued) in both command paths=
,
> > and use atomic_read_acquire(&pip->cmd_issued) in
> > cyapa_pip_irq_cmd_handler() to ensure the setup stores are visible once=
 a
> > nonzero count is observed.
> >
> > Fixes: 6972a859601a ("Input: cyapa - add gen5 trackpad device basic fun=
ctions support")
> > Signed-off-by: Gui-Dong Han <hanguidong02@gmail.com>
>
> Pairing a raw smp_wmb() plus atomic_inc() with atomic_read_acquire() is
> pretty awkward and asymmetric, and since commands are already serialized
> by cmd_lock, cmd_issued is really just a boolean flag rather than a
> counter.
>
> More importantly, adding barriers only papers over a bigger race on the
> error and timeout paths. cyapa_irq() is a threaded IRQ that sleeps in
> I2C reads inside cyapa_pip_irq_cmd_handler(). If a command write fails
> or times out while the handler is still running, the sender decrements
> cmd_issued, clears the response pointers, and returns (with the caller's
> stack response buffers going out of scope) without synchronizing with
> the IRQ thread. The handler can then dereference cleared/freed response
> pointers and run a second atomic_dec(), driving cmd_issued to -1 and
> permanently breaking touch reporting.
>
> Since cyapa_irq() already runs in thread context, I would prefer to drop
> the lockless atomic_t and manual barriers altogether and replace
> cmd_issued with a bool protected by a dedicated mutex separate from
> cmd_lock. Take it with guard()/scoped_guard() during setup, teardown,
> and timeout cancellation (without holding it across I2C writes, polling,
> or wait_for_completion_timeout(), and checking cmd_issued on timeout so
> a racing completion is not discarded), and hold it across
> cyapa_pip_irq_cmd_handler() so it is released before returning to
> cyapa_irq(). That handles memory ordering, the teardown races, and the
> -1 underflow together.
>
> Could you please rework and resubmit the patch along those lines?

Hi Dmitry,

Thanks for pointing out the teardown race and suggesting this approach.
I have implemented it in v2 (along with a prerequisite runtime PM fix
to avoid a lock cycle).

Thanks,
Gui-Dong
