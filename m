Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796021816;
	b=5ni7M8fRZ1BufnOJnhh8KxUHpn2YbYdQvIG78Kai8hOvBuBp7wSLVw28Fu+BmfHHRtTj
	 k8b26Y1RZ0uliRRCuGFXFP/uihpESTelMQ1+888paq92Nzq8UsYIvjajGl6bvretNHBCk
	 QNcRiuzdfcsK4sJY9oCv6LjwcZhxUEU1ZUfGiSUauHgfhwHyU04sA8thZvwbZRT6K8FQN
	 GeIvVyKIeoMbrVzgM/jaI5mRgpRhRGY8yW+A9TPVv2P8Tn1vU8e46MINJLVu89ce3aeHB
	 kCUD6xBbBbb8kWBSfhCySfPVh9AzWVZ1Acq6ZqWpNPTaNte7gB0iHgaVSvf+B+rB6Mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796021816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZKDzT2VGW/6wMfCFye2BqT0W1v7iiUGk3Q0UHW1aM1A=;
	b=12QiW+Kj155dYP2TfJoVdTEAP5E5vCR/EKQCHjiMEfimgirY1YT8xipXyPYCVOcfVH3y
	 +CwZ0yx/bq26h/tdlJkfAA9PoARtjvpfaIOob+ywWHnX9axE9nS1RQAJXXawseo38NdPg
	 bkNyEgPG59FBM9MV9SpxppoxUx8i9/ky1xXnWvJrGKmkT2hzlZRb/9PmH1whzHDr7Znvb
	 WNI6ce6u37OBuv/4X1stwe/A/5KgxF8PGdLSZOM2QtVjkhTTDTXOxB5uVehIAYqSaqvXg
	 Cr26IKvJZEt0PLrOozF5Q87d7xJQUSsHtEOSpbN0TSz6+g/xjtgf6cTFFQEb6gYLY8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=KkFNkCX9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E60C8606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E60C8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=KkFNkCX9
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-843b6f8e2c7so9386983a34.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:56:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796021815; cv=none;
        d=google.com; s=arc-20260327;
        b=dgbhcqX/BwALsgSw+SWg+PQcSEJTIQ6Lo8trirzh3zXlq4iBGXrT7VXCslL8LdYNJB
         fEtDPw4UqDm0Hkk7WEBLwTyaUBt8FYxdJgCP1RkAzFeRveFWe2S7+O/vWhEKclcKYssm
         s9b0vww0FIuLqILmzVhtlASp/qUvUZK7aWGGE4QB6af7V6exCeQE/SddaZl3dw6lKmkU
         DKNVXWRdfQI4QRBAMF/XWrrljfMbxQDieZGBuScBIv2h6IDvqKfCpapDB4bWRfaninhg
         3yIYwwg6Ghd2X43oq9xdHZ816dIOFmZa7U6HKzhRNZBculzhq+sWC41HwhYZOV+xFsfz
         2Ceg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZKDzT2VGW/6wMfCFye2BqT0W1v7iiUGk3Q0UHW1aM1A=;
        fh=wO2fR2+k47ziq8/qGMenqtqk+rke9AIu3CmIaQ3EoM4=;
        b=jtXpq8xMJxf0FYQOl+p+O0GoP513AulNtL00COK/Fu8MxrXSVaROI+VVTbrhFSLDrO
         P7791X9OTJ8223fdOZD8Cjb31YilUKhijB3MrrHHuE15mcbI5J25houtY0pbduepi3wx
         ndpMH8fGUPb/1teNCDLuT8Ad5ofPYldTh8dlGdRDiO3xiQu7rZA70KnwTOrhhuHo/mrn
         c9skZMxxe87zCnsYSsvwVPaU/PbNWzQXTG7Xl6+J4TGSkM4FDT2IWeZEoh6I0r29Wn04
         qyz/A5pxKBQyWX3hORHvqUAJDkdZTWJRaDToGvIo2EcwiQVQZF4Gljgx8roSwTEUescY
         2wAA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796021815; x=1796626615; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZKDzT2VGW/6wMfCFye2BqT0W1v7iiUGk3Q0UHW1aM1A=;
        b=KkFNkCX96twdjLosvGZt74slRQ6jlvsKzFbagsyUH6L1AdOcPaPIP3osUZ/nDLZNlm
         kkIwcmi2+7WcMpQCLFBeMQ/J0FK/0LuJidW7bO/QFzBBM7LcC8J2jQtZAlDZW4O23EQg
         B/teDRrqWOAV1ceinTFKvvDG7IHzpK/COOzilBU0sa2stxCoY4GphKZW/eILuqGySAb0
         +o6DrN1nHlmbeknpcCdVlXDLG5XPku3o0c7Y2V8C/38+kQtutr/K7Z6Zaj8z+ysbD3T3
         UaBHo+KmW3ODpZhgN4mt/XKXDun/oziMkWEBShgesZUHTg1WsY3qzTKAIkj/6Ktvjrxj
         ioug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021815; x=1796626615;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZKDzT2VGW/6wMfCFye2BqT0W1v7iiUGk3Q0UHW1aM1A=;
        b=2o0o1vmTQlHlnrXvLS1lwC+iDkb85mUVKivM/oO/6j3Xrmps7eQmJbzQq/xQVjlHkB
         86T3Tb5qLUHlShrUk45tuho5GJWNzlaALrY8VDI5rT+jzESYXqvJjsCQzlaNc0VdZyga
         4KSI/aoNz6/6G9Rq7TUJSK/17RStPgp9lB33PckGFlJfD0Yn/2F97SlBDs1AGGWhaA1/
         JcAdOTEihYAh4t+GUhmyf/Cy/g38N9+hbmFFFAeIYVNq9zbmn1NuLx9HcyRTzgdPFHBc
         XtbdgYOz4s1opGe47nXxEfEVLY8coXdS2XtxKrMulBcwwoaFSy8ptAA8dG9+8m9bc8hS
         3DnQ==
X-Forwarded-Encrypted: i=1; AL+hErELevG3KC3koJl3L9eEs9NW5gg2c4+h4qSCsJ4nmLsFXfkr312ZX3yR7OAlADI61PWgRAQozHtxqPmT50A=@vger.kernel.org
X-Gm-Message-State: APuU4Z/FmzWuA6v/b+Jr2L5RCX9PH8HiJDDlWxh14iRd/sbgiqWAdjSf
	A9ogr14AGHEuznCEk0KFyvO7piPIcoYO7WU5dp2AbdgziKxYUL3/INeg7FIUblIKoHJMR3GiDB7
	3lzo5js+x9971EEy5QSYQM/yJcRLxIE4CKeFrDghyag==
X-Gm-Gg: AZFdTZfzVca1Qmpd04Fg05kLOhbBF+HHHpX7ZiIP9sKkwPDrh15Mt14usYYa2lwe6Pb
	Yv2Z6+Jaw+vaw7aTJqGU/UO1/Fny7PKFfVk1Is7Abpk55QtDOgcXh9sdBrfWpeYKjM/zqQ7iuFT
	Su2zZaQS4FPAvbBfENMWK8seT9JF5tAoI9bUmTcDzHB0lpfdPhOcgRj6d4MbP7Mu+ESrYwyUbqP
	YDi3D/GuYr9rMYZCq8XiypyuwJze9qeWYZQdDt48ebQ7U7VGfnboab6BjJOlPau2Xvey/7YENIu
	oWeXeAxLqdRcdc3agd/BGgQE034FcSW9O+0jNmBmgrPmjbXGwFJJfzWtafSMSWAtWFZvI7sWSy8
	RTHMYvCgSiboMhzerP5xfkeMHYOgTzMgqYjShOOkv9kE=
X-Received: by 2002:a05:6830:2b11:b0:862:a48e:24e1 with SMTP id
 46e09a7af769-863159e0b2emr31696005a34.17.1796021814725; Sun, 29 Nov 2026
 22:56:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130022929.71748-1-cuiyunhui@bytedance.com> <0c2c448b-0726-4ea5-b772-70646d8b51c9@huawei.com>
In-Reply-To: <0c2c448b-0726-4ea5-b772-70646d8b51c9@huawei.com>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Mon, 30 Nov 2026 14:56:43 +0800
X-Gm-Features: Aa3M54obQp_U2UsdgYDIe_2iEx-tI5qYZVCcRNBwfWVIIYS16lsNHrBr34E85OI
Message-ID: <CAEEQ3wkhVy1Zo5pW_JMi7tC+CJ0dzwe+v_DscZNVToyybE+rRA@mail.gmail.com>
Subject: Re: [External] Re: [RFC PATCH 00/13] resctrl: Introduce a framework
 for logical control IDs
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: tony.luck@intel.com, reinette.chatre@intel.com, ben.horgan@arm.com, 
	Dave.Martin@arm.com, james.morse@arm.com, babu.moger@amd.com, 
	fustini@kernel.org, tglx@kernel.org, mingo@redhat.com, bp@alien8.de, 
	dave.hansen@linux.intel.com, hpa@zytor.com, fenghuay@nvidia.com, 
	shuah@kernel.org, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, x86@kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linux-kselftest@vger.kernel.org, kunit-dev@googlegroups.com, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jinjie,

On Mon, Nov 30, 2026 at 2:15=E2=80=AFPM Jinjie Ruan <ruanjinjie@huawei.com>=
 wrote:
>
>
>
> =E5=9C=A8 2026/11/30 10:29, Yunhui Cui =E5=86=99=E9=81=93:
> > Some resource controllers can accept a wider request-ID namespace than
> > the number of configuration entries they provide. Arm MPAM PARTID
> > narrowing is one example: requests carry a PARTID, while an MSC maps it
> > to a smaller internal PARTID table. A future RISC-V CBQRI backend is
>
> We have been working on narrow partid  for a long time. Could you please
> drop the patches related to MPAM narrow partid?
>
> Link:
> https://lore.kernel.org/all/20261020134239.3921377-1-ruanjinjie@huawei.co=
m/

Thanks for pointing me to the v10 series.

This RFC focuses on the generic resctrl logical-control-ID framework.
It is not intended to modify or extend MPAM's Narrow-PARTID
functionality itself.

The idea is for generic resctrl to provide a common lifecycle, with
each architecture backend integrating according to its hardware model:
x86 retains its direct-index behavior, MPAM implements the
mapped-controller interfaces, and a future RISC-V CBQRI backend can
use the same framework.

The current series is based on next-20261127, which does not include
the v10 patches, so the MPAM backend changes are implemented against
the current code. In a subsequent revision, even if v10 has not been
merged, I can use it as the base for the MPAM part and rebase this
series on top of it.

Thanks,
Yunhui

>
>
> > expected to need a similar mapping from request RCIDs to controller-loc=
al
> > entries. Resctrl currently uses one ID both to identify a control group
> > and to select its hardware entry, so the smallest table limits the numb=
er
> > of groups exposed to user space.
> >
> > The framework uses a logical control ID in generic resctrl while each
> > architecture selects a hardware entry according to its own model:
> >
> >                          generic resctrl
> >                         logical control ID
> >                                 |
> >              +------------------+------------------+
> >              |                  |                  |
> >             x86             arm64 MPAM       RISC-V CBQRI
> >         direct index        MSC mapping     mapping (proposed)
> >              |                  |                  |
> >        hardware entry     internal PARTID    controller entry
> >
> > Without controller-local request-ID mapping, the same request ID direct=
ly
> > indexes every controller. If g1 configures only A and g2 only B, g1
> > cannot select its private entry in A and B's root entry while g2 makes
> > the opposite selection. Each group therefore consumes an entry in both
> > controllers. Controller-local mapping makes these selections independen=
t,
> > so A needs entries only for the root group and g1 while B needs only th=
e
> > root group and g2.
> >
> > This series gives control groups logical IDs. A new group initially
> > selects the root policy and consumes no private entry on a narrowing
> > controller. Its first explicit policy write allocates and programs an
> > entry only on the affected controllers, then publishes the
> > request-to-internal ID mapping. Controllers that have not been configur=
ed
> > continue to follow the root policy. A same-value write still creates a
> > private policy, so a later root update does not change it.
> >
> > Entry reservation is completed before a multi-controller policy update
> > and mapping changes are published only after the entries are programmed=
.
> > Group removal maps requests back to the root entry before an internal
> > entry or logical ID can be reused. CDP keeps separate data and code roo=
t
> > entries so the default policies remain distinct.
> >
> > Identity-mapped architectures retain their current behavior, and I/O
> > allocation continues to address a hardware entry directly. The generic
> > framework supports both direct-index and mapped controllers. The RISC-V
> > backend itself is outside this series.
> >
> > Base: next-20261127
> >
> > Yunhui Cui (13):
> >   resctrl: Introduce interfaces for logical control IDs
> >   resctrl: Add prepare, commit and abort hooks for control updates
> >   resctrl: Add a release hook before logical control ID reuse
> >   arm_mpam: Record PARTID narrowing capacity per MSC
> >   arm_mpam: Select PARTID narrowing per component
> >   arm_mpam: Add an internal PARTID allocator
> >   arm_mpam: Add request-to-internal PARTID mapping
> >   arm_mpam: Apply PARTID narrowing to resctrl control groups
> >   arm_mpam: Separate request and internal PARTID limits
> >   arm_mpam: Map CDP data and code defaults separately
> >   arm_mpam: Add kunit tests for PARTID narrowing
> >   selftests/resctrl: Add a test for control ID allocation and reuse
> >   docs/resctrl: Document logical control IDs and hardware entries
> >
> >  Documentation/filesystems/resctrl.rst         |  88 ++
> >  arch/x86/kernel/cpu/resctrl/ctrlmondata.c     |  38 +-
> >  drivers/resctrl/mpam_devices.c                | 857 +++++++++++++++++-
> >  drivers/resctrl/mpam_internal.h               |  25 +-
> >  drivers/resctrl/mpam_resctrl.c                | 288 +++++-
> >  drivers/resctrl/test_mpam_devices.c           | 619 ++++++++++++-
> >  drivers/resctrl/test_mpam_resctrl.c           | 172 ++++
> >  fs/resctrl/ctrlmondata.c                      |  28 +-
> >  fs/resctrl/rdtgroup.c                         |  18 +-
> >  include/linux/resctrl.h                       |  17 +-
> >  .../testing/selftests/resctrl/ctrl_id_test.c  | 380 ++++++++
> >  tools/testing/selftests/resctrl/resctrl.h     |   1 +
> >  .../testing/selftests/resctrl/resctrl_tests.c |   1 +
> >  13 files changed, 2470 insertions(+), 62 deletions(-)
> >  create mode 100644 tools/testing/selftests/resctrl/ctrl_id_test.c
> >
>
