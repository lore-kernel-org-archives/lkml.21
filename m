Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346166;
	b=iyLW6IhVfFm5oVRMB+HaXLm+cLSiHEJp5rmJXcC/JvO4m4ETw8b/SN926pg4Mk5JKvC9
	 71yo9weK0Zt7pHSvdNzjps+uqk81ogqV0ye4ATRXuV3DfR2HMjm1YQmYTZ+eKjGiPDnP2
	 I0vO2KqPspT2Xhwfo5dSusIEC0lHohTLqGTjMsUWiLxM237nezyuNVhlFVIXazQZsKHrS
	 HqyKihjnYXPyVKjOEdL8UDpai5dk39g9aRuEmD3hrhROMVLbQcRM7Yq0jT7mQFgDVUp+a
	 yAZds3gy0yvH9oB/2YMky/8mxE+iUaiNUo53vmUJSDrLqKKJZxxg1OMCKA4U/BCcIGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346166;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XJ+j56wHiatYntxNozk7hdZm1Rrkie6CVqEGHuYOlps=;
	b=U2avHJ9eUJCAhLMV6qkPp2f+vqBv2QLMywOsRTD8d11tDPdSkPDE4LQ+tkLyZslC1OJB
	 EEJy8P6iBqKwnr6GsEBZsrs1Chr8itXSURAXsTnfPvg/xxwbxjz4tpAM1xs3mvTyKWjy6
	 9NcyFcYNTfWk+bIiDubXEiG+XejIrY90KgFVdPu3+2egR5GAUVijVpQNJIzdQEo1NhZtM
	 EaJcsoJiC2iaC2vH2ctpohEcYo5qegEX9pzdxE+0o2wKo83NxGpWFa5z1PftgEh++3FQT
	 wKXiXXlVjM46rr2/+qU2Vdyl/iJsPYA3E9xYB2g57vd+Rsh21skBuSi5NAHxHUBHjxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m5j4Bznm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FDF5606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 01:02:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m5j4Bznm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F3FE1F0093A
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 01:02:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796346166;
	bh=XJ+j56wHiatYntxNozk7hdZm1Rrkie6CVqEGHuYOlps=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=m5j4BznmJ3iSL12a2aSIFeEtnsdwHKgRMc9EOK4Rb76oZ3TYdXE+REfwXjSixiPYc
	 QHGbzoXxC5goib0p+yT1FnD4FgCQMawHfCvBuPTBoKj0y1Fy2PzwOb0ma1eOIBwSsq
	 brD2iXckvm014ZsOwYsjImeFGk1bbSouyZ2K5TNY8wfrLv+CZY14nxH+396ecDB6kF
	 c/+VOFnpqkXC4e6f/RwSTL6aAhLDTGmwFUVrlKLIX/QwIQlkfyoZ5f3gyCKQ6zg6uW
	 nBp2UhgaMFYh7+XIfW4IM9O5QbdOED/Padl0O4V4BOPJhuVIsCXAeiy/yGut48lFXK
	 A0ZG3dV4ykT7w==
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so384514f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 17:02:46 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGdd/sX1L1UlaMwMnUjdt/Cs6H070ivOlsXVzJHTcXMDjEc4HOeU6p5lqV/cO3uYXiLMvjTbxsaNcFvfA0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8aTKyH52kgq6LMz9Drh8mLmBKdyw0hlZoRFL6RnXzMUcdfl4eA
	DWG/D/1U6AKqSkU3sytAzmKVKvQ9U3LGDGJPRLkhKBju6rzU4KVUuikLeflrBioVhtGG6z+IU/E
	7gKmsE6ABwodejiwPq7KR7hMNv2ypcRE=
X-Received: by 2002:adf:e185:0:b0:48c:4a62:9af7 with SMTP id
 ffacd0b85a97d-4d1e974dfa8mr902405f8f.28.1796346164435; Thu, 03 Dec 2026
 17:02:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119050049.174124-1-evers_chen@163.com> <390148175bd6ad32b78b63ecf0f93b1325bd3f3e.97e6a8d6.b10d.4af0.9cd4.cd65446467db@feishu.cn>
 <f173132a-d234-4736-8fbd-cff93b4525f0@163.com>
In-Reply-To: <f173132a-d234-4736-8fbd-cff93b4525f0@163.com>
From: Guo Ren <guoren@kernel.org>
Date: Fri, 4 Dec 2026 09:02:31 +0800
X-Gmail-Original-Message-ID: <CAJF2gTTj-wTnF1Rp3mw+1SSwy1AeEO9H-aKJ5jUBwfKf+jX9tQ@mail.gmail.com>
X-Gm-Features: Aa3M54qFhHyMCL8t7l6llKJUJ212sEdVnwVyxyALXXiiZrOVqeD8n_1WgtQ-qTA
Message-ID: <CAJF2gTTj-wTnF1Rp3mw+1SSwy1AeEO9H-aKJ5jUBwfKf+jX9tQ@mail.gmail.com>
Subject: Re: [PATCH] riscv: mm: Disable GCOV instrumentation in set_satp_mode()
To: cxg <evers_chen@163.com>
Cc: Palmer Dabbelt <palmer@dabbelt.com>, Alexandre Ghiti <alex@ghiti.fr>, 
	Xionggui Chen <chenxionggui@lanxincomputing.com>, Paul Walmsley <pjw@kernel.org>, 
	Albert Ou <aou@eecs.berkeley.edu>, "Mike Rapoport (Microsoft)" <rppt@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Jisheng Zhang <jszhang@kernel.org>, 
	"David Hildenbrand (Arm)" <david@kernel.org>, Vivian Wang <wangruikang@iscas.ac.cn>, 
	Muchun Song <muchun.song@linux.dev>, Troy Mitchell <troy.mitchell@linux.dev>, 
	Nam Cao <namcao@linutronix.de>, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 5:56=E2=80=AFPM cxg <evers_chen@163.com> wrote:
>
> Hi,
>
> Gentle ping on this patch.
>
> Any feedback would be appreciated.
>
> Thanks,
> Xionggui
>
>
> > From: Xionggui Chen <chenxionggui@lanxincomputing.com>
> >
> > When CONFIG_GCOV_PROFILE_ALL is enabled, GCC instruments
> > set_satp_mode() with GCOV counter updates.
> >
> > The function temporarily enables an identity mapping to probe
> > supported SATP modes. GCOV instrumentation may access counters
> > outside this temporary mapping while SATP is enabled, causing
> > a Store/AMO page fault during early boot.
> >
> > On QEMU virt with Linux 7.4.0-rc1, the fault occurs immediately
> > after writing satp. The faulting instruction is an amoadd.d
> > updating a GCOV counter in set_satp_mode().
> >
> > Mark set_satp_mode() with __no_profile to prevent GCOV counter
> > accesses during SATP probing, while preserving GCOV coverage
> > for the other functions in init.c.
> >
> > Without this change, QEMU fails during early boot. With this
> > change, the kernel reaches root filesystem mounting.
> >
> > The fix was also verified on RISC-V hardware with Linux 7.2.0.
> >
> > Signed-off-by: Xionggui Chen <chenxionggui@lanxincomputing.com>
> > ---
> >  arch/riscv/mm/init.c | 5 ++++-
> >  1 file changed, 4 insertions(+), 1 deletion(-)
> >
> > diff --git a/arch/riscv/mm/init.c b/arch/riscv/mm/init.c
> > index 070ee69eabb3..f1c778a82157 100644
> > --- a/arch/riscv/mm/init.c
> > +++ b/arch/riscv/mm/init.c
> > @@ -833,8 +833,11 @@ static bool __init is_vaddr_valid(unsigned long va=
)
> >   * The maximum SATP mode is limited by both the command line and the
> > "mmu-type"
> >   * property in the device tree, since some platforms may hang if an
> > unsupported
> >   * SATP mode is attempted.
> > + *
> > + * GCOV instrumentation must be disabled because the temporary identit=
y
> > + * mapping does not cover GCOV counters while probing SATP modes.
> >   */
> > -static __init void set_satp_mode(uintptr_t dtb_pa)
> > +static __init __no_profile void set_satp_mode(uintptr_t dtb_pa)
Good catch, LGTM!

Reviewed-by: GUO Ren (XuanTie) <guoren@kernel.org>


> >  {
> >          u64 identity_satp, hw_satp;
> >          uintptr_t set_satp_mode_pmd =3D ((unsigned long)set_satp_mode)
> > & PMD_MASK;
> > --
> > 2.53.0
>


--=20
Best Regards
 GUO Ren
