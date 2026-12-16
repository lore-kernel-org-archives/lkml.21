Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797465168;
	b=4T5c9Wmn7rT9ObjmqT84pEcVoqyCLViGyt2o48RiyXeGVV9KjtFLnD6nL4FNqiGqaKZh
	 FwR/BvGzBCw/bVpWAMqfFvwWef5fcTbdSRtYj4H81oyv8fT3mo2Y5Z1zSmr4ncLxzZPho
	 brxAjaqEOGjXblX8MckN0SWGn8Xdcb5rBMk6EOUhmloRVYRlrj3Hcd69e5v82x47KZEm3
	 SH5Li4isdzffeMaAirYzBV2yfrkCSmqluu5no+okYhGi8MnTzi5kWjKY2y5x9FgtxHhXY
	 t3xacw93SfPY0e0z9MGosfwC1/frl7+y+ik4BPN+vQ5BDpW719Zs2L3ZIoTUOZO75tw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=kfyqc7kTUY7b+Qrrqlpi6aRtheGtqG4f5I6HDIqkLzs=;
	b=pC+22FFaBHjtsFbtHSXSHBlyvTILh3Unhx1hGvfElo6ZglWJsTnOgS6qxUfJgdfNW8Zi
	 2BwOlfEZ5VSS8puqK9RtoyNR/Rr4MSATp5fzOMlmq8MxRGF4Vc2Bf0jFoBrbYXzIaEZWh
	 q28kLxdAaYyOdKKM1c5vgHpqhWvP4z6K/B9MrfoVvJap4Z4xYPX2iMHBPuhSRjOxqkZJh
	 iIZxj+p4cendZ5yDI1s4Dh0CCIYYtmZSAnp82xBRrIyJ6PyabHKS04QuiVbbZuAWFEjaY
	 drwXHtnZabtI/yjfqI//rL8S4RJNrzYkogrKKFve0aye6AzBxbejIzZ1jptYk6cY4eA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yncf+1YR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F23DA606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:52:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F23DA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yncf+1YR
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94c95320a9fso24362385a.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:52:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797465167; cv=none;
        d=google.com; s=arc-20260327;
        b=p6IvVuxb+2EX6nWZIRJvC9EnAWI5Mewbu3pcZUEyaho4glQGM1oR/euVYKffBV/jAb
         YLEZbk9nfzu5ComDdgMIA8LN6bS5mvJa5AvJk6eSzqtfmmbyhjBvbAtGohxHWhGPPJ/w
         fyACAkJUKOH1r6/Wdi4leFuBZODOr8y0VBGfiN/dXnt14oq3M721kk6oxugKdwkUBLYT
         qIgrKOCRD8hSIjEK4Hodsc6FQo67tGmCCaRiabZoXb3dDhtiu0PvPtHhWv+iviRmrDkx
         3cxIzpg8dNwH8Gk/Wm6qlISU61QUZbGC2RTKrxfu/2uWhxevB/u6S/k/V5AjnMLbkQs2
         3iCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=kfyqc7kTUY7b+Qrrqlpi6aRtheGtqG4f5I6HDIqkLzs=;
        fh=S7x2Xm2kRKVmHrRnSfVq4Fzb6UvajzpHaiP3ZJ3q6AI=;
        b=qLXsAjHH0hf94Vd6F7Vw5Gm7jPBvhkdfollYI3cJajQkU4EFxilF5kpcFmovyPTVN8
         StNHpNqYdc+7u1JGb+Sh1KC9zG8sS45TSADf1Q/Kd6Ql+rtpHlm0BsFoj4zwkwJaxMi0
         gKmR6l/VFAb97QIqFNQ/qNQs0wrWBs9z1esjeSM3mmS7BqsdTM1cG7RPLxmwxsUWvs7i
         XxT3jiqqZiT99vTLDVeAsWifVDVcfX1+JQgtXuBVxRAGLekilYfUHurHVzCfaxUrOkv7
         BnEh7uqMf6uyLGCWUUcQRoPEmXoYnXmRRKETnHqyEelwBuuABe3VNznwU42CNfqhE2cy
         1qqQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797465167; x=1798069967; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kfyqc7kTUY7b+Qrrqlpi6aRtheGtqG4f5I6HDIqkLzs=;
        b=Yncf+1YR56HchIPWWc+yXX4tC0Vq4sIr2TcRhTFOAz5F+j05SogWyD49wR0kZVk0WE
         +IoRvCFkOqFXOCvOpdP1c2WN7Dylq5ZJfTp+M8qFXKG434iBQ6TxWjrg2V/4IqTeOct1
         n443wsJFKSqUD86RL+scqBsK2y3tplkFhE0ZOlF2z0A+Wxhf6qs6RyqlA8YsnJd9MsYv
         7+TP7EpcuVvbZtoQv7sSkJENV973kNlssRXyL3cphK3q9YTlXOWarRBDUUhOtluFl4ro
         p15tU138aJM5LKj83cqRZRK6KgCz9vunhaXDNfqJSY3EAH7HnMQDXuQl6HSz5IC63a7n
         9x2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797465167; x=1798069967;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kfyqc7kTUY7b+Qrrqlpi6aRtheGtqG4f5I6HDIqkLzs=;
        b=a4RduCFR1uvZRFxF4fB7z+sqRuK0cmtcGR9pZw3zfYXrOqGMjcu3J1T2mgvKG4FKMP
         H1dsChAMXEpe640YbrKVruB0QkSX6ptHU18hbWOT06zQywaFQsMBYRit1zJJCAPqDPlw
         GpWlstfetig82qDe5lsnro74KMS76Hf0L/d3CE72nQPQCuXyLHPeVjtuUklVHaXpq6eL
         x6XcqkKqHrjWe64Xnm26z4s2TOGAttubB8bXrCY0UTM7V2pZMW2vW/zHsvPoMAfwQ2mt
         wg9jAvff+tKuxZ5jKhJRsFyFYmGVPp63Awt9pMRdTcERziMTeoSmY0lEF1AT6txr2q+x
         KtKQ==
X-Forwarded-Encrypted: i=1; AL+hErHGPj+RsmZnW6WcWS6/LkzmBq2s5onQN3DFM8PEkOXxPhGgd0XPWS6szWZMYWmWO9w20oLlhpeHK+DGaus=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPeuPdpIkEznyGcv9pbWslymVG5gpMZBFnbONvHoNqkS1XNkJA
	SPAAIziiJYUyO0AhpOi6emRZXkMsYaKV9lbynGcRMWRfS5pqaceFHMwtMccrQ/OEprEOqXU1LdQ
	tkuMxfwVFEWvhG0KxcuforT6nC9eZdIw=
X-Gm-Gg: AZFdTZcQk4WQ4ZkDFAbMs41N9fU5O2l4+lSaAZ4aUXvqKOuiJOAspA9fvv3LS5uYRY1
	EjYLtj+xx+vy+BsW8k7zfhInhYATV74usc7j9IRTIYlubikKc6W7RwEHmV0QG+ajj71jtBnFgS/
	7LD4PBQ98l1tAfXTAmDLwDvf3OvEJseJgvghIrhCU7AHgFG6YmXTkVOs9dK1gEkYQRsCsmQr1Zl
	GYNSBfgPPljxXOyYsVHO/hfcUEObp/oaGtbVVbMoliAUgRa1IZP6u3wNRR2ddSWMz6E/Cffpuwi
	ApiYDPXddRdcHYCN18v/6YoImMUhdAuF+Skp/Vwtn8ISK1DXtezE/pM4YYL25EeTBeCYJ0A95wi
	mAvcs/IvsgeLoytONB6xDol1qR6AXBeA6n+d2o2kRjr0WRvJ/IutxAIDQ0Wyl/nKKmDv07H/kAP
	S75tkjWp7moLiwQhbhjtw=
X-Received: by 2002:a05:620a:269a:b0:93f:3120:6c6d with SMTP id
 af79cd13be357-94d466b93e6mr846316985a.35.1797465166845; Wed, 16 Dec 2026
 15:52:46 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 15:52:46 -0800
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 15:52:44 -0800
From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
In-Reply-To: <b36e498a-2f2e-4add-8c8a-d8f0ad8bd55b@oss.qualcomm.com>
References: <20261207-arm64-dts-sm8750-oneplus-erhai-v2-0-e905e28a1857@gmail.com>
 <20261207-arm64-dts-sm8750-oneplus-erhai-v2-2-e905e28a1857@gmail.com> <b36e498a-2f2e-4add-8c8a-d8f0ad8bd55b@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 15:52:46 -0800
X-Gm-Features: Aa3M54ph4PL6Un4VzXu7Cux3OLwlHQMVGZUkJ9yR7ehUVTpvVBy4DMPtsJTFyGY
Message-ID: <CALemegE__WXYc43BjS-cEVxsfDnDEHdp9dxU+uiD5LrOShj_rA@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: Add OnePlus Pad 3
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 16, 2026 at 03:43:50PM +0100, Konrad Dybcio wrote:
> On 12/7/26 12:07 AM, Lorenzo Golluscio via B4 Relay wrote:
> > +&tlmm {
> > +	gpio-reserved-ranges = <36 4>, <74 1>;
>
> Do we know what they correspond do? It's commongly NFC eSE, FP
> scanner etc. If you do, please add a comment like the one in
> glymur-crd.dtsi
>
> Otherwise this looks good in general

Hi Konrad,

Thanks for the review!

The stock devcfg image maps the eSE SPI device to QUP1 SE1 (GPIOs
36-39) and explicitly identifies GPIO 74 as nfc_secure_io, matching
Melody's findings in the original SM8750 MTP/QRD discussion [1]. The
tablet has no built-in NFC, so the stock firmware retains the standard
SM8750 NFC eSE GPIO reservations.

I've documented both ranges in v3.

Thanks,
Lorenzo

[1] https://lore.kernel.org/linux-arm-msm/f353a230-b9ab-4c25-846b-6e5f0e404ca0@quicinc.com/
