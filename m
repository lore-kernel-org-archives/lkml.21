Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938325;
	b=UBLPp//BxkDsOOv1PJf0uz8QUAbNG7gV/J1B6v1vdSJn/8V3n0XLnVySMbX0mEfgSg6x
	 BkHzxGWSaRLYG7OIouq7MfcD4BOeS3YvKd5MpwM7Zt09KAV0T0/gpAUMnB9XEeDPmAA8p
	 FjiGzVsNm09MLFFN8zSmCaDKRb528Pl9g2Kndj+24nzaZIVF1u4ZP59LDpPWlbBjBM6b8
	 66khK5nc6SepfemvI0Xd0vJ4Tar5cdHyQ9shSX2fh38OGNugYJwUBNKD+86839rZKMTSE
	 65WF53OpIZO3AnM9T9Ofjxpx1l1vfgy+nyKbPC3icMHOWmlOENE1HB4amEpATQkPxDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938325;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ClzCFkqnBs33fxhMYXx281jggjpTUIZr3GhCjYnT0ic=;
	b=dsu+eUpeR8z4P0DIJ9kH+rfpMuR745KLe4+pv7S9JXu5jhOtIStfRqPNrB92qYGGjfWq
	 pOsv596SKwkGnKfmh3gUNAhR78g3JQky5SOBgioHepwix4rnEeQ+g1X5bV1nG+Hy3nHtV
	 m190k2e5v+nU4Xv8OkIHGVEsUf1twI6nEo8JcswbS1jVxU1kNL8eYxdyIJvKuBF+hSUUX
	 8eVs+4dqVsooZhMPNAtqS9J8tMYCDQQggZHFeGVijDpX5NBeEK5SyYcXzNZH7arHRinBo
	 Ay/EyhQ4JCjXbMQnTL9zTt0S3bajGdtScZorPSW++KdZqEIKPHnXK+NfStp21Ui2/eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b="AW93Fno/";
	arc=none smtp.remote-ip=109.224.244.121
Received: from mail-244121.protonmail.ch (mail-244121.protonmail.ch [109.224.244.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2BCD606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:32:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2BCD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=AW93Fno/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796938322; x=1797197522;
	bh=ClzCFkqnBs33fxhMYXx281jggjpTUIZr3GhCjYnT0ic=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=AW93Fno/FtbD7uYHEVetm20JA6XwIOQMkpZozZAWbbAjGHCU9GLerClOXprwWlfcN
	 aKqXEyeJgphIchIQx8AUmkI5TVkeg/3yeeJrfSfjuii1w6VBwyrXkxQBWavw6+XnoO
	 SNS6NxbzL3BVIJXtTDMWI2YN5e5qKQEv5tLaP9cl+NbzEr/9yRYxZgYXkLJk071IYh
	 cVg7lvDVbqm+jbFQe80+SwwZSQdc7rqSHrtoRqgiU8mr9msgFZKFCj1OWWSgz+5Uf8
	 1nzmeG3yOhj/dKq0M8Kf9DM9gjTv+HT7plueHaRNWj64j6ry7p66aTbFdZYg/d6kiG
	 uqklIURqXxsGA==
Date: Thu, 10 Dec 2026 21:31:52 +0000
To: "j@gnu.org" <j@gnu.org>
From: Scott Wells <gscottwells@protonmail.com>
Cc: "tzimmermann@suse.de" <tzimmermann@suse.de>, "maarten.lankhorst@linux.intel.com" <maarten.lankhorst@linux.intel.com>, "mripard@kernel.org" <mripard@kernel.org>, "airlied@gmail.com" <airlied@gmail.com>, "simona@ffwll.ch" <simona@ffwll.ch>, "robin.clark@oss.qualcomm.com" <robin.clark@oss.qualcomm.com>, "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v4] drm/fb-helper: Keep blanked outputs off across restore, hotplug and pan
Message-ID: <CV2Njm3wqTLeAsIZWEetxayGjYbUTDFRF7lE3IvQHY03GT9XP763niFFa6-N-3YbDrH-Z5i3Vb_eQ-eg4UKhwwWArayW_cenGEs_e_grLQU=@protonmail.com>
Feedback-ID: 4313314:user:proton
X-Pm-Message-ID: 4dfba5514bef683d70e6fbb0ae822923bee23c2f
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

Hello Anush and DRM maintainers,

I reproduced the blanked-output reactivation behavior on physical
NVIDIA hardware. This is a corroborating observation on an unpatched
kernel, not a test of your proposed correction.

Environment:
- Pop!_OS 26.04, kernel 7.2.15-76070215-generic
- Proprietary NVIDIA driver 580.178.04, GTX 1060 6GB (10de:1c03)
- Intel UHD 770 (8086:a780), Core i7-14700K, MSI MPG Z790 Carbon WiFi
- nvidia_drm modeset=3DY, fbdev=3DY
- Two NVIDIA DisplayPort outputs, 3840x2160 at approximately 60 Hz
- COSMIC exclusively on Intel; all virtual consoles mapped to Intel
- No NVIDIA DRM clients or checked device consumers reported before
=C2=A0 the controlled test

After verifying that fb0 and card1 belonged to the NVIDIA device, I
requested framebuffer power-down:

=C2=A0 =C2=A0 echo 4 | sudo tee /sys/class/graphics/fb0/blank

Both enabled CRTCs became inactive. I then opened and closed the DRM
primary device without issuing explicit modesetting requests:

=C2=A0 =C2=A0 python3 -c 'import os; fd =3D os.open("/dev/dri/card1", os.O_=
RDWR); os.close(fd)'

Debugfs state (/sys/kernel/debug/dri/1/state):

=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 before open/close =C2=A0 =C2=A0after open/close
=C2=A0 =C2=A0 crtc-0 enable =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A01 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A01
=C2=A0 =C2=A0 crtc-0 active =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A00 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A01
=C2=A0 =C2=A0 crtc-1 enable =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A01 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A01
=C2=A0 =C2=A0 crtc-1 active =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A00 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A01

The framebuffer sysfs blank value remained 4. Kernel taint remained
12289. The outputs became active without an explicit unblank request.
The sysfs blank value is not an independent TIOCL_BLANKEDSCREEN
measurement; my test differs from the automatic fbcon blanking test.
State was sampled before and after the open/close pair, not between
those operations.

The NVIDIA device had previously been detached and reattached during
this boot. I have not yet repeated the test following a fresh boot,
traced the kernel call path, or tested the proposed patch.

The available System76 candidate (85665d8) still uses the older
DRM helper layout. Its unforced framebuffer restore calls the ordinary
modeset commit, which passes active=3Dtrue on atomic drivers, without
checking the previous blanking request. The candidate has not been
booted or runtime-tested.

I would be interested in testing a revised correction on this hardware.
Please let me know if additional measurements would be useful.

Regards,

G. Scott Wells, Security+, A+
Senior Systems Engineer =E2=80=94 Enterprise Endpoint & Directory Services

Savvy Mac Systems, LLC
Cross-platform systems engineering (Windows =C2=B7 macOS =C2=B7 Linux)

Website: https://savvymacsystems.com
GitHub: https://github.com/SavvyMac
LinkedIn: https://linkedin.com/in/scott-wells-7b4b615



Sent with Proton Mail secure email.
