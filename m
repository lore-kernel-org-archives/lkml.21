Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797620223;
	b=c5P67S4Aimk5k12t6cXB2xKE0xUD1hMIVLfqE6LpJCe8DE3LJ1w20VVVi2d/lKIaNqyz
	 yXlDjXo5tCkyeW2EUJCI9Lxh+3gl+WIw4ar1EFKHMnpq+2kJyw4AZhL9Li/IkDnea3sDe
	 ylvGWTmvh8TrEQ44y9tTa9Z59MSu5/SNAPEIDxGMAT4C33fsIuA/MfSfb7EgHQkF237ie
	 HZyAGsJCcXDltBTwNj7O7+I4a1p1+B1igaDrM5LlECds2rYI2wCsT317U0IxOpACgTLAN
	 tzLoEV1c4GR7dbgF9HudzsPTf7qwbu3i9IOrhtL/Fm6XPrlZMPLyCVdnYvQdVQZhY/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UTUt7WvSVzwWupbgMb777EwU//WQRg36owBm8PDwW5E=;
	b=BD2svi51umLU+3uzunraFrurt2vUKR8ZU2Ss1KZuTHNqZ0B0+L+lHqE7qZP7Xqs/2aDm
	 48wCDQWgAc0SnDkIG8J/v6iHfSrLevJNjrcOBxoyKQyHR1Biw4l7jf7FwHQMdsoOEbD9N
	 eMoP7f2TYIixRRY/pBJUdwJCIwcMLNmlbhSDhBF8rDd7GANk6mN8XRyN0U4x4D4YCZDrY
	 oGBuimD3F710IxIjl7Jyop8X83fKesvZDdZ1pmyTa366Xnh13NVCi6poof2fIURP2a8Sn
	 pS82wK8QMY5EhOwyYRpmhH7vrsy6MXIWJjirCyS7t6Q+tMcbd3Vie2mWUzVNNJR+ybA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGv5K9xC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.48
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com [209.85.217.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83CDC606A699
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83CDC606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGv5K9xC
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-7dd738aabbcso566214137.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:57:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797620220; cv=none;
        d=google.com; s=arc-20260327;
        b=cPlFDLQ1eOZ/c9FqRtx/fZyw2tLYFPc+1zSoeuDgz76xpS0kGw2nyqgD7lt27eYZ30
         r3vhiX37OGAaftHz6YEHwOFwvQRvnMDTbSlAsuu73aPd9cYCFjrF3OyWucaVvFM0Phzs
         xxI0EBUjEBu8ixPPS58j0ltZHRN0S1CvlmdvzlHjxPHadmwHzBDoywRCIbdkCVpcbY2p
         LV+I22KpUnQRNONPjXIUtM8WGv/RVKY4rvThKlda9kFR/P/5SRkp+oPcN21JenM+VC4V
         tkJr75OcXAPPuM7w8qJIWvAFl+Fw17kB5aU5ZfBa62+JBLaI7lDqHaZBAefNGrMMVUrS
         h+ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UTUt7WvSVzwWupbgMb777EwU//WQRg36owBm8PDwW5E=;
        fh=zcbng30gkdVaY5F/9Zehzv0J77BzDE2NQHBRVyA/ZyI=;
        b=burKGZRGzeso3hsEhnX7UqW03yX2WDnEgGkSUDUqKq+wTFeSLUzMQwkEm3jv+DYbeW
         2ghPKCAHm+Y/zFz8N+y4TLxlJGWgkmxw5FJOjYL009OVwAGAilzTY1O1cDjkSN1UV5t/
         4p6ldkbS3Mwo5Zd6KaSKL/k2XtVCcKoTeGTL708PNRP7fYS6w2p6sDwxEh7DNLzaG3DL
         mcLPJVZmDjiCVbYAN2mk5qV9B9rr+bhVBZ8p9vIaJNeAwlhJHRKywwIGsu86sMa1/tS+
         cmZxIKE5dKbKTW0eHeZ05WIpof2ufVYq+V8P+eMNaKSrAvmlJVlBoTMK+PDFmlA2ouIK
         QQqA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797620220; x=1798225020; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UTUt7WvSVzwWupbgMb777EwU//WQRg36owBm8PDwW5E=;
        b=CGv5K9xCxACcIhAQfuoqi37WNvyi1uybmceIJonkGBWHUmZnnDj27iL/5uym5Xat+1
         wi1AuRuq1Jm7jE1iBRCFSMdx8vmAM8ts4wPHSYODR+R7FcVC7xWYUnRAxYp4UXATrG9L
         hqOT6yWrgBgdn6nTlURiZMd0IDlryYqmvLObEPhtnY+Ddc7FAEeK2yd5lr5s4ypDRd+s
         6z5R81tNnc0wBquuzJrN0e6T1sO1UVIfSla591SewBL/vyyavA51h+xq129jp4ar+UQ3
         SB559KmKq6MsRPNgMi+L3AJVXsOYCP6DpTsUwojwVRiU/nWKSiB9G3tNfQ6YsESUvLRF
         kghg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620220; x=1798225020;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UTUt7WvSVzwWupbgMb777EwU//WQRg36owBm8PDwW5E=;
        b=P+G2Lu6ulkE4Z/+ZvepZe+KyKPVAAS2i+fARJRJznYjHWlOMSAjjClpaqHEHFyGHvx
         0BsMhLdDn6heqVeX9tbSosWpIWmu/z9w+Q3CHQvguJIxg/Ap0cpQXM3otY06KvAV7uXr
         hQVakTfejsXYufF2QeZdPqGA+sP7kYDe1QMBejf7ixVtbJpnIGkumu6KYMWMP9dYtqcD
         fNb3RLPMZu41edooXO01VO05Q7tSc4h9R7GE+rOxa+01/SKAi3BLe5Gn1DOYGLn1QlI7
         X7KO2rBHzDQ9ONLpuwtJ5cXt19/XFxvaJVmfXJwfFP0k4HX5MsJ2F6rBY2i+s8/+rV23
         4yIg==
X-Forwarded-Encrypted: i=1; AL+hErFPH33T5JrX1FihuDZiKFbzIW7HeDyFIu+CnoyS2vlUjJbF1O2oLgzpg3pu5LYy+SSGRyJBuxoc5Apjdo4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQX6yedqDadj1uIGe84oyyqrQ3DH3i3O/c/Hag7kcwvzqBD0yg
	L2t67FJ1f+W+O82zpGEtObxp5l2EgMya6n38tzs58SU0Q71U9gRjyTQoRN/pIeZoeGTyLXnbt1Y
	qJ5nEqEAZjknrgwUsQXGYRf1hQhhaaUEuWw5+nZHgLw==
X-Gm-Gg: AZFdTZdRb7GrBEERJE8l7O+PniTq05hM5mgzVfOKMpHLsgalYIfDcxFSg1CZoAxJhJl
	ohJ92PBzzcCJxmtyvvbwnysSF2njHYT4WWSnvift1W7acT+3+j7/GwW+gd9RScV7ABRxZCv5nrH
	wJLzu5pEFhKyzhj2sx2w57S5SJl24/X2RKvNelGjITE1H7NYboJ+q/3U0A7+u054W6EFmxN6oJe
	z9S0MViefk322nNO4swwCBYBRUMo3kgTs3mipYMMFxVEU+x/oXup3WB+eGE+oDEG0aedzGVFtcQ
	96aUw1G8K9jDH9JBnj7qrUdV5/wxFIFZj2GU/j0lJs9VhcJRLkHmSR2mistbdOwSS+jEpQ4vzEi
	3O0NMVxsqBj1adqHj0pAi2zvp7ExhS/pnZV9kKYu4nHzOk6Z//xiFV/CUMuIWBRoS2UXUNPCgRK
	IahLa0UHE7CPqEA1aVzu/0kqVN0ikVGDI8UrMG
X-Received: by 2002:a05:6102:8658:10b0:7dd:7ae2:4566 with SMTP id
 ada2fe7eead31-7dd7ae2541cmr1189883137.10.1797620220252; Fri, 18 Dec 2026
 10:57:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAO=70tRTYb+MT-0Z_67isNB_pcH4kxuFTanaytiAKO=mnej9Zg@mail.gmail.com>
 <87y09mmz0r.fsf@trenco.lwn.net>
In-Reply-To: <87y09mmz0r.fsf@trenco.lwn.net>
From: Daniel <florindanielflorin2020@gmail.com>
Date: Fri, 18 Dec 2026 20:56:47 +0200
X-Gm-Features: Aa3M54pJYwLAXAqfmhOZuRaFac91UcG1_UcZUBFO19OtVhnm-z_W6sIUdRSh_Tw
Message-ID: <CAO=70tSh5+0iECwcrNyxwUJsNCMMVoUDERdpBt5DNsXLbsb+FA@mail.gmail.com>
Subject: Re: [PATCH] docs: proc: Explain how overcommit_kbytes affects CommitLimit
To: Jonathan Corbet <corbet@lwn.net>
Cc: skhan@linuxfoundation.org, rdunlap@infradead.org, 
	linux-doc@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

From: Daniel <whatmanhere@gmail.com>

The /proc/meminfo guide gives administrators only the ratio formula
for CommitLimit. Setting vm.overcommit_kbytes clears vm.overcommit_ratio,
so that formula yields just the size of swap.

Document how vm_commit_limit() adds the fixed allowance to total swap
and compare both settings on the same system.

I reviewed this change. I found the issue, drafted the
patch and commit message, and checked the example.
Fixes: 49f0ce5f9232 ("mm: add overcommit_kbytes sysctl variable")
Signed-off-by: Daniel whatmanhere@gmail.com
---
The arithmetic was checked against mm/util.c and fs/proc/meminfo.c
for 4, 16 and 64 KiB pages. No documentation build, runtime test or
checkpatch.pl run was performed.

 Documentation/filesystems/proc.rst | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

--- a/Documentation/filesystems/proc.rst
+++ b/Documentation/filesystems/proc.rst
@@ -1219,23 +1219,27 @@ WritebackTmp
               Always zero. Previously memory used by FUSE for temporary
               writeback buffers.
 CommitLimit
-              Based on the overcommit ratio ('vm.overcommit_ratio'),
-              this is the total amount of  memory currently available to
-              be allocated on the system. This limit is only adhered to
-              if strict overcommit accounting is enabled (mode 2 in
-              'vm.overcommit_memory').
+              The system-wide limit on committed address space. The kernel
+              enforces this limit only in strict overcommit mode
+              (``vm.overcommit_memory`` set to 2).

-              The CommitLimit is calculated with the following formula::
+              When ``vm.overcommit_kbytes`` is zero, the kernel uses
+              ``vm.overcommit_ratio`` to calculate the limit in pages::

                 CommitLimit =3D ([total RAM pages] - [total huge TLB pages=
]) *
                                overcommit_ratio / 100 + [total swap pages]

-              For example, on a system with 1G of physical RAM and 7G
-              of swap with a `vm.overcommit_ratio` of 30 it would
-              yield a CommitLimit of 7.3G.
+              A nonzero ``vm.overcommit_kbytes`` replaces the percentage o=
f
+              RAM with a fixed amount in KiB. The kernel rounds this amoun=
t
+              down to whole pages before adding the total swap space.
+
+              For example, take a system with 8 GiB of RAM (including 2 Gi=
B
+              allocated to HugeTLB) and 1 GiB of swap. With
+              ``vm.overcommit_ratio`` set to 50, the limit is 4 GiB.
+              Setting ``vm.overcommit_kbytes`` to 2097152 (2 GiB) changes
+              the limit to 3 GiB.

-              For more details, see the memory overcommit documentation
-              in mm/overcommit-accounting.
+              See Documentation/mm/overcommit-accounting.rst.
 Committed_AS
               The amount of memory presently allocated on the system.
               The committed memory is a sum of all of the memory which

base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023

=C3=8En vin., 18 dec. 2026 la 16:41, Jonathan Corbet <corbet@lwn.net> a scr=
is:
>
> Daniel <florindanielflorin2020@gmail.com> writes:
>
> > The /proc/meminfo guide gives administrators only the ratio formula
> > for CommitLimit. Setting vm.overcommit_kbytes clears vm.overcommit_rati=
o,
> > so that formula yields just the size of swap.
> >
> > Document how vm_commit_limit() adds the fixed allowance to total swap
> > and compare both settings on the same system.
> >
> > I reviewed this change. I found the issue, drafted the
> > patch and commit message, and checked the example.
> > Fixes: 49f0ce5f9232 ("mm: add overcommit_kbytes sysctl variable")
>
> You did not provide a Signed-off-by line, though.
>
> jon
