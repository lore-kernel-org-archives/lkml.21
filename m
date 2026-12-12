Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.162
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797072563;
	b=NgSWwoSXmdeh879I1waS6+Xat4cftPSFphNuivSV0UhGAyOycY+DktCMkRGOOKmKnFGn
	 9RHqFqGa/T2aLKz1dUI5DsIIRPbwS/l3Qi/0nC6I4swG8JRsDMvZcSuBxCRf57Cr7dJ0i
	 dz6q5EIbHJUqFVWsBa074N/OWBAvJ1NcLA2QYBDdu6hdrawVMkufdgvHOFyfzSLgS/TOd
	 aSpypwqlnTGBLcfPFDlTbNcHcACKIloCwfSccOkOUX6j6B5qckKTm5S60zJdgniNFyol3
	 ZsanenueqzXTjokJDCaJzNcsAkVgshovd+HJQ1RB8NNsrAPLVX6PlxIvtfQ4n9y+zPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072563;
	h=DMARC-Filter:DKIM-Signature:Date:Subject:In-Reply-To:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:From:To:Cc:Message-ID:
	 References:X-SimpleLogin-Type:X-SimpleLogin-EmailLog-ID:
	 X-SimpleLogin-Want-Signing;
	bh=4fiCjUqnYYkSAZMhfA6DH8R3Ld5SflQUcBLCp0Azf/Q=;
	b=QyGrXb6t/FjpaAMjdheI9atsWEq8In8JaUbaxnCHrsu1VpGmOgeSO3UZvFLeu/d1s76T
	 H8DA28zuBe0lcgFqBy7sTP3bjyLXUxFT5lrCxuLl06N9W30HftymwxonDvx3VIVg0lmdB
	 Pj7wuKSjiFuNlHDtSKl3uEE1ddTaD+3jYpOLn8USasxDk4k9+rPuIeAD7QsKmcF3x1ouE
	 c+Sd5H6B2BBfRCWQ7/lEjlQoW2jRp6Jm9A51VmJ7WTS/We9Abq/+Qpd0D7Zvx3mHhualJ
	 CErRF0gcxQfXVNHXMbRifwFIZS6vso0AsQ3eyBH1tr+urIhDMyffy5MW7XdHo7g8Icg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=8alias.com;
	spf=pass smtp.mailfrom=8alias.com;
	dkim=pass header.d=8alias.com header.i=@8alias.com header.a=rsa-sha256 header.s=dkim header.b=X5o7jPNp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.162
Received: from mail-200162.simplelogin.co (mail-200162.simplelogin.co [176.119.200.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D93E2606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D93E2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=8alias.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8alias.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=8alias.com header.i=@8alias.com header.a=rsa-sha256 header.s=dkim header.b=X5o7jPNp
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1797072555;
	cv=none; b=H/h3edvpWIMi84OsdhE7MJKAq3mtdf9kMBIP+SdgV02oVIRtRwmEvOMzNSSbde/9yFpZvxTSwCMuyFtg6TsHnxZCw2pmlXp8ckPcHvrKcBeN/bUwbT8Cuv80IUtli0yCC3VWxz24mNIdaTnygOjybmoYHUFmt2XVDL3MxS+yKLaja6KULEZqMsLo4T416h88VhVj3fuEh36erjqgDhB/Vc40nqfYUFFrFLZy/M99m+YP654xe2EiTqtAuMu/8ukFsFHCE6aSqYrJD8VBDLkAng6V4pgLd+v8f1bodoLvGeUgaoa2pV6ofZRg4pHeM+U6Izxfb9TpgjUQhjOXOIce4g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
	t=1797072555; c=relaxed/simple;
	bh=4fiCjUqnYYkSAZMhfA6DH8R3Ld5SflQUcBLCp0Azf/Q=;
	h=Date:Subject:In-Reply-To:From:To:Cc:References; b=KPrMRqyWCQADKjvvBhCHtnS9JKhM+48Sf1dm9rirWLtMakH1yTrGlWt0UqSSlvtqd3xsH4sq2XoAuWQnp8kECxvtDwVFWpwT5fhnmnSui9RxFzCi8My7PxRWbdT1TF6jDNqdy9CapmTWa2/wQ+QYeCjXw967A9cNhz1c2LG/T878XvWXBe213FPBJ0tohwZpzUPItpOXKaGu5eQAiVe/+uqjmSZPijNKozDkJ+JDIJIFpSlTgClsLWM6vV8BO0gs5OUpXPjj6FJRTSJkAxJl3cXwtmV+TFY91KmtQF+7kP5MLWJuRYOQPciASOokw0WFvfsvP2b8lorNvMxD2EfQcg==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=8alias.com; s=dkim;
	t=1797072555;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4fiCjUqnYYkSAZMhfA6DH8R3Ld5SflQUcBLCp0Azf/Q=;
	b=X5o7jPNp2VwojmGSumROEVxgHvZvwJwGwB3hpO6BL5rYCqP/Heq6/AE+ZzlY/CcwvB5oWS
	B83W+U+BfMRG6mFULej7QEo7VacxJxxjkkAZKZ2KxeAbj4lBIfA81/50NnOdPn9/VaEFPU
	xxUPKzGy71XY5fOhOg0U+kii6TjNM8U=
Date: Sat, 12 Dec 2026 10:49:03 +0000
Subject: Re: [PATCH RESEND 6.12.y 0/2] Fix ioremap of addresses above 4 GiB on
 x86-32 PAE
In-Reply-To: <179702693895.7.17627505963965946384.1854226271@8alias.com>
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
To: Dave Hansen <dave.hansen@intel.com>,Sasha Levin
 <sashal@kernel.org>,stable@vger.kernel.org
Cc: Thomas Gleixner <tglx@kernel.org>,Ingo Molnar <mingo@redhat.com>,Borislav
 Petkov <bp@alien8.de>,Dave Hansen
 <dave.hansen@linux.intel.com>,x86@kernel.org,Andrew Morton
 <akpm@linux-foundation.org>,"David Hildenbrand (Red Hat)"
 <david@kernel.org>,linux-mm@kvack.org,Arnd Bergmann <arnd@arndb.de>,Michael
 Kelley <mhkelley58@gmail.com>,linux-kernel@vger.kernel.org
Message-ID: <179707255288.7.15968784572853284861.1855267367@8alias.com>
References: <179693390501.7.3488757405834672446.1850839084@8alias.com>
 <2026-12-11-1-daily-reply-0022@kernel.org>
 <b264c510-1bdb-4b1c-a5e3-43b6b30a4d19@intel.com>
 <179701735704.6.3040549551865701971.1853860078@8alias.com>
 <a32fffb6-795b-40b2-a819-0da4f70281df@intel.com>
 <179701966063.7.4608772741601792994.1853951449@8alias.com>
 <6b20fa0d-997d-44c9-925c-dfcc1e1e0188@intel.com>
 <179702693895.7.17627505963965946384.1854226271@8alias.com>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 1855267405
X-SimpleLogin-Want-Signing: yes

> > There's _something_ else in that setup causing this whole mess. I
> > have run 32-bit kernels under qemu with >=3D4GB of RAM all the time
> > without issues.
>=20
> Incus adds a bunch of virtio devices like virtio_net and virtio_scsi,
> which got mapped above the 4GB range causing them to fail, and the
> disk device not being present on the first boot after install.
>=20
> By the way, the installer worked fine since it boots the non-PAE
> kernel (but installs the PAE one).

I double-checked this to make sure I remember it correctly. Here's the
reproduction for Incus if anyone is interested (presumably works for
LXD too); versions tested are Incus 7.7, QEMU 11.1, SeaBIOS 1.17 (this
version probably the most important).

This assumes the daemon is already set up via incus admin init. The
Bookworm image can be found here:
https://cdimage.debian.org/cdimage/archive/12.15.0/i386/iso-cd/

incus create deb32 --vm --empty
incus config set deb32 security.csm=3Dtrue security.secureboot=3Dfalse limi=
ts.memory=3D4GiB
incus storage volume import default debian-12.15.0-i386-netinst.iso deb32is=
o --type=3Diso
incus config device add deb32 deb32iso disk pool=3Ddefault source=3Ddeb32is=
o boot.priority=3D10
incus start deb32 --console=3Dvga

After the installation finishes, it will fail to reboot into the
installed system due to the bug. If you want network working in the
installer, set limits.memory=3D2GiB and raise it to 4GiB once it's
installed (the installer is non-PAE and some devices will be disabled
otherwise, that's not this bug).


