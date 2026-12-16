Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413621;
	b=XwoUqfuubDOfo9D+54c3j6pp8xcD2kNUlxyS9SjytV6sguQ2MBPxR473gADLg7pUpDI4
	 /KXzq+mi3xIeUlGuV5MtzjJPIbPNGKkg1B55wrX23AT53st6xxbOa7+fpSoBca1mOLBxs
	 7AqQCYTPl6eVp6Ba08s1bX7urfc40Zq7mRrsKQ0PFZnlgbArxW8TzN65GhM8VuP2+myFP
	 fPswTAlXIjBZ/iYND2slNXkF8QW1+GGDkeCS2lOLu/n9oZsf+bggOjkyAzp6buX99Y1iZ
	 LSJKgMnRNN2+T0qt7dITG+9VUjRSjiezFhkJhXLcpnH3WTZFNIceaJgv6VZv9aAZO3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=Um9QHgLIJ9zATi+470s7rplOWdvmce3xWJ0lxD4HKU0=;
	b=jVCqO+AjU67YVrY7kCbOkHENXJeaumNnABHsycaNJuiAqpnFsyhJJACQIWhzhMP0DSsP
	 7TeM0HmdtuhWTuxLDYnxe9pfiABeaFdMqMVSYJ03hUVK6I9/oqhCPRTFIB+BvkFdqjFcV
	 C4ep/aOeAsRcSb4O7R+r1+hvvRF2sh5Bg5/xHMqThMoLPmFTv62n9BXxQMcg16QLQMeQV
	 NGvE5sgN7FTDUSW8fMBLGNl6ry4SSsLcRRpJYuTetD/3zfMaWbAYnSoSRPonj9Z9RHDlj
	 vDrcww28oQ2FQLjFWrDXqwpyxfSz+yXJJh0zvnGRirIt59MR+duBa/T9MyOaxwX3V8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=NFxZOtgP;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31C4E606A32C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31C4E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=NFxZOtgP
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so2646704a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:33:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797413619; x=1798018419; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Um9QHgLIJ9zATi+470s7rplOWdvmce3xWJ0lxD4HKU0=;
        b=NFxZOtgPm+K52MUOt9UD0wfPtL5yQSH9pUVHUTCCWNMX/68IJr+uPOTDOMkpPkvBAa
         YN8CvVgzPDbIt/GSHVcEzN2mfdWwMPHgol/WTBOuS4CgULGhLgJ+rEefRLBQ1FeAFvQD
         jQrAeIfoNBa7PbjM9MYAcXmY27DA64gWxa0PTOPvKV5S9lcbL1DByPOYwcxkbN5ywfB/
         nSJcLamP47uBjzQ+l9FZqr4RfBwbeoduU+bqAXDyxh0DYNbrKyAdLY/3CJXfOdbReAgG
         GG0iqwJCv+UArLySK3P+UFjatYxeo8gffAfXM9X6chSFVcwO663pqbsJnazTOi3QUOsg
         g/jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413619; x=1798018419;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Um9QHgLIJ9zATi+470s7rplOWdvmce3xWJ0lxD4HKU0=;
        b=k84MrzlTQmhN8GnRXbyNW5m89wUc5a6soi7+SFvv9YRdbkWd8/8kKfmZIe3AdD6Al/
         8cJdQsgr6oYGD1C22ZzLuw/F2DcM+l66oS3vW4eYjcyAXTbE9DdeWFKdZApuDX7oYiz/
         /jXbYHwIMxGpqdeK35HL4IOEReoiEgj9j5MP+Dtf+KtaKltvDG1QQ73pPUS9eqe5dXN7
         kTaouINwqHE2WqxSg9g/vUnTFpP/BGW2c1BAO64z/5+8HP42YCZTXqqYdzb/n0qxVbHT
         1+pnJJNGSVmNxQVyzTt9ghZx1jt5t7zcDap/4AuhPAV4dT6/QTK0l6G4mjXb8I7f0fkX
         k7MQ==
X-Forwarded-Encrypted: i=1; AL+hErGkQLKhz7tWxZNN7JWKPTiutQkmIxOJDdjD6Kar198LXu9wxTSzSZZmRmHZFEOYacl9PLlUC/KBbjiykZ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4zi4m4XR+HsgEAboE/CQUmcVcTs5jXsDJYv/UfyZDtyWuaXxh
	38iptviMDcrV22XRzIMIh+KnaK2DdaOtBrQV3foTm4pn8yecRjmh/xJtHIMIk3MXsL8=
X-Gm-Gg: AZFdTZdqV+ZJxEU9Igf+LAVifE7GdWed6Kpl10g7urFcQ5Z9/L2fH5Bb+nXqPbJiBj8
	Mpw2hWbdx3vAhLmKzn5L/tl31S/uFhSDOnsh2UhQ3GhrNLCa3hPHqLvHib5aNOrapWV9xQO+s6L
	47Dz1HriRVgCdfNJYVmaQsqQYLTin9WwARJcV1rxceMGjiqwoMEEDd3ojXhTOFVEXzyI8hBMIrg
	/KbIvhYdygmEhieOnPJirh2cFjo1w7Tdd/QVg334r08ciwbWGvO4X8+1VJGnCP6RioKS20QwItR
	kKPaz6DcJVS7vb8EybLDcQHLcq/oNr963LpSfK4pJyxF0kJYiELti+oIhMj9cZyof+enSwePW2X
	8UISyJXJ+66dR1Eve4XiDr6NX7UPqXt+y7mQCCgNDDL69emjaPfMMA6J/4fiQGeS7Z2eQZuw3Oc
	IBAN5tuH7WDeMdqQzKAS+ll1TGrO974jEt5Q1iLF3+WjqHhMZvm/pxHFmyWowYa90ZSyybkgJcS
	Nd4gNh4XSvrxBiF4k1cfRs8YEf5bDET3VgQQBnJ9XtRWCblM1w3b2fWOWunmQO9gBbz3wiWaxdg
	jRyKm4EIeYYHi8KOJdlkeFy2dEx4j0BLQ5XIdS0lS+OjOFlEcUwWKhf7CjSIh7kN/pc+29Q/mGj
	ATWv7BbFRqxO1PXDH4E0=
X-Received: by 2002:a05:6402:c4c9:10b0:6ba:1331:9314 with SMTP id 4fb4d7f45d1cf-6c92f210fefmr1080968a12.4.1797413618693;
        Wed, 16 Dec 2026 01:33:38 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c971a5955fsm531922a12.27.2026.12.16.01.33.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:33:38 -0800 (PST)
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
Date: Wed, 16 Dec 2026 10:33:37 +0100
Message-Id: <DNM1Y8O2Z2UN.2WPZMZ2YEWZP3@fairphone.com>
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Konrad Dybcio" <konrad.dybcio@oss.qualcomm.com>, "Luca Weiss"
 <luca.weiss@fairphone.com>, =?utf-8?q?Micha=C5=82_Szczepaniak?=
 <m.szczepaniak.000@gmail.com>, "Dmitry Baryshkov"
 <dmitry.baryshkov@oss.qualcomm.com>, "Joerg Roedel (AMD)"
 <joro@8bytes.org>, "Will Deacon" <will@kernel.org>, "Robin Murphy"
 <robin.murphy@arm.com>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>,
 "Konrad Dybcio" <konradybcio@kernel.org>, "Rob Clark"
 <robin.clark@oss.qualcomm.com>, "Bjorn Andersson" <andersson@kernel.org>
Cc: <linux-arm-msm@vger.kernel.org>, <iommu@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH 00/12] iommu: qcom_iommu: implement support for
 instances on MSM8974
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com> <1a469aa9-e4c2-4d13-b544-104f4065a14a@gmail.com> <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com> <DNKLFLCVV31F.12Q4E2JOYZZ07@fairphone.com> <DNM1AVCFG9V0.1LQ7HV18BSDOL@fairphone.com> <8ca2cf12-82d6-4dd1-a426-f9ec29ae68f6@oss.qualcomm.com>
In-Reply-To: <8ca2cf12-82d6-4dd1-a426-f9ec29ae68f6@oss.qualcomm.com>

Hi Konrad,

On Wed Dec 16, 2026 at 10:23 AM CET, Konrad Dybcio wrote:
> On 12/16/26 10:03 AM, Luca Weiss wrote:
>> On Mon Dec 14, 2026 at 5:24 PM CET, Luca Weiss wrote:
>>> On Mon Dec 14, 2026 at 5:16 PM CET, Luca Weiss wrote:
>>>> On Thu Oct 15, 2026 at 9:59 PM CEST, Micha=C5=82 Szczepaniak wrote:
>>>>> On 09/08/2026 22:15, Dmitry Baryshkov wrote:
>>>>>
>>>>>> Qualcomm MSM8974 platform has five SMMU instances, used by display, =
GPU,
>>>>>> Venus, VFE (camera) and JPEG encoder. Each of them follows ARM SMMU =
v1
>
> [...]
>
>
>>>> @Dmitry: I still need to try your suggestion... didn't have much time
>>>> for this platform lately :(
>>>
>>> Quick self-update: tried with this diff that I made a while ago and it
>>> works much much better! When starting up kmscube there's still a hang
>>> but after it works.
>>=20
>> So I tried a bit more now, just oxili_gdsc is not enough but ".flags =3D
>> ALWAYS_ON," for oxilicx_gdsc (which also keeps oxili_gdsc on since
>> that's the parent) is what's making it work (with that initial hang, but
>> still)!
>>=20
>> Dmitry, any clue what a proper fix would be?
>
> oxilicx_gdsc powers the MMU. Downstream also takes the gx(/non-cx)
> gdsc vote on that (also on a4xx, but not on a5xx onwards)

gpu_iommu already has "power-domains =3D <&mmcc OXILICX_GDSC>;" in
Dmitry's patches, so it should already be on when required.

And oxilicx has set the parent to oxili(gx), so that one should also be
on then.

Then I'm thinking about gdsc flags but I don't see any reference in
downstream to any flag that should be different. I think I've seen
patches for various SoCs to change PWRSTS_OFF_ON to some other one. Not
sure...

Regards
Luca
