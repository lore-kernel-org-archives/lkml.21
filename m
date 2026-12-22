Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960486;
	b=g7GDmRrPa4pqG/ZXVbmX8zi77N3p+T27UTkC13JCUjG1zM3DaPsa17tdSUWg2AhHFLPz
	 OfowKvqX0Tac0DO+smG4fx76yfFb9OEAn/EF0BwIjfQ7BgHeZWAm+4cew8KFw23TRcc0O
	 uKsMi284GNkiGnDPEoTrR236DhFw1qfqgeNWBfFZen8sPuvLQ6D35t+fl099ZuFNqDftv
	 YoxRVis0mc0JosOBy1akI23mjoq1Hg6997RZhRcScq/COh5mcGwFIbxkfy5Qfd/A7CiLG
	 7pHj5E3pjeOLdPKCw5S8m2kO3sh+9fbYrt0Ai6blZN5SiwgVlQDWzF4upVh2IvMaWoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=CdjiahW50aWveOoxWnF62s5wRninVcLjXZIwDXfxtPk=;
	b=xiQcLfaRNhi4+NDKTbyeSV4ZfxRZPvwO1nIhbPFnq3XpPm9uRNqyj0mwADl3x0X/k5Lv
	 Kyu6ZbGFrasyepvNey8Pt2g3lC9xis8wigPZHNshTqTdRBf2c4Ted/N2tYu56zWDV39in
	 Q4utAYnGFxMDTB4cj1Fv3I2lOwdqhPJTMG6sGJt/8/dCSb9jCpybvPiA7HlGa9WObZ8cb
	 gmhY/5zYsHBj0hg4hBGo2arccqZBHOpfZLN52ljYxxCOKg+hSclAilzINCZYOTsTjRQqs
	 vThL2Fp9kzUSnZN3Xzot6D8k0hK+m4Pke+10Srkxs6hrQFYzVC13mZ/V8ZbdgcYI/Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=Uvk36MGc;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79911606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79911606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=Uvk36MGc
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so1103292a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797960484; x=1798565284; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CdjiahW50aWveOoxWnF62s5wRninVcLjXZIwDXfxtPk=;
        b=Uvk36MGcFVxK83/VLs5KadH3CSVZVhFBOcsp2qQ3Za0YcYXBbD7MN+hUFNNCYKeZnG
         0GF03ldZkbJNp9G9L60v3GyvirHWNlfWYWmKxn7MC16IiEK5nSrNrt8qxo/VaPQF0lr4
         6UAxdMVxMwOqOsiKmPduIshW8nIdW5xClw3Aw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960484; x=1798565284;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CdjiahW50aWveOoxWnF62s5wRninVcLjXZIwDXfxtPk=;
        b=KVBS8hbyiK1l8XOOAiCHQIHj1AnKMDc4ekMEZbEXqwSrqkSz+96z2J1HhBRWfJG7VR
         1SVBd4fa0OG1TwpFFd7YxkeOFQsvMm+nVxcPDfX+Z88OnNafZBE7og4iENnjGVN9Z+nL
         b+GCAxLPV7XcmtE19SbswcD7AVcmgbWDXR4qC4qZTCeFclnQKPbPjRMAA8/XDIaELS0C
         ceqVxLolMLyx6ntqDG4CT8DBCaD5qbOvQjKmELOtc3KBkY1Y0CS2i2z1wB9jXLXQ0vjg
         wr0G11yNwTWiKAlXWgip9scrg09sERg71cKxpOwa+dX2U1JDi9Yw0JFnoV8VKyjQgbu5
         TCrQ==
X-Gm-Message-State: AB4q+uEU6BeXQ3KRIATHw2tuRz8x9M1jVJNyC4r5v4w/CcIfLnfvqYO4
	Fd1PFZYHv5kKEBa4B5Ucrd7aPlT/zUjBKgkSUFaPfabj2RDFCX3KpglAgFH1NhsVsBYAn+xk0DA
	Bgka/ETE=
X-Gm-Gg: AZFdTZfskm+sShbU8/tfAGL//bVa6/T/2jHUcgJ0s6D9kEZ6urFkugjkK37kyKl/stx
	4osRHUbyFy4AENCLEk7xnk9OHK9Ao2Grm8KIZYdggO4IClymOpLuUjRxpVV+FTp6WL/Stdp4iVd
	MIiZj83LEyeFeaonU/cRywdmzjGJc5dVElxGbo9+R+w9s/etGiXvHcKGiYcGDrViQT9r23lfYrM
	vLyR89i5BlyhxUN/3W/DYREveECa1TmHI0/qeoIbRvhpNz7GjwI+dLGflzYSwz5+FCHHeozUEXY
	SoZHoTlyfsfKMX+2sSq2SC5EH4guBAmGuzLmlJ+15pis1Zy++jJJaa6gVj3bV5X40pi2DoV/xyA
	9aCVKXxz5yECKdYM2VYYTmptqFiWi+rD763qiyFCMIGYtveaXwxk4qNmkyNqFqvLuDbF2joetlE
	e8uSSFUErUz8JDl4X9C8T3l+LdwplDZ3LMbDbtFie7zAuoczbVUIKsEnDVd7V+nwwE5DxeO87Ur
	vSJS7T8dmQthg25baQVuTYfezkcUn9SN5QXKCRiu6Q7wJAkBvkcBb+0z4LTOsuv+J3pDuTLAHGk
	fOQT/AO42KogfVyycSTEk/q/0yFp3Kp0P7DOI2zU0in9/UHEm8oB7QhQsU1aq3kFSO+8yXJNnLz
	M7DTPzMI0+uMBm0mxB/2myMdq
X-Received: by 2002:a05:6402:274a:b0:6c4:4db9:131f with SMTP id 4fb4d7f45d1cf-6d2ff7d3f81mr1745802a12.16.1797960483708;
        Tue, 22 Dec 2026 09:28:03 -0800 (PST)
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com. [209.85.218.41])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce44827310sm3020325a12.24.2026.12.22.09.28.03
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 09:28:03 -0800 (PST)
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c56c646b924so168432266b.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:28:03 -0800 (PST)
X-Received: by 2002:a17:907:da2:b0:c55:9f2c:c351 with SMTP id
 a640c23a62f3a-c59ea82a175mr201747066b.34.1797960482776; Tue, 22 Dec 2026
 09:28:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221113810.4cdac8dd@gandalf.local.home>
In-Reply-To: <20261221113810.4cdac8dd@gandalf.local.home>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Tue, 22 Dec 2026 09:27:46 -0800
X-Gmail-Original-Message-ID: <CAHk-=wiFwrt2p4CKfLLN-Z9yEuYBh6E9gwcQjRd_g3mSmuHUyQ@mail.gmail.com>
X-Gm-Features: Aa3M54pngw4xhZ1TewC29Na0Y1r_Rwbs89L7Gir5sCoQEyaeicu2EMGqYcBqPJ8
Message-ID: <CAHk-=wiFwrt2p4CKfLLN-Z9yEuYBh6E9gwcQjRd_g3mSmuHUyQ@mail.gmail.com>
Subject: Re: [GIT PULL] eventfs: Updates for v7.5
To: Steven Rostedt <rostedt@goodmis.org>
Cc: LKML <linux-kernel@vger.kernel.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Anubhav Shelat <ashelat@redhat.com>, 
	Youling Tang <youling.tang@linux.dev>
Content-Type: text/plain; charset="UTF-8"

On Mon, 21 Dec 2026 at 08:38, Steven Rostedt <rostedt@goodmis.org> wrote:
>
>   A new mount type called eventfs is created and a directory under
>   /sys/kernel/events which by default is readable by everyone. The only
>   files that exist in this directory are read only format files for the
>   events, perf ids for the events and BTF ids. None of it gives away KASLR
>   or other secret information.

This looks completely wrong to me.

If I read this correctly - and admittedly maybe I am not - it means
that when root adds kprobes etc, any user can now see them.

That sounds completely broken by design. Making it "read-only" doesn't
fix anything. It's still completely wrong. Exposing *any* tracing
information to the world is crazy.

Tell me I am mis-reading it.

And Steven - if I am *not* mis-reading it: STOP DOING FILESYSTEMS!

You have an absolutely horrible track record here. The only reason I
looked at this is because your API's in this area have been
fundamentally broken in the past, and this looks like more of the same
complete "nobody thought this through for even a second".

Again, I may be completely wrong and I only skimmed this all, so maybe
there's some fundamental reason why it's fine. But it smells to high
heaven even from that very quick look.

                 Linus
