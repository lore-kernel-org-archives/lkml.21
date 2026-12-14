Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797272473;
	b=Z+yLFDwIpe8MqPseCKO8gbOjvw7i70pIXycSNB3iosi/2F7ncvq1DgkwKTkMCGNZs+Zu
	 ye7JKqTczuZU8JkDDiUNRhdvrJcDIiPZ5KpWXH/ePJts/1Aa3twvUAcv+S4GyijPRnRm6
	 sBQcxwtsgGqnLk+KCQjYAyksS9yQXp1++OxT8lNH6cafsq/cJsLstu9fw0umT270qqhU/
	 +s90AxfcOZaZbzFjMyirlxk84Px3UOp7LQsau3C1TcYlw8aptk8RIYnfVmlC3yxXbyQp8
	 cr4IKFXsMg8qRnLet+i9pmiUdqfnXIECdNB51nDa9n7muq9p3rqBTLKNhthuDCbClAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EL9hTZokvKfAW0olGxUU3zgzE+y8dwRdHznc6P1aZZQ=;
	b=n6nMTiEsZLkGsXtQLwZe4xGczkZNmnE/u2x0BMeyZGd0V8CZcUahd1JtpQicaajWXT9x
	 ZaFDsrFdOGjJbCHrawnUfcEHel0b3cM6+RRFzIHk8nK3uCk0Y1NtfBvXkYnYugMVMy5/y
	 rDSDLcVMN/jKGZYECS+WcLbNHwHHvgn++M6n6UvmF7Tk7QJGGGWmb/5PtvuX743Piyvrs
	 /KkTwkppaWM1HjPKl1A8y3pObBW0sJZR4xHgodKVyD9oc1YzSuW8lYvMqsXE3iOW9lPy8
	 hDzYTDoaXXswIS/qrCWBMjIJkqM+3q6szaN+2pxrSpp7TQ+a/wv7P/NYUMy850dnlTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hUGKAv+7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C27E606A688
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:21:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C27E606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hUGKAv+7
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b7a47e4595so629307b3.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:21:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797272472; cv=none;
        d=google.com; s=arc-20260327;
        b=Qgiva2vqediz0cnU5BICDxYL+Ha1FFkmCyoe3Ex7m2IOXoRED2ri0VQs/AC8AkArqI
         NbNTdSYXfbfOEhzH9LmrEa3igaBcYyu5aHAhz1n7zXBStoZyugPYXBzMkebRuyJzjEgM
         gNtI+/+R6R2noOxsCOV01MbYoA1E/ALZM/SbSjgy2vSAlPexwmaBI9dcer9XGlXyvNZk
         P6tMACBpcLLCxDsZ7ItO6a7cxH+vY9r7U1lx22BM0ONA65P4XzgvW5LVpUBCGO9+SpFY
         3G4n9NBg1zV2INsile2UFjBoz5FIJzJHSLF78CNUxl857LgUTnAXL426uzoj0pBGmTGi
         XygQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EL9hTZokvKfAW0olGxUU3zgzE+y8dwRdHznc6P1aZZQ=;
        fh=72CSJteBGm5GfxiT2v0rEnUXb2MGcH3PjwaBNsTazPk=;
        b=DhvaBqs2A1xtxnFX3foY0IdMj8LyXaGJsBaUuymn9ZOg1BUHyNoy/CLQ8zfhacT7h1
         OuxHgJAC/QF9EwkLF+6qqSoiW8vFLyov8aLiQ6qGR/fd3d1c7X2r4cauS/1qxDedBG78
         EJ5f7QqeZabZoJlhW0s3w5yPl/Kyj+kFrJzKYS+qerEAE9q/0L134zgbsXp2ih87LL01
         2q3mdOPdTGtYXYdcMbzX8iV5iaHcY7CDfq4+YctSt5J9TfW2dpr3W3u0dZcsozRLTteM
         rlUljlpbTBt0qEMQkWJPwqAsAPThQMBa5np045BbMMs6uBLH9PT+QKZ6ekJ4OJEhsUJ+
         SLAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272472; x=1797877272; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EL9hTZokvKfAW0olGxUU3zgzE+y8dwRdHznc6P1aZZQ=;
        b=hUGKAv+71QpG2Ix78vhW1f4W/yX8EBzYGzfepO/wINwE0o4zk5f8EnU/ONU+ypGORK
         A4flDYDWneXDkNUfGy5G/yQzO6qqcKlS16zXC6Vax9A2PD/RgFBvqFBJrL0ukUbVSBMZ
         fQkmV+DCgdadKdT6rYwVeD+gTmRaJUdsTzkzEb3NPs2qu+UusJ/dRX76lGVtbDJoogtG
         y6Du4K0NZ8wU5b29J3D++YAUx0JYzSvB90L+6JtMn+DbC/GNltjpUW+uy+9sjljRY9N+
         CtUgXiSvbXxYYUQeZn4skvAjRTtETAxsVqOxhC8ty08zxllkXwo9CrzucXuzKWJ0iTbv
         fxww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272472; x=1797877272;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EL9hTZokvKfAW0olGxUU3zgzE+y8dwRdHznc6P1aZZQ=;
        b=eMKjs/R4nm3HwJyc04gBn+uHWL84otBZ6V3OXdLgKMODCLgpWEIjdrbi0PfXVj88hd
         t3XWCfKtIyPIugokHkWjmpDw/2FcXlHcXh68mpuau/2QSemHiFCiCve062oWYRPY+cFJ
         qcP2K12O0uRpRl5VPfLcm/f2c1bZ5enewxfUyiDI05aDt8i2ec+Wvqe61tUfSlrakdn7
         POFxxKfuaMK8D27siTdEgi90/bXhaV13dWcacioYdQ5lbXRdQvv4Vl3xOy9JRKIzZL+p
         CB6I3gH7JZvPBRqVptRGIkJW23NId+zbjNaWNvs/LL7yGku/6ceReC8VuX9oVj6kQlK7
         X3Ow==
X-Forwarded-Encrypted: i=1; AL+hErG8zR4HbzWoXBoqofaUPt+Fxh1NOCvgAgFE/GwLrpqvQYirHSanfej4WcpEOg9rfs3IPKlmhdk0eL6cKyM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCyOY9aZs9Vg1o543Y9kNSdEsAM3oAectRaFamN3gIMBpCPV4G
	HICcO1KaggWx/lrJNtuSa8vlE3N++pytj55OvwfxAPZAkkLwzLwZYwPpKcm2M43bev/Lm555LuG
	8VqhhDXDFBj6RQENb3ZGP5JsjuxdidjQ=
X-Gm-Gg: AZFdTZegQai6GYANtCWptEZRERj1dan0NlKl/V7QNNrLb6rBRLeJaZT15aJbd6A1yjP
	9WqYix5mAySKwoREjd7vglc2sBDL5aEmRP0ysOxhwP9LJbgwaSfqSNw5O9Djm3w9l48i5uKXTRP
	FGHR3r0O1IYI/2IbtH7wxpdRYE4b1O1oxhkc/yaaI5yFmk5kC3d7xawa9O/35x/GFZzR8FRU9p+
	4Rbys1aLJgjCvU+zXckLVDnVinAo6jTCUorEdcs06zkSx+96GsX3pPWivNjvFfWTfawdYHrFEk9
	T7XMbmDJSrLeA9Dyp5ybxDYOxlGxOJIW6PnC3Qr1NApTTxsPotFdSN4coV8T3Ha58JsSZKpPDaD
	trkJiIczb/RycL5Kzzv+oL/0bhnDxR4wrqD/9
X-Received: by 2002:a05:690c:4d04:b0:8b3:b779:fb2c with SMTP id
 00721157ae682-8b7a0c9ed72mr3590887b3.29.1797272471886; Mon, 14 Dec 2026
 10:21:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <52E424E0-407D-40B8-BEB7-B1EBBF504C55@posteo.de> <20261211230317.809355-1-lsobala1@gmail.com>
In-Reply-To: <20261211230317.809355-1-lsobala1@gmail.com>
From: =?UTF-8?Q?=C5=81ukasz_Sobala?= <lsobala1@gmail.com>
Date: Mon, 14 Dec 2026 19:20:44 +0100
X-Gm-Features: Aa3M54oUf-VU0oOq8C3CwTkHKrXtVolXjdh_K4L8Sd43sAmW8V_6dpeBwJbEiPk
Message-ID: <CAMmVqTFKC57F0bqvw8G6WmPAyU6m0j_MV3qgFV86XnWMB6MFtg@mail.gmail.com>
Subject: Re: [PATCH v4] iommu/vt-d: Disable superpages on Haswell when
 integrated graphics is enabled
To: Tobias Laas <tobias.laas@posteo.de>, Baolu Lu <baolu.lu@linux.dev>
Cc: Laurence Oberman <loberman@redhat.com>, linux-block@vger.kernel.org, 
	linux-ide@vger.kernel.org, iommu@lists.linux.dev, 
	linux-kernel@vger.kernel.org, sashiko-reviews@lists.linux.dev, 
	Johnathan Chan <johnathanc@novasilicon.dev>, =?UTF-8?B?xaBpbW9uIFBvc3DDrWNoYWw=?= <70sp@protonmail.com>, 
	Thorsten Leemhuis <regressions@leemhuis.info>, Bart Van Assche <bvanassche@acm.org>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>, 
	Damien Le Moal <dlemoal@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	David Woodhouse <dwmw2@infradead.org>, Will Deacon <will@kernel.org>, Niklas Cassel <cassel@kernel.org>, 
	Aigeus <info@aigeus.net>, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Subject: Re: [PATCH v4] iommu/vt-d: Disable superpages on Haswell when
integrated graphics is enabled

Hi Tobias, Baolu,

(This refers to Baolu's suggestion:
https://lore.kernel.org/all/c42933be-35b5-4621-9981-a32dcb544230@linux.inte=
l.com/
)

Since the early return is being reworked for v5, one more case could
go into it. Some Haswell CPUs have integrated graphics but VT-d fused
off (e.g. i7-4700MQ). There the quirk has no effect, but as far as I can
tell it would still log "Disabling IOMMU superpages". The same goes
for intel_iommu=3Doff.

iommu_detected is set before PCI enumeration, and only if there is a
DMAR table and remapping is enabled, so this might do:

if (!iommu_detected || !intel_iommu_superpage)
return;

This is from reading the code (with help from an AI assistant,
Claude); I haven't tested it on such a machine yet (but I can).
It is only cosmetic, so feel free to skip it.

Best,
=C5=81ukasz

On Sat, 12 Dec 2026 at 00:03, =C5=81ukasz Sobala <lsobala1@gmail.com> wrote=
:
>
> On Thu, 10 Dec 2026 08:00:14 +0000, Tobias Laas wrote:
> > Since booting with intel_iommu=3Don,sp_off avoids the problem, disable
> > superpages early during boot with a PCI class fixup when a Haswell
> > integrated graphics device is present
>
> Tested on a Lenovo G50-80 (Core i3-4030U, Haswell-ULT GT2 8086:0a16,
> Intel 8 Series AHCI 8086:9c03, Crucial MX500 SSD) with v7.4-rc6 plus
> this patch, booted without sp_off. This is the AHCI case I reported in
> https://lore.kernel.org/all/CAMmVqTEg=3DiT5-MqKZpr3iKepk3RZH2qAUQJjB6ihbu=
FLbxAJBQ@mail.gmail.com/
>
> The quirk triggers ("pci 0000:00:02.0: DMAR: Disabling IOMMU
> superpages"). There were no DMAR faults or ATA errors using the fio
> reproducer (30 s, 12 GiB read at 411 MiB/s, err=3D0) or with a 4 GB
> write in 4 MiB blocks (dd bs=3D4M conv=3Dfsync). Before, large writes on
> this machine caused fault reason 0x0c on 00:1f.2, ATA link resets and
> ext4 corruption.
>
> Tested-by: =C5=81ukasz Sobala <lsobala1@gmail.com>
>
> Best,
> =C5=81ukasz
