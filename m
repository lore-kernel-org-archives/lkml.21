Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017738;
	b=sFRtqX3h5aPjncd1b/pBclHmcu6eHW2AG0070+z0UOyzX/j878VeuD2mz81cMEhDOwJ7
	 WAiMu+pKvVJnguHZ/fB8Eth7M8CGmFh39MHQZPCdD7BmaC9DLIwW6CrJQEE3+mzh6JmNZ
	 V8B96EiYrtnyp9UBb/7yts9nkgq5YZtHBZXpgsu9nKlIDuyKviL1+OBDAGlao4wf49M1t
	 HqDPxaw/F6te99R4kdaPukaXzGys2zeG5cxquV/Eiv3GLI7WVnAXYImqGi5YFYQU2J2jf
	 fa3HpX5NsLxlgtkang/MyF2Nedn4mowH2i2cgqxSCpjGF0o87GQpfl37DUFhNBs/69Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017738;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mXeWe0EnrbFMa/G4KQJpQASC0hGtd5qNfEIBM54DtJM=;
	b=R12QSP73w6+GjQZyYscyvrZWZkMMDhwhU2Pjw/0NsR3HiNpJHho/XjtrKvuzvcMQ5jRj
	 Jhi5kIdExxhz6lw7zBdINfVxl225El+syFZwcViN/aSuWPYQ6cb4f5S+ZEToOrnlPYLG7
	 w1XSxPmdgkFcd9a/Mmmq2cxUzXPttUzjQ4AGP+g8uPAoscLftxoIovO0jOkPds4GFtyVR
	 ZkXI4VTVgU173hpT5PoAUqkA8QL4lGMdBQ8k2VA6hbFWRNt3jJfiGOsHVfHKJwyJj6VdU
	 29chpN2woKnPcbuO3uZogAmkV6gZghozUnTfEx5sxPKeDhaUyyey+AIngjAzH5hDa+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D21v0Mqr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37AA3606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:35:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D21v0Mqr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBDDD1F01566
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:35:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797017737;
	bh=mXeWe0EnrbFMa/G4KQJpQASC0hGtd5qNfEIBM54DtJM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=D21v0MqrIklJRxkFf8taSnctMohclUy+3iLMSryZedBmKqcCVBmEi1dJxNrmNvdbT
	 YzSlSMxxoLfGc8jBM184FOcLMOw7UIGrVJC/VW1qXsOxCStWbNFq7UHgLlj2Ylz9RT
	 VlDBHRbOMRpoQtrw3QJtbe1wskIYKxpmMrS48UUlF2c3lccn7jmVooQ63tttPEs77d
	 XLgHRhjaWYmSr6LjC6dnDMYTD49oA43eep01KQNLEZ7EIQW4C8Qka2dErJeSXlxBeO
	 1sFvsAcscpy76LLhqLNFI1fj2OuTd4BB5tgdu8EW0IW/t8WwuvC/VMFQ9EBFNA3bgz
	 LQezqDsy3Tnhg==
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94a08e4f95eso116821685a.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:35:37 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEdPNqe6yAPp7mr/esyxvq4uyECSZlS1pZLXR7+kGOnjWC26zEUSMd7kB9mmNNu2aP+6Okr0AI1+wu1KD0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8VAWFaFV3QvkKw2qdlJRJNnmmxIMwB6Okk0K80O/X5jbWA3JXL
	qenUTBZGQ5zIEj42hzExQuNdWHCSyJsDkA4/8t9/OVzf1C5jWPoHlI2SOSqrrrl7CPdFsEHcvhR
	s6XIiovHAPVqYeMa6Xc3pHA70199AV78=
X-Received: by 2002:a05:620a:2a01:b0:949:698f:8bea with SMTP id
 af79cd13be357-94ae6d7cc1fmr600526785a.34.1797017737184; Fri, 11 Dec 2026
 11:35:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209203906.800579-1-song@kernel.org> <alpine.LSU.2.21.2612111337230.16314@pobox.suse.cz>
In-Reply-To: <alpine.LSU.2.21.2612111337230.16314@pobox.suse.cz>
From: Song Liu <song@kernel.org>
Date: Fri, 11 Dec 2026 11:35:24 -0800
X-Gmail-Original-Message-ID: <CAPhsuW7S1J2=_E-ix=kbAuBaoSc-ObYT3rvFPBJgeDFLjAh=DQ@mail.gmail.com>
X-Gm-Features: Aa3M54oLPd1ZspuSTrYS2316Bgh5DYWLIJ55Qv-Bbax63DzhSo5shSy8MEZUxwo
Message-ID: <CAPhsuW7S1J2=_E-ix=kbAuBaoSc-ObYT3rvFPBJgeDFLjAh=DQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/3] livepatch: Handle split-off parts of functions
To: Miroslav Benes <mbenes@kernel.org>
Cc: live-patching@vger.kernel.org, jpoimboe@kernel.org, pmladek@suse.com, 
	joe.lawrence@redhat.com, Dylan Hatch <dylanbhatch@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Miroslav,

On Fri, Dec 11, 2026 at 4:45=E2=80=AFAM Miroslav Benes <mbenes@kernel.org> =
wrote:
[...]
>
> this is a lot and before we (I) dive into it I have a question about the
> approach. It reminds me of a patch I submitted 5 years ago (uhm, almost
> precisely)
> https://lore.kernel.org/live-patching/20211210124449.21537-1-mbenes@suse.=
cz/

This does look like a potential fix for the problem. I am not sure whether
the final solution will be simpler than this set though. This is because th=
is
set contains the logic that matches <func> to <func>.cold (and more);
while the earlier set didn't have this logic. OTOH, I think it is better to
do the <func> to <func>.xxx matching at build time.

Thanks,
Song

> I have never got to finish it because there was no real pressure. Could
> something like this be used to solve your problem? Moreover, the situatio=
n
> today is much better. We have klp-build which can generate the input
> automatically. Especially given that objtool has the information about
> parent/child links already. If everything is wired together properly, it
> might work and perhaps not so many changes would be needed. Maybe I am
> missing something though. It is Friday afternoon here after all.

[...]
