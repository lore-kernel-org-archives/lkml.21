Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798198771;
	b=aF/ckZqMB+Ulgok5IjvQCKRIKdp2E0NTry9S6sgDeaBrZ5/9l46i05q/J6xRV7yZre1U
	 Xlzp3T1ULV77DmA4WiPh04np/3YJCxLutreTrdIyjyCFf3Px8HtgCHIMuf3MUvEhPq4LF
	 lSKgF2404CAWDe8Q4JjE7ovxVTchb9WmsmV8eeB6uEDUTIWXf4rXRqOBDwk3jgw8WO0cm
	 BsjETOj136+N57sLUfG+2/I2OhhnDQ8uZ/YuazLJ6zM54NRppWEJF62smmFXaM0tDkC05
	 MvBs/tEiF/wL3g/WB2p3t05uGfqfdNq/VdZgAZRTZZPSC8SpMEznT88v+dBQQe14Hhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798198771;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eQDdmtavO2Lk0245BDxZJG642HRFihKTcbDtvBdCHLY=;
	b=xqFyGZA/Y+2Iw3xCsZr4gTtVWKzbvbY3fb0XLpt5ggvPLiRNnt342UzPnunwolrzXpoN
	 Zx0WctkDk1XR6dhX53CDMFRJgS1rPsPEFc85OGknoZPp6qf5zqQr4HyP/QuvTNU+9kjBk
	 diCLrTtHTxgKsAxskG6uNnkkK+6PJLlZxFUrodoNT1d8I78iKew4Z7FUbmqWeVhX+pqr/
	 m28wJ7TV6SduXIaHBOJX6Elg4v9un47wOUZFKheClbTgpRahZdt5Z45Cpf5eF6NhpPnLB
	 uIharSfKb24+eNoMMw83Uq8jwHPrxwe9R6wOTyfgpLF9R5/8XYQxOB5mJmb0oMzfx+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UdOhL0DK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D082B606A321
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 11:39:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UdOhL0DK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B7E81F008B5
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 11:39:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798198771;
	bh=eQDdmtavO2Lk0245BDxZJG642HRFihKTcbDtvBdCHLY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=UdOhL0DKvzmwxzelnfSG55v47Vbfg+q6VRnbVCyePxJlRK0AlR5diykAjiSC2Xg0A
	 scBVwfvCbwSUa+6zZ8ccz3Ryeh4P++S3sfYFt1IOEcHKV7co3a5ElmcrOuuXNgrBXM
	 SE1Qhz/tdT3sbRr3nTno2NTt65dfFR5H8mQRyccGaQo8Uuktt1fRm4JRfE3gKrmBMS
	 HjDRnHi8S4Y19KWWo0SAkvtnn+zZx0tax2G7G2jlDctpNqTaVLIzfh9xHPyDaPmJb+
	 kDdHg2HWw+f+pYdQQaUWb0K02pkzFuJrWZAoOT8juKaFu8NaUL6BCuweJAFmj7y187
	 hX84dC90HwsTg==
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f14dee8137so904741f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 03:39:31 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGc4iwwDIwiUpH+vHp+mLBCTYHv7IHG48d2fvd/wJ4n7oxavHPJIEVF4zjld/m1SKbmCjdX2hKlYEyxmW8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcQ1TnTqcm/q7q6w3/I9PhchWZ45xbKH8k7gInJ+3dlVpCI6Rw
	S2B+hiUpcSLk6fMWSpBZQvkkguYanRwqQFOzXdncAXVoHgGni+LINVGxc7ObO9pDeGoUlGISQAZ
	yjHkpIeaxnV97U/OMA5RfjQIWu0umEI8=
X-Received: by 2002:a05:6000:40c9:b0:4ef:f7c7:a3ff with SMTP id
 ffacd0b85a97d-4f00dbfcee7mr18770741f8f.20.1798198769913; Fri, 25 Dec 2026
 03:39:29 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261225112620890x98Udt9o-aXVkltI85Ttz@zte.com.cn>
In-Reply-To: <20261225112620890x98Udt9o-aXVkltI85Ttz@zte.com.cn>
From: Guo Ren <guoren@kernel.org>
Date: Fri, 25 Dec 2026 19:39:17 +0800
X-Gmail-Original-Message-ID: <CAJF2gTQmcdFODc2Z+6ehR7TEYeKSUX2f37aSqBN1TzPooy38RA@mail.gmail.com>
X-Gm-Features: Aa3M54pukMQBhxDG4tFHRVtKttwkdr8AKowdOPryDLS4NSpfpcq3sFX_dsynYoM
Message-ID: <CAJF2gTQmcdFODc2Z+6ehR7TEYeKSUX2f37aSqBN1TzPooy38RA@mail.gmail.com>
Subject: Re: [PATCH v3] iommu/riscv: Use 32-bit MMIO accesses for 64-bit registers
To: zhang.cheng35@zte.com.cn
Cc: zhangzhanpeng.jasper@bytedance.com, robin.murphy@arm.com, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	david.laight.linux@gmail.com, wangruikang@iscas.ac.cn, zong.li@sifive.com, 
	cuiyunhui@bytedance.com, yuanzhu@bytedance.com, iommu@lists.linux.dev, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	tomasz.jeznach@linux.dev, joro@8bytes.org, will@kernel.org, 
	zhu.chaomin@sanechips.com.cn, li.hao305@sanechips.com.cn, 
	wu.yong11@sanechips.com.cn, tan.hu@zte.com.cn, jia.yunxiang@zte.com.cn, 
	dai.hualiang@zte.com.cn, liu.wenhong35@zte.com.cn, xue.lei1@zte.com.cn, 
	jin.qi@zte.com.cn, liu.qingtao2@zte.com.cn, ye.zhihao1@zte.com.cn, 
	lv.yating@zte.com.cn, he.yilin@zte.com.cn, song.yuna@zte.com.cn
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 25, 2026 at 11:26=E2=80=AFAM <zhang.cheng35@zte.com.cn> wrote:
>
> Dear Zhanpeng Zhang
>
> Hi=EF=BC=8C
>
> Why does the patch remove 64-bit access ? We suggest that adding two 32-b=
it
> accesses support as an optional workaround while preserving the existing =
64-bit
> access, rather than removing them.
>
> 1. In issue [1] ,Ved Shanbhogue pointed out that "Software may access a 6=
4-bit
> register using either a 64-bit access or two 32-bit accesses. This choice=
 is available
> to software; it is not an implementation option for hardware. Hardware mu=
st support
> a naturally aligned 64-bit access to a 64-bit register." However, this pa=
tch removes
> all 64-bit access , which is inappropriate.
>
> 2. The original RISC-V IOMMU driver uses 64-bit access functions by defau=
lt.The
> two 32-bit accesses should be a KCONFIG option or vendor specific switch.=
 ARM
> added a workaround for two 32-bit accesses rather than removing native 64=
-bit
> access [2] .
>
> Above all=EF=BC=8Cwe suggest that adding two 32-bit accesses support as a=
n optional
> workaround while preserving the existing 64-bit access, rather than remov=
ing
> them.

1. There is no guarantee of single-copy atomicity for 8-byte accesses
in spec. Quite the contrary: the spec explicitly and unconditionally
states that "Whether an 8-byte access to an IOMMU register is
single-copy atomic is UNSPECIFIED" =E2=80=94 with no qualifications, and no
exceptions attached.

2. The phrase "may be accessed" in that sentence does not imply any
requirement that hardware must support 64-bit MMIO access =E2=80=94 it is
permissive language, not mandatory.
Notably, the very next sentence regarding 32-bit MMIO access states:
"Registers that are 32-bit wide must only be accessed using a 32-bit
access." The contrast is telling: when the spec intends to impose a
strict requirement, it uses unambiguous normative terms such as "must
only", which is conspicuously absent in the 64-bit case.

   MAY   This word, or the adjective "OPTIONAL", mean that an item is
   truly optional.  One vendor may choose to include the item because a
   particular marketplace requires it or because the vendor feels that
   it enhances the product while another vendor may omit the same item.
   An implementation which does not include a particular option MUST be
   prepared to interoperate with another implementation which does
   include the option, though perhaps with reduced functionality. In the
   same vein an implementation which does include a particular option
   MUST be prepared to interoperate with another implementation which
   does not include the option (except, of course, for the feature the
   option provides.)

Ref: https://www.rfc-editor.org/rfc/rfc2119.html

--=20
Best Regards
 GUO Ren
