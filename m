Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265144;
	b=2HrlcgNqmJ3xAMbjcSJZOJG0fowziYx+L3xA/MgKVVqgEJSxeHWnVm8vDm/+wdXvUYzo
	 ATYWoADi4PBBe2L8XcH/qTMkDw0oYXOm5uXRwpK1Z5iHSubSueCD10SxCCTWlfJxpfN9K
	 zxeizmyTr4nNicAv6GRghzr4JcfCJd6yNVHydhx7gbW2raUxHc5AkrBQfeXxA2k2uzl0S
	 GWpKWW4QwA0sF+5UCwEFnIyHri0C6nOt0wfYWNjw8IFhGl0r0YysVnBDIGSPK0C7/HgP5
	 sSH/OXy6vO21Dbvjqa3Fz/ySXxuA/lrst/yMx0AG/OEnnv0g8O131zXTTHTGOnD6CIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265144;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:
	 Content-Transfer-Encoding;
	bh=FJ0By4xKCB3KUDQgpv0Xj8bLWo4xiZVPSf1ElXUXQHQ=;
	b=pSF8oc6AVwe8ATi8w6CFNot2jHe0WopDEhRGMMFiOfHkUdxFpAM1irhazmOCgV/dPDM4
	 HYusLMjgk03JCr67KUJ9cfKNoREMItSfDbT5X+eDkf1RXrVcjq9/hgUaPYQQ1l5OSUVMH
	 fRU3IUMwoOJ5340BLkOMl3xj6yrlKT8Ppno/q05FO6N3b7PDFyBi/twm7t5X5fTs2bnQ/
	 643a5bvJUwhC4dH/nSYOqZPhjRuYnTB/QQOyUG5o+/WrDp4ZkflKl1or70w/2oyUaVW/g
	 gmJSMDzUPAuNf+g4f2EEYlGSQIyMvdFXCSH9eQdc9PLec1kMZmZySk3f/w+5oHufrKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=fail reason="signature verification failed" header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=hNHUGq1G;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEE6C606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:19:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEE6C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=hNHUGq1G
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id E60DA40E026B;
	Mon, 14 Dec 2026 16:18:55 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=fail (4096-bit key)
	reason="fail (body has been altered)" header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id 6L25Ycu2jdfq; Mon, 14 Dec 2026 16:18:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797265132; bh=j+5aPR4/i77qze1HeSzy+fqaBAsTTKkc/jS+8oN1Rlg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=hNHUGq1G5ff320abl7R6O+GRU5Is7zE6C2Mfs5Rra+C62+PLFirx8T9ow6nkypjQN
	 7Nyyu/lCXsHLuZ6FbtwgTxzhHv6feRcISOIISp5vmzb2BcjQzc4zs6OMSRAO1EVOLu
	 W04IlfB3mCgjur7sBW2WR+aggGoS3DEBFsWdbZV+ZTDCrrw5reGorSIO3v7kjkoo9y
	 SaaRCIbQUKKHscg2CwgtgsQMDXigr8pJ+Vo61X4AtNpgOraeA7yD/YMqn5SIkeSQ1x
	 6HkAGqEUC/46vnD1GbDg47loi4CV2tmBRwrPifAbI/85U1bm3vGb9gi8jhqQdrEAoa
	 09OEq8eqaOMD6P0pvlU3GT07q3ohvGwkzW8V3D4hOjMJi4jFnDqZy8jNAqykTWIiZM
	 kaNh4mKcwrCRk6++qlpFxALRycOFqR7o1t7PGg787VP9jJktglJvEWXsdHkSjEXXOJ
	 aCsIfXcdRF7ga7bROubCLTXdxBB++hbt0bRmkLjnMbDyoZMvLr5fuZtzV5v4p1iDrR
	 lNZ79jPThBQgE1JKrwUyonC5Gmd2WmY1oJ/T2ka1aLzspdAwgMAS+b7EcoGcnFjCEX
	 OBQ2y1bErpvDgW0CsGUyAJP4MBMPKw2evjnhGwvhi2rXNF9NVL10M+cZ8aPj30hGlO
	 wFCnHabggTU/zkTYFmLXe6N4=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 360DD40E00B8;
	Mon, 14 Dec 2026 16:18:47 +0000 (UTC)
Date: Mon, 14 Dec 2026 08:18:44 -0800
From: Borislav Petkov <bp@alien8.de>
To: Starlight Glimmer <57glmr@gmail.com>, chang.seok.bae@intel.com,
	sohil.mehta@intel.com
Cc: x86@kernel.org, linux-kernel@vger.kernel.org
Subject: Re: x86/microcode: Cold-boot hard hang on Lenovo ThinkPad P52 (BIOS
 N2CET76W 1.89) without dis_ucode_ldr
Message-ID: <20261214161844.GAayAW5Fq53XVV1hVQ@fat_crate.local>
References: <CANf_YjBNqoTsvycdqP3Dr6Vt-_ZPhNEKXmsWKPU_j9OsCSnrXw@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CANf_YjBNqoTsvycdqP3Dr6Vt-_ZPhNEKXmsWKPU_j9OsCSnrXw@mail.gmail.com>
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 02:02:18PM +0100, Starlight Glimmer wrote:
>    Hi,
>=20
>    I am hitting a reproducible cold-boot hard hang on a Lenovo ThinkPad=
 P52
>    when early initramfs Intel microcode loading is active, which is 100=
%
>    resolved by passing "dis_ucode_ldr" on the kernel command line.
>=20
>    Hardware & Firmware:
>    - Vendor / Model: LENOVO 20MAS04N00 (ThinkPad P52)
>    - BIOS: LENOVO N2CET76W (1.89 ), release date 09/25/2025
>    - CPU: Intel(R) Core(TM) i7-8850H (family 6, model 158 / 0x9e, stepp=
ing 10
>    / 0xa)
>    - Active CPU microcode loaded by BIOS at POST: 0xf8 (all 12 threads)
>    - Distribution / Kernel: Debian 13 (Trixie), Linux 6.12.94+deb13-amd=
64 (#1
>    SMP PREEMPT_DYNAMIC Debian 6.12.94-1)
>    - Microcode userspace: intel-microcode 3.20251111.1~deb13u1, iucode-=
tool
>    2.3.1-3
>=20
>    Problem Description:
>    On cold power-on (and after full battery/power drain), booting Linux
>    6.12.94 with early initramfs microcode loading enabled results in an
>    immediate black-screen hard hang before console_init(), efifb, or
>    systemd-journald initialize (no journal boot entry is created).
>=20
>    Booting with "dis_ucode_ldr" avoids the hang completely and boots
>    reliably every time.
>=20
>    Additional Notes:
>    - UEFI firmware N2CET76W (1.89) already applies microcode revision 0=
xf8
>    =C2=A0 across all logical CPUs prior to handoff to GRUB, and SRBDS/G=
DS
>    =C2=A0 microcode mitigations are active when booted with "dis_ucode_=
ldr".
>    - The hang occurs when early kernel microcode loading runs on a cold
>    =C2=A0 boot state on this board/BIOS combination, even though the CP=
U is
>    =C2=A0 already running revision 0xf8.
>    - I am happy to test patches (e.g., skipping early MSR update when t=
he
>    =C2=A0 current revision is already >=3D target revision, or a DMI qu=
irk for
>    =C2=A0 20MAS04N00 / N2CET76W) if helpful.
>=20
>    Working Kernel Command Line:
>    BOOT_IMAGE=3D/boot/vmlinuz-6.12.94+deb13-amd64 root=3DUUID=3D<redact=
ed> ro
>    loglevel=3D7 i915.enable_psr=3D0 pcie_aspm=3Doff acpi_osi=3DLinux di=
s_ucode_ldr

Can you reproduce with the latest mainline kernel too?

Adding some Intel folks to Cc.

--=20
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
