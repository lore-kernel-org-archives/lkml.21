Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796964337;
	b=FzgOW5eBfgK38SfsZbNvhNo5eLdcQ9aXyNsRvmVZUSrLI5g+ppWN8sk1ocCHgTjvN3xu
	 9HBMg+DRI8LzM2DIakCvMgRcnHIKeRKjqDLfH0nl8wRrDfcN4bZ168CRF7rg5pi+aNfen
	 I74D8PiAB35vZ6rvUsf3rCkrUlwsG8lv1GhDuAfAbhiM+7xwMoYSkrw31jfKwqiHtseJ/
	 QiUEP8mtDSUCNmHHXkU4T5v8vSrRF3gjASaoiFBTZIiW6Xxb0e1kPnyD0jpGhE7H0KR2/
	 522UWmiGxyx0vVZsdKjrwXDPQYVHLQTvcaiuf330d5a7+xHy2Po/s3TXR4y+RaTqu6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796964337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+Rmxynr+VlcEuYqJg7gs4nXERTEtYuevC5DYBg/wLYw=;
	b=TGZUgk1kT6hXxqyF4pgb7rq2aRfSnlFKKaavHO0wnEX673b3Dba6sNMODetl9MivITPp
	 t8v3SKwbjBSDQVsIwtb7cyUqqMV5IRK6HYaJb2xQt271J/b3WPA42gEYsfsLi7y2g8PPG
	 O1Gi8/ztkayYSSQj5EtnK8/sJfNWpcjJ/kruQMb8/8wxl/XCO3RXamn3yks+fMfkJ897q
	 HyWu4y158YzMjELE7hcmTSHuO4OqgWML9R9r2KZzuv/KNOO0do7gKdDiY/j40nWSbYjWd
	 zO5KJe091Sa1hE2aXoEMCxpXmgyKFIVcNqWkqCZ+w9gPbC2KzstcX5MQ0XKTOztUWWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iTbXRkvG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C835B606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:45:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C835B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iTbXRkvG
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-93f20b304c0so24591785a.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:45:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796964336; cv=none;
        d=google.com; s=arc-20260327;
        b=LT75TdYK4t1SJkdjLv9qnp3Hw9hl2e2I6JNojXdELVr1DoPTNkdXPJz0mUano+ZdBV
         gibvKiMiUiiFhkSsw52G8PWh17LmA+R/oxZM9pjgC+WhWH+POYkLclr9+/AcWUaoUA+e
         qmo/cAvZwZwmSEar9UptTtW44DOO7iFf9i179q1m7UDDh/34LBd3kEOSUilmyOMwvT3u
         Sxa9FiFgxzNYoWGNiFQoXOuJvq4gruNNUBjC3IEn+dsUbxUZkjYLkNHm3PHOfQFGWuzE
         fAiWi7HdCihU6L+9vqzSh0ioMVkIOLqdft2SzzM3psQtm63lBWUgQn3QMQqsA7Htc612
         r4qA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+Rmxynr+VlcEuYqJg7gs4nXERTEtYuevC5DYBg/wLYw=;
        fh=cHQ/Vpb1vhUw2CS4obmMEQO+9kpDgsKKFydfjp/tmIQ=;
        b=cQlPs2EpqGgxe+GUKfhriZdarZAJn8lxyQq6Uuf/POc4Nud5CrPPx8KWjaVdZWVqVR
         Gvzus04kPOlYWT2WXY/vd/LE82LppnqDpCKPe88qa3inrQ1pLoEu9qT01rIj1dlnM2vD
         elfkBpwOOkAYiOL+07vvzHxAkW5cT6v8y/0vvQSM+fAyacYbmuJoWnJbIZbv9r3Ik7Py
         jagc9SwT+rWwiJjFhXWTTtk73wF8s/PNGCVlRQQHSb7kMFUlnUXAnAjmmTwDYOtpl9D2
         OyLpurk1q+N8wEZ5uT7TFGUzgyvA8tfWillDPKPNONgv7pRzDgBaI9piqaYe8tEM7/87
         wgfA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796964336; x=1797569136; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+Rmxynr+VlcEuYqJg7gs4nXERTEtYuevC5DYBg/wLYw=;
        b=iTbXRkvGlQM0nBF+b9Gy/a+6AOcfPDKGQ4kNb3YZrHXAkbU74oPDvlQdLm7rv5BKlX
         MdocDOC+pp1XIOIlYWBOvz2/LJ1KXun8vhmuYD+j5ppXnuy12Ei+GfKW5vix/wIHysqN
         XlqmHmthGA98fqkE3ZSJGPJtrQhRJXLt/5PtvSAkCNIauZDcv+2KZDycRSrHUQZcixwE
         3UJig/0+dTXLAH1+TIDvyVzSzN5+tvRyYXHuL6Jx6X8tO+JtLWgWv4xCYAOADQZwiRMH
         ++S0FtXPGB95YCtUaSUWhC2imU8gp9dzDIepuRKK2oTqqrQDbbxtADac+SmRWVJCq4cu
         D50Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796964336; x=1797569136;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Rmxynr+VlcEuYqJg7gs4nXERTEtYuevC5DYBg/wLYw=;
        b=pxI3aWX8R/2F470so3IGMRQnDLVAky8AcgfwDEsF3IocH1n1PmMKQRR3akOrLYiGPj
         T4v4coELVqswZhACwrFiAo/KczxXE2wtMLsAa4NXtr9PZknfe+QjTyCrKHI2IwL6sF8A
         C6OySNifsumnrpYTLun8oF2lvIjt8Wq7MusLmIf7sTQ5mdx55mrOXGCnwMS5gEOa4/YL
         VwPcxmHNNqS5yBq1aTm8kdOUC5dPV1Cem0IOpu30E9/pJrunrspYCX9TtiDhQk59GzkK
         eSIFAyt15RJ6YVvywJibY7DMuZ2qHVvrkrHlSYFxj1rfgKxxkSPyVPwfcGd4F1W4SGaR
         XSDQ==
X-Forwarded-Encrypted: i=1; AL+hErGVdHIQLbAZOa5DR3uA5835Z8qqyYOsoGCY6zwQ0+xnJAtuQP56MsAtPh02WfbMVSHqpBUs+QgC7ycGK4Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+/R5QQiAtS4nU/IBiIAPIddyjPRcB8GSBNIF+f5an7kXwC7av
	blvMAuL+tTfZNbmXj4DHoXuGKdeABSASUaYJQJx5/do3Qh4HoeHvUX4HoJsAyVkYrnopHRE6fUS
	IhjBnxq7mnAWAtAmkG7DkRlSUfEtH230=
X-Gm-Gg: AZFdTZcann5wS2z15oc5G8HxGC0uj1vUEBbVWqqMn4de8/VsPWgbp29XXanRbRMZI30
	Nfchlzh1AfdCxMCMlcivg7PoZh/eYgH+8R+zQzvua3pfMLBVy66IcwDnv2ymU7TmV8eH1zSAg9T
	YYh+FXI9ydSSv+yIQzR+YnTbrCkbKj7PRO+9hVDfk9yPi/P+IodU04uDZ81szHPD0Y0yeMeLHcX
	btWRyTFhqJEpJPeRNC+13V388yiqLUvhSbmJEPMc6FPrPQA/n4OIjyTPq7tmBxi4aoLvxa08FGj
	83IVT59Zl7NjVc1nn5j3n1a2s4zKiQVOINfJU5gaX43M7gKOTyVU+TkyAcf5ggJ3xf0PpftWKdL
	RSTWKKMu9xtN1I7YrWMHySJvBlaU5TvKQ4jE+UHYD3laoR/0/lT3TKa0O8vc56kFaqmKL5lcrbg
	vRUK2eFU4k97fBfhKHg4dXIA==
X-Received: by 2002:a05:620a:2941:b0:949:7920:9d09 with SMTP id
 af79cd13be357-94ae6ce4e07mr205663285a.35.1796964335614; Thu, 10 Dec 2026
 20:45:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261016160700.3831336-1-sashal@kernel.org> <20261016160700.3831336-7-sashal@kernel.org>
 <vaif4BJtRCizzGlGyucUTw@nvidia.com>
In-Reply-To: <vaif4BJtRCizzGlGyucUTw@nvidia.com>
From: Dave Airlie <airlied@gmail.com>
Date: Fri, 11 Dec 2026 14:45:22 +1000
X-Gm-Features: Aa3M54qPbfs_gokrQ6DKYEa9gXdnopLHe6erhK9t1w0x9X5JPyDzKLdNQF0m2-A
Message-ID: <CAPM=9tyo+bQ=-2M1CnvDTwutKG3vZiqXypSLUdsVfm4Bg7FwkQ@mail.gmail.com>
Subject: Re: [PATCH v2 6/6] drm/nouveau/tegra: Keep the fuse clock enabled
 while the GPU is powered
To: Mikko Perttunen <mperttunen@nvidia.com>
Cc: Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, Sasha Levin <sashal@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, Aaron Kling <webgeek1234@gmail.com>, 
	Diogo Ivo <diogo.ivo@bootlin.com>, Svyatoslav Ryhel <clamor95@gmail.com>, 
	Dmitry Osipenko <dmitry.osipenko@collabora.com>, Simona Vetter <simona@ffwll.ch>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org, 
	nouveau@lists.freedesktop.org, devicetree@vger.kernel.org, 
	linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, 26 Nov 2026 at 17:09, Mikko Perttunen <mperttunen@nvidia.com> wrote=
:
>
> On Saturday, October 17, 2026 1:06=E2=80=AFAM Sasha Levin wrote:
> > Since the GPU on the Jetson TX1 was enabled in commit d1b725476104
> > ("arm64: tegra: p2180: Explicitly enable GPU"), nouveau often fails to
> > bring up the GM20B. Either BOOT_0 reads back garbage ("unknown chipset
> > (5ffefa47)"), or PRI reads of the GPC PLL time out ("MMIO read of
> > 00000000 FAULT at 137000 [ TIMEOUT ]"), or the first register reads in
> > nvkm_device_ctor() stall until an asynchronous SError. How often depend=
s
> > on the board; one board fails on every boot.
> >
> > nouveau powers the GPU up with the fuse clock gated: since commit
> > 24a15252ff04 ("soc/tegra: fuse: Add runtime PM support"), the Tegra fus=
e
> > driver only enables that clock around its own fuse reads. NVIDIA's
> > downstream nvgpu driver enables the fuse clock along with the other GPU
> > clocks whenever the GPU is powered. Do the same: take an optional "fuse=
"
> > clock and keep it enabled from before the GPU rail is turned on until
> > after it is turned off. The clock is optional so that device trees that
> > lack it keep working as before.
> >
> > Tested on eight Jetson TX1 devkits, on mainline and on v6.18. Without
> > this patch, the GPU failed to come up in 27 of 109 boots; with it, in 1=
1
> > of 291, none of them with a garbage BOOT_0. On the board that failed on
> > every boot, 38 of 40 boots now succeed. The remaining failures are
> > mostly a register read that stalls until an SError; wherever the consol=
e
> > shows when, nouveau had already finished probing. Such stalls also occu=
r
> > without this patch and are a separate problem. The Jetson Nano, which
> > shares the Tegra210 GPU node, still works (24 of 24 boots).
> >
> > Fixes: d1b725476104 ("arm64: tegra: p2180: Explicitly enable GPU")
> > Assisted-by: LLM
> > Signed-off-by: Sasha Levin <sashal@kernel.org>

Since the later tegra enablement seems to depend on this, is there a
plan to land it

Acked-by: Dave Airlie <airlied@redhat.com> for the nouveau bit if needed.

Dave.
