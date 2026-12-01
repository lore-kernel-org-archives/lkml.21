Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796141703;
	b=Gd7NywUUJeElnwhmG3BWx/rEonGnjZTUCjbA/By5p3lbM97tSqLKSazdjKzuoQJM0yGn
	 VK1fj6dg01h+JHdw9Valyl+R3RNNvjZYnXUHft6HAUpc4NhyhKEoDQLGqlgNFQJrJCWif
	 yJg5ckOKznu7sI8v7AozVsPTL2kNNp68Z/PkuD3MNZafges8Z5DrV1TfG3pqWLSjDYMGP
	 FC5aiJmifKxl6SdswPiZma1D/p+zjZ3JqerCnjcPBqdD3//DA8tlWC6Ha/aDKPXHTYuT+
	 edVQ+hKCecf4nJgmedKUMWPLd808lpcOH+XzAUAC1O83ok0ztpnDJknRNHKZ3TYEekA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=17fVotGuhxZxo2f76QjyF3wpYy+U1bO7gfr3KPBz1KU=;
	b=kacc8F7w0cIwFmhOh6q8CYGa0aOtuouwX5vgllrY3Jud+hki36ejhgrHmg2gJnuKCKRR
	 SIyhFdYugUZJYEaKoZAO56TW6n6BTReqhrcRUOtSVK7VV6gkkDgBNBwKw/Je0FigTMvLj
	 hW9koXR2PC8TVHnchJASmir24FahG1yLdQHAInG/oG2GhxtiHVCuHJPQF4eGTRPDqzYwS
	 TNopiOVdhcn589HsMnSTu1caZJYoGgpd0oCzDbY4NPYDZ8mxJpeI0X4t3XgHjBV2zl1JQ
	 rUp1q9Xj7qTbn293MRnBtOa9ciZegu15tW8rGeIYv1XLkI33xJJLraLk+jkbsRrsh4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OXcPB7Kz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50128606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:15:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50128606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OXcPB7Kz
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-54492d8a988so2997211cf.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:15:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796141702; cv=none;
        d=google.com; s=arc-20260327;
        b=FCZoQ/O/ow6Caaz2YxXXtpp25fLDXBxmFdHdsh1EeovyXwoQLRLELcV1Od/QnoQgDv
         fiJWknI0PJyH4CUilnsKZS1W9DCadb4KMGIoviXjmK3IWgrakXsBdepTwQ1Ky5P9Jgjw
         t3ZhJskT2S63Lp8dg43k1bjA0gC27SZYSp45/FpRBWk/QWDjNBhslCxWLD2ajIyeHVVZ
         +FLzZdwwGHKX5L2w4NqOITZchHQpd6lenO7Vtfxj6TsuRAdlgWzXyeAKEjzTTUHwOB9R
         4nL0CiWgWMng9nP4BbNC6ORLOM3r8Qg0TGuDDjm5F6CWsjdAk+u3+h9CKfsZhKZqTfi4
         Ktug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=17fVotGuhxZxo2f76QjyF3wpYy+U1bO7gfr3KPBz1KU=;
        fh=P/UmLf+l4VNkL9p1udYxPCbiiz0VhRhd8+7F+Ay1i6I=;
        b=oZM9qACBAvIH5ntgdQq4nxyW/SLqO3PHXqzN3jen6/y65i9h/ZH4JVFujYVF4h/rzc
         XMlIS4XvA0IXxHg6ogh4i0sULD1qxmxIShtgoPd8mikOF5OB4iHWK5BzUdbn/XgRVa/P
         UEyaZKedY/zV5VGnmSzcF4Sp16j2UU8c1w1xoowMIpgAYPjv30QWa5zGZjFzejnWdPFP
         qXn/9rpoDl3MM0eenyELV8HSYluSFzCcpa63oRTbXm6/W3n0MqcqX+LaRVd+m0yeZGn9
         gBXtzepPQS/gOkeJMSjkEKd/Aiem0hbhOqoA3mvDBOXbL42YspRR6/iLQKhdYL0Xyyxc
         6MQA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796141702; x=1796746502; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=17fVotGuhxZxo2f76QjyF3wpYy+U1bO7gfr3KPBz1KU=;
        b=OXcPB7KzGYN7LWZzcZMrbHl2mHo/+6X7HtsdcBRCr3l6L5CQFjkjkkGL3OCcbPeAE/
         S5e4BR7fd9A7Wp29zUUNgirwTIM5HyrbuOeIt7n3EmyFlyVostK8iV2gJ9duPJ8UFuOx
         vUhuD5fhWn2ZRCmbVjD3yO/u00EWuoPSfZTryVekGzKVsZWYlmtw4/BI6y39IpAOM+Mc
         +amqYIFqBeGTfL8xrVjl2T0s3UQb3mEwv9Mq5ZCYjZEitLUViW/XyDEcnxmWgfOfJIMa
         dDxcbcy0R4h0KrdXPiLqpqWrhc1lHaQ+m+JPN5ENgHkxWCaJo+heC93I9QjA+n3wq2q0
         bYEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141702; x=1796746502;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=17fVotGuhxZxo2f76QjyF3wpYy+U1bO7gfr3KPBz1KU=;
        b=oLInjnRrI+rfz0FNVXGBM7kS7IZ/AlLzs0niFM1MS77VkBoivO0rVEnOyxgexJDpf7
         4VHp0Z4Uc5GZpLRtEHwAySbKIgelcY9Wzi2MoEitHhwhj49gIu5845pQbnlmVk/6BCPJ
         8A5FHn4/XMlzPSD8zM5mRYaFDM9a9DkjKaiKhqZKW3SHgtDHzjllShXFn/KPMdT3YZXU
         oDgVdSZ1xXyVmAZtNuRTqumN4a3qak/AcFxvmIcSzdISKB3ivrittssAaW8x7JpA+cVP
         hrIo/DtDj6bOI/iEbYw2J8viwZ9CK+0Cv7S8waBss1JPriQgojDGwtrAAjL/cnCFlK6L
         JTyw==
X-Forwarded-Encrypted: i=1; AL+hErHf7BprkM/uFUFUNYnWaOV8OtPh4K3u+iZ7g/GvswLHRJqnhB9JERn3KJfqDnrqTuCfvxQ6S71y5bnB9KA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+J74aOf3epByP0CBVmVa6hb1AqDs5vp+Qcuns1uRqilbhifkpP
	BHZCvuuXpDA1tppAs3ZqBX4uMmrmyAzBO4afpTnBs4hNxqdMRzlDWEuRytEHHOHvjyaCwoKNySi
	C1gJdrGGipCE1LyfPyvrE54IJ48XWw2+WfCljKpeg
X-Gm-Gg: AZFdTZdJG0/NzuSR+j60HmT+e0DeXxE8+uPn2enJPuxPbb9YipnSfbRuC6D6Q9hI+y9
	BzaLRU0wVztKa9HE+4NNE4pyGmdMPALJGN79Go94BAsVjO6UXIl0qFfpsgd+eeScx8pR/N10x3x
	jGTpgooQV2V8yQmBOv6Px9XmVIxs1iIfKd0VtfjT0fdTEsw8w6qOLaOZ2SPuoj1buZjGiNPeG/8
	LTBExmw2ZdnJx/g6AwY8NMKI015EXg7mUXCuMTCXJm1iCl5fmOYy/2K6o+ZPBPNyVl148FJyGKK
	8TkAyNJUR1PnsMgUX80v4gxY7O/Nm791rE3WR+PY5aRfdBIupMzrp5C7zVqW83Rjowq4idwGB52
	eifbCv6lvmUpG5FEsn2pom1DVvoiweTQQofI=
X-Received: by 2002:a05:622a:1e86:b0:536:3ee4:81cd with SMTP id
 d75a77b69052e-55d88127bafmr183412961cf.4.1796141701412; Tue, 01 Dec 2026
 08:15:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260929232621.3745312-1-avagin@google.com> <CANaxB-we88mTkgX90LEvFdBsLD+XbHChODJJKmjPp_M2_KJtSg@mail.gmail.com>
In-Reply-To: <CANaxB-we88mTkgX90LEvFdBsLD+XbHChODJJKmjPp_M2_KJtSg@mail.gmail.com>
From: Andrei Vagin <avagin@google.com>
Date: Tue, 1 Dec 2026 08:14:49 -0800
X-Gm-Features: Aa3M54qSZyLGuYHJftarrz3gtLemfPXTqSmYkEmaCJB_UcB3MaspeHiwUAg_G1o
Message-ID: <CAEWA0a4iuoSa4=qWJpRsFAKP_YWf+Hp4ake8Bpnp0yje0GTzCQ@mail.gmail.com>
Subject: Re: [PATCH 0/2] x86/fpu: Allow restoring signal frames with larger xstate_size
To: "Chang S. Bae" <chang.seok.bae@intel.com>
Cc: Borislav Petkov <bp@alien8.de>, linux-kernel@vger.kernel.org, criu@lists.linux.dev, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, "H. Peter Anvin" <hpa@zytor.com>, Andrei Vagin <avagin@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Oct 21, 2026 at 10:50=E2=80=AFAM Andrei Vagin <avagin@gmail.com> wr=
ote:
>
> On Tue, Sep 29, 2026 at 4:26=E2=80=AFPM Andrei Vagin <avagin@google.com> =
wrote:
> >
> > When a process is checkpointed on one machine and restored on another
> > (e.g., via CRIU during container/process migration), any signal frame o=
n
> > its stack carries the xstate layout of the source CPU.
> >
> > Commit fd14edd82077 ("x86/fpu: Pre-fault only required size of xstate
> > buffer") enabled restoring signal frames created on CPUs with a smaller
> > xstate_size than the destination host's default. However,
> > check_xstate_in_sigframe() still enforces that a signal frame's
> > xstate_size must not exceed the current task's fpstate->user_size.
> >
> > This restriction prevents migrating a process from a CPU with more
> > enabled xstate features to a CPU with fewer features, even when the
> > process has not actively used any of the unsupported features. Because
> > the actual set of active features is recorded in the XSAVE header
> > (XSTATE_BV) and validated during restoration, a larger xstate_size is
> > safe to restore as long as all active features are present in the
> > intersection of frame and task features and the buffer is large enough
> > for them.
> >
> > Cc: Alexander Mikhalitsyn <alexander@mihalicyn.com>
> > Cc: Borislav Petkov <bp@alien8.de>
> > Cc: "Chang S. Bae" <chang.seok.bae@intel.com>
>
> Chang,
>
> Could you please review this series? I remember we discussed adding two
> arch_prctl commands to get/set which FPU features are actually enabled
> for the current process. I have these patches ready and will send them
> soon.


Friendly ping on this.

Thanks,
Andrei
