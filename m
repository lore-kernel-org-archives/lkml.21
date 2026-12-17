Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503667;
	b=J8g6PPgMkb7nLNHi445DEHjiV3BC2EiMg7E3LcXLWCAj0GzYGZMJVC6v7ZkjrJIlBCNG
	 zDWxsZHZBBVx1lQywuzHvQyjSgWFGQctrQab5kHrD0Qbq5ASqttkIK/GyavrwFnj7RWGi
	 zw1K/eGcvhhWYFVwqS9V4W1sADBQoztn63fnXJkAQXNBLG7rPMPExGEBoqEpSZ1vXe9T7
	 MsAJhz7zMoniySAXRIi2oludAk6hFrlJbHnozWaB/2IT7/O6FnMt09ZhO22BYnSZ5mFVp
	 vKZ0hbdDTuY2O1MDQQ7OGtMHMCg067M+dke+qSMYrACzsxfRY431lxSE/F+WAjJBe0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503667;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UaI07kDCOE56kWD4lZqE54KALYNXfs0CIpU48fC8sGY=;
	b=iDq+eCOffKn6z0zK9L+2og/79fwuxNfVSyMboGkLMCw24qvDHHhM5JMbQRuHgvkMMBMg
	 lYotOmEV378Xob26FcbiWb0BwDtMplikUPWLLEjwTVUrICv+CQydbwET4hKOl6+CGDA7v
	 eh5dQKapz6okUdfPNrTM8B7ztwz1W8OX5kQJwrlKaTElHe0syRz867FjvD7PD54dFtma2
	 mRRgofQCiBzGYw7/zukQ92eC0EWN++Wl5k3wZMMEWMzFzkfS/I3YbunplPKukLs+W1Z6h
	 t7cxawXKBwk1nMklG/yzPDgArDT9Fgyz9vHWVywR5peHctjDZGHiGcWhyZOPFJgL99Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8uEYQ3M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58BE4606A336
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:34:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8uEYQ3M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEEB11F00936
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:34:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797503667;
	bh=UaI07kDCOE56kWD4lZqE54KALYNXfs0CIpU48fC8sGY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=N8uEYQ3Mq0y8yVcpqUl/SUrHE70Mtdsh/VJyqaEdROiPvpx4CKEF7ajy7NKiGKEpM
	 qsnsmdSrNTA9mEjmuGpc8MN0KAe4pp9AqvzkzL1Wlt5xGNrS2mHf65lW4J1O2vW+nQ
	 JnKyicYsOIBPl3O8SEXXELm2Hk364AK/T446jnXQoEAlyP4Xq0d+qKoV5ANv40sTzu
	 BzVsjQrr5atTWA4VBVkeUAlvDLnL7Q1fBndS6dsJ/MFlcWR6zA5Z57cnEZJyorjxML
	 aCiLHM6v53wxT68VPt6dk0bMDsBNW1x6S5fdsIM08BlnX2wd7Kh89BIUhd9pRNjJSj
	 8EOVeYc29SftA==
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b049886bb1so5076741fa.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:34:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEY2mvwxp/NgQA9FraUT5Q+q7hGdd242nMopxW+YTYodLMKD4x4zVaELps+ZuUq9zOBXlj1pJ0H9Bauy+Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtoP5zvfzJ5lNhJHPfXemT1poErMikdpfWlJrujJM6SjA2gP4f
	xJl9SlRVsAWQruY/XS8iQg37ChSP4hCSpVRiENuH7aanojUPK5zTBCUqJ/MxjJorZ/vKIUUzM73
	BnIk+o9Uj4KGfg6+Kks/Kqs8Gdo4SWKM=
X-Received: by 2002:ac2:4f0a:0:b0:5c3:3b2f:dc6c with SMTP id
 2adb3069b0e04-5c55ad89d1dmr432065e87.16.1797503665423; Thu, 17 Dec 2026
 02:34:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260724122054.36162-1-kaihengf@nvidia.com> <20260804122318.88193-1-kaihengf@nvidia.com>
 <DLTA3UZV3REO.38GIFKJFC8B58@nvidia.com> <DNMJ6O0MFON4.325I7Q723VELZ@nvidia.com>
In-Reply-To: <DNMJ6O0MFON4.325I7Q723VELZ@nvidia.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Thu, 17 Dec 2026 11:34:12 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0jYirp7AoEkdPWJNGs2bGmsuBbTUeacL7mKbu0Hj97AUQ@mail.gmail.com>
X-Gm-Features: Aa3M54rjicqQ5l4BJwdbjFKaxN4CJ52IX0KA-vTcZsxXJmhtY5FgwzdqyhqULZk
Message-ID: <CAJZ5v0jYirp7AoEkdPWJNGs2bGmsuBbTUeacL7mKbu0Hj97AUQ@mail.gmail.com>
Subject: Re: [PATCH v3 0/3] ACPI: APEI: GHES: Add NVIDIA Vera CPER decoding
To: Kai-Heng Feng <kaihengf@nvidia.com>
Cc: rafael@kernel.org, linux-acpi@vger.kernel.org, tony.luck@intel.com, 
	bp@alien8.de, guohanjun@huawei.com, mchehab@kernel.org, 
	xueshuai@linux.alibaba.com, lenb@kernel.org, kees@kernel.org, 
	gustavoars@kernel.org, linux-hardening@vger.kernel.org, 
	linux-kernel@vger.kernel.org, ashok.raj@oss.qualcomm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 12:04=E2=80=AFAM Kai-Heng Feng <kaihengf@nvidia.com=
> wrote:
>
> On Thu Oct 1, 2026 at 2:13 PM CST, Kai-Heng Feng wrote:
> > On Tue Aug 4, 2026 at 8:23 PM CST, Kai-Heng Feng wrote:
> >> The NVIDIA GHES driver currently decodes the vendor CPER section used =
by
> >> Grace systems. Vera uses a different section GUID and event layout.
> >>
> >> Refactor the Grace path into testable decode and print helpers, add th=
e Vera
> >> event decoder, and cover both formats with KUnit. The Vera parser foll=
ows
> >> the extensible CPU information and event-context wire contracts: it ac=
cepts
> >> new minor versions and extended information headers, validates every o=
ne of
> >> the wire format's 0 to 255 contexts without allocation, and retains a =
valid
> >> prefix when a later context is malformed.
> >>
> >> Printing walks the validated raw context span a second time. It limits
> >> verbose output to 16 contexts and 32 key/value entries per section whi=
le
> >> still validating the complete record. Existing one-context output rema=
ins
> >> unchanged.
> >>
> >> The companion ras-tools series adds a fail-closed NVIDIA EINJ validato=
r for
> >> the non-fatal Grace CMET-INFO and Vera CMET-NULL samples.
> >>
> >> Changes since v2:
> >>  - Move EINJ tooling out of the kernel series and into ras-tools.
> >>  - Follow the Vera CtxSize padding and alignment contract while retain=
ing
> >>    the legacy opaque-context encoding.
> >>  - Accept compatible CPU information extensions and validate the compl=
ete
> >>    8-bit context count with an allocation-free cursor.
> >>  - Bound verbose context and entry output independently, while reporti=
ng
> >>    omitted contexts and entries.
> >>  - Add wire-layout assertions, partial-context handling, severity-awar=
e
> >>    diagnostics, and 52 Grace/Vera KUnit cases.
> >>
> >> Verification:
> >>  - x86_64 KUnit: 52/52 passed.
> >>  - ARM64 KASAN+UBSAN KUnit under QEMU/HVF: 52/52 passed.
> >>  - ARM64 GCC and Clang, built-in and module configurations, W=3D1: pas=
sed.
> >>  - ARM64 GCC full Image link: passed.
> >>  - ARM64 sparse C=3D2 with __CHECK_ENDIAN__: passed (one unrelated exi=
sting
> >>    arm64 vDSO declaration warning).
> >>  - Strict source checkpatch and git diff --check: passed.
> >>  - The raw live sections were decoded independently by libcper at comm=
it
> >>    b83878a4aca9: Vera as an 80-byte CPU CMET-NULL event with one empty
> >>    type-1 context, and Grace as a 544-byte CMET-INFO section with 32
> >>    registers.
> >>  - Vera live EINJ: a real 80-byte CMET-NULL CPER from GHES source 8193=
,
> >>    event type/subtype 0, one 16-byte context, and zero entries (not th=
e
> >>    firmware-rejection record seen with the old selector).
> >>  - Grace live EINJ: a real 544-byte CMET-INFO CPER from GHES source 89=
6,
> >>    severity 3, with all 32 register addresses decoded in order.
> >>  - Both live runs reached the runner's PASS gate with empty tool stder=
r,
> >>    captured the raw tracepoint record, and restored every EINJ control
> >>    byte-for-byte.
> >>
> >> Kai-Heng Feng (3):
> >>   ACPI: APEI: GHES: Refactor Grace decoder helpers
> >>   ACPI: APEI: GHES: Add NVIDIA Vera decoder
> >>   ACPI: APEI: GHES: Add Grace and Vera KUnit coverage
> >
> > A gentle ping on this series...
>
> Another gentle ping. I hope this can get into v7.5...

Nope.

For ACPI APEI there is this rule that you need to have a tag from one
of the designated reviewers (listed in MAINTAINERS) for the patches to
go anywhere and you have none.

There are no tags from anyone at all on this series if I'm not mistaken.

Thanks!
