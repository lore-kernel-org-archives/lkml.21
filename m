Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797676174;
	b=kOo/Cz6+jWnYwTRfQDk9RsAqhoOj1dIabGjhL0aPfYPMwgu30pc6oP1ZM004uSq5VLvP
	 Txc88vuBY2EJAPmYNIMS0zBIuDSm+vhWOfsMux1ZnvCgdwU8xQtH0KpMlR0uJJihUhREJ
	 sE3+LxDTBsbedpNZMboi7c6XBJEnPozdFtjLRt5dtKnGycgXZZ8l0mdWHmSeZaDGm5Qcc
	 8qD+jTyPYFLeGdBThfeigCWYMd3cMfw67YNFe7Y4Mvtxv0qkamOFAMk5GKYaXCHDX9KDq
	 zVmlmOc+DUuwMnn61Uo1/BM1s/RXucxb0cGyDjei0nu3SK7UkrrWGiBtnRikB8kCopQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mD1jpAe1jd5B1U6cTXfnTJMP9gRLTuKT/Jr+VfppIgk=;
	b=R5ibXmZZFVmm/V+z7zL2l3v0CIJHECBDLq2zJNhWzZDByCbSHtNfdx2GXetU9NtVkFfJ
	 IP3rpynQV/7IWYhvrxME4oQjaBsU35EVb3UxE9HFtc1CUmk6mTKkCA+UkpR7RCPGSNXIo
	 WIqB5Ph+rX9STp9+DJHRYw8h+8TeNuyYrfRLmHWuWJvFJ/fpFwOroc20DQbco4MstLFWz
	 9Xsfh4on7VkTTJ4Go+MFKCAFaZh4SkT+B+q8kIkKNTOoGKSB+SOmeMJ02/CHGdjCdno5N
	 WqDmgrqFfHNg1MS96EwnEcYd0y9+EStYr/LsZ8lQDGJv/hOIkbQf1QiLKE46SQusFfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ua3Aiuzr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48E12606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 10:29:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48E12606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ua3Aiuzr
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1b8d16c31so1316947a12.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:29:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797676173; cv=none;
        d=google.com; s=arc-20260327;
        b=VkfYM+7YJpRXoEiI6SX93QCa9mj/MvXvI2ZoPd4np+6RtHnP18qyzT1S8r8DE3M9vf
         bt/HUuQJ9KSSTrlpVdjYFh181tpkHl8oebZC1LYF+A1lBQI1dPRrRewFZEXxuLXuprfB
         zGEkej0qXbi7gIykhH5syMfO0Hlucfr7ZB9gju5Hv1j+vn8B8P003qX4o80oD20Mg+RJ
         /6YCVwjV/SZNXQg5sJ2sctBwTAl4MKsiw+rUGpyPSBrFvp6v6YXGAXwjPsP5DthzHZ1m
         CRLrNtMFnuvPUmyiYGvrWgkdICNj4VnWOvMOCVcDOYqca8X6BcCjuIkzPkUH/ewcJgO6
         dagQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mD1jpAe1jd5B1U6cTXfnTJMP9gRLTuKT/Jr+VfppIgk=;
        fh=MUk/aBUe+aJgnXc9lmAY07tFr8gbMcHnUdrLvfh6ZQ8=;
        b=dxXqiwMhhC4tE3yIZN3Ks7y/RbEw9qIkwmEzFrT2hYEzMCXbdcjvOL0ixGJx5naHaI
         4qFL0PB85V+o+6yjppFjdwP6LWkQNmuA3Jbb/aQnfrjjuaiS7EvuE/BBB289KO4UllUN
         PftRgqgbgS5cVM68e6tOK0eeoU4jmBolNiEQZQku0RIpqv9zQmB/BUPViTW9Y4MEmKya
         fw2FMvlHL5r5R+Ea83ik5S+FGp/IEEDjPtTkpZAo+DCQNOEdWMBG2pn4ma33k6UDjOnt
         WfnyKZlRgqu3jaWeuzlbxnw/NatKoivi6hzUoQ5yQpZ3nm47ZZub5WBhfQjXGA+PGiQ4
         OiUQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797676173; x=1798280973; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mD1jpAe1jd5B1U6cTXfnTJMP9gRLTuKT/Jr+VfppIgk=;
        b=Ua3AiuzrlEf6+4BHmn33gNMaT69a3a0R/d81AHEjO0S/uiT/3RMUN9+Htvl+0ijvW6
         23FLkO6SKmBlldq5BPevetXp2sgQLMyOyasU/u+c1WUaeOivBxaH82Jkuy4mYfVBrXur
         cRXzTJ6/Hbh0UdSbZTCiv++/VWY/MWsCp2VxHs19muhg8wuv5C0kzIMAEFdRWsPs5ck7
         tkkODdhZpdWNe7YwM9DFbtZNdmfIgtfTq06wiCUzWeX3Wo6o7uZ5vaMOWdvITHb8ET47
         99WaHq+l2xU8hMFhrYyVUDyOtREykZIQCj8lf13Enw94GToNJgCloePhpgUwEyeQSgK+
         njbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797676173; x=1798280973;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mD1jpAe1jd5B1U6cTXfnTJMP9gRLTuKT/Jr+VfppIgk=;
        b=evnyBc1ygKI2b/D3l4NcjTllaEeGjp85T2o9GtbgehuNapmuHzL49vu0Z5Y4fvzO8a
         GTbJh0zLgTV/DPn0MOsD8x0OWrWhGgjHmGWMJxadQ2wrEbCAOCGQCO27R+4hc7bRVVhD
         UGuOkJqkXhIK8kDtyEfeUi+LK4WR8v/5t4HIlZxXGWZboj51yt9EebLq59C9VjdnbSup
         D3VUVP1fatpq8GpGC3bzS9OmDArWQRIwpHTG8tM5JWBUixmkeYZT/Zasfd1D7yQnuPn6
         Dtm9XNd/+vdh7hE0LEKk48XJdPqLNBh0S0Vm6bVDLSxqNKCYhNsWWO39o5lzoEm/qjOx
         vvyA==
X-Forwarded-Encrypted: i=1; AL+hErHT5mZyt5fRqegmBqKnlRAhukaa6uzUza5x5vHC7nM4ByhrBZ1FwvFQiGfeDQnrBAr3jBT1wA2tFSK1yjo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgaYmG8mx2xmzMeakKUTPFLUPl/ykaHlduVxi0LtEPDn1YcqFK
	BPgohK7GqE5kYFFq0ydM0hR6wz54L6BognatFyEMRM+o06fAvXmt94wEHKiyYh5exiA8lQ11GN/
	PuCINaXEPeJEYYLo6fMvqOEo8oIc3bIE=
X-Gm-Gg: AZFdTZcpybqRllRKz7n9jMIkHwLMjQkeU03yQw10ZV3Pfdg6hINBzPVcx/eO25p1JIt
	6nc3a8IEpqwtc1Z/tAj1YKwkvcDx0l6lyypGrtoZyVtM5QI/os+Kt6BsuQhLX7ujInYxK/m7lhB
	8DRVUq0xIODiGklypsCvonLOAfGOi6GHxeiMKNeKtoTRhkBFTydr2PSpLCTbXuKJOZYQ74kwnS9
	UYlGReMUvEN/x6GedcXF5y3XkOHSdBONdYAOuXi4X689qdCQxgf0bLOSivLnEWpJEu9mxAwSZbr
	dtKzK/Z3KlOOf2hw4QF6zTaCr77noOEEZSCxn94lqUQTol0F1ykC1A97FS4G0dRaOR+J9nQQiRg
	mO58Zh6T1vNFZVmK6e4qeyPSJ5qh66lTPp/9crBffdj9xi2wwDx3i6ahww0C0O3+nhV3VGtBspL
	MKeEju/zU/ztHup59a38o5nVPqPLvmMToo+v+/Bv9a/jZ3nZnEotoS3lTe+5VK4wfEZqFT57UUX
	w==
X-Received: by 2002:a05:6a21:e097:b0:3e2:9187:4679 with SMTP id
 adf61e73a8af0-42cb748d869mr1282296637.53.1797676173263; Sat, 19 Dec 2026
 02:29:33 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216102159.1434-1-kazuruuni@gmail.com> <CAL_Jsq+3MBrU14r+Zr1XvvqHc_0nSR-+sAPWCQ0q-7xree9L2w@mail.gmail.com>
In-Reply-To: <CAL_Jsq+3MBrU14r+Zr1XvvqHc_0nSR-+sAPWCQ0q-7xree9L2w@mail.gmail.com>
From: Seke Kazuru <kazuruuni@gmail.com>
Date: Sat, 19 Dec 2026 12:28:57 +0200
X-Gm-Features: Aa3M54pAY61HigwpMaPzlyTs49CNynu-t6nJfulZxa4Oq83logubArKo4gkt3KA
Message-ID: <CAJATrkyeXgE3Ghqv381xzv-Sj846pB9eet=b7YF_m0eyB0Pf9A@mail.gmail.com>
Subject: Re: [PATCH] kho: restore the linux,kho-scratch device tree property name
To: Rob Herring <robh@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
	Alexander Graf <graf@amazon.com>, Chen Pei <cp0613@linux.alibaba.com>, kexec@lists.infradead.org, 
	linux-mm@kvack.org, devicetree@vger.kernel.org, 
	linux-riscv@lists.infradead.org, regressions@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Rob,

Thanks for the reply.

No. I do not know of production users, and I missed that part of the
review. Could you point me to it?

What I would still raise is that the failure is silent. The new kernel
finds linux,kho-fdt, does not find the range, and returns from
early_init_dt_check_kho() with no message, so the preserved state is
gone and nothing in the log says why. When the KHO compatible strings
differ, KHO does say so ("handover FDT ... is incompatible") and
disables revival.

If compatibility is not wanted, would a v2 that keeps the new name and
only adds a pr_warn() for linux,kho-fdt without linux,kho-bootmem be
acceptable?

Thanks,
Seke

On Thu, Dec 17, 2026 at 5:02=E2=80=AFPM Rob Herring <robh@kernel.org> wrote=
:
>
> On Wed, Dec 16, 2026 at 4:22=E2=80=AFAM Seke Kazuru <kazuruuni@gmail.com>=
 wrote:
> >
> > Commit 8ebd2eb87f50 ("kho: rename KHO scratch to KHO bootmem") also
> > renamed the /chosen property that carries the KHO boot memory range,
> > from "linux,kho-scratch" to "linux,kho-bootmem". The writer
> > (drivers/of/kexec.c) and the reader (drivers/of/fdt.c) were changed
> > together, so a kernel only finds the range when the previous kernel
> > uses the same name.
> >
> > The property is part of the handover between two different kernels.
> > A v7.3 kernel writes "linux,kho-scratch". v7.4-rc7 looks only for
> > "linux,kho-bootmem", does not find it, and early_init_dt_check_kho()
> > returns without calling kho_populate(). The new kernel then boots as
> > if from a cold boot, and the preserved state is lost without a
> > message. A kexec from v7.4-rc7 back to v7.3 fails in the same way.
> > The KHO and LUO compatible strings are equal in both kernels, so
> > nothing refuses the pair. x86 is not affected, since it passes the
> > range in setup_data.
> >
> > The /chosen binding in dt-schema documents "linux,kho-scratch", and
> > no released kernel writes "linux,kho-bootmem". Restore the old name in
> > both places, with a comment so that the name is not changed again. The
> > rest of the rename stays.
> >
> > Tested on QEMU arm64 (virt) with the liveupdate selftest
> > luo_kexec_simple: with this patch the preserved session is retrieved
> > after a kexec from v7.3.8 into v7.4-rc7 and back; without it, neither
> > direction retrieves it.
> >
> > The fault was found with a cross-version live update test harness
> > written for an ongoing study. The harness, this patch and its
> > changelog were prepared with an AI coding assistant (Claude Code,
> > Anthropic) and reviewed by the submitter.
>
> The incompatibility was discussed during review of the rename and it
> was a conscious decision that compatibility was not needed. Are you
> saying that was wrong and there's real users in production?
>
> Rob
