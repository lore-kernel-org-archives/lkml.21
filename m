Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267402;
	b=o6+rZjVYOwUQuVIYvpN39PDM/Gv/Op3vCn3fkrmQ35EiwMtzMQQ/k5EFCrN2q0qqQifn
	 XfP2fVCjKxxGXv8sHyJXtIGTx65LxnlOiifapuo3uHuDb/gyEkdril3M/LKYSZklEdbLw
	 y2uIk5jWgTxb/Zrzmr/pqXRbhtyiHDemr++bQ8fsS76XDF+EOKKoHgJ/r6mttsmc1NEAu
	 XqV9FuimT3shYVFHpq/Gzyn2LuTygjdQLl1fINKdd/NVF5x93ZYKpt94iPySW+gmYipgz
	 qxp+0qWoj6w6ImCJUlHjZtl6V68azH9s3aHRWrQHs2M2aSsWa3N+RClWUrUyRZKcv/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267402;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rBjKJ7ex+iRFSbzrOPfvPE3PmYmB9WoLhbxIUF0nzd8=;
	b=Tdt1UM5+0rTRYJtfMKhQTK5u6LiE2oVRlLvFlVNl1k/T7ivposZjnDCNeAwRyAgJaJ4d
	 It9rCcc0+ZP+QdpAykwGr3jGjAmt16XPHTCWNckHnChqvls9zKUguwc0rxcRDg+jLchnl
	 WglsQE+6+6G8c3PreGTJTT+vym060TAHeH43KeQDt35iSvWRKC2pA08Nhmq6Rn7XXzsLA
	 ubf5+UJ7H2ito+BFXwDU5J07Nb8NEdWgtIg1HuSQmhJLDb4HiPMonWL5vYne7VD7drJan
	 F+YZYORf03jR1o0dSYg42GXp9Pyg8I+7iPAt5gxCotrbTJ010DBuNZu3IwLX0RNXTTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fU0oxoq0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2F68606A330
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 03:10:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fU0oxoq0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72C171F0089F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 03:10:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267401;
	bh=rBjKJ7ex+iRFSbzrOPfvPE3PmYmB9WoLhbxIUF0nzd8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=fU0oxoq07+FhYKcKOqea7i7SgPj3PeHxDKFD8CmipDPNTfELzzmxv3vor5+Kegbfo
	 a7gcmJ7qGqeKRu9iQiBNtI3ucMrn0+l5wAdf9BzU8kFpLi1R3z4blsh8MMshp3CdC+
	 2LjvxAc7rzZRDB7snSHI/SZjgvDsmKcLk7ItTlaupgYAUpxtnNDXE7bOf/us2qQVBt
	 Gq4rQspjLytO0vvddqX4NJhiEKXoyezQElgBVVuDa2mvXg0kLKWs3whf0ly8z4xN2p
	 QheZPIVMwtWwiq3al5Fl/rvQjCwuoyWcs1UFxaGunA1cbox4TZOsMpcQAfgSvTjkeo
	 pLZr57topPBMw==
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6ba380cd8dbso18746523a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 19:10:01 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFRUkL0/gBHeKPu4FSqa8PkNRecOyhZuPRdBsG5t/uCk/DavUb5U1EnCQU6BJe+ICw8TrMJ8TyvUH2bUJw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Ac3iX43hgjve4nh4PnOvJdWQyhF2RC2MRLYYVwTkWSqOIJDWD
	u9IAxQhMEgepGjYIeSbUEGo+UuYpDRGMmtSKZmYFyleFtQZ9OmphflWXrttLlajZ2NJVWE9WXDf
	KCeqzc1GozsgCZjHIWWeJzn0kfvRlfrE=
X-Received: by 2002:a05:6402:4593:b0:6bc:786e:7cfb with SMTP id
 4fb4d7f45d1cf-6bc786e8af5mr2293052a12.33.1796267400064; Wed, 02 Dec 2026
 19:10:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203025641.2002830-1-chenhuacai@loongson.cn> <77279163261f17aff1ced93152c4ca5d68102c85.camel@xry111.site>
In-Reply-To: <77279163261f17aff1ced93152c4ca5d68102c85.camel@xry111.site>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Thu, 3 Dec 2026 11:09:49 +0800
X-Gmail-Original-Message-ID: <CAAhV-H6=h-7bi=t9AqOyVK0xbuOY66qXYazWiPqWLpnc-S_6Eg@mail.gmail.com>
X-Gm-Features: Aa3M54pnRdilJkpy1xFQNx38zyQR4kXYJj0672Qbr2UWb48Fhk0QWwaY55DQADw
Message-ID: <CAAhV-H6=h-7bi=t9AqOyVK0xbuOY66qXYazWiPqWLpnc-S_6Eg@mail.gmail.com>
Subject: Re: [PATCH] LoongArch: Detect WriteCombine (WUC) instead of config
To: Xi Ruoyao <xry111@xry111.site>
Cc: Huacai Chen <chenhuacai@loongson.cn>, loongarch@lists.linux.dev, 
	Xuefeng Li <lixuefeng@loongson.cn>, Guo Ren <guoren@kernel.org>, 
	Xuerui Wang <kernel@xen0n.name>, Jiaxun Yang <jiaxun.yang@flygoat.com>, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Tianyang Zhang <zhangtianyang@loongson.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 11:08=E2=80=AFAM Xi Ruoyao <xry111@xry111.site> wrot=
e:
>
> On Thu, 2026-12-03 at 10:56 +0800, Huacai Chen wrote:
> > PCIe host controller from Loongson-3B6000/3C6000 and newer revisions
> > of LS7A2000 supports WriteCombine (WUC) now.
>
> We've accidentally enabled WriteCombine in AOSC OS kernel configuration
> and we still observed display artifacts with AMD GPUs and crashes with
> Intel GPUs on 3B6000/3C6000.  I don't think this is real.
Cc + Tianyang.

Huacai

>
> --
> Xi Ruoyao <xry111@xry111.site>
>
