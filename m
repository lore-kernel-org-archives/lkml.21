Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798726626;
	b=QGsHW9eCRomQ7aHYNt/sj10rDKh0YvyBLXhuIK7XemfXLXKWrkYy21lJwX+wAyy9nnOQ
	 OtmklH23M+SIvsf7Hr0/AWkBvoMAe7fMwiPFlo3OACwygnRst9blISBvofo9TPUyfFAj4
	 qd9oSoC19ac3mwYwdy+TKxdHX+DUpBK5QYTy9KgobAK22Pdy4DWAk6Eu7OtvSyxzBmeV5
	 0NR7p4F9zvG2pz5Y13olxxJCVh22HHlPFrTbtUcP46SvH+ggspuH6MfpiQyTOYCTrr+MT
	 m8hSYcyMJhV/dacVzAkTWF7W+hHO/JeSx3HOH9FW9gxRYOAWUym3hJdDEV7QH+yy3NQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798726626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZpeX3pjc2Del6NkFFnccGCaDR8I2YyFMD1N2As3dbu0=;
	b=S9sNuO/QWO4Ly2fWr0/2Hg555KlxVyhgLm89vyAWKVSNwkAFmuMBA7DZ3vlJ53FGuMpM
	 yBLLZNGAi9AAbVnO3LOQ38m1d+LH9+BxtgPREKTsVjvruF5zGYh10VzD1cIUqsK958ilO
	 9Po7shcPGLki8sHRrka9iSwmEIXJwMHen0COcWar0r1Jitr3CWo+hFG9Y5AG+ZFKMIwpN
	 Z1WaUMz+tBTp7OoNjDzCVpFJyDLpJ1bgTSVvLxcyZ+egU2ZZwbOwr/8o9ErS3KRbRL1zS
	 UH7H5w5MwGKPXeww/Bc0z+VlAv4atJUDu24lL+NtpUILJ+TGI135rZ90HD5kKvjTi1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ovTHPtI5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6301A606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 14:17:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6301A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ovTHPtI5
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f738ca2c22so48283705ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 06:17:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798726626; cv=none;
        d=google.com; s=arc-20260327;
        b=p/ZpDdZcyQ1KjVkzlwRCGxwNxH8k2Y+95jpWs57QQTE13Y/FiHw2+D2osOvpDaQAuz
         dRXyc59FQpvvR2TfFzkQ2svHvWkY3yiRZHLqccIm6XR0rL5VXIbyMovPskyE5MwYcdAv
         Z8Xv92yn8JHZh0/Cii2KYYs+5xO3AO2ZzGWt7vhQIwDhmuxvOcEMkXDApY8Vi6TU+0YH
         4QbSq8WB9rAfN+yc98B/w8+JDkyhENARjwUtwvuAwgiiAq6TdCBNqUtzC03G7SujLqsQ
         KTrB4C94tZct8QpoO7PuqGeZXtjEQFD0HimdDLqUOyQjZT4HsV4+UiWqVTbywpDhFdZV
         S3Jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=ZpeX3pjc2Del6NkFFnccGCaDR8I2YyFMD1N2As3dbu0=;
        fh=7kXNHNnjwmbx+yFUHdW7LpZtYvs5YVRUY7Tuw5zICdc=;
        b=hAXxLImZx8EklYZ0E8WjxPxZa54ADjyYXxL+URBwq3aerT7Gmbe8xMCScRllnTDmEc
         M/ScyOXxqQKrzJW7aJBqSiJirXH6D8O6cJ2a/t2+QaLct8uBKk441ykRHMAXg+/cRwL5
         roNhco3UVX3GpMAyF/cdrH0x7eVUM/an/WwTK4qDRI+Vl517A11sFcHOQiCHqUw0O1NW
         INcAvQhIxlhw0heiPXUl7HWZZ50O9jLDfK3OM+C7nvaP1XUwsa0ijMk6dJ8JBOApivIM
         Md65ztD5aswOQb60/vLsOzirlvKr4wtPfqZ+tgw6OBjkK3GttN/k5I+RVxAFbaHO113A
         hQlQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798726626; x=1799331426; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZpeX3pjc2Del6NkFFnccGCaDR8I2YyFMD1N2As3dbu0=;
        b=ovTHPtI5tM+mKrEI87FL3b63x/a9pDAcrP0nt044VB5exSg2bsoAlBcIcGxU6uLd5i
         j0PsWmqx6XFrdINdNlFjxBc4q6Cpfxy5POJruClUgTDBC2WWan+xAab/jjJZXlRS3RFp
         nvCEujdow3ybYyVP3W+xTKwAOaY/qKnCgmMXTPY2HLB0dohVfvde8mb3jB+4PjvLPPxU
         ag6j/LBpaFpeZtQxnVe0zlj9Vxv7ciWf5ZRLsbS1Y4qpb/uCdyagBmP7XN0wMHcmvyFP
         3DFZR2lXUxbKdXz77Fk5NtRlsLUE8iArL8sknaj8Cera4tnDpqhKobmefzryaSUFGFQ/
         Wnig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798726626; x=1799331426;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZpeX3pjc2Del6NkFFnccGCaDR8I2YyFMD1N2As3dbu0=;
        b=If6rF5TPXKNrtefbGdVvWWLbbDACj0/TulrGkEmqO2+hYgRAlg82VgyYWltRptspym
         UcMKyhrCQ37D1DJCo/Qw6MYUx2WKsB4WygXPsJrMfAuUyBfYHwQOfGLv9B0k4CFWERDA
         uRtCWLND9VlPj3mSnNZkDKIRXv3LciQo01oHto2UTZlmmf9i3qpTWebJ/PRYHibGLfNN
         CxQ0tFS+zZ2pC5iuVw2Xn/Zmk4IPHhqqHaWl7tB3uHMI5f5lt9OIxEBgsAmXvq9yycBj
         zzmAgwIX2hgwLUz2kciGKxdej0J03cM8pblgNECFgBjmiRiPOHG+IGMB1BGpXFmh/5xX
         isPw==
X-Forwarded-Encrypted: i=1; AL+hErF7/J6/C/mr4BVJ/N3dx1Dbi89MaJGKGW1QAJVB4JV0UM8OLaszgGX1j90X045BVzZYJrlFAdxZ+SuPR9c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjaqliuYShEu/9wr65hrD8cQFEwgVWzpVRgKaZCLI/leucstcT
	U/ms5EOiNumz5nfkeO7iuEx8KGXc8GlszVUWVnCUoKCiJNzane5SnShcNS1fVkNkdPTslzjg2e/
	90mi02ezqagkrz9esfnJRSF8ZZpf4dUg=
X-Gm-Gg: AZFdTZdasMJ4EFIMp42XjBbocKn/He3fJMNwJzMOUO7nlEPErlk7a6kscSAqI93lxsq
	LJZqV2BQ7BVhz/0KckwV+GywlHaV/lE4hltWteewhGl3Tl5f0vfnjqoOe8Pv4D45l1dhO2MJwDe
	56W+uk4GHGzTvFiV/RiovoxbLWjaZkDo4NbL/3g1f1w27vBceYylJ31uPO3pNwbzWxCz7bis+uZ
	2ZWuUlQLdfvsiuOaSTgu56chsNnGJhdptORJu6IsANNnzG2xLA6EKfF9FO89JDSIOr/8SRQ9dgP
	hxliJ8FZLt++q1QV7Vd5L1SmeoLgv7z7gsmllW1adV9VnjMKPN759qWYp0VLM3o41PzY+uhC68H
	3Hn+lCT2BMqBBr8zvsIlvQRgApAbvSv948ZjuprTJFlyEWiaBgb57KAlFUsUn5Cf6gf5/gokaQG
	UZgGecJpRorQN/dt5g5cZfWRS0cweyj9IE/PaaCUHzat42Zo8tLvz6q7UVynkSrD1BDbmNcpIGm
	WI2
X-Received: by 2002:a17:903:2306:b0:2f4:9a77:25ca with SMTP id
 d9443c01a7336-2f772372be4mr254961805ad.56.1798726625538; Thu, 31 Dec 2026
 06:17:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?Q?Jo=C3=A3o_Peixoto?= <joaopeixotooficial@gmail.com>
Date: Thu, 31 Dec 2026 14:16:29 +0000
X-Gm-Features: Aa3M54o_ho7j80EewswsVSleqtXB6Zpbc9zMSsPjyvJfmYItLcjvS8v5ssQvQCI
Message-ID: <CAHuv4WST5ydoC3HGjjxZi5fsmeA58r=M_Oxq7pujygDJ_0V4QA@mail.gmail.com>
Subject: [REGRESSION] firmware: arm_ffa: Tear down driver during shutdown: hang
To: sudeep.holla@kernel.org
Cc: jenswi@kernel.org, sumit.garg@kernel.org, 
	linux-arm-kernel@lists.infradead.org, op-tee@lists.trustedfirmware.org, 
	linux-kernel@vger.kernel.org, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Sudeep,

Resending in plain text, the lists rejected the first one as HTML.

On arm64 with OP-TEE over FF-A, "reboot -f" hangs while tee-supplicant is
running. It started with commit 3bb3e80faf21 ("firmware: arm_ffa: Tear down
driver during shutdown"), first released in v7.3.

The shutdown callback now runs ffa_remove(), which unregisters the OP-TEE
devices. tee_device_unregister() waits, without a timeout, until every open
file of the device is closed. "reboot -f" doesn't stop processes first, so
tee-supplicant still has /dev/teepriv0 open. Trimmed trace:

  INFO: task reboot:155 blocked for more than 102 seconds.
   tee_device_unregister+0x4c/0x90
   optee_remove_common+0x78/0xf8
   optee_ffa_remove+0x8c/0xd0
   [...]
   ffa_remove+0x40/0xc8
   platform_shutdown+0x4c/0x68
   device_shutdown+0x210/0x388

Results with "reboot -f" (f69035c81d74 is mainline in the 7.5 merge
window):

  v7.2, tee-supplicant running:                       reboots
  v7.3, tee-supplicant running:                       hangs
  f69035c81d74, tee-supplicant running:               hangs
  f69035c81d74, tee-supplicant stopped first:         reboots
  with 3bb3e80faf21 reverted, tee-supplicant running: reboots

A client holding /dev/tee0 open hangs it too, and so do "poweroff -f" and a
kexec through the bare reboot syscall. A normal reboot through busybox init
works. If tee-supplicant is killed during the hang, the reboot goes on.

Do the kexec reports behind that commit need the partition devices removed,
or only the notifications and the RX/TX mapping released? If only the
latter, shutdown could leave the FF-A drivers bound and never reach the
wait. I haven't tried it. I can test a patch.

Setup: QEMU virt (TCG), arm64 defconfig trimmed to QEMU virt plus FF-A,
KASAN, lockdep and other debug options, gcc 13.3.0, OP-TEE 4.11
(b124438b5205) as S-EL1 SPMC, buildroot with busybox init. I can send the
.config and the full logs. Not tested on hardware or with systemd.

#regzbot introduced: 3bb3e80faf21

Thanks,
Jo=C3=A3o
