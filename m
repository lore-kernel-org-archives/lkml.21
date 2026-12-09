Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796852269;
	b=NXnWFz1jxmw3EQy9jWtMXVffZalZxeoYKdDWvzlual0U0SXnJZR93kD9dxPD0Br/Gwvz
	 pOLCXyhYGzy3tXOPDHhdPujWUcBPiFG2StvGP8kWPJ05Bm8siaC7Bjxg8KDjIXEPinITe
	 Ys7bMahjMb0pXulT75xAd3sl/AbNXcpBvH9sjrIg9+vrpZLv2Asez90GeN/Tz8yq5OvRG
	 QsVWgq4IMkzSgpX6kFDXFf4sxJWSYrMghYqgn1KEjwK458LgxH447+CRBnIAFO5LP27fW
	 Ehc8H7s5FawwXjDQ+s/guzKx0djvZNtzTP4tmpl5MznyfuRHStcF6EQtikY/cLLaj1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852269;
	h=DMARC-Filter:DKIM-Signature:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:From:To:Cc:Message-ID:X-SimpleLogin-Type:
	 X-SimpleLogin-EmailLog-ID:X-SimpleLogin-Want-Signing;
	bh=XWiPB9Tm8O2JfnIRrXNcU08og2Xj+xOpfhD5Na2/VkA=;
	b=A2RaKkjJSAlq82Ja5jRi/RK5K4rYeGeRVPM/Bos+i45KM9ptLblUZPWU6p94DsY5H4FY
	 LroV53R5UP89B20ejbTOZ3doIeqcOAfteafqtHAfdc5Dh41ynWhwcuOpDqP9TBr7Q1+AD
	 rCa6bmPcN6ZGLCHXM44kH7SRlIRWrSK85ublYMkU/BG7Y8wLjcaMlwLOP+iaSMJ2tBloT
	 8fx1QrTmvRgynVzyTvrEbT4oQnnBPQB9ugNjDGWw5CYNOWkL987hqDr95eqEiLAIs4in0
	 68ewktXLRtN3Vf8Yy27xXP+TvGVjBSA4Y4ibgq6oDgQL5D8+Z0xyvuC35UiKvULEGtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=8alias.com;
	spf=pass smtp.mailfrom=8alias.com;
	dkim=pass header.d=8alias.com header.i=@8alias.com header.a=rsa-sha256 header.s=dkim header.b=epOpPC2j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.169
Received: from mail-200169.simplelogin.co (mail-200169.simplelogin.co [176.119.200.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24EFD606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 21:37:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24EFD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=8alias.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8alias.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=8alias.com header.i=@8alias.com header.a=rsa-sha256 header.s=dkim header.b=epOpPC2j
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1796852267;
	cv=none; b=0LVm/PZvtKUtGMVsDG94Z5+/THS5Ua3bQfUaA0gfcLrngPFQYum0wUUTskFS7JhYLgpUaw5ayGBDjhkADgP7VL1IfZrBiFZDTfDbi53ZtZrx2fgO7f1p2cDEVx9iizlSTfsN+K4ViXUIcuQkB0mq1VSZyAu0veHJ19rwlrAfsE5B2iSSQvZEKEDPITR0gntSaehx4HDrYr95FNZ7nH4Gpc8bCX7kv7OB/XtAzad0ow0Omz0O23r3wAAw8fFcCQMGftYeMus2mPgMRcnmnWiZH/Yaor4+1+WJC4u2l+psMQOdOQ1TDm6XANv1Jx7GyMCAxHUxUC3UGEjeNHcYERj2iQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
	t=1796852267; c=relaxed/simple;
	bh=Ln0I21MBVHz7XnSYP1jpG0OvHu2w5iVGTepbs+CygAU=;
	h=Date:Subject:From:To:Cc; b=hpjfLif1U8qR6MJHkJ/sBToMuQEUDjajKg9HSXMHYs8GIVOkZGgPZK0nkeblsvYdoAUoPDknT6xjLOwkb+/ejtY0gPq8LwS0n1pbREHQVZftFOzAwJHD8oH32BwCWMWJHbsSidNOlp4GLruwWPimlV6Dli13kg8cv7ePOJXoItbqRfghcRZuhY436RZbISEVhkIozWhOW0CC2zj6SHKIUL0tf7VrFOZLLj95IM5EeRvvJwihzedRmdCk19bURLWHLg7J8NxTtHr5jBejjDozAQhIXkhA2VlWkb2bMBy2lmCP0iwhUhAbQGWS3yDqN2nTfDH1p3/URF3scXotX7b3RQ==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=8alias.com; s=dkim;
	t=1796852267;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=XWiPB9Tm8O2JfnIRrXNcU08og2Xj+xOpfhD5Na2/VkA=;
	b=epOpPC2jV/Nf2t0uN8Y10ygwhVnN7rrQpH2OmOJgtMZPuUGOEKngPuq1Ouu7mSjtGHpN5A
	OQnXleEVvp4kkcCxZQ35iLNsO42DqRf6LF9owvIGJSjj5Uo6tF2hr+KMeDtVzvG5JaW9Eu
	TgAK+wXrCVQPwjnNTPeKgkVU24bPXjY=
Date: Wed, 09 Dec 2026 21:37:40 +0000
Subject: [PATCH RESEND 6.12.y 0/2] Fix ioremap of addresses above 4 GiB on
 x86-32 PAE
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
Content-Transfer-Encoding: quoted-printable
From: =?utf-8?q?Radek_Marci=C5=88a?= <github.unusual340@8alias.com>
To: stable@vger.kernel.org
Cc: Thomas Gleixner <tglx@kernel.org>,Ingo Molnar <mingo@redhat.com>,Borislav
 Petkov <bp@alien8.de>,Dave Hansen
 <dave.hansen@linux.intel.com>,x86@kernel.org,Andrew Morton
 <akpm@linux-foundation.org>,David Hildenbrand
 <david@kernel.org>,linux-mm@kvack.org,Arnd Bergmann <arnd@arndb.de>,Michael
 Kelley <mhkelley58@gmail.com>,linux-kernel@vger.kernel.org
Message-ID: <179685226611.7.829265824136840032.1847888462@8alias.com>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 1847888493
X-SimpleLogin-Want-Signing: yes

From: Radek Marci=C5=88a <github.unusual340@8alias.com>

Both patches are stable-only. In these trees the x86 PAGE_MASK is an
unsigned long, so "phys_addr &=3D PAGE_MASK" on a 64-bit physical address
clears bits 32-63. __ioremap_caller() and __early_ioremap() both do
this and map the low 32-bit alias of anything above 4 GiB.

Mainline is not affected since v6.13, where commit efe8419ae78d ("vdso:
Introduce vdso/page.h") and commit d4a65302dd84 ("vdso: Change
PAGE_MASK to signed on all 32-bit architectures") made PAGE_MASK signed
on 32-bit. Neither was marked for stable. They cannot go to 6.6.y and
older, which lack CONFIG_PAGE_SHIFT (added in v6.9). They do apply to
6.12.y, but together with the i915 build fix in commit 8fd236b00fc1
("drm: i915: Change fault type to unsigned long") they change PAGE_MASK
on every 32-bit architecture, the kind of change that caused the arm32
regression d4a65302dd84 itself fixes. So these patches cast at the two
affected sites instead.

Please apply to 6.12.y, 6.6.y, 6.1.y, 5.15.y and 5.10.y; the series
applies unchanged to all five. 6.18.y and later have the upstream
change.

Reproducer for 1/2: i386_defconfig plus CONFIG_HIGHMEM64G=3Dy,
CONFIG_VIRTIO_PCI=3Dy and CONFIG_HW_RANDOM_VIRTIO=3Dy, booted with

  qemu-system-x86_64 -M q35 -accel kvm -cpu host,host-phys-bits-limit=3D44 =
\
    -m 5G -object memory-backend-ram,id=3Dbig,size=3D4G,share=3Don \
    -device ivshmem-plain,memdev=3Dbig -device virtio-rng-pci \
    -nic none -nographic -no-reboot \
    -kernel arch/x86/boot/bzImage -append "console=3DttyS0 panic=3D-1"

The extra options get the virtio BARs above 4 GiB with SeaBIOS 1.16.2,
1.16.3 and 1.17.0. Since 1.16.3 SeaBIOS places 64-bit BARs high when
the guest has RAM above 4 GiB, which on q35 starts at -m 2816M; before
that only when the 32-bit window overflows, which the 4 GiB ivshmem BAR
forces. host-phys-bits-limit=3D44 keeps SeaBIOS 1.16.3 from placing them
beyond the 44 bits a PAE kernel can address.

On 6.12.121 the virtio BAR 4 at 0xe0100000000 gets mapped at physical
0x0-0x3fff (per /proc/vmallocinfo), the device ends up FAILED and the
log shows

  virtio_rng virtio0: probe with driver virtio_rng failed with error -2

With 1/2 applied the mapping is at 0xe0100000000, the device reaches
DRIVER_OK and /dev/hwrng returns data.

Nothing in a QEMU boot early-maps memory above 4 GiB on i386, so 2/2
was tested with a throwaway late_initcall that calls
early_memremap(0x100000123, 16) and prints slow_virt_to_phys() of the
result: 0x123 on 6.12.121, 0x100000123 with 2/2 applied.

Unmodified v7.3 in the same setup (CONFIG_X86_PAE=3Dy in place of
CONFIG_HIGHMEM64G=3Dy, which no longer exists) gets both mappings right.

Built with GCC 16.2, run on QEMU 11.1 with KVM.

To preempt DCO concerns, this really is my public GitHub identity.
Latest merged PR (2026, commit has this email): https://github.com/lxc/incu=
s/pull/4590
Oldest merged PR (2020, commit has my name): https://github.com/ChargeTimeE=
U/Java-OCA-OCPP/pull/120

Radek Marci=C5=88a (2):
  x86/ioremap: Sign-extend PAGE_MASK when aligning the physical address
  mm/early_ioremap: Sign-extend PAGE_MASK when aligning the physical
    address

 arch/x86/mm/ioremap.c | 2 +-
 mm/early_ioremap.c    | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

--=20
2.56.1



