Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796169994;
	b=rzEQwkC9oUpEvIjjaBcjB7eyYXQiZ4BOcdzE/76K+ZVc1ePOA55yD7rdx3WotVdetihn
	 ndOBfMWEMHLkmXTWOgMPq/uIeAr/N8t7ExRKcN0GRU7Jg7f3Y+AhkozKQMyiTcYDY836B
	 pJgheGx0MmqexGHhZsbkZEPotX0kpvzgSOAoSKwEfCc/UuPtk6pQbQ2suIsfVLlv3qhcx
	 Yay7OzjQe+7s92kiilIVu0krD21C9NVEhnRbZQmLNyjCUh9EEOhrJ7drVQ15mlPn8fO6F
	 xL6D2xawjZ0SM3HEqBxYfCr3Egyyrahf29WEOpAKpa2sKrkV3fHwiye/CXpOCvn5E6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796169994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lh1jlEVoFk954ZvbgZt4JkHDaChH8q9wjEVPspmmFpI=;
	b=VeY0Zc0B3gn7Cb8WWEZvTIlB5xdNtbjycpYjfEUseNP2NeCNyJan7DZ/izQSlMHHr21L
	 MbhN8THTRj3jZBhAgezFdIxs2XrTtDCIqLtba4O/pw8hS9d+ooMuSdstzbad1IYdyPxwe
	 BP0FKyRhLiQCtBfSxOMp0Fp3RpIhYMSXc7R/ViPPftYGXyfmMSRgh3IzcI9Wn5ixq+yw7
	 HQw24UxvZCm1H/tNbs5gWFLK4w13oZzgO5bEC+7g6bd8nDp62BphA79sEymFYhbMSNgMR
	 tz6Sl7z1hKXIzhcnn1TfTM20rJMkcXUCZ63hG0dLKRQrBxQ7eFDlmnYUx1uax7kdfkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qTH+FI65;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 978AD606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 00:06:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 978AD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qTH+FI65
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c4d427836e9so1633491466b.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 16:06:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796169992; cv=none;
        d=google.com; s=arc-20260327;
        b=VJ/calAm4LRbVE013ohRSqLGEYJIyeZEZ6zGAB6T8CqPTzjUC0i4Sew8BbflGzI71Z
         LH1DIj5XVTGiXQQnpUA+1kXyc7DGtmepz4qxBTP3jX1ula+7qGeExwYqcAuL46R4xLKv
         SihDZ3KVAVCcjJrddS5dJA3zFmd22i2QrDmhd7tom1fDebiUk1R2R+lHq71qcflodV+s
         GyS8ycv8nRXNPzAlAjQVw6bt26sxBepM/VLBsj/DI9KJIu8Fj4hUiKFHXyA+W7K+53dB
         BLIdEEh8GyqI0iAxutKbK3f5t0C47MEzQ10tB+5WNjXFUyAnXdsVNlcNqHwSqzCBrACv
         TbwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lh1jlEVoFk954ZvbgZt4JkHDaChH8q9wjEVPspmmFpI=;
        fh=j4yZ3v5Hv65uL/9cG7qFGFlCFeIjZWqmyGaHCjj5v+w=;
        b=NZCRXceTgVMMk4d4DddNkAB4W/ImsQII+ijOFfBptaC53dI9xTRaWeFRgo/u7ihB5l
         FMCQN5B1maA41wTWhXG9bImdeZXu6ZS9zrqV+OCshnoA13gAxTcZo9M5tQte84eat7tl
         jSCsMDRJRxBRkwgUTLxhsWpYtLGINL+VlMlmr8Mgf9DgYm4yxgBFOnwqMrlSo0HBejz9
         fU7d//5zDMrgDyJB7CSIaBNKHDBM+jBcN+qG8S4rfHP9/hHNhmqPED42BKTJM+snpZHx
         CeTef5tPBSl5f/Rtu38M+mPoGKU5pG46BS3DApRerMvkaf4wplJ0ty4gq0z8DGTuBEx1
         zQGA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796169992; x=1796774792; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lh1jlEVoFk954ZvbgZt4JkHDaChH8q9wjEVPspmmFpI=;
        b=qTH+FI65d7gXWXG5o77kQGv563LtrJNIdlvTeAXabzyAawefdBvFWDaDX/q/7/nJDm
         tNlWzcOdMKaqfKq/mesX4l6fbs0uxh59FZHae88a+RiKfyoOqVAr5FAgxlUbBBExFLSD
         9ZWKdmRRkH/B9CQTCIopMsMrzWdmuWNTbd4z2eBGWluuKbu/DaT1gEYdZwb7tcotoH3Z
         AJ6namjx00MmnG6sw9VL765ehSfnGgJNVGTSg2c8ckyT8ou9ZyOHwoAsAvYrVeKJ1HaX
         qoVWohP+Ff+g7/vFHqasZeZGXcxNRuaCcssKLvkaM5MZitZS6cVxUkrtDml6nUDp+1/I
         UveA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796169992; x=1796774792;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lh1jlEVoFk954ZvbgZt4JkHDaChH8q9wjEVPspmmFpI=;
        b=efCmvsMv5JiO04+2gsBZ16/WGPcNenAx9bvLhgT4hT515v5hDlRhP+yz+NVq5hWuDj
         qV5qpWhdGeceKZfb80ZWnIZM5gDHT9a/cDw1ykfl/5Q04ENPOMnRamTnkhVkhqA5u2yt
         QADYf8fSAjU3PbvllTX4oo3sD9yRY9YsClTJZdHnEwfkwu+JKFTu3p9bw/I1x89Ndeva
         M2BfpRGcjMzAFh8eY3doofOmcOygGPrBRfN2KesDgpr6knhdKRhnWMaATj4JRGG+OtCI
         PwN6K6DQCm0OvqpEoLsI1T4EMuW6puiK5bxmUE+h3gp6P1Vjwbq9a/nWRpOgbYl1EOED
         SBUw==
X-Forwarded-Encrypted: i=1; AL+hErHOWt6vQm9WpyKtrm++2c459Ts8RlyIixDHr3VRFTsZa+kd0SqzO6J1xi0LE01WQpxFhJopbL5NEUDJJyc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8pCEhJLWaDVW5kCAH+w8lZxnKsfy9POgmgMLWdLF0NAoQPSN03
	o3E9fVCPyasykeHffzId04xoBCzO/Z7Fikq5mKN5K6HIDJ1EjR2H5dqqIPGk7ka9q056siRnqA7
	2PCyYsalKyHjSrQWpSx8WC8MbwMZxOpBIUuZqft5o
X-Gm-Gg: AZFdTZczM2YM7HtaWpghJ9KCC7bkhGMsCRma9IVWrACwF3pzPyuP2dzmGT684/eSeEK
	Nyefesxe+fz+ORb3+ORL04rdanpu14hQZjRhrY39w2mikjiiQf2Ji9/bI6V23dkTe0ig80V5VTx
	eFoU/3VF75wSNkWHjqbAQSxVletRjzbvfOME9f6F80aQtpd8qCeIlZCRemAsBK0qzJDepI5f8Qp
	DdJ4bKGIpMDozP41mA063n5YfWub2BKxmpLuXn0AOlXO74Z9bvAhAtd3vTz+cYfweRj1YlSpU04
	iKpB6F6tdbVNmt2cc/UEphTUHEAylj/1z7AId7IFEi3T+ydthVSFITYPC2pSRoGBXW7bGGey/eE
	DToHYXrIiWxF+vYp8NWfuJTAXxjaoS+ILQxljlps=
X-Received: by 2002:a17:907:9903:b0:c49:cdc8:10cf with SMTP id
 a640c23a62f3a-c513ac754cbmr2274476766b.40.1796169991523; Tue, 01 Dec 2026
 16:06:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120002311.394649-1-digonzal@google.com> <aw2I5deMbjmUbs2G@google.com>
 <20261130200022.GX114472@nvidia.com>
In-Reply-To: <20261130200022.GX114472@nvidia.com>
From: David Matlack <dmatlack@google.com>
Date: Tue, 1 Dec 2026 16:06:04 -0800
X-Gm-Features: Aa3M54oLDgGjSVsIHIumB7EkTnOSv0f9EaAhyIF8NFDns8fCdOyGMiCCq-TbpgU
Message-ID: <CALzav=fu3gb+rZvFR3vUxL2+OTS=U-AKMPytwUg9i9qh9WD5Hw@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] PCI/ATS: Disable ATS when ACS TB is set upstream
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: Pranjal Shrivastava <praan@google.com>, Danny Gonzalez <digonzal@google.com>, 
	Bjorn Helgaas <bhelgaas@google.com>, Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, "Rafael J . Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
	Nicolin Chen <nicolinc@nvidia.com>, Lu Baolu <baolu.lu@linux.intel.com>, 
	Kevin Tian <kevin.tian@intel.com>, decot@google.com, sheenamo@google.com, 
	linux-pci@vger.kernel.org, iommu@lists.linux.dev, linux-acpi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, skhawaja@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 12:00=E2=80=AFPM Jason Gunthorpe <jgg@nvidia.com> w=
rote:
>
> On Mon, Nov 30, 2026 at 02:32:05PM +0000, Pranjal Shrivastava wrote:
> > On Fri, Nov 20, 2026 at 12:23:09AM +0000, Danny Gonzalez wrote:
> >
> > Hi Danny,
> >
> > > This series disables ATS on endpoints when an upstream bridge has ACS
> > > Translation Blocking (PCI_ACS_TB) enabled, preventing ACS Violations =
on
> > > translated DMA requests.
> > >
> >
> > +David, Sami
> >
> > I'd like to discuss a tangential problem here.
> >
> > AFAIU, today nothing checks the upstream ports' TB before enabling ATS,
> > so once TB is set, every Translation Request and Translated TLP from th=
e
> > endpoint is blocked as an ACS Violation. TB can legitimately be set by
> > firmware or by "pci=3Dconfig_acs=3D" in the current kernel, hence ATS
> > enablement has to respect it regardless, and I agree with checking it.
> >
> > However, a case where we kexec (not Live Update) into a new kernel look=
s
> > like a separate problem though: the previous kernel set TB (e.g. it
> > booted with pci=3Dnoats, which makes pci_std_enable_acs() set it),
> > and since pci_enable_acs() keeps existing bits, the next kernel inherit=
s
> > it and can't tell it apart from a firmware setting. I don't think a
> > plain (non Live Update) kexec should hand its ACS policy to the next
> > kernel.
> >
> > I'm wondering it the outgoing kernel should restore the ACS control it
> > found at boot when shutting down for kexec? That might need
> > pci_enable_acs() to remember the value it found, but then the next
> > kernel would start from the firmware's settings, as on a cold boot.
>
> I think kexec without live update is fine to consider the predecessor
> kernel "firwmare" and inherent the ACS settings.. This seems so niche
> I wouldn't invest any code in trying to do anything about it at least.

I agree with Jason. I think it's ok inherit settings across a kexec
when there isn't a specific override like pci=3Dnoats.
