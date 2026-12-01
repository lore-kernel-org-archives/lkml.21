Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796143001;
	b=PySutlx+CoZZ55rap/WziVfELSgawTDh1hsirWQZerpotqNkUpbQqdWl5WSXwBrqu/i+
	 PtDXDLrzz2kAKuKZBFcndDlU5gYfVMut2N4Ki4SmZure+rZC8RZoqNlyaKEGLSOFyS2k3
	 lorD81sr1ptx6+AS7OLzF12TgbaY8IHD577Grw5mrLAV0lESQjM30YLJ/vzczsrUhnZz7
	 WdvmTvR9ZbXePTthh/QyZ1TDWo9wxbWdrwjhseSuPZsxjSB9/EF8LJz3wLCxP36ucCI/W
	 GfEsCGh7pQMEF2HE3cL94apyxnLmPMS7Fw/JLrDv20J5gA2bjw01igGdgHdFknsG5kA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5jD5AqPszLjg2X22l3cJWo5BGJx28lKMg0g44dn/5F4=;
	b=GU06pVIPecQgUmQKEtRjZMUh/3hQJNTMErWbewEwp/lgCk/aWQ7x7Ukui9sSzp18cff9
	 +ZM3/ussreAsyB1zAzDTXAZooGPyLWyyMdPoC4VbsYwXd+JvIPjZu4HNz71tFY2ksgzFJ
	 kzEnbjTa8MSv/Nlbe3cFicnP/gMhN0f4uv6JLXsw/9M8jhej0yFmDzmnWMMVHkEBM9drI
	 iGtSMzz7saTUZT1vFXWfh8udPWdkuakocyd8aIpXBvQsxY1S3agJJ1hN7JB5nluDp9m5T
	 QSHwZ/rZlt1Aod43SQ+Euuz0r8ThKabFSo5qHVxhwGRiEaUQ5QOYpEJPs+f+pxcaeNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hwbfzKid;
	arc=fail smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A2CF606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:36:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A2CF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hwbfzKid
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55df91cf1e0so569501cf.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:36:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796143000; cv=none;
        d=google.com; s=arc-20260327;
        b=TqW8Z+1fjZ3qOySdqxgokX5FdA6DhvxyUX4tBnYIjnQxh2FRzU+c/KpjSDGJidDob7
         htdU3QLuvgpK6PzQ9OgMNmgF9cJUxwwcqQiZz2+ACBbTBQBx1Te+Ki/qh7sNXDTg9rYX
         H58V5XhfPvn63f8sGNN9jeptdNbaRXFq8uNAqOhNiC3VA8kVd6JaX107w+0qX0apadpf
         0WQ11N9lpiCqjF9uKrk6yXiOLxp/OzVwaWibS2GhWmaz5vJaaDTEivQrzfierHdDCsiM
         qc80A/Dxs2d/gIdARfTsxwwXo9ajrvv2J/Idw1faqhyFBLIKju/+22GSVqk3Zf6rMuUP
         IurA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5jD5AqPszLjg2X22l3cJWo5BGJx28lKMg0g44dn/5F4=;
        fh=RIdTTeOIHAJnKSqwr3qXJWMA75FFzvGaidDgDfGfp6k=;
        b=fjxPZvPvkvmpMl/q/EWKhc3dLISzJSFjxfPly/v1VfwQjE6kBTUghvMGTemXSzH1KC
         3DL1c4KInrJdElj70pz48uqkVainCWYD5CcgKSmQnGcxklD8xJfTC7MaMpwkvt+CQFmg
         5vgXSQ/rLBrSUMkh4jM/CibbcSdZEkm48C76MQWV0aY5NN6KFcKRfWm1P/NjdPTJ0it/
         4BMNX0vR0PLkhP5gSvd9EvLLQkyeKAnZ6BvM1pGUINw2oZvrqq+an9O6BM4CbQhDaMvP
         Uvikwxf3D/Dsb9x/jZkTIANVg/DNqNOLhxSqNumgF2ynpW1iTjcfCPVtCfWYlm8Jo30l
         epig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796143000; x=1796747800; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5jD5AqPszLjg2X22l3cJWo5BGJx28lKMg0g44dn/5F4=;
        b=hwbfzKidSX36yJjFIOmTRUrZKysDdBDFhd70Qt3CuI/Rm4H0VJ7FQCOHqESVhAYPV8
         BE1SGnONpT2rBD97eyBJsK6VvlVTWYEoHVMyjECbo1CDUAtSNo7qV4EImlBEOg6rhhad
         DsGOEDw2iJY/LzFBpBUR2Mm6F309ZCqUtgokkJ4mWXSFfxwOZ6gBZRuy4CnzpuJuxbu0
         VP0bxSPc/sAKeW/FS3JsrGJg5XgPaz2AmTlk96nRJ4+2eQZAeH416JxqJVl3Yd5IUZgZ
         s6ic0EF5ZYyJt4BpvGc0P5WadiXQEfhcIPPV8LBam3VovrudzDwc++qn97mSQPvXg3s7
         Ekxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143000; x=1796747800;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5jD5AqPszLjg2X22l3cJWo5BGJx28lKMg0g44dn/5F4=;
        b=qDVW/09FcfNX9thWzNSu+/nhiJSXwxt9fESreNsyTKQgiWBTD1e6AQDgYyk8L0YM5U
         0ktUo3aocyKGEQYENrZ2Yf9HRwxr60pDPKh12WSgeMt1jlN2VW7bk3Nk1dOY9972zM26
         R4rxc5GiLdBe3oNrvenBQQyMvLEyP50CCbXxOraGQdjyCkd1uj4apI8F7LyDtzQ4NGdM
         cbl2zvVq61Q4zWt9+VXqVW1N6RAHwCSMRFMlX4slciNIAcdv40dJYdfIKbk6WFkV/HLN
         ZSycbQ95Zzq2kQ0uFehr4NLce4DblJSkd8xAA+HoSsrgxeacmzx+nC4wfxgfAkdGtuuA
         fSpQ==
X-Forwarded-Encrypted: i=1; AL+hErH2l7LW8GAoPGk2G4u/Y/HZI+o0yNr3d1k80mX62hygCICerkk1drZYtdPeRuY4h3NDLDJ3Uzso8kCd5ig=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ibeqL6roQhlTNfTwDWHFiAEjjqlOQotqirfUH5cJDCopDkBS3
	L8igoGjtm0BgvKQ6zZvZIrqeP3T1EzJrMvwy6OLsJ9Ap7jivDX5nmnPWj+mzx5g5hHV9DcyKrIl
	0mzQ/F5K1UA+cpExPHDl4xSQrL8PIExSkvi0ngL1f
X-Gm-Gg: AZFdTZfQ3gF+e/fat5MlkZHi9X44KABIguK0g/VQ/tIk3OTPZIh4bCoE7R1lc/kIBPV
	Xv+zNQPIIKdYqqhkFiYF56pFbBJhbqsr3iadXqgqCLw6xmm1uiLdmRJI68hEohfPtR2w3ZbTzfi
	hKoPt8RQdQhmPBFegmCG+LYlDl55lZmZXqa+Iob9mzP/sgTlph0X+A1G/Fq0/49YRP/goWbxZMY
	KUr1NbTDHujCu0c626VP+URDMciJ3WD1YX4GpvG/XancCBaJtNVUIGRkyPX6bo+v4O9hErl9Awd
	pFQpaJ6qNrJj/pDa/Tc9YUN/rEi8KiKlCZIqtih3ny8jSthqVvc5XFa93NVmig57lWxloXBnTSx
	GHvDhAqvbohMW30odMRQdtnc7PDmeHNXrgxkpF8vvEYf3KDyI+jWFZXyx39lUupMtSAU=
X-Received: by 2002:ac8:6107:0:b0:55c:1ea6:e5e7 with SMTP id
 d75a77b69052e-55d89075aeemr88932621cf.13.1796142999547; Tue, 01 Dec 2026
 08:36:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130225340.96859-1-irogers@google.com> <20261130225340.96859-2-irogers@google.com>
 <aw6Esz54Cx2dG5JE@hovoldconsulting.com>
In-Reply-To: <aw6Esz54Cx2dG5JE@hovoldconsulting.com>
From: Ian Rogers <irogers@google.com>
Date: Tue, 1 Dec 2026 08:36:26 -0800
X-Gm-Features: Aa3M54pueIRCPMHI04XmYYPCRUitSxVOFlNkll_7epai4FkslnSODhpyYvkybGo
Message-ID: <CAP-5=fW5r08PAHJxiVKe6=CqdhxB-95p7Ukakx3ow6yOt=UB-Q@mail.gmail.com>
Subject: Re: [PATCH 1/3] driver core: Require explicit initialization of class
 and bus_type name
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J . Wysocki" <rafael@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Luis Chamberlain <mcgrof@kernel.org>, 
	Dave Ertman <david.m.ertman@intel.com>, Ira Weiny <iweiny@kernel.org>, 
	Leon Romanovsky <leon@kernel.org>, Kees Cook <kees@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, driver-core@lists.linux.dev, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 12:26=E2=80=AFAM Johan Hovold <johan@kernel.org> wro=
te:
>
> On Mon, Nov 30, 2026 at 02:53:38PM -0800, Ian Rogers wrote:
> > class_register() and bus_register() pass .name to kobject_set_name() to
> > register the subsystem kset in sysfs, which fails with -ENOMEM if .name
> > is NULL.
> >
> > Annotate .name on struct class and struct bus_type with __must_init so
> > missing names are caught at compile time.
>
> I don't see the point in doing this as any superficial testing
> (i.e. registering the bus or class) will catch this.

Hi Johan,

You are right. The hope is to push a run time problem into a compile
time failure. If we have good run time test coverage a compile time
attribute won't catch anything new.

For context, I gave this presentation at LPC:
https://lpc.events/event/20/contributions/2392/
And the series adding the attribute is here, with the first user being
kobject::release:
https://lore.kernel.org/lkml/20261119192520.1983406-1-irogers@google.com/

The patches here come from a desire to try to capture this __must_init
behavior as much as possible. kobject::release showed issues with
users not initializing kobjects properly, these changes did not. I
think there are 3 things I can do:

1) try to adopt __must_init widely based on inspecting runtime code to
try to make runtime problems compile time ones (the approach here),
2) adopt __must_init only when bugs were encountered and __must_init
would have prevented them,
3) just avoiding __must_init altogether.

For (2) it is also evidence that we can add runtime checks. For (3)
the feedback from people like Kees and Greg was that the attributes
were useful and we should add them.

I feel this change doesn't introduce much noise. There are advantages
in terms of documentation and for new users, so overall, I prefer the
change (and approach 1 in general).

Do you feel the change is excessively noisy and creates churn, so you
don't want to see it land or are you just kind of meh on the
__must_init attribute idea?

Thanks for the feedback,
Ian

> Johan
