Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935284;
	b=IRrQtT4TEgOkozP+MyttM52i7iX7+fVqSLaHQFidwly8l0Lhr6e0z71hk5kKX7R4LtmL
	 untFSrxapa3We2Zaj+eBrA0H7j0k2y+8se5O8mDHqqKwx2OXbfoWPMRezsa4CdXIkZnVs
	 K44+nWdOmlDFh2EdGy8+qairjmioCDzghRZ6lC8xb7lQFlCUf30PK/JMpD2eZ1ApuI2fT
	 YxgkpXZNQeXwBy5+maO2oK5sTSAMZHSw8dR05P1dUV0AhtgpFwmkcNg9zG/VaopnkOERD
	 xr4FKYkV5LPUdEmawdj0GWpPzVuYIZ9iVEbFWFD4wXNIvMD4Pl19zWd1lq3PiYMM6PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935284;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PAahl8c0H7MWJ70fc1H7CD9H/g0EMDnd/3mGmOPedcI=;
	b=FLB2C7rsb7fNOlrfLXWciNPtQB6SvYV79tQC6/Ummt0YIwSaANSoSrUXHydUxTAgOojL
	 mp2dw9HA+roWJTc7KTTb3q3K2MVid3GVQVcPfE7XdLCKuVaJeJNxQibTuJmW+42bFXfcH
	 MObbiDFyBh60q6eJ5AkLhaqJ6ae98+dgheNcFklmGhWRnM7onfU4tfHUNraihQaNMqLrr
	 EQFYr10ffpA+mFCWLbYn1zOSI9/jfThgzUBLK73sWlZW0bouBnJW7JVt3YCv3WZaTXpfs
	 6wBQOVPuSIiAVneYtmH9lPlbmu0mQdXPa4CGbeTBHSjLm535MbAjIhz/KKjdN/C80Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YXyFb04l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3397606A331
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:41:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YXyFb04l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D2AE1F00A17
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:41:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935284;
	bh=PAahl8c0H7MWJ70fc1H7CD9H/g0EMDnd/3mGmOPedcI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=YXyFb04lIaXKeNmwCsK5J3/rOTXqRpSo1JTltmh2yFS3alC5L2Gyv+ja5pASZcQuj
	 I+KaNlYVLJgPiHs13d6cgg4BIaNH9CSd9+eQESmou4aNW+XrF8yo9O69vr+eKp5TcE
	 Jj56wm0brILJ9CXfOaIZvLLn2aNf8eRuP0qq6zPPk03UL+9DG+StmyD5cLaXV84hxF
	 1bmv9Vm6cC3OHPTVyXxIwvgWLCd5CfjcIImKyWtgkdiQV/WIpbkkCsmrCKIYsVPCnF
	 ptcK9sIaNt908zTXbQFUXcj0l8Vrpj+QpOYPwbb36MxcPko/LzUOLGGvFnr1RgySJU
	 0ukBwnesR1Qfw==
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c50aaad19fbso2803066b.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:41:24 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFS9LfPZTgUYCcvGkYXpJD88lyW2f+YOwfFEZx0ipCws8M2xT5NdSS3C9zCKYYsQ00PXk03kX7dokLm0VE=@vger.kernel.org
X-Gm-Message-State: APuU4Z905vN2Q0UqnWjHN8h7MkVzyCar/b1qLypB1waRTxm7nPz1QNO2
	Y3YblmzPttMQsVe9eA+iNg+z2xIUtT/f2cjquDRViy9No9RImNrhqKridPTj5HRv34PX/+nB99q
	jiJi9BACaiwEdTPIpfM7azQKFKzVjQUc=
X-Received: by 2002:a17:907:c1f:b0:c49:df95:f0dc with SMTP id
 a640c23a62f3a-c55d1138f37mr21957366b.19.1796935283396; Thu, 10 Dec 2026
 12:41:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210200303.769043-1-yosry@kernel.org> <20261210200303.769043-5-yosry@kernel.org>
In-Reply-To: <20261210200303.769043-5-yosry@kernel.org>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 10 Dec 2026 12:41:10 -0800
X-Gmail-Original-Message-ID: <CAO9r8zP2ftZsZhm_EBG7-2furkc7kDvzyFqfMj86kckAzJTFpQ@mail.gmail.com>
X-Gm-Features: Aa3M54pm9gjd6rl0Vg60OB_YQMHIlASKupJ_iIwS-f8VgcH4OqdEo_S7-yf3Q3Q
Message-ID: <CAO9r8zP2ftZsZhm_EBG7-2furkc7kDvzyFqfMj86kckAzJTFpQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/4] KVM: SEV: Always clear ASID->VMCB tracking on SEV
 VM destruction
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Nathan Tempelman <natet@google.com>, 
	Peter Gonda <pgonda@google.com>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 12:03=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wro=
te:
>
> Clear per-CPU ASID->VMCB tracking for a VM's ASID when it is destroyed
> rather than when the ASID is freed. For mirror VMs, the ASID can outlive
> the VM and its VMCBs, leaving dangling pointers to the freed VMCBs.  If
> the freed VMCBs are re-allocated as VMCBs for a VM using the same ASID
> (e.g. during VM mirroring/migration), the tracking can miss a TLB flush.
>
> Clear the tracking in the pre-destroy hook, before the vCPUs and the
> underlying VMCBs are actually freed.
>
> Fixes: 54526d1fd593 ("KVM: x86: Support KVM VMs sharing SEV context")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yosry Ahmed <yosry@kernel.org>

Reported-by: Ulfar Erlingsson <ulfar@google.com>
