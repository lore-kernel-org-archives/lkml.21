Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458363;
	b=v27U1idIx1MBbp9IvJc0ET1B8+MtgPTb85rm6fzJcNeEDI8fpkyC790bhSDrn85FmpBg
	 B4eyoT6mk3IiYqi+dvqeIaKvRKr57M4nlgn71aAIUOHZ+DeqMcjPo7J3ZJSS57Ns2c6ls
	 pw6YunGopjW+fkFSB8yEb+lNTTgU0hGxEZtm/7nx8Xp9zUT/O0YoGuJFpsCtPHVEQOmM4
	 0F8tNcqDu3m6b7HTbaR9Bl8X8HYxW0Fm3Kzv9HqOBWpqBQQUGHgZa+YXUgBGW8V//ecBx
	 cwfn+UM+cN9z7na95cNnaYJdhigIz+RZR770ZYLWpgVXaycg5XswV3pWYP089rxtaBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458363;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=ybmCux1fnt+ywelJGrPP+tpSGJTlzelEAgsUwW6AdfU=;
	b=4Pa3R3NN1JURyn507RYPxKAJGLnI9HV4c8S1VchjnZSuMOn7eLw64Lbl+zn60ZZk+QZy
	 M5Le0H+Kj9mLAZKs1AaxDR8T8InL1CDyzF3U8UzzkfJiYK3PAJ0skPcN7Nl34kLmz31Gu
	 7jkFaV+MOaRS/f1Lokq9nrT3EEpyK2rRY2EXb7dJtaSuDVt1inskIo/BKyZ7ARu32FZyS
	 QYaix/g7ccaU5KFcFQ9nrUqmazVwLvpgHrxnYc3gTEYsXy8wDw0gSvyttoA/PJEw5M38l
	 nMo+19jki488HZr6DCmT3Pb79qvLdgBbs3BkAd8QxOL47vCRH3ziIBZAcPKUnwkog1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FF42nN/M";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C9CE606A33B
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:59:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FF42nN/M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3641C1F01569
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:59:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797458363;
	bh=ybmCux1fnt+ywelJGrPP+tpSGJTlzelEAgsUwW6AdfU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=FF42nN/M9CFkStWoaMe72l6cWbL4Ee5WJWfsPR7RSTORrqzYc+LWpv1xGB3K1dDpz
	 qKLHOMss1em8Uv0RyAIYyQP8y+FMizxOJNUlscuvaRqt/rduuFO8ZrdT3ocdK9gKCq
	 z7a/tm7hZqf9OkAqui5At97ZwJHJ098RIA9N4wTe1iGdLmBhYZY9UfUXKF9OBl/0yl
	 5ePYSfGokmp4gZl6GRxzhDQ6mOzSw1UVDJPMRd2jAmfE3QpOeKCaD6WxJcMKJitNDX
	 4eX9b/6AwaIFqh51liIDewGf8RN7TS9ztK58yrujZ6fEOW+5zLuCR3mdpD/nSYeW/h
	 osifwmYgkoOkA==
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so48556a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:59:23 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHkhWvVPPleUQD17MJjNO0kcpthRiQdCAMQNp8sTeHvnUxXNGrXe9I+tJYHWAJIwivLFJb1oAssSSn/WOw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfvsVLDD8GuEtIMTkO8FAJ82p5ieU0Yje1u0QNs73+a4/HaU4u
	1qwpTfaADqNwqeJq72U4WmwkjdEZCgOQvKJsJtFNRVL4X6Wne6+HJ/1ek3KRG0uA/whORQmBtJf
	w9FmwhrdQjixtoYLdSqeZQajlOfHS3v0=
X-Received: by 2002:a17:907:3f1b:b0:c55:45b4:e7b4 with SMTP id
 a640c23a62f3a-c566e627e8emr378407966b.48.1797458362094; Wed, 16 Dec 2026
 13:59:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209005902.2515312-1-yosry@kernel.org> <20261209005902.2515312-2-yosry@kernel.org>
 <ayMBYSfD8KBV3vbX@seanjc-mac.roam.internal> <CAO9r8zNHNOykai0tXaR+_i+J1wgh47CW05Titr_JL4TdePvSbA@mail.gmail.com>
 <ayMGyaESW6l0qNkc@seanjc-mac.roam.internal>
In-Reply-To: <ayMGyaESW6l0qNkc@seanjc-mac.roam.internal>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 16 Dec 2026 13:59:10 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPEbS70oi2mvY11rbKZJNu2xuGrGSjy+6vHn8oLrDA3zg@mail.gmail.com>
X-Gm-Features: Aa3M54rmTajvko_MC8DnC9Kdf40gO44MddPjBDb6bmMP6ToqEbCChM81b80SeDU
Message-ID: <CAO9r8zPEbS70oi2mvY11rbKZJNu2xuGrGSjy+6vHn8oLrDA3zg@mail.gmail.com>
Subject: Re: [PATCH v4 01/27] KVM: nSVM: Flush the TLB after forcefully
 leaving nested
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, 
	Maxim Levitsky <mlevitsk@redhat.com>, Vitaly Kuznetsov <vkuznets@redhat.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> > IIUC, you want svm_leave_nested() to be reworked to synthesize a
> > nested #VMEXIT as the stable backported fix *and* a prerequisite to
> > the rest of the series (the nSVM) portion, and you'll grap patches
> > 2-12 in the meantime. Did I get that right?
>
> Ya.  Unless you don't think it needs to be a prereq for the nSVM part of this
> series?  Honest question.  I haven't spent any meaningful time trying to understand
> the implications, I just assumed that it's a hard prereq since it's patch 1.

I don't think there is a dependency, I put this as patch #1 as it's a
stable backport, to make it easy to grab separately.

The bug fixed by this patch is that we don't do any pending flushes
for L1 if we force exit L2.

Without this series: L1 and L2 share the same ASID, so the missed TLB
flush may cause L1 to reuse L2's TLB entries.
With this series: L1 and L2 do not share the ASID, the only flush that
might be pending for L1 when force leaving L2 is flushing L1's ASID
due to L1 using FLUSH_ALL_ASID on a nested VMRUN. This is a much
better problem than L1 reusing L2's ASID, especially that I don't
think any hypervisor would actually set FLUSH_ALL_ASID in the VMCB to
flush its own ASID.

So I think the effect of the bug is narrower with the nSVM part of the
series, if anything.
