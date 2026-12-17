Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500090;
	b=vKYFLMC+8gf7BvV1PPHruT+wILMEGT6S4v3zkk0Xtok/FFkQKLheVDpjh3Ggi5j1/m6b
	 LJE2FNYkN0aTAyY53aRSEgtFZ/sZ124F+Zr2Qf6Y7XWMbEC1x2uNMBhIJOz9m1cVTczUf
	 49Xlsj/O1kuzZkKovqWXft4ZQDqySLnw3z9ZjU6bwPVx9FQJUAw6Ts7cvPMPMvcieM1Ck
	 LYHpJA3bunRd6ux0Gr1OFFbcF+NP2HLMV4hi0u23T14nKtQt1rAZOaFraTZH3EGVAEfKd
	 ypgDYiFWqWR2nfORCDGH23NHLRtaG2RrCvzAj2GMFBSdqN+cLPhxyxV43NBWd0eerTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500090;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+qOXUW58IL/L+d0lu6ZmA7XKHNF5AiGkDiJ2COL9EeU=;
	b=Tc8k5J3I0R0zCuOTvz7sfIrhEsgYmPW7FQVy4JFW8fqwT0DaBYbDkVZWmIBU1FIVqOnk
	 rCwh6PmEzYodzvalblLMqd2CjDXTX6n520olJ62aDGNn4pkH7J3To/5vpwJMDzmfTara2
	 vRezkYOtABZuozPBMm1mm8jG/V2evW9ypTLCcYIWcH8a/x+eQnjm97tHbMnMgmSG2TvTC
	 I9NG6JiexeF1UtB/ocMT1/aYrXH6Iv+bW5xluzhmzPxxOStyBmIU84B1nyCy6y9uIOKsf
	 GG7K9mx1CM6iJLGCxPiu6lBMt9Y1BSVNJUG5wbguMT6AY9HFllzYv70cA2iTGsJ+t2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d5h++ekv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1C99606A336
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:34:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d5h++ekv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 818FA1F00936
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:34:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797500089;
	bh=+qOXUW58IL/L+d0lu6ZmA7XKHNF5AiGkDiJ2COL9EeU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=d5h++ekvkmEADsoFlOgM1wMSFwynMr+/9uWdsHWe2nCUrSzJH1fthVlvWBEvj4ei+
	 TjPkG0qocRkel4HShBJFxYAMWcSHCbZ7S+xGUzWRU8NM5+/223JU8ujvrCos4ilgBj
	 Gd63aUhi/A8ICxEuEoZiD4gZ+i56zkaR7AtiAeVWQU1nnKJZEGc1BnpZo041HfVDz0
	 WiZTtJ5tsGzHhcpUx5qF8lymtGZMk+M787QjTEfeU9d+xWWCd9TYOmXC0GlG1zBZXS
	 YbJTQ4WsO2oQjwV959IeDHD2w8yzukMlNEFCAowdVDQv9ETlJs4GMNbCImUgU68Zdm
	 tQ3xoPYyMHaFA==
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6c930481f2cso812782a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:34:49 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGAFO9HDZGOIA+GCzrfZtGnzccDw86rnd6Inbrhc7pEZgVU87BpMTvbv2J3wlQvuOV/mSI3+JVyul1Z6XU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqNNAns6sjXLxCsvxlqYmxsPIerouaPwM4wdIZKUkqtAv3eudZ
	uqTzS0rKiqZWIJgvN0T6CqiWX56aL4XJKiMhS4ptCGR2bk24kdGgqGB+2lhSXlz/YtHeTf82DEm
	sflLwsxRjO61erzN3PXDHfxLLIp+ha/o=
X-Received: by 2002:a05:6402:5d3:b0:6b9:c43e:19df with SMTP id
 4fb4d7f45d1cf-6cb350a74e8mr760990a12.41.1797500088171; Thu, 17 Dec 2026
 01:34:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201095106.468000-1-dongtai.guo@linux.dev> <13fabaf7-4c4e-6209-e78d-6486c465e889@loongson.cn>
In-Reply-To: <13fabaf7-4c4e-6209-e78d-6486c465e889@loongson.cn>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Thu, 17 Dec 2026 17:34:35 +0800
X-Gmail-Original-Message-ID: <CAAhV-H7cPQks8xgoVgk0NsAZJvw_fP8rrcqodMcT22u33gYEAw@mail.gmail.com>
X-Gm-Features: Aa3M54riI7pKrDbS5gcCRGkvl8kfkM5zfDjh5l9cIoE3JJNobWVB8ZRSefRfBRs
Message-ID: <CAAhV-H7cPQks8xgoVgk0NsAZJvw_fP8rrcqodMcT22u33gYEAw@mail.gmail.com>
Subject: Re: [PATCH v4 0/6] LoongArch: BPF: Add private stack, exceptions,
 large stack and arena support
To: Tiezhu Yang <yangtiezhu@loongson.cn>
Cc: George Guo <dongtai.guo@linux.dev>, hengqi.chen@gmail.com, guodongtai@kylinos.cn, 
	bpf@vger.kernel.org, loongarch@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 11:06=E2=80=AFAM Tiezhu Yang <yangtiezhu@loongson.cn=
> wrote:
>
> On 12/1/26 5:51 PM, George Guo wrote:
> > From: George Guo <guodongtai@kylinos.cn>
> >
> > This series adds the following features to the LoongArch BPF JIT:
> >
> >    - private stack
> >    - 2 KiB of stack for programs, the same as on x86-64 and arm64
> >    - exceptions (bpf_throw)
> >    - sign-extending loads from arena (BPF_PROBE_MEM32SX)
> >    - atomics on arena pointers (BPF_PROBE_ATOMIC)
> >
> > The series is based on 7.4-rc5 with the following patches applied:
> >
> >    1. My 1 fix patch:
> >       LoongArch: BPF: Fix the offset of stptr.w and stptr.d stores
> >       https://lore.kernel.org/loongarch/20261118071444.10258-1-dongtai.=
guo@linux.dev/
> >
> >    2. Tiezhu's 1 optimization patch:
> >       LoongArch: BPF: Optimize doubleword loads with ld.d and ldptr.d
> >       https://lore.kernel.org/loongarch/20261118081201.10498-1-yangtiez=
hu@loongson.cn/
> >
> >    3. Tiezhu's 4 feature patches:
> >       LoongArch: BPF: Support instructions array, indirect jumps and ca=
lls
> >       https://lore.kernel.org/loongarch/20261123043907.20225-1-yangtiez=
hu@loongson.cn/
> >
> > "LoongArch: BPF: Allow programs 2 KiB of stack" needs the stptr fix:
> > stack stores beyond the signed 12-bit offset range use stptr.{w/d}.
>
> I tested this series on Loongson-3A6000, all related
> BPF selftests passed:
>
> $ sudo ./test_progs -t struct_ops_private_stack | tail -1
> Summary: 1/4 PASSED, 0 SKIPPED, 0/0 FAILED
>
> $ sudo ./test_progs -t verifier_large_stack | tail -1
> Summary: 1/18 PASSED, 1 SKIPPED, 0/0 FAILED
>
> $ sudo ./test_progs -t tailcalls | tail -1
> Summary: 1/43 PASSED, 0 SKIPPED, 0/0 FAILED
>
> $ sudo ./test_progs -t exceptions | tail -1
> Summary: 1/119 PASSED, 0 SKIPPED, 0/0 FAILED
>
> $ sudo ./test_progs -t verifier_ldsx | tail -1
> Summary: 1/24 PASSED, 0 SKIPPED, 0/0 FAILED
>
> $ sudo ./test_progs -t arena_atomics | tail -1
> Summary: 1/11 PASSED, 0 SKIPPED, 0/0 FAILED
>
> $ sudo ./test_progs -t libarena | tail -1
> Summary: 2/45 PASSED, 0 SKIPPED, 0/0 FAILED
>
> $ sudo ./test_progs -t jit_insns | tail -1
> Summary: 2/52 PASSED, 0 SKIPPED, 0/0 FAILED
>
> Tested-by: Tiezhu Yang <yangtiezhu@loongson.cn>
> Acked-by: Tiezhu Yang <yangtiezhu@loongson.cn>
Applied, thanks.

Huacai

>
> Thanks,
> Tiezhu
>
>
