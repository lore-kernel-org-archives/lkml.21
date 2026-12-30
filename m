Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639730;
	b=AO3/2OLPv/R5gXymiHfqEbjhGOGX6V8BBky6YqsGLtgFMlAVkNaTwVTDaB7ONinGh2bn
	 YWjYRJ9DrEcbFK4rha7m+oId5Z1cIeKUoHzKWkyPI0c0ENcEyPuSUCzE6zDXFjmTO9p54
	 lJw53U7vKAllxbFJwMihBew/qAb4zWCKMWjp22Ts4yH4R15z1tw/9eDOtvfVV5poMAKLU
	 QuPPA0jbury5JOcDKdBFu97Vd00D47zn3HLNmDa8suFDFeq6DQvIbAmLhLwFjjeVnmZQ9
	 h+/MKy54Qs8d4FmASvnd3LPVkwEjTTpMYkbciXdA86kCNCD3DDqnaRFftdXHfCbw/Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639730;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=mFBqZWhj/uXK4r4sSS5PBSRkP3fYuZBhPqr4e32GF9A=;
	b=Jx8B4268FJBglOH22MKlVmZ87PCNZNdknu0oO4OdiedFVRlReQPkeQ9qpbSxh9lGMj/u
	 0gHPzgMzoM2eVJYUPitFaC7zuM5C6OkYYmDEuLZ17+6E0orLH65cDvQRYTu6ARvWLWQK9
	 XM/XlekSoybIquw7v2loOjxPDTJ/EK2Cyuk9N7PDUp3FU5cBIlT/aHZQXADuuHhp+7CDa
	 UbwP03XKnvlUsmj8fgF8azZ50URZv77h2NzFO/r9dF2FYQxSv8lxLfTTI8EcEvpo8sOeR
	 Xmo5UWOMPxCOv/pxeXQ+urlP58fRz6uuYK0NN5gWKLZihHUNYZFXwK2S+PKJX/sxLpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=AN6vzqJd;
	arc=none smtp.remote-ip=109.224.244.25
Received: from mail-24425.protonmail.ch (mail-24425.protonmail.ch [109.224.244.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B13B606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 14:08:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B13B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=AN6vzqJd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798639727; x=1798898927;
	bh=mFBqZWhj/uXK4r4sSS5PBSRkP3fYuZBhPqr4e32GF9A=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=AN6vzqJd5gkI7yBCxfjrqaK57LfIHifsvtwdmcQWH+cLKlacJAXG4no2K0ICx2CnD
	 r1cUD/91ZYhH7jjunhgNxdkVsSDY0krI+p9NooDsztarfVFGOoIs584FuPwBXXWOYm
	 VmniIDCwJ4xP4p92JNrRdMkJVve5UWaY7mCYJ4JC7NCAVHkn1lt+3sOq0Lzt9qWOHk
	 V4i7oKHvJfG2GE9gLE3KnhZs5WSePJKAsPfP9ksXorREXW4JDA6Vn+Rxc+A2s5Oxew
	 +EK4w6skLu046+7G0y6D8XZqtM9pB37j4cCjiJMmVu09THswE55PiosEi2Kk8JqofU
	 RJ9L1MEPE/FfA==
Date: Wed, 30 Dec 2026 14:08:43 +0000
To: Dailin Guo <dailin.guo.dev@gmail.com>
From: Yuma Kurogome <yuma.kurogome@proton.me>
Cc: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] KVM: x86/mmu: Don't eagerly split huge pages that are being invalidated
Message-ID: <Rm2EpzYGR37E9NoKxt-oCPCCpIPOdz_PwPwymFCvGN84UCqsOL5hsQvLPArZQEt5QvlJvq8oA_tl-QnLbXIjcJE_CElOTW2eeZq7UMrz5kE=@proton.me>
In-Reply-To: <20261230131729.47297-1-dailin.guo.dev@gmail.com>
References: <40x2LAZjIf4hFW2_cA5cB-ZzdnnT6a8Oy6ueB43WQCn97L0HiLdpE30IacCR2fS2W3aBmb0NNOkmBGA5kY-cZBfL4Odq-93-IEoutzZyyfw=@proton.me> <20261230131729.47297-1-dailin.guo.dev@gmail.com>
Feedback-ID: 204489101:user:proton
X-Pm-Message-ID: d3f4539fe4c64c85d840f02ae2bff03e0a7780f0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Dailin,

Thank you for testing this on Intel hardware. My own testing was on AMD (ne=
sted SVM) and Bochs VMX, so the independent reproduction on a real Intel CP=
U, and the selftest results, are very helpful.

Thanks,
Yuma
