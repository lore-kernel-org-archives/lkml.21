Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048150;
	b=LZD1QlFDm8fdmJFctGlyb16Z6tQnzJHh77OUKvPpOjYciX60mctcE2gId6VT+2VdUl+K
	 JbHVAbFaequRGTd1l+e54P8d6JGu19ABFE4a/4FiwvyzAjQ4+4Xsgg3uSBsYwssX1aeEP
	 /KDQy+Urkh7QwIa55pSlTpADJeUuVHh+ciwKXFr+hSPzPBhywidYOhCMglDlVRxauwrrf
	 8R0qzfxCG5trMSgEahmdccg71gCpbyFcOpvGYGk45v8zw2RuI8LgMTIC01JJ2K3IOEikS
	 6qY5SYmhbWpRS6wNxHLdvEOKSVP2k43tgl3SNqE62GjdRvveyTkYyHzwC5QCYgG8FIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048150;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=VSdTgZOV7utbEoxIMYyL/Tw0Pd78jLFw+6VW8lheBKo=;
	b=0PeFSljTcwrmdxuJ7jaHXbI/DS2Oo/ZsOlCrdAVDI53gUzQt0bXOgHNu1xp1d1DvBHhw
	 BzQy4EgAVawDLo5E+VasbI9H1Pz+05k1FZiU24nFr46DrgMnVLaoHzaV7DImRVMHC+99A
	 vOm4OI1XFja0gOojapNoYM6+Kg5Wvy0nBGKyxA7LzmEbYlR4ARjKZCgC/x1gkG2xB6N+G
	 DKiz5GoFzmUPLONRsn5gdcTw60QD13zfV5J0P7nuXuGtgdudvCSrsohDJUt8J1N7K10bQ
	 ZzExR3/u6zmog47PH0jIIK96FuFILc3nAuPZsTVXkn9thXHYOwxvDtQ05dz6KVBiLTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=Z0ixZ8Nz;
	arc=none smtp.remote-ip=185.70.43.102
Received: from mail-43102.protonmail.ch (mail-43102.protonmail.ch [185.70.43.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E2BE606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:15:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E2BE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=Z0ixZ8Nz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796048145; x=1796307345;
	bh=VSdTgZOV7utbEoxIMYyL/Tw0Pd78jLFw+6VW8lheBKo=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Z0ixZ8NzUPbZ1tvFeunftv4c+Q7UH+7RQS7jjXd031doHVysgm8jXPs/NxVTHhPXW
	 tpLreGIB3n7ScmEGGyQYFHDTHCdqXf522EYHQZsP//otik6l5rCK9H+03rWQyx0xfl
	 bPT3Luxh3KueEUVU0pPWJ9/gOMr3Gm4O2y8UGVaxYu9SM28Ojxfv6zMlBwHCA6zyE2
	 r0l3sQm/TjovhAKrOs79NIYn6kiUYYe+KbBSCI99tB3QajtLAd7nA5xF+UbOAAFaw1
	 Q0kHxipPk75EGLv9fMHVOwCLnreBnZ9/0bFP3kMZYARWqMHRJ0+xEo9BDMEA3vDln7
	 LeVOhSlkwD9GQ==
Date: Mon, 30 Nov 2026 14:15:36 +0000
To: Fuwei Xie <12313607@mail.sustech.edu.cn>
From: =?utf-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, Zheng Shuyang <yhshzh0@gmail.com>
Subject: Re: [PATCH v4 0/5] platform/x86: huawei-wmi: expose native firmware power profiles
Message-ID: <Lctt9fo-NsAMla3nd_ry-cvQMz3Wpihli4EPJZgRd3mbK7TZIOmd7Nx6H-dC9C0kT5NU0QaNOdNi8LfG7ZGDQUDT4bnteKs5ooIT_piOFYU=@protonmail.com>
In-Reply-To: <5556899A230C78D1+20261130101218.243426-1-12313607@mail.sustech.edu.cn>
References: <5556899A230C78D1+20261130101218.243426-1-12313607@mail.sustech.edu.cn>
Feedback-ID: 19860221:user:proton
X-Pm-Message-ID: 29e975d1c3d29bcfb20c96efb5f024ed99e46eff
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

Hi Fuwei,

On Mon, 30 Nov 2026 18:12:09 +0800, Fuwei Xie wrote:
> I tested Eren's charge-mode patch on NbF-XX: writing 75/80 moved the
> EC from smart-charge mode 4 to mode 1, the thresholds read back as
> 75/80, and charging stopped as expected. Eren, could you test the
> combined v4 + charge-mode tree on CREM-WXX9?

Yes. I built huawei-wmi.c from c339f4010dea + v4 + the charge-mode
diff from my v3 reply (rebased onto v4; only its context changed)
out of  tree against Fedora's 7.3.4-300.fc45 kernel and loaded it in
place of the stock module on a MateBook 16 CREM-WXX9, BIOS 2.32,
with tuned-ppd 2.28.0.

Power profiles:

- Switching through sysfs, the GNOME Power Mode menu and Fn+P turns
  Turbo on and off, and platform_profile matches the firmware mode
  (GTUB) after each switch. With tuned-ppd started after the module
  was loaded, GNOME also follows Fn+P in both directions.
- Six rounds of 50 fast balanced/performance write pairs (tuned
  masked): no round ended with a stale profile (v3's event handling:
  4 of 6).
- Each write still produces two WMI events here. v4 re-reads GTUB for
  both and sends no extra notification.
- s2idle in performance, plugged in: the firmware cleared Turbo, the
  resume callback re-read GTUB and notified, and platform_profile
  read balanced. With tuned-ppd running, GNOME also showed balanced
  after resume.
- Unplugging in performance: the firmware sends 0x2a0 and the
  profile follows to balanced. Writing performance on battery
  returns 0, the firmware answers with 0x2a6, and platform_profile
  reads balanced again within 10 ms.
- Unload and reload are clean, with no unknown-key messages or
  warnings.

Charge thresholds:

- With the module loaded, the thresholds and fn_lock_state read the
  same as with the stock driver (40/70).
- With the EC in smart-charge mode 4, writing 75 80 moved it to
  mode 1 and the thresholds read back as 75/80 (sysfs, GBTT and
  GBCM). Writing 0 100 leaves the EC in mode 1 with no limit (not
  mode 4), and 75 80 after that works again, as do the battery
  start/end attributes.
- The driver reports the thresholds in modes 1 and 2 and 0 100 in
  modes 0 and 4, also when the module is loaded in mode 1 or mode 4.

The combined tree also builds in-tree with W=3D1 and sparse whitout
warnings.

Not tested: hibernation (disabled here), charge mode 3, and the
charging current itself (I checked GBCM/GBTT after each step).

The only problem I saw is in tuned-ppd, as described for v3:
choosing Performance in GNOME on battery leaves GNOME showing
Performance while the firmware stays balanced.

I'm a co-developer of 4/5, so feel free to leave my Tested-by off
that patch when you carry it forward.

Tested-by: Eren =C3=96zen <erenozen@protonmail.com> # MateBook 16 CREM-WXX9

I used an AI to write the test scripts and
I ran the tests on my machine and checked the results.

Thanks,
Eren

