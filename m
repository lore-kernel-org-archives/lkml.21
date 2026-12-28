Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798425955;
	b=SmmO9Sg0NmY20rdJCYG+PpK/HzVpL1Ryd3hKHh/21Z6735RdAufQHeIqet3oj2vPO/Lf
	 oi00zSDfFcjACdd901jhFpAiOkWswmRsZW9s0qUaeHwzewJbV7dURba3T/2uAnSsSXQ2l
	 a3w0V/YZo7HCztcrhPllqZ/OdMnPQJDdzkIEqojJPI+X+vdy/r8YkFlpfzmdPYvZlyowS
	 UwnX6reD9pxdd847fR9m3giEZkluSPQF8XNcvxNnjTeHIgN3C25O/3VgK5E9zwCZsrwSu
	 5bGen4FfDHgclMk4js0vLZioslY6i1eFEMNVc1dCI+l0jK7zsgHp/x7JZHkkpe8R35A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798425955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:User-Agent:X-Original-From:References:From:In-Reply-To:
	 Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=+dZuhlSPdMRXcFQQlNozm6a5B+dZD0NvJKlyBabN4rk=;
	b=ym9OgV2DgRlHIUAB+UnBhJcI8J/7AsbAh8+yHbKf6WQKYJziOOLOEajQ/oSsx8+FxeMY
	 SU5PDwEbYgj2v608As90iGuaxz4gHLLIA5UhKp5MMARaY46GwcBYdC/pxlzPnosAns85V
	 LpPvB8jCyGA3pgJBbfk6IlB+FnZOa3OOvSYvSvhyfA3sP4SEEsxFS3PI89TiVOdIIEXT3
	 St8gGJyuBL3jezyaUO+VR919R54J3QmH2uiu2ZRKnz7A1hVPJw0FgT5C1M0iMqDhNPxQE
	 1hXMtthunlBlRozu9xConz8KW5lZB+7YMC09FIDJsQtFcH1T15zXT712Fs26VBUc3zQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ABM4+lc3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04357606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 02:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04357606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ABM4+lc3
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b7a47e4595so44618687b3.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:45:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798425954; cv=none;
        d=google.com; s=arc-20260327;
        b=lyJqK29A37v7XX+vtHnp+GuRcELsM2odH/vMrEhD1U78rDA17FHm8dpr8RTGOeO2SW
         ejZ2mwn9eznwb14j+0SOU48SYm+thziZDAaVsGgpH7gO1ml9l86Gglg/+CAF24YQaxJ8
         7oWJQ4pxjNm5ib4XU8XUPLF1MdYcgypRRYn2EFp7BPB1mMdr6B3Rl1xmD7kLUaw9WWww
         TlUUek1hH5t4V3KD64oQdKik/r/PDTxtHzjkuK46pN1qYsH0t6/diLWM55OMOL11j99O
         NHqwyQJRZro00YmgQWCv/ZKZcV2uFyU8L2fNG0ol3RSvyTov7zbVRRbLNOC601zOl1GN
         2PYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:in-reply-to:from:references
         :user-agent:mime-version:dkim-signature;
        bh=+dZuhlSPdMRXcFQQlNozm6a5B+dZD0NvJKlyBabN4rk=;
        fh=Zwz5XL61IySkUqi3Ke+u02DrOCid+vf6N3xfhgeNIlE=;
        b=dAxmybHc3g/B4+pLGirR2wM8UzJoGRK8cHFy0fAnlgRAsA8VRhtetnaId2GadToXZ+
         PHYiiqbRZ3zpf9GGqe1G63y39Jpa0kvM6aP6wXsIKqLMur79xbyKQu9DAK6cJY2anGMv
         /m+LCm8cndkzgKeFGpqCUjCdgFCa9KCvlk1+ijPvz8no15PCbGxFcpw0Wg6QB+t4riDw
         4B5IB+vOqS8jYibg41WHtenjXaFR2Y98T2aSRBHsyrou9WLEd5Fau2i0nx7a6bMcQAbz
         ms2UFIhzL5at2MFdW7R6+CofuRafx0g3w5dAEe7zQtn8o70dyWjP9KbbO0NnfRYzMzyO
         FFYA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798425954; x=1799030754; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:in-reply-to:from
         :references:user-agent:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+dZuhlSPdMRXcFQQlNozm6a5B+dZD0NvJKlyBabN4rk=;
        b=ABM4+lc3DZibDqRAwRQBUG/Hd4dzmevFO8ap/iCqwURMdR8DFZnA9G/Xam8hJlhKqZ
         GSVdHu5dwPFHiZyP17mtBa5E+NzlZVUILilVPyjSbOwra1HgDm4mu/+9JFyrd6ZDaUmK
         yikJ5bTmPascR8RdwlW4rCksoM1Prb3cdxnsNrk01nxOBDGCNwzosIfx4wG1Kictt/Kj
         Ud2EhX06jDf2z1zC1AiCJggQekNyZzt/0cMrQQWOmE6OBpMIymO/6BqRNLhqSPukwsLH
         zVnkBdU/04bWlHzLhKz9WgC50HFzElMwQqvz9CuW6wGlpcREkoaSUNS7x8hF27MPJlnM
         Sf9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798425954; x=1799030754;
        h=content-type:cc:to:subject:message-id:date:in-reply-to:from
         :references:user-agent:mime-version:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+dZuhlSPdMRXcFQQlNozm6a5B+dZD0NvJKlyBabN4rk=;
        b=fDlGtZ3j5l3IU191Uoj2ZE52g6u28jssqLwd0nQhOgEDSZsScszC/z2EUb+iPEzaOV
         0BW5Tp5qkTJ7COGfiG64f9OcHHiF6k71boWWOITjW0WIl0qZNuHcDGIHKG/63vYm76Lg
         hnagl5Gi29xTGLClWtZ4g6CnvHf5Op+prM2KRvcn3e6e3WaVZdyvVmNR9d9DG8jurYSu
         h2vsqTuYrOcZycqj5s5ZEkCO3+EB9ewa7bVJ6PoWkc/xLnwKKCixx75CqovoO7ElOqee
         7LiQlSxzdbB5htARTy8kAJ0AxyXiydwsdvAz8NHZVYPVq7BSjxxlk33DBlq0AWVn70Bw
         3TtA==
X-Forwarded-Encrypted: i=1; AL+hErHwhWTOM/IFvv6NFm7RNTVUrTGdSaGO3+WONJl1LiJ3wE9fak+hMoS8T2Kc56TcT7iquqzOa6aFMaFt1ew=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjeQzIP1cWQ0Q3gw517JVGvb4R/g6EY7iJOaewwXQhatpv/MP7
	hrdDzYDimT9RWLkfLbg6CFA3lhF2PyuD31BwvFGqCsYVrPHUFYzscU522t3uvDuezAqPFXiSzxa
	a9gKpvUDLidNzOh18xzk25Mlohsds9UDmGA5hQsgLCQ==
X-Gm-Gg: AZFdTZeF6hJ1+SKMFZliNmZ6p3/rHJWuc3i+cjwWJ4dBof2TjPXKF6R4OWpDQzh38hh
	skToF4JyNP325yoCkKrtODovC1q1LuyVVdXtpu5cRsQSG1pvsUZyHezEJk3ToqYMVi8pgpgDFtA
	oBz+U050qDXhsnZuRiF/TQeykCCcHeCeGqH79DA3+9a8GnG4OAPwB9/3jDsCu99EBGfl+zwRZZt
	dQ9JQxebkiER78gPFzRe2uDUMSl/sjpGYjeq1h1E6CrUJ15lBq0t2uAwI6Qjv2fnei9wOQD8/y7
	01OEkB044YbHTYjEfOY/zewVpakyDQqr1Z0ewUO5jcuF4qelTTQpSXR5zufVgHFpIQ92Ogpb8aO
	aA2PfN4qYJLWMR8pTKR/8quJbpp3wK9RBS9WmkneQI/6GoEAcK5Ay2DAG
X-Received: by 2002:a05:690c:39a:b0:895:8474:3c6f with SMTP id
 00721157ae682-8b918f754eamr64838627b3.0.1798425953874; Sun, 27 Dec 2026
 18:45:53 -0800 (PST)
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 27 Dec 2026 18:45:52 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
User-Agent: Mozilla Thunderbird
X-Original-From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
References: <CAJF2gTQmcdFODc2Z+6ehR7TEYeKSUX2f37aSqBN1TzPooy38RA@mail.gmail.com>
 <20261226083806.1182153-1-tan.hu@zte.com.cn>
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
In-Reply-To: <20261226083806.1182153-1-tan.hu@zte.com.cn>
Date: Sun, 27 Dec 2026 18:45:52 -0800
X-Gm-Features: Aa3M54r_H717rz3D2Dtue6ETX7Al_So8fTyjMSYp3e0wSf6cVP_Nb5k64GEpssQ
Message-ID: <CACnXVnfYK-pV9CJcUc-1-is7BFq1PeZV6KtM_7U5hfhx1ctG2Q@mail.gmail.com>
Subject: Re: [PATCH v3] iommu/riscv: Use 32-bit MMIO accesses for 64-bit registers
To: tan.hu@zte.com.cn, guoren@kernel.org
Cc: alex@ghiti.fr, aou@eecs.berkeley.edu, cuiyunhui@bytedance.com, 
	dai.hualiang@zte.com.cn, david.laight.linux@gmail.com, he.yilin@zte.com.cn, 
	iommu@lists.linux.dev, jia.yunxiang@zte.com.cn, jin.qi@zte.com.cn, 
	joro@8bytes.org, li.hao305@sanechips.com.cn, linux-kernel@vger.kernel.org, 
	linux-riscv@lists.infradead.org, liu.qingtao2@zte.com.cn, 
	liu.wenhong35@zte.com.cn, lv.yating@zte.com.cn, palmer@dabbelt.com, 
	pjw@kernel.org, robin.murphy@arm.com, song.yuna@zte.com.cn, 
	tomasz.jeznach@linux.dev, wangruikang@iscas.ac.cn, will@kernel.org, 
	wu.yong11@sanechips.com.cn, xue.lei1@zte.com.cn, ye.zhihao1@zte.com.cn, 
	yuanzhu@bytedance.com, zhang.cheng35@zte.com.cn, zhu.chaomin@sanechips.com.cn, 
	zong.li@sifive.com
Content-Type: text/plain; charset="UTF-8"

Hi Tan,

On 12/26/26 4:37 PM, tan.hu@zte.com.cn wrote:
> [...]
>
> 4. "Registers that are 64-bit wide may be accessed using either a 32-bit or a 64-bit access."
>
> According to the specification, 4-byte atomic access is mandatory for hardware, but hardware
> is not required to support accessing an 8-byte register through two 4-byte accesses which would
> require additional design to ensure correct semantics.
I disagree with this interpretation.

Section 7.1 of the ratified RISC-V IOMMU specification explicitly permits
software to access 64-bit registers using 32-bit accesses. Chapter 6
further describes how software can perform two individual 4-byte
accesses while respecting the register side-effect semantics.

Furthermore, since you referred to Ved's clarification, please also
consider his other comment in the very same issue [1]:

 > It also requires naturally aligned 32b accesses to a 64b register to
 > support RV32 implementations.

If you accept Ved's interpretation that hardware must support naturally
aligned 64-bit accesses, you should equally accept his clarification
regarding 32-bit accesses.

The specification makes no distinction between RV32 and RV64 regarding
the permission to perform 32-bit accesses to 64-bit registers.

Could you point out which specific register access sequence in this
patch violates the register semantics defined by the specification?

If there are hardware implementations that cannot correctly handle
architecturally permitted 32-bit access sequences, please share the
details, including any relevant hardware errata, so we can discuss
how best to support them.

[1]
https://github.com/riscv-non-isa/riscv-iommu/issues/765#issuecomment-4799890318

Regards,
Zhanpeng
