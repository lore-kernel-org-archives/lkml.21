Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027922;
	b=VC/lgd4sxtoHQv1avvsVo1l3Vu82MhzKAbjmuS4QLq9eljvsQxE2oyUPvgad4r1d6EVw
	 diShNPVTCkHfHyJmq2OTduInIaQNLDrng11+4VjBsU1NReyNTRf4tfVA7wfOf+ukd6O2K
	 ciRnnHQ/royD3ELyusdvkprYhhkHfsEFuGor2knKsAeJf/lTNHwUTVNDEXwACpxdwy+Lt
	 mJtR1vNZallGrRZzDZ+/iFVmokIYsh3OHRKz2b56XWpfXE/CC6tZYcB8x6NCaxs6EdYUW
	 NvKzbliQVhVE0hwiGp/OqWzhgbG0xc62eXhNXM1vQwbBsQrqxY7UfDFrZ2NZQoD/1vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject;
	bh=WMQUEAccLVRcy90qG4IZOl+qxFWq/n4bjNEWWNAW08s=;
	b=P1BMSBDkvJildBBjBMKBrqhTNj0oNkDYtumP4TIArnbCEBWMi1KReLJu07jxH0IMuP0A
	 ZuNQsSyuyTWhKAVuJWCIWe9dk926fu8wIb5UbhAUGfxH4QtqI23vdYe7FyCoEVuRUh9it
	 zjbRT5D+15MC7RowrAmPY9u5/TLBIqaKcVOExV0XreoLVWCV7Al+/ud5lI4D5hTP3ixh9
	 IbECEDRyFoDM7+uI5aRe3pA1UgHfFIyzc4WzsKUUBgbij3EeCoT7u0MdTygSPDhlHVQap
	 mDKPdvJ3xKFvui823trmMGEN8ljLTO756WzeM249OGYzgA1xcLyzGHIR1znuVuJEQwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=O+PdvdFm;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F215B606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 22:25:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F215B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=O+PdvdFm
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94959217274so161826285a.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:25:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1797027921; x=1797632721; darn=vger.kernel.org;
        h=subject:cc:to:from:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WMQUEAccLVRcy90qG4IZOl+qxFWq/n4bjNEWWNAW08s=;
        b=O+PdvdFmCZ5kBqSXgvCzXJ05gcZmaBVhJuhnhBKWcPPH2PC5SDy5OeRVfSu5wCwyKU
         UeQyyiyY9BkywYSoy5M1LMyqv7yrTo/eL4Ob4ZfuPIZVT1GVNNlvc1FF+vuzC5LSrNpZ
         wFyxYU7YE3a04lImMD/O7AjHQ53zidayqYG6+n2onM2qi630P3g5hhrqTM4MSqFa8ozx
         XH2JQOVbszbkZmdBtHDnWWRkfQUdFm3E9/NcLwMwvSTx7Y32G7bR7oAWvIkRU/q2ojr3
         PRhbGUA8duGPocU3ERPCH5kn84R7PxvDxLcH2dFmFC+xFmkSfe8oienM0Br/dwvDCnXo
         iTqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797027921; x=1797632721;
        h=subject:cc:to:from:message-id:date:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WMQUEAccLVRcy90qG4IZOl+qxFWq/n4bjNEWWNAW08s=;
        b=dry4sNEStSiRsKMACD0U4kbvts3uf+8Um1NSQcMio2Y0rIuYJl46eS7R6DhczrjV/h
         tCADS4/xQgHom9/B9gUUaJ9XMJhm3/Qcq3jNjUlYg9/IBFbu5W1c/XCs0rOgaOdprQZp
         SyIo+vkhQjC37UT/rVop2n9X/+cYWNpA8qZzSHoIogdAL0ANeA0YHTC8e7VE7nxYfk4Z
         ZiK/8RNiAcuTTi/L06xxfMebJWMClXVJ9rqvUAEsjz3xclu73zMUyB4j1qZKZpPC0Fr8
         Jm5r7UVJFk9m7VJvxKvjlmPu8IZ9IvkqvUuf9fAR/bEi30/afsNDYZMuiodhkzuIgL2l
         qZgA==
X-Forwarded-Encrypted: i=1; AL+hErH18nuS5bautpgrkEom4xGnuIPueLcwS3ulrrOQsox/kmOzYTU/v5ObPwPEHYT02VrsVefuVSVyHXcpeag=@vger.kernel.org
X-Gm-Message-State: APuU4Z8c3T9RxqXB2kwKqtvWNoi5R/RX5ZOS/0yCn5KH3fI8s+KISF9O
	YrvCMHpMOya4+drbpkHNFXGx+aMl+zRBv9+LN7Bm6zi/rB6zWnRSS6BtJe1wCOHfRoE2uINNLcj
	Iy3k7QQ==
X-Gm-Gg: AZFdTZcxn4pBJRqyAJueGhGsMLl+Wqq5efY/F1Rvm3H2uIdhZB03Al8dVjBJ6Gsmpww
	hD3xC8pJ453lv/f9YdUl4q2PI0H5lum11pBTb02XoKQSX8D15+zG8VutZiJQkQROk9P0/CorEdD
	ue3WWD47KAC49azgFRbITDckpjMYWNfIf/4RgSBuzbX/msKMlZUvVpXxu+85wn+O3Sc5IeQUOOz
	iHOC+QtORsnDbrXV/rFdN1hnxzp2bRSnc9a3juWkLGVsVFaaFJzne/Fze0hfxSdNawiwnyo6Xsa
	Lq85KxJsrtv/kd9Eh1fMho2NTUQ19dagBMQVuePiPBlZ25/rctassQlHn7n7T4va07j6DSeX3qJ
	knUEcV4lTuTnGDUMrdBb5eLftR2Rdwa9Iglx4TM42sTGD4le6SRrkBVF6XxU+NSBY2roibowA6P
	8DbgTqTeOIwmnnHQfOFTn6hooLfuvoyj5m180n53h2mTx75Wjv2M9Wv6A6cbN0eDoJYXr1Ui8LN
	tIamiIZiWoNSej0XOptI44wPgG49q9NH/SXjUOJInd8Qfd0DRPkp9ObVri/IhKLa6iTeTiq0SYl
	tCwAlrq4mi5RGdh3Ec9jxsDgMae67F9NwzUIiUFsn2V4oHFVe+ZcNAVqCLo2XmiP69fUvRbwa5v
	0llfIymqVkwvvHzi5kQKcaZDkaU/5N/uta6teSamUYtX/oXajVBE=
X-Received: by 2002:a05:620a:29cf:b0:93f:3bb5:5452 with SMTP id af79cd13be357-94ae6df5df0mr667151885a.15.1797027920852;
        Fri, 11 Dec 2026 14:25:20 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4a4b293sm328866185a.4.2026.12.11.14.25.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:25:19 -0800 (PST)
Date: Fri, 11 Dec 2026 17:25:18 -0500
Message-ID: <cfd39d6fc7f9c03e7972a42af67256b4@paul-moore.com>
From: Paul Moore <paul@paul-moore.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [GIT PULL] lsm/lsm-pr-20261211
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Linus,

Two LSM related patches for Linux v7.4-rcX:

- Fix SafeSetID to check the GID when requested

Unfortunately, when a GID check was requested in SafeSetID it would
mistakenly perform a UID check and not the requested GID check.

I'm carrying this patch in the LSM tree as Micah, the SafeSetID
maintainer, hasn't had to send a pull request in some time and felt this
was the better/quicker option.

- Avoid a potental problem when auditing paths after task exit

The common LSM audit code potentially has problems when logging
pathnames after the task has run exit_fs() and current->fs is NULL.
This patch avoids printing the pathname in this case, instead opting
for inode/dev information when the inode is available.  As a side effect,
the fix also consolidates the inode/dev logging pattern into a helper
function which cleans up the code nicely.

Paul

--
The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce364:

  Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/pcmoore/lsm.git
    tags/lsm-pr-20261211

for you to fetch changes up to 6fcbf4d870209160f85553f3c8dacef771cec0c0:

  safesetid: use real GID for GID policy lookup
    (2026-12-09 20:38:22 -0500)

----------------------------------------------------------------
lsm/stable-7.4 PR 20261211
----------------------------------------------------------------

Drif Abdelmalek Mohamed Said (1):
      lsm: don't call d_path() when current->fs is NULL

Sung Byeongchan (1):
      safesetid: use real GID for GID policy lookup

 security/lsm_audit.c     |   70 +++++++++++++++++----------------------
 security/safesetid/lsm.c |    8 ++--
 2 files changed, 36 insertions(+), 42 deletions(-)

--
paul-moore.com
