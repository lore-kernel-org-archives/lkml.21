Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797435590;
	b=Jcala7EKHE/7gm9ooOFDtbSEDQdmnF5py8GXK/TRLwvX4mIbmMawpZAljWHbPC2sH7rd
	 Fydxc8Hq42MjRG0E0WELJWUwuUIMPCfnLOrs4CjC4kb0gJXma1i0fK2q6RHiICYAIRb0w
	 XlJ8i2I2rUWiCU+cU3CM0K8BHojJWDgQMdljmbV9sSMe38hI3DdL0t3oHuvzH9WV4boB8
	 ASXo7w7y8aiMzrkc0TLVFFkkAd1c+ZN2Invu0o5tzefD7WOhFYcDSN2oYApH2CJkj2uZa
	 OafjFeaBDIPzPmWY/2yKsF3Z6fH1qC0o2eqo7lROkgBt25BMXTNUN7GPI19enUfhJMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VBjhSwoOaoqCPSPKv8pZLXrwft4eQFoX6tEFxib/bgA=;
	b=RGpF9Y+jlscOp1GQ4Io9ihDHuMZV+H5DRj485/jogLfNHqlzcCoKhqZmYUaYFSgl9kL8
	 7kTTGSKi/9RQ/8I/SZbphUNzOm1kDoPCLP3bYjiD4OUctGcabODWkodOZ059IkV+WB7xL
	 f/6RPB9hDnp9m1MbZLi9QMGcqxESvs0jOxpBQa5hI7P7OOcCM6MvbKGen6ASKe11yp3iu
	 fyXGbxzdQz1vycovi1SAcir60TOHIGCJNSMNyEzGI0GNFZKhTCQUFP6wO5Ow5HpFTCPIF
	 c0/u1r2WfBipeTEKoASdxy7mxfPxlynJZ0ixkCGV1nLwMgGrz3h7ZQmFEUl3KGGDiIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XTfNtZRi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8ACE606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:39:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8ACE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XTfNtZRi
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-5604077255bso7987601cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:39:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797435589; cv=none;
        d=google.com; s=arc-20260327;
        b=dm54k3get8k9UE+nazgCWoTHfBKYqv+33YiSTxDjV/AF/buksx+Uf3q6IlvnDKhrFh
         fPUcN5RaoF0p4PIxNqJQdOzlpTzNaeG7KO4RnP4ieNlQKimFnBtXrkGh42acaVuwSih1
         2gyI6nm9tOAxD5AABft73d2NFtGgi+I8A3B9sVRG9K/eWELgFpvDb5QhWIHPicxrq3C6
         o7yipoXgijRmgdU+sVuTuP1ZK22Zdg45+JevFNo+np8cN2y6Sc7+umBfK5nebKDs/fUy
         dHETbTumh0mgTs72C6l2JFRe+wnzB9Mgv+MxNC1RX2GP4VGp4VNrDPPLBUwgb5aQYCSy
         vWiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VBjhSwoOaoqCPSPKv8pZLXrwft4eQFoX6tEFxib/bgA=;
        fh=cxvFTxPOLN8tk8JSjrunqMuMYNAb0HyO/SjHt3qHwrs=;
        b=LkKWDcqrbE5MUoxhV8u8P34zxO0N0Zbz68xXMFXFEIdLd+4WsshQQXnCPbZhPjna7a
         GIiAsXRL2MPw+rnJ+fY6HazL61s8EMYih0ZoAh+HdwZgYirglOq6FWuo9ApSEdnec1sE
         7oGPCE6BTuw3jYRhrUxVSGhnwsUei3mE6LPICE6fDKbcXVZwQyyGnnvQB8ylVJwoGubK
         ZRDAEMuSc9f8gbBd3adL+0mxkkltrLL/p43B8Tck9CTYoWc55m3B/MeDLJsvBuV3Z/zY
         o+Qr1vrBzd+WJOpNY8T6dS4bg4wjREehmHTab2aqKuY11lWV02QIksGGZ3iv9SQDJQTg
         MmuQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797435589; x=1798040389; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VBjhSwoOaoqCPSPKv8pZLXrwft4eQFoX6tEFxib/bgA=;
        b=XTfNtZRitGsk2yEcDuxk5V2pyibdMV2WVoFmvF1tWTUSPeblkgNuDRIPd6R4JslCA3
         yHPcqCrPnLP/uVIchMd4IpvNRFt8o3Oie7b4f5GPctc3t4lV6DOX9ZV6ZehhuyZ1fWaR
         NXl89U56KgidMygaKYJ7z24/IoLtKVwTwzIHV8RYVhXResevnUjG1sb/MMsX2eoRhUtM
         9Jy+KrdBXs0b25v2WJwpxYEDNIPZw3cik+n92Uox00dqCdjq3/sADfposYj1/vc0j87x
         bill3YjeB8pGk+G5jqgFDjPE02aCTQLnckm0xDDYIRlFMWipgkfxxIuefLm2cmzOmOr3
         0ATg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435589; x=1798040389;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VBjhSwoOaoqCPSPKv8pZLXrwft4eQFoX6tEFxib/bgA=;
        b=y3B6/I1I37VptI0PjFZZLApOyrICgGx2/8XAFHVDdIwhzp23gMGZ1y2tdXC8351ueP
         EkdGm79fMKzWez+WcPRHokTx7X9xhXv8LRTWrauLRCd3Bvhz0BD58qFsOrN8/90WFUJZ
         juNz3LQlvJUCR21akIP3Q45wHfNWSIeShzjQF9cAbsBbxNI1mgyMZASow3VFVHusI0vU
         To8HWUxjzKqJicsHCguZtEH/uh1jTgpB2f8hcewWEfpmCChBwTV7FcqmMVNaLA5nAMca
         kcp7vpRIPROjQaN9D7jDSbewiEGa27hAiMK1DQ2f5y60v8Zys2PbOAwhvCfo2itkKJ/R
         cB9Q==
X-Forwarded-Encrypted: i=1; AL+hErFLohccstDYD3Xfuc0he7BaQ2c2svZ4IYLSpJKv1m6l3v6KLKg44QoE/q2Wk+ShiQfAmttBdUpzjtHiufU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEm+REGySWsuImj2H2ePw7eo9MaJK1QmTfwWHtqFJ6KlxGKDoG9
	kWgxaFXaqE0DN1rGfDjB0rUdQwjEaKNyi/UV82lMIpItJYq3QR1FsXcMfkPKO8ltUlF4JauXOKX
	Sr79Uak3XLnO/6kcYWPayz6nQ0Nkc+4o=
X-Gm-Gg: AZFdTZc6ojqPX+CKHzTdg6c9IbzFmMiTAVhZfaK50ViQdpMaXiXXtOpqNWBRI+gFfcg
	TTbBtPFqh95zj6CUyNLKcb+eR9/LDPFSD5sbzEDzYx91fD22vcIwQwx5QlJVKvNG4c2tY7t/O/A
	HoxsBXFhzjbcb6ww5dNShyfJXhbMT10Wgf+CvmNJWUTjPFvw2QWm2w99mJ1H9rwy9865AVEjTK6
	d87TIHqg1Hgg8BQknqqLM/u+XhXxlHS4cONrxuXoFcfaLDO4oz3UBiyrbfkTwKM8b2bh9mYzhyh
	9L6Tmp+aTgwrttbx+wHM5DmluxmO+GcABGoDoukwQ64coQHuxSTW4yDlrIGgfr9XNQ6w9W6N4oo
	FiSw5AgaZbgXULPL0YurA64jlmYBIjvEca0CsGOGH7m3uXBbZhqUxqG8Kvg8A8qJNHKM2HeWgiM
	c=
X-Received: by 2002:a05:622a:8c9:b0:560:4203:6aab with SMTP id
 d75a77b69052e-560420373abmr30296731cf.15.1797435588586; Wed, 16 Dec 2026
 07:39:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211100320.55882-1-trevor.wu@mediatek.com>
In-Reply-To: <20261211100320.55882-1-trevor.wu@mediatek.com>
From: Akari Tsuyukusa <akkun11.open@gmail.com>
Date: Thu, 17 Dec 2026 00:39:38 +0900
X-Gm-Features: Aa3M54q7HcmIQoXwfecjmM-p8WFUCLY2t2wnuDm9eUEzGF6aTmZwgruBp1pHysc
Message-ID: <CAKr_iV7VU=uwkZMZ5f9c=431DvgAd5yRMwSfpec3tqj44tEc4g@mail.gmail.com>
Subject: Re: [PATCH 00/15] ASoC: mediatek: add MT8901 audio support
To: Trevor Wu <trevor.wu@mediatek.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-kernel@vger.kernel.org, 
	linux-sound@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, Weiyi Hsieh <weiyi.hsieh@mediatek.com>, 
	David Cemin <dcemin@nvidia.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Trevor,

On Fri, Dec 11, 2026 at 7:03=E2=80=AFPM Trevor Wu <trevor.wu@mediatek.com> =
wrote:
>
> This series adds audio support for the MediaTek MT8901 SoC. The audio
> front end (AFE) is described by ACPI and its memory interfaces are
> connected to SoundWire links, so the series adds the AFE platform
> driver, a SoundWire DAI, and a machine driver for boards whose codecs
> are attached through SoundWire without a DSP.

This patch has been applied by Mark Brown [1],
but I have some questions for you.

1. Why were Sashiko's comments not addressed?

Sashiko's comments were useful. Some of them point out potential bugs,
while others suggested code quality improvements.
Have you reviewed them?

2. What about S32_LE?

NVIDIA reports that S32_LE causes severe distortion [2].
Have you tested it on your hardware?

3. What about jack playback routing?

NVIDIA reports that the current DP allocation breaks jack playback on
single-link systems [3].

Do you plan to send follow-up patches for these issues?

[1] https://lore.kernel.org/all/179735671902.5619.17136034217708297842.b4-t=
y@b4/
[2] https://github.com/NVIDIA/NV-Kernels/pull/567/changes/d6c46e9a934ea2356=
80dafa13ac0f132afe60ae0
[3] https://github.com/NVIDIA/NV-Kernels/pull/567/changes/94e6c7676f41c6e76=
025b9e0fb345ba807fb6853

Best regards,
Akari
