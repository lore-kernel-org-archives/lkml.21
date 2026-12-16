Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411790;
	b=meivIh5+fnCRXIHgHWepCLzL9eS6WigF6ERIWEPUlFFiMpRT/JP3lU18UCLVs1IzkUjn
	 NCPskOPciwxlIFwRaEWR8ZPrnIDmIh9VSfyX+KNDoszFTu9zTHrb7D/s+WbkAz75uGdeV
	 2UIw4NMCLSYjKJQKt4ReOFE5kfvQqtDOW0NehpNkJm5CqGf1WZsD8JzhbxI9QG/nqKlp2
	 d3YKQj7SoYL14hP27DEYVEHnxaJzndJScx9/YjtVB531n0t4mVVu8+/4SDvNM/8tqNe6s
	 F1A2HVMsbbX3AYsUJVhPYv9kQgwzNPvaudiNJ7yBd6FdyvaGiFUnCEKrOhxRt+0X+rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=kt06A0MH+qfG9ZvKxjypQZh5+ddUmNw+wBhAmL1WFHU=;
	b=UBVrBJJNPNxZ7BSXaiRs+b6fy7Hle2TVRgEToLmwuyr3rh/NBJZlG2GNKqWVBM6jerB3
	 d2osbDtelU+DEYGhZq/LTIEzvJIArTAeUQRIkguxLSLZjFyIDEpdYjbEqRkhFDZJ/KMtT
	 +9YcQgE9SEj9wZpokHBqnXp8rZGZHrQ3D3iGhnhE1KS2bCeectuVUuN1RCrn0DnuUAofI
	 hVDpb9ZnV9/bxcvoxQw9MJcw8LsnFRHcamWIVpZ9EOPBaY1PI9/Hs5YulCvh7fKmD71sR
	 uZBWj3yOn37X2kTxzqYx1k3CndA5QCKSd6DEFAD21tSLRb6qjIVFzO/sPLPriEE5vUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=q9AD60s2;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04DD8606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:03:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04DD8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=q9AD60s2
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c55abbe80d3so128934166b.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797411787; x=1798016587; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kt06A0MH+qfG9ZvKxjypQZh5+ddUmNw+wBhAmL1WFHU=;
        b=q9AD60s2pml+EkV4tC82bJcbYLpuOiCR+5ih0ML+FCaMdZ8+FhJ5Jb27rqnYumTfiN
         WHrBvw1wnzmfRGwJqCnqR+5Kh3mR7tC6R20y2OXVmt7BG9LH9ndgqSnArLZzwbYPo23K
         /SLIU8/8Uj051c5fELFmQ9r9gm2fYj8OxDrzH73FyQnTpmL0zvOCj0hSgFrXrSsBD1wy
         f+zSeDeedgV/Vdgm84QWMwWjG8/LeV5DObswRM13+FHGqtHs8gjS9dcw66e2GIXaSPgd
         qifxU+xFWJaDO8XlvyYmwagsDwQB9lAdv3jq+2k9aJLnlDxTCO26r1XojSXeXOKd/4p5
         9R1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411787; x=1798016587;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kt06A0MH+qfG9ZvKxjypQZh5+ddUmNw+wBhAmL1WFHU=;
        b=PbdY1KNFc5UhsQtQWtZNUnY6S7rLaONBACyZaJVTL8YLEJUXQSZQ8ELHkUGWagwoe5
         LpvDV4JUtrDcWQIkBeDZ3Mmb0tuz5hgwpwraxXtn4CIj9+WWHhA6AwZSCIRZgpA2nTe1
         QZ5qxYrtWWyMH+JuJF1VkyoWyeYLvxbm5HL8n5fVJgIkTrroEg944c7Wun1vYMApgYha
         TlIPM9fhf8eOJdo0L8LJSkzDV0cYsegPixkrVa8lL4546MZTfrE/fPphJ0Z9N4P5Ok1X
         zUOkEqpA2RD2cmAZX3+UENjBxB3sNmWFvWhXkMU/OxrObgm1jZckbbRlUAhksdWw0F1X
         Civg==
X-Forwarded-Encrypted: i=1; AL+hErHHrzRejMC07/fzz93B28sti2Yt0i2qTvpULbCsFdfG8otQcfUUboFLi/0SHLNLgeUzdBqN9xDRabMT9kU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsjLpAC2MOkKPIw69fAT1U3W1ETtmnY7rp55xV23HEeFsLHNyX
	9H3vDWyPuxBcKPAwlzTLlO46M1KFoHhLX2F/LgHW1ACj2KBpFcEszygJNwODSvMGwMM=
X-Gm-Gg: AZFdTZdg0ID2yEl1eMnhtMdOJleeduOkB+HnwHv1nkM6zeerDyv5RAGFal8eEGXTI6w
	er2Se6IZu8hFcZqmIdBXakMOTa/exs/Wne4n0zhUDQlte8+PVlzi1o12C56dmRaJ10vvRrNN5qK
	Gdmkekf/kIecUbbWnqifFCrj/312CQfnq1L2rqmbE46jvZGVCSUVNckFKJusaH1BCanfwQvMGwp
	xUddb4W195O4bT+HG10hBpRiLfWB1htZbMb5uI8Zm9gpUivMVZiDk7BjfJtZHELKQiXeNgiCuKh
	N5n5Kl6kiZa4omOixmAyAawYfokHtvx7B1Q7b0+eklUdbjRUwsdVgx5DjPMVMnPe/CDy6kH2z/c
	qAL0a0rZusrt2wjcsjZcACqA+1Y8h1nPdT7YRCo57BYvXZ0aoLLhjV6V6uAxH21t51vM6ehvVnw
	38r2jGhfFaI3R6e79x6eNQfHcgrK0nQZkMhFy6MeHVrkNrgNRp+2UGNzECTEOl2EmU/Jup871Id
	bdSuqjyhhRyoa3NqLFjOWFpJEC96IJoUbzEvGVm1DTkbJl12GgabU8Nk75+RmLofoVPFhngt81I
	w6DqQ/wVSiu4tKfxC2WvdAGm3h2L8cIGO3n+3fcV16tFLvIOGkJZb9qA8ZjQWulRidhNnmmgVFC
	VjxPbrg22j4IPlAKt4GFO1mZECJPymu86RNhC0TI3
X-Received: by 2002:a17:906:4fce:b0:c51:9ab1:d1e8 with SMTP id a640c23a62f3a-c566e626aa7mr188778566b.47.1797411787100;
        Wed, 16 Dec 2026 01:03:07 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90830sm61102066b.14.2026.12.16.01.03.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:03:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 10:03:06 +0100
Message-Id: <DNM1AVCFG9V0.1LQ7HV18BSDOL@fairphone.com>
Cc: <linux-arm-msm@vger.kernel.org>, <iommu@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH 00/12] iommu: qcom_iommu: implement support for
 instances on MSM8974
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Luca Weiss" <luca.weiss@fairphone.com>,
 =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>, "Dmitry
 Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>, "Joerg Roedel (AMD)"
 <joro@8bytes.org>, "Will Deacon" <will@kernel.org>, "Robin Murphy"
 <robin.murphy@arm.com>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>,
 "Konrad Dybcio" <konradybcio@kernel.org>, "Rob Clark"
 <robin.clark@oss.qualcomm.com>, "Bjorn Andersson" <andersson@kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com> <1a469aa9-e4c2-4d13-b544-104f4065a14a@gmail.com> <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com> <DNKLFLCVV31F.12Q4E2JOYZZ07@fairphone.com>
In-Reply-To: <DNKLFLCVV31F.12Q4E2JOYZZ07@fairphone.com>

On Mon Dec 14, 2026 at 5:24 PM CET, Luca Weiss wrote:
> On Mon Dec 14, 2026 at 5:16 PM CET, Luca Weiss wrote:
>> On Thu Oct 15, 2026 at 9:59 PM CEST, Micha=C5=82 Szczepaniak wrote:
>>> On 09/08/2026 22:15, Dmitry Baryshkov wrote:
>>>
>>>> Qualcomm MSM8974 platform has five SMMU instances, used by display, GP=
U,
>>>> Venus, VFE (camera) and JPEG encoder. Each of them follows ARM SMMU v1
>>>
>>> Hi Dmitry,
>>>
>>> sorry to barge in but I just wanted to let you know that I=C2=A0
>>> gave this series a try on the Motorola Moto X 2014 (victara,
>>> MSM8974PRO-AC, PM8941 + PM8841) on top of v7.3-rc7 with the
>>> msm8974-mainline patches and "clk: qcom: mmcc-msm8974: add
>>> GENPD_FLAG_NO_STAY_ON".
>>>
>>> Display (command mode panel) works through the MDP IOMMU. The GPU
>>> works too: the Sailfish OS compositor renders on freedreno (Mesa
>>> 25.1.8) through the GPU IOMMU, and I don't see the reboot reported
>>> on FP2. I tried 3D acceleration, and it works without issues.
>>
>> Could you please share your kernel branch, .config and kernel cmdline?
>>
>> Even trying on exactly v7.3-rc7 with the changes I hit the same issue
>>
>> [   63.961164] msm_mdp fd900100.display-controller: [drm:adreno_request_=
fw [msm]] loaded qcom/a330_pm4.fw from new location
>> [   63.963249] msm_mdp fd900100.display-controller: [drm:adreno_request_=
fw [msm]] loaded qcom/a330_pfp.fw from new location
>> [   64.963997] [drm:adreno_idle [msm]] *ERROR* 03030002: timeout waiting=
 to drain ringbuffer 0 rptr/wptr =3D 20/12
>> (and then many many kernel errors on screen, but USB is already dead
>> apparently)
>>
>> I'm essentially on a branch with these commits:
>>
>>
>> * ARM: dts: qcom: msm8974: add MDSS reset
>> * clk: qcom: mmcc-msm8974: add GENPD_FLAG_NO_STAY_ON
>>
>> * dt-bindings: iommu: qcom,iommu: document the MSM8974 IOMMUs
>> * iommu: arm-smmu: add global register definitions used by the QSMMU
>> * iommu: qcom_iommu: extract context bank programming into a helper
>> * iommu: qcom_iommu: support the short-descriptor pagetable format
>> * iommu: qcom_iommu: handle the SMMU global register space
>> * iommu: qcom_iommu: support non-TZ-managed instances
>> * iommu: qcom_iommu: restore context bank state after power collapse
>> * iommu: qcom_iommu: halt the micro-MMU while programming context banks
>> * iommu: qcom_iommu: allow faulting transactions to terminate
>> * iommu: qcom_iommu: program BFP (prefetch) settings
>> * iommu: qcom_iommu: add the MSM8974 instances
>> * ARM: dts: qcom: msm8974: add the IOMMUs
>>
>> Kernel cmdline being "cma=3D256m console=3Dtty0"
>>
>> @Dmitry: I still need to try your suggestion... didn't have much time
>> for this platform lately :(
>
> Quick self-update: tried with this diff that I made a while ago and it
> works much much better! When starting up kmscube there's still a hang
> but after it works.

So I tried a bit more now, just oxili_gdsc is not enough but ".flags =3D
ALWAYS_ON," for oxilicx_gdsc (which also keeps oxili_gdsc on since
that's the parent) is what's making it work (with that initial hang, but
still)!

Dmitry, any clue what a proper fix would be?

Regards
Luca
