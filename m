Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747242;
	b=yeA4d27GBlcBU75kYmKZ4I1u1ItuDZg159zxiHD7OcE/dVeGrsJt04WLU3TmSM6pE7Cg
	 ahZ2/Yl5CIc7KDCc8G6AvMNbGtZr6rewrv8ryTOZGTFmTf0BB6zVFV6M18VcwBk8TRpa4
	 BpxG/rRs5wikHDYhPeQhnfqY7SzUKMPdylQUn+TNufdb78et9lLlL8daJVdKQ4n1SsV3h
	 M1gE0clWQ1NCwTaUGxHBwhHAbcv1GNUF3M1cHDrkDszIlOTDt8oGv1i3yNwuynCQUPWCq
	 3ojFCUOdXPrJtaMw2hpHe3Z2Fx+4rrM1nGckhPGv83jS2+NYwz6297tot88oe1ishCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=dAK4E2W+nmhFMygf4Wo0l0H7Pcwmhl43e6lT7+HvPJE=;
	b=eQl9jA/kEhcKxHD4d2q6/dTDcuYppKgr+BAvj/mJm6NSn9pwsc3QcwqgkRZAim1L9cjA
	 E5mFhJaAv1y+J1T87iag4TAQSvHBuFcgsE6sM3+3U2WqsPKXCk2k0+fWiUqLzZN6HYT1n
	 01rLiJ17R7piG2OEVSATlWDfl7fk/IMAtgkH2yWkLVFK70mkABa6+2xGvUp8sIeNSgUVa
	 qv96/UxJO1xD2SOWgXRW9J/iEd59QRksajXxaxDdpq1MpRuoMhnNuJkKSm1uk7HX3BZku
	 sHaRAS71x3H9ek4/KNVXMXnIIUzmtOlb3N9Ga8jvXYQLLY8VAYHQuZg32zMpgjIZqyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DTYyHbpp;
	arc=none smtp.remote-ip=209.85.222.53
Received: from mail-ua1-f53.google.com (mail-ua1-f53.google.com [209.85.222.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4873B606A338
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:27:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4873B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DTYyHbpp
Received: by mail-ua1-f53.google.com with SMTP id a1e0cc1a2514c-99b49d6a5caso1065641241.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:27:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747241; x=1797352041; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dAK4E2W+nmhFMygf4Wo0l0H7Pcwmhl43e6lT7+HvPJE=;
        b=DTYyHbppuypozEzpz/JSJ/EtoZJmqSBPTtcIWPlsaAhfN+aL69LvqVt9wCGLTMfIBs
         aLD6UlRhYd5ASLe5VRhqC5Zpv399WCDc+IfsxpKq5RlRGg+voHM4sycCoTjHRlgpYIVU
         wNn60E3Dys1qMRpMDcILNkC0AiXZ1FyPvM/JGZtCmLjFqeIQUoVAWDa++T8iNQdj+tZ9
         J+hBlSIB/UGAsmQ3zY6sBXt1UhYFRbqheRQ9u75qCfrIKkdyXJTfJAPB2WmgYN3JdFUp
         Pm6N0n47UZHDKPOBi5snMRY1W7vh2Q7JLOaCT0XuAvc6uyPr3+hMYlPy3GJ0qO9LudG1
         inMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747241; x=1797352041;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dAK4E2W+nmhFMygf4Wo0l0H7Pcwmhl43e6lT7+HvPJE=;
        b=X2zcbe91w8jN0DwgxWCimSFWxabS6WTxrCBpRDXiCH48Vp0vt7IZbO59NNYdme1AiF
         ZIQPRsa2QjajYTno09wHT3Zn5u3l8N6xbSW7vmwI19mYxaZDsfnFBfCQ2Qsiqv8wYO0W
         4T7XIQ4LjQ1mD+jI2L8gyAL4HcstUwCXyQNOnDs+zh8implB1O1i0OJpDdXI9IwdMQDW
         uLrNpqFfy7oNpsVLyJcMcQzCd4cR2jeFPggAXSQ2EGU1F+7QKdn6BAR7N4zjuTFjMGpY
         tVyxdU7aeXqJM+JyiJaHrq0OhLix9Ov69pDYG/rsVHW6J64VjE5o7jQcHSWcGkCD8hCS
         Z0MQ==
X-Forwarded-Encrypted: i=1; AL+hErH2DnCCIGNrEOk/xUHTdVOYyDuXzZ8xz022d6SQ7Rhdk1Gfxeh1QBMDgFS9by8AWdBGgcELttCHx542lVg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJ4pOkeOi0kOOdXuR4KzxJbxJKlC60wXmOvqndorWQT0zrjO7D
	9ySDhY1qtiEfm4poo9IIZh7OK+L/mTuIdgaLw+HXoGz9SQkqdTxvXsDh
X-Gm-Gg: AZFdTZc0XnY+GlIzH75ekOBGBzKTfOUfBR8+Yvi/sK1Oz7ae8n3F4sAAcMSP0WIxFOJ
	7pTqBThI4dEUvH0aYTp+v8jnYvcsfma6RSm9mRUjFdwN0e/Q0kd6EoTVLfLytVmijgye5XKnmtn
	nVnjmFYWDJL42CycvwwtIvrKj0bI39iBVYaOKCMEoN8mLLj4OxC9CLe3Ju3jVmQuNnWDu9Btgf/
	fEhrG7V4ylThGMufCypFQC+54GmOElE9k4nwLfNWA+wlN8/LdyE/2ueDtp/d7wvzD7pgT1pu7ya
	orFZOvLrrS6Na/yduFhVU1sUeSn8lOaTsuPEk4rXaQ3Of3/6VBCLHDzFt2pPAIOT1++kNVjAyGl
	ydivxrzTrW13gc/NGjY4pkSsRPkjXR2ErhKl6aCbdnXEomeXNDG1Wzoh2uNuy0Up1TeLWU1Cu5n
	U9LiI7JLH6m/bVSN9Vmst1VvJMhJ3HbJOjRVzqPZ4bexjtEelRRLMPMaYEYKULmBjhOFOfLIeyN
	KBo4k3Ks6a3dgKLkm+dg2os/QtaXbkwIlvs+QD0W2ES5Ob/7aUYvMdi/cYg1A8NfN3+sCZHFBgu
	OaSj8Bx+hz+nyavUH7mKZK1vYu0QwIaHkA4VQwmwLLfqJfrpCLKNgASc2TfQOMaFc8JCr0UydWM
	XUHtddrdSBW2y9svtA6ZATef+7z9a12W7LoPJvlY1JbppYY1yIqypm3jPlw==
X-Received: by 2002:a05:6122:6b08:b0:5f0:3994:62e9 with SMTP id 71dfb90a1353d-5f03994665bmr6469933e0c.11.1796747240863;
        Tue, 08 Dec 2026 08:27:20 -0800 (PST)
Received: from [127.0.0.1] (251.204.73.34.bc.googleusercontent.com. [34.73.204.251])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99f22dbbf48sm6655979241.8.2026.12.08.08.27.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:27:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 08:27:18 -0800
Message-Id: <DNFHQMBR5QZY.SLQ8NNJ50PN5@gmail.com>
Subject: Re: [RFC PATCH v12 00/30] runfd: Staged PID 1 execution
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>, "Jarkko Sakkinen"
 <jarkko@kernel.org>, <fsdevel@vger.kernel.org>
Cc: <bpf@vger.kernel.org>, <containers@lists.linux.dev>,
 <linux-api@vger.kernel.org>, <linux-arch@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <linux-integrity@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, <linux-mm@kvack.org>,
 <linux-security-module@vger.kernel.org>, "Aleksa Sarai"
 <aleksa@amutable.com>, "Alexander Mikhalitsyn" <alex@amutable.com>,
 "Alexander Viro" <viro@zeniv.linux.org.uk>, "Alexei Starovoitov"
 <ast@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Andy Lutomirski" <luto@amacapital.net>,
 "Arnd Bergmann" <arnd@arndb.de>, "Baolin Wang"
 <baolin.wang@linux.alibaba.com>, "Ben Segall" <bsegall@google.com>,
 "Christian Brauner" <brauner@kernel.org>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "David Howells" <dhowells@redhat.com>, "David
 Woodhouse" <dwmw2@infradead.org>, "Davidlohr Bueso" <dave@stgolabs.net>,
 "Dietmar Eggemann" <dietmar.eggemann@arm.com>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "Georgia Garcia"
 <georgia.garcia@canonical.com>, "Giuseppe Scrivano"
 <giuseppe@scrivano.org>, =?utf-8?q?G=C3=BCnther_Noack?=
 <gnoack@google.com>, "Hugh Dickins" <hughd@google.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Ingo Molnar" <mingo@redhat.com>, "James Morris"
 <jmorris@namei.org>, "Jan Kara" <jack@suse.cz>, "Jason Gunthorpe"
 <jgg@nvidia.com>, "Jeff Layton" <jlayton@kernel.org>, "Jiri Olsa"
 <jolsa@kernel.org>, "John Johansen" <john.johansen@canonical.com>,
 "Jonathan Corbet" <corbet@lwn.net>, "Josef Bacik" <josef@toxicpanda.com>,
 "Juri Lelli" <juri.lelli@redhat.com>, "Kees Cook" <kees@kernel.org>, "K
 Prateek Nayak" <kprateek.nayak@amd.com>, "KP Singh" <kpsingh@kernel.org>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Lennart Poettering"
 <lennart@poettering.net>, "Liam R. Howlett" <liam@infradead.org>, "Manfred
 Spraul" <manfred@colorfullife.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Matt Bobrowski" <matt@bobrowski.net>, "Mel Gorman"
 <mgorman@suse.de>, "Michal Hocko" <mhocko@suse.com>,
 =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, "Mike Rapoport"
 <rppt@kernel.org>, "Neal Gompa" <neal@gompa.dev>, "Oleg Nesterov"
 <oleg@redhat.com>, "Paul Moore" <paul@paul-moore.com>, "Pavel Tikhomirov"
 <ptikhomirov@virtuozzo.com>, "Peter Zijlstra" <peterz@infradead.org>,
 "Randy Dunlap" <rdunlap@infradead.org>, "Serge E. Hallyn"
 <serge@hallyn.com>, "Serge Hallyn" <sergeh@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Song Liu" <song@kernel.org>, "Stephen
 Smalley" <stephen.smalley.work@gmail.com>, "Steven Rostedt"
 <rostedt@goodmis.org>, "Valentin Schneider" <vschneid@redhat.com>, "Vincent
 Guittot" <vincent.guittot@linaro.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Zygmunt Krynicki"
 <zygmunt.krynicki@canonical.com>
X-Mailer: aerc 0.22.0
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <a64fd9ab-ac89-4f9e-a833-6c43436d7e83@kernel.org>
In-Reply-To: <a64fd9ab-ac89-4f9e-a833-6c43436d7e83@kernel.org>

On Tue Dec 8, 2026 at 6:57 AM PST, David Hildenbrand (Arm) wrote:
> On 12/8/26 15:44, Jarkko Sakkinen wrote:
>> This is an outcome of my own analysis, which I'm quite happy about after
>> all this, as I could understand the role of Cells finaly, and harmonize
>> the architecture accordingly. My personal take is that the sum is better
>> than its parts.
>>=20
>> This is a pretty good ending for this season. I think, despite the mayhe=
m,
>> it was good that I took this to the end up to this point. I would never
>> have been able to understand Cells as well as I do now, and get is
>> value, if I had not gone through the rabbit hole. I'll just leave it
>> there.
>>=20
>> Hope this provides some insight, regardless of standing point on this
>> matter. The definition of Cells can be freely corrected as I just wrote
>> down my informal understanding of it.
>>=20
>> Thank you.
>
> I think you now sent 5 revisions since a human last replied.
>
> Please stop sending new revisions until you received some proper feedback=
 on the
> approach from relevant maintainers.

+1

Jarkko,
pls stop cc-ing me or bpf mailing list for all future reposts.
None of it is relevant to bpf.
