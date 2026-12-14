Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265000;
	b=YmtdVKgxwIn1Iuj9XxmeEZWW78OzM72tIGRr34WFpxd/8ojRbpfNxQm5su5gA8HZ6Fiy
	 cS6Y4AokCRwq719dXR1hW3kCozlwj8khHZ4/07AObYCDxjLbxSICFYGafqj9iLwvgw0kj
	 Gh3YoOY4adJ+jplDxH/99D9UIBMSJU1dEa2zwfWbK3UfWcr09MkhjS2gjyFvuYZcnnWc2
	 NOeMleU8wDEj7GB+qZa59asR6J7BmOAx0uVJOnLhgcDwTEYdhBf+abecaRK6hPXrwhVxp
	 slh5xx6ZzJCZ0UUm+KoXXKevgl4NOeS5FA+QVfVFofGRHyNrLdOxpcFf8nwrTG8BQXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=IY2RZzrwUtuXCMstIMXSa7mR1T8n6WI0FjnZd7BWD5A=;
	b=emrkw3dyuOBpZPcicNMjUyi1nIkGJVXw9MmPIGkLk9+N659lI0bP7fHA2gVvM8yHds3X
	 R5hmnCsO5SuPW0jYZxxB3ajKgGHNuJ0XgiRBagq8KxmuVNyTWqMY2gS4ZzP4vFiP3sLud
	 71Xz2hqB4CgU/rmy2Bp0gjFFIrA+WRdfs/ZTX+3Qvff/hGRW6ogGPDkIN9dn8EFa5fOU6
	 MD8i7v7RF6Z3Ws3Eqe8LMXIVFKRP+8rFeWsvV5bBb+2GmZ+3EVfpgkODktt5VzQescLC0
	 UOZ5HjxeR+iIQQb/ftyZl5Glwp20jSx4aMIauhCU3iHdnWykQrI+hOrs7Vz0ug2qhrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08F27606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:16:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08F27606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c55ca0025c1so646553866b.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:16:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797264993; x=1797869793; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IY2RZzrwUtuXCMstIMXSa7mR1T8n6WI0FjnZd7BWD5A=;
        b=Ir5BgR9AWqbwa7zroxrcSkLnq3P2Wf1PBMFqBJGqFQqvf9VjqFXziNHG5alP7vBy9X
         88q5vm8DfYnEt9QbQLdhBLuWWN9MqjWBrsu19ver1PNpJz9qP9vkcPyMcV7VDFCh+EkM
         bRNk+gTIY8yc1y0a0SlRQZq/NycXZ/HAqgWgHwHN/L87yDBK8NhdckVcAircYtL7XfzN
         bKL7vqV377uhljCfQ4kuKAf51dCeGJUz808VZEWJ7b5drLUi5A6QSdsGeVVb5ayknB3B
         XnuhYNBWXJiBfNovvPyESTQ9NJ5o3mBIdiqsyLj/lCFDEWwSlIRmkyzVuFzA9PNjXYJv
         0oBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264993; x=1797869793;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IY2RZzrwUtuXCMstIMXSa7mR1T8n6WI0FjnZd7BWD5A=;
        b=M79yHKyjBwH883MxdcemUadIcNBjqU8Je1plvFZ1e3qVxw7mWBMtvjrBH8sJwcFqa7
         2DVikopoghRfafIcYHAYJYVLoiYVDoejsuN/b3Q0NnzxMOJZkj3+lcS/a+1dkBV+m9Qe
         mcxNqkd8LUtZbK/ppzYCmtZg+TRElGsfEkmUKmie9Up4K1wAC3KCN6mJgW0WDJ6KKpQg
         o9fZv+5KadHBzX2dHOjJPW6l4ViSMTSAWUECpQexREv0+IC2P69hRW+mj6Xx8Yyu49u7
         y9VbBDDSUQOSm95QDImcwJDABElNqH2hUFL3XN4XKn9wNq9MWpQS5gJsHrxrSO/q0lHi
         TiZg==
X-Forwarded-Encrypted: i=1; AL+hErGf6lWDd4eKAci1bgbT56/9RgBuB3p4GZZORRBqC3epFH0sblcdA6oB77UX2P6mkIK/wyegGcwJR20QGGc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8OubqowxS3aTQGpVK/guULvPlHk084ussI916wSwa6Cuc1h9Jx
	MjFquR8ZdZufAi4ZBzuyf3p1GKsomSNn08AsaGdYjYyC2SRYoDoIQQmzsq0FDXrCjMg=
X-Gm-Gg: AZFdTZcgIw5LXy6NCYE9WsyKGoQCrR6I5Wyx6DhW+QgihZ+fw/8CJLXWBI3nDVBIRHa
	DPtGjdpq3K/neWzzL/1WQlPmrZa3KizzvyRDuCc2xKvxiaYHThAvtBygHh4A6Qfve/lEZ1lX7C+
	IpXdmJow9UDk0SkWHHzM6AkbZEy6xZgjZlg6Rmm1T9qn4Q+cRZ5da2P9bHjRHMFKYRPOd5ozt+J
	7r23JTwWisut/gwfzrqyRJomZ+6nAH752Emsm72GI3rUOzCHnOhBdkglbBIbi5gbV1omwP0tOsj
	USgbqEbX6cLJNytWjmsnwLsSaxcLpqAgcRjWqJmF3gMhBMuuohtd6ZInvZcAxfQt6mzbSoCw7pj
	9rnpVYAvI7Tp0j4cuIWsGqzjDaemtre8uXQmlry+fTBK/3bTYbGW4tvZyoGfOT6kA1/vrK920v5
	Cir771mAhNmJPTb1DV59UHO13Z3h5Ccs37zO4KVTI6+4/rlUPT1XRUx1eBG4AYUPI37tc9zoTrj
	IAP4WACZLfj8bv6+kzXzjD+enyra231WmWH1ClrLe0xAoy3rN79/V78HJVVZhMVG9GHwgraOF1P
	fVONd6JKrilVMOa6kVRNWVk1+YfT0afudr5/qiwKmTgCs3dPsHEobaF5sLlTUUim8TqIhapz6op
	mSWEE/hC/i5yXs3y0Mq4=
X-Received: by 2002:a17:907:1c84:b0:c55:410f:73a8 with SMTP id a640c23a62f3a-c55f38642cfmr433787166b.13.1797264993302;
        Mon, 14 Dec 2026 08:16:33 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017fcf6dsm198621166b.72.2026.12.14.08.16.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 08:16:32 -0800 (PST)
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
Date: Mon, 14 Dec 2026 17:16:32 +0100
Message-Id: <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com>
Cc: <linux-arm-msm@vger.kernel.org>, <iommu@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH 00/12] iommu: qcom_iommu: implement support for
 instances on MSM8974
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>,
 "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>, "Joerg Roedel
 (AMD)" <joro@8bytes.org>, "Will Deacon" <will@kernel.org>, "Robin Murphy"
 <robin.murphy@arm.com>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>,
 "Konrad Dybcio" <konradybcio@kernel.org>, "Rob Clark"
 <robin.clark@oss.qualcomm.com>, "Bjorn Andersson" <andersson@kernel.org>,
 "Luca Weiss" <luca.weiss@fairphone.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com> <1a469aa9-e4c2-4d13-b544-104f4065a14a@gmail.com>
In-Reply-To: <1a469aa9-e4c2-4d13-b544-104f4065a14a@gmail.com>

On Thu Oct 15, 2026 at 9:59 PM CEST, Micha=C5=82 Szczepaniak wrote:
> On 09/08/2026 22:15, Dmitry Baryshkov wrote:
>
>> Qualcomm MSM8974 platform has five SMMU instances, used by display, GPU,
>> Venus, VFE (camera) and JPEG encoder. Each of them follows ARM SMMU v1
>
> Hi Dmitry,
>
> sorry to barge in but I just wanted to let you know that I=C2=A0
> gave this series a try on the Motorola Moto X 2014 (victara,
> MSM8974PRO-AC, PM8941 + PM8841) on top of v7.3-rc7 with the
> msm8974-mainline patches and "clk: qcom: mmcc-msm8974: add
> GENPD_FLAG_NO_STAY_ON".
>
> Display (command mode panel) works through the MDP IOMMU. The GPU
> works too: the Sailfish OS compositor renders on freedreno (Mesa
> 25.1.8) through the GPU IOMMU, and I don't see the reboot reported
> on FP2. I tried 3D acceleration, and it works without issues.

Could you please share your kernel branch, .config and kernel cmdline?

Even trying on exactly v7.3-rc7 with the changes I hit the same issue

[   63.961164] msm_mdp fd900100.display-controller: [drm:adreno_request_fw =
[msm]] loaded qcom/a330_pm4.fw from new location
[   63.963249] msm_mdp fd900100.display-controller: [drm:adreno_request_fw =
[msm]] loaded qcom/a330_pfp.fw from new location
[   64.963997] [drm:adreno_idle [msm]] *ERROR* 03030002: timeout waiting to=
 drain ringbuffer 0 rptr/wptr =3D 20/12
(and then many many kernel errors on screen, but USB is already dead
apparently)

I'm essentially on a branch with these commits:


* ARM: dts: qcom: msm8974: add MDSS reset
* clk: qcom: mmcc-msm8974: add GENPD_FLAG_NO_STAY_ON

* dt-bindings: iommu: qcom,iommu: document the MSM8974 IOMMUs
* iommu: arm-smmu: add global register definitions used by the QSMMU
* iommu: qcom_iommu: extract context bank programming into a helper
* iommu: qcom_iommu: support the short-descriptor pagetable format
* iommu: qcom_iommu: handle the SMMU global register space
* iommu: qcom_iommu: support non-TZ-managed instances
* iommu: qcom_iommu: restore context bank state after power collapse
* iommu: qcom_iommu: halt the micro-MMU while programming context banks
* iommu: qcom_iommu: allow faulting transactions to terminate
* iommu: qcom_iommu: program BFP (prefetch) settings
* iommu: qcom_iommu: add the MSM8974 instances
* ARM: dts: qcom: msm8974: add the IOMMUs

Kernel cmdline being "cma=3D256m console=3Dtty0"

@Dmitry: I still need to try your suggestion... didn't have much time
for this platform lately :(

Regards
Luca

>
> Hope that helps!
>
> Thanks,
> Micha=C5=82


