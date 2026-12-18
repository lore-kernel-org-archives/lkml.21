Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609290;
	b=jJiQZVxXS0vz8LCkrmEFupRq1R1JLoYI5Zb6hv8+BYk0F3Ws5J8SRCw7L/THdFwfjzLt
	 WV69+iSz7V1mc56sZNq/iF5MN/kRFtUIYt8vbiNMxujxONmxL2Ukn5cylapLJK/wkMh76
	 dhO6TMxomEioqfCgTNZhTvFesf5LqzE9/KF0FGAkGw7QPAQunUYUQG2SEufXYk+2XtoD5
	 hSSigaBstQjNX4a5Qk/bqIWnUc2gpe2YL2iUAT2xoXTveZbqoR5CsmCibDXLhFmp1cn70
	 kE9wmUk1QwBznc18mHZM66BNZa6o/wEWefn7AHlfXrl0ksgE0KKwwFCvquaMUloRI/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609290;
	h=Received:DKIM-Signature:Date:From:To:CC:Subject:User-Agent:
	 In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=s3BZ9lOMeKdYWDVu9zm+/KBMIm1oUGtU3RHAYWUQBgo=;
	b=tBUWLUcgMhNCwSrPwu4xphv6pvyxJgTBd68Mdbx0JWopXCVRX32irO6/rwWcBQI9KiZ4
	 CRiX8mGBjVc1DS6euT9tMmqdsoW1YVSMVC4b6EzPO0af5BLQi02hN3YGSTETGHiYp6Z0e
	 63j5dtQFVCLOlonngRvN7y+vmhZZuYU0ImQDsRDTjcodkeyMNWEwd+bQLXlP78d9+x5zs
	 hZ5E3W4az5x/0zsPCL6zme0HXKr98vmsqDqM77q2SyR5c2JBrkEGISpP2zFy5y29fCP6D
	 OQy2Aw5BUf5ZLLaZ06xPsSMQK2FevP2OImMNFocZOwNaQHnLAiiOoeIXjVjw5voBASQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W9m5lCaZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C54F606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:54:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W9m5lCaZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 394C01F000DB;
	Fri, 18 Dec 2026 15:54:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797609290;
	bh=s3BZ9lOMeKdYWDVu9zm+/KBMIm1oUGtU3RHAYWUQBgo=;
	h=Date:From:To:CC:Subject:In-Reply-To:References;
	b=W9m5lCaZfKaIWqGZVdxUpi1sIhmh00QnUJaPspkfxTCctamgwayHsZacIoVutdKiK
	 tlxVV6ldAuMLL93CdCzJErcSF0tygrSGaw3s8G2hc8F4FJiDj9KVBwuC8y0MVmqcUj
	 Hjh1VH12u9BzO5p9CM1AbYKENRLVFUiC1edquHDR4lWVnDNN+1NfKYOeagPmTkFUyo
	 JEBUGSCtnFcMbyFndmJilwTYIW3jvzC4SwedbYnfJAqQxhnKEVqLC7qxOBZOhaN8FJ
	 dhpPtM/zwLiu5YbbZfBOtGekXgecr1qJkGVWB9foNElEnbmvpgHkAA6LPHuec3i+zK
	 /6NUgSYc/IF5A==
Date: Fri, 18 Dec 2026 07:54:50 -0800
From: Kees Cook <kees@kernel.org>
To: Will Deacon <will@kernel.org>
CC: Oleg Nesterov <oleg@redhat.com>, Zhao Gongyi <zhaogongyi@bytedance.com>,
 catalin.marinas@arm.com, mark.rutland@arm.com, ruanjinjie@huawei.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_v2=5D_arm64=3A_ptrace=3A_don=27t_w?=
 =?US-ASCII?Q?arn_on_missing_siginfo_in_a_group-stop?=
User-Agent: K-9 Mail for Android
In-Reply-To: <avcQv3CPk4uxPl70@willie-the-truck>
References: <20261023110710.10145-1-zhaogongyi@bytedance.com> <attf9KALBQyOGyco@redhat.com> <aus7mMS4tXAzPCSi@willie-the-truck> <avHN-qWRu--arO8a@redhat.com> <avcQv3CPk4uxPl70@willie-the-truck>
Message-ID: <9C2678CA-2441-486C-A369-F1A61F567709@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 13, 2026 at 01:29:35PM +0000, Will Deacon wrote:
> On Mon, Nov 09, 2026 at 02:43:22PM +0100, Oleg Nesterov wrote:
> > To me the problem looks minor (security wise)=2E Yes, a malicious debu=
gger can
> > fool seccomp=2E So what? What is the real problem from the scurity per=
spective?
>=20
> I think the security rationale probably goes back to a5cd110cb836
> ("arm64/ptrace: run seccomp after ptrace") so you'd need to ask Kees!

Hello! :) The tracer is usually inside the sandbox, too=2E If a filter all=
ows
ptrace(), any process in there can fork a child, trace it, and change
the child's syscall after seccomp has let it through=2E The filter then
doesn't stop anything=2E Before v4=2E8, sandboxes had to forbid ptrace() f=
or
that reason=2E

Since then, they don't: Docker's default profile allows ptrace() from
v4=2E8 on, and names the x86 version of this fix as the reason[1]=2E It al=
so
checks the first argument of clone() and socket(), which is what a tracer
could still change on arm64, so containers could get around those checks=
=2E

(Our own docs still have the warning from before v4=2E8=2E I'll send a fix=
=2E)

[1] https://github=2Ecom/moby/moby/commit/1124543ca8071074a537a15db251af46=
a5189907

-Kees

--=20
Kees Cook

--=20
Kees Cook
