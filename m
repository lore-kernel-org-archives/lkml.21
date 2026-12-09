Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796848456;
	b=LOMOBZFw4yhAVOoGGCpuOl93/0Q/W97qljIHjcE3V1Ab0rLDdMAr6yNJwnSkFsTycPvQ
	 tAGy1oObL7wnQEZQV4PE1Ru6LufmUAguAg5hyCHdcYm+F3yifq3M3aLrsyquozS6b0hVW
	 89gZ7ApVQ8ERRPoTdCR4GP3uRiscyrCwHPLb+PFO2C55Ti1cmenprDTpMqSGPRV0dwhXE
	 YWrLST2jdoFXZ7/efO1laaWflt/98/pySwomYhBrDqvx3Cd/Ti5tR8fGIuFS6gduBfus1
	 G5nkEhnhDv6Jrq6VtnFBJ4x4I5QKIoR9512y3IN+kQmK+mzTsEe2JG+rta7x0fzWZvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nyDcZxfGVALUeEmW/tuHzzkj8WqqXoIBy4w/7DxShyk=;
	b=AMJUvzOB2mublr6ZSkpUy3sAGvmIDQCRxi6PNwTXYc5dTKhi8WIL5WWoZjvD3EfN3Gc6
	 TX5CQC9jxLgq2ugzmRse4KKUwrUFt6BU8BPHkEGrL/qJj9d8JlKy3n0MtG9jzRSuqYmwG
	 i56r8mulgFZ1XvdPirDvMTF9eklV/hQUljwb/AJmwbporgzgmPgaIsBRkioit3QhwbWMz
	 3dwHNk+SyOO5LjzHHEN2DL3yCEu3J0GK8xSYf3UEeUdGMNLEQ/bkuqXTXZkganlk0/kwh
	 Y5e++2TwPMwJj5syjXA4lvdkxarlAyN/G8bt+HYw5MCvqRuZqOip9MhjUasP519mNRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=HYrsiXDT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96BEF606A323
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 20:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96BEF606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=HYrsiXDT
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f04b676219so9596095ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 12:34:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796848455; cv=none;
        d=google.com; s=arc-20260327;
        b=WKo/e1Ir0fsDK7hvWnh/4XToC3ntO7RKnUA8vCHjoPT38H+CN+uvM++c1hl9vMSBD0
         60xpsNkKqd34b/Bcw00tFx8+h+oWopCvItlGVAhOTO0cdVYwEpjPn9DxHOyk3O5HK7ax
         2srAnchWZUvfQ2zGl8ezX4vzC8aQ2DUz/1tebfByocZudq7tY2SJ/K2rtouxiq3POZyA
         y887z+6fTUAO8RjPQ5emP3jBwNPz2bbDf/kqq39LsQZ1sBxsaXuw2NxT4l6SbOJsd6sZ
         nnGTsxcIzFtN0AdVuSgxD3F18kJXhbr8T9utCLefIg4jH1O1uHcAcl4P08dOJaAwk2WJ
         pC1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nyDcZxfGVALUeEmW/tuHzzkj8WqqXoIBy4w/7DxShyk=;
        fh=Or93tGN/5CSIfJqg+FojLS8mVWjURIU+Z0saJKVtyhs=;
        b=L0emtMd3DgRuvGGN8bGxcZpjyx/k18eclxTH0Nk+MIqa3TUKzWWM4fRkjl4VUqoAjP
         xx72ds9W6KntVAHyi+C7kMw2YyqdRA7BFva+ubxJf4SM0FsiZF2Z8LoEdG131BNU6xeb
         VxaqYikYGpVTGfc4LYxmyQ9VYPz4tVsaYCxh2RIpxmg6fU5e6/rdEJgDsPhgoBuy3YU6
         fZ1/NlZm/h6Z9VDc+pXWMhBKWvfGAjXjiRENBhw8K5lpBBzy/Puew+ywD4K5YIvfBo5X
         b+0UCmsenWFd4y9Vpv6Atzz5scAgE02zODQfMaCpr1Ik6EtMbqXk+/Kt4PkFoHChbWwT
         sG4g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796848455; x=1797453255; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nyDcZxfGVALUeEmW/tuHzzkj8WqqXoIBy4w/7DxShyk=;
        b=HYrsiXDT5PsmAcMVKyavBPrs9w8UHAsokqlHeD5LVRvZr66o2JQWD3VhRYLh7emBii
         dDiQX+LlDBqXlM3wOM/4oRinAtiiG1n1TUWDhgU4+BHSqqBtH51xRe+T7A1yxgiz2Tev
         GFF1BTJQtJyMFPvGPPy6BQT9CSJh1jLW9j3kWFtPVkZYwJ0DXCmgkayN5VFYMb/StRVG
         FJPk70tCrXJmc6v4wtVo3SxLlDDfvc5xgrsYO+c+JdvtwKnKo/w7OKzYUPfCH54owVGx
         VtmqqXPmCRvd1J5oEEGfhV8nNiVo9zkEZ1sncFFY+wfYyMXEU4j8TvnSsnIjoy3RwGgK
         oFfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848455; x=1797453255;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nyDcZxfGVALUeEmW/tuHzzkj8WqqXoIBy4w/7DxShyk=;
        b=zQLM8/pSA8MdeF643QAUrev5qIJ4zvUGAhGn1YBzs6mLoRoYhiY71EH5LquLFE3ZaR
         ue4KTXLc5L2jDXhjNKe8lyknp20xcLXc05Um6eb8bkMNTnQc3enkf6g4aKXrvq1kGy0f
         8FJw6ClGUZ1ogptnPxcdjEpXE7NPCdYpc7gkFcUlCLiQ/4P0o/RYnk0ozwxyQ/ToRi5g
         p4Q29Mhfnp8HoQ0KSPMjTevzEttCW25REGwEdFnMv8HsKOgJUJweRmb7yWdThUMyNkHj
         CkAva2QqT4cd/EGaexs+d/gDzg8ejHOHdPjl+Cb90lEytPv5+fSWEB8ULR2pP4QL7B+1
         xWjw==
X-Forwarded-Encrypted: i=1; AL+hErGCEG8DaOB9NcVc6MacFCwoLq4eUbD2r3nZNRP1Dvs6Gg2bXoNNwGj5aroEM8CL521aG7WFkaYBTBnMHvM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFw4hAHKUx9w2WEWxMM9sk+xXzEI8Z2zzpB9TI3kAoHJXM2tKFB
	Aq1U1i7mJ6iLFlXDoowzDR8PVfkjyPK6BWEXVQc7qSsj2tOj03gfyrEaI/z81SkD1533+Y3b8Gs
	R8i/rXuBvVJgwRCu8PXmrYEg5Joyv4WYzzP0KCbDnGTSK6OPrflK7ug==
X-Gm-Gg: AZFdTZfpgbLZwzWMk6J5h5piaTBJNdNiyJQ8L/g9LLjojAaTu/QgY+ltfw48493Z7UE
	+mjte6PEopV8yrXNXCzh/c16mcbHAVXS2Rtd+xT6C+SxwtJd1e5hE9f1+RtgQFMIutQ8V1QCPmW
	uyGOc1wcKZXfoSKsZfZEoRb5yRD+HlHFtZ9p+q0Dx1iWluoPa5/aiwiFTnC04+A9BvRRsYf8T12
	tuG+rVDW/J0FI8r+MweJ4FZE/hp3vFh0aHw4E4FNrQMz7QM6ITHs1tJY34U5mqf2VLTxT0MBxj8
	r29fkO6bat82PYkXgFyZuKx7D8REm83JVp5GgTDacD6NRpAWprpHExHKBo3HPX6p6auTlC9Qdgy
	ENK5d9CxDgDuYKSy0UqaS1FA90jkBAaE4UlXuvFSfjGuJNE5/Yot4LlAknS0aLOLb0cLVJR5EsJ
	e3HJ6MYb1RgDSwbQ==
X-Received: by 2002:a17:903:3c2e:b0:2e9:3dd2:a90c with SMTP id
 d9443c01a7336-2f42c559738mr37434825ad.20.1796848454912; Wed, 09 Dec 2026
 12:34:14 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261023171508.3460300-1-acrate@waldn.net> <20261029151432.27642-1-acrate@waldn.net>
In-Reply-To: <20261029151432.27642-1-acrate@waldn.net>
From: Paul Moore <paul@paul-moore.com>
Date: Wed, 9 Dec 2026 15:34:02 -0500
X-Gm-Features: Aa3M54ogR_FM9BkrIBFQAhiqB2eH6j5hw0c1pFD86PTFmGHXSL-1K9wYQySinlc
Message-ID: <CAHC9VhSgTqS64i4s32Na3UnOXt7SKRM6xgBiOMLWgW6Q83qY2A@mail.gmail.com>
Subject: Re: [RFC PATCH v2] loadpin: allow untoggleable enforcement on
 filesystems which don't appear to be read-only
To: Amelia Crate <acrate@waldn.net>
Cc: Kees Cook <kees@kernel.org>, linux-security-module@vger.kernel.org, 
	James Morris <jmorris@namei.org>, "Serge E . Hallyn" <serge@hallyn.com>, Jonathan Corbet <corbet@lwn.net>, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Oct 29, 2026 at 11:14=E2=80=AFAM Amelia Crate <acrate@waldn.net> wr=
ote:
>
> Some filesystems, such as composefs created from layers which are entirel=
y
> read-only, can't be easily detected as a read-only file system. In additi=
on to
> filesystems which are read-only without having a backing read-only block =
device
> I believe this is also useful for cases where immutability of the filesys=
tem is
> enforced by the hypervisor or the host, such as 9p shares or virtiofs.
>
> It is still desirable to enforce LoadPin and disallow toggling enforcemen=
t in these cases.
> This patch gives system administrators a way to disallow toggling LoadPin=
 enforcement even
> when the immutability of a filesystem is unclear.
>
> Signed-off-by: Amelia Crate <acrate@waldn.net>
> Assisted-by: Codex:gpt-6
> ---
> Changes in v2:
> - Move new kernel parameters to LoadPin.rst
>   This is where the existing kernel parameters already were, if its prefe=
rred to move everything
>   to kernel-parameters.txt I can do that instead.
> - Make loadpin.force_enforce select loadpin.enforce
>   These are the semantics suggested by Sashiko, I considered this origina=
lly but wasn't sure which design
>   would be preferred.
>
> v1: https://lore.kernel.org/linux-security-module/20261023171508.3460300-=
1-acrate@waldn.net/
>
>  Documentation/admin-guide/LSM/LoadPin.rst |  8 +++++++-
>  security/loadpin/loadpin.c                | 22 +++++++++++++++++++++-
>  2 files changed, 28 insertions(+), 2 deletions(-)

Since one has to modify the kernel's command line to do this, why not
just disable the Loadpin LSM for that boot using the existing "lsm=3D"
kernel command line parameter?

--=20
paul-moore.com
