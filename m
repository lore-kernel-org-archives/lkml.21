Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798793817;
	b=TRF2LgFL1W1EQl1DkQLL4/e1w6+BrSaLVPW6o8ygwSrN+O4hZBKVnqfGUSUpfJpr6MqS
	 0mhU78EnXob+bdb4lmKWw/2xeHAGbRP3Q466UEP9r82Ymxzo0xap5mv/oIOg3k60Pt0KM
	 6BKRlv8zklUNoyjd+bJEVC5tcItFbFAXc0umq/jIop1L+ux4j1Ag7iki2XTCjPWsFb5yF
	 VPu6cwzVDOEp01prsx0G3rGa1pKDa3VWAUIxzAcPsqKCpsnLdzgeqLxtRsAC4O4V2F/tT
	 XZS3Mke2DmXbAffxnCaApvNuN75Gs6z5JVDIKQLJns5aFVsaOsaeuO8E71Db81KIUrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798793817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type:Content-Transfer-Encoding;
	bh=HDR17ENme7b2bvyzelMCiX8lMaypKrPgiQIdX0Qg1qQ=;
	b=Ni0zotlqGoV2AJzeTce1ov5byOEUFqqw2z0Oe2ejtAYKBfwoK8cx72lb4ivPsjHHlRwn
	 7fxZ06NG5BOQv+qK2G0Mvq62vS2GvAzQ//5t8K5pdPEDVGbjUvBUl7hjUNDRMCX3FvDwn
	 E12o9nMOT+j9dRBi853D9joL5SG7G0KXFBfFf0HQwcS6rLBLVD8fSOiPMuCJ3yV2aZOjn
	 3FTZ1FP+qtZlTxuFgS3HMBFbfNeGZ+ESPh3UJ6tGdFy15ZNrgIPw0EAh2IfbmHAcbfpNV
	 AQNahiTHaQK160KEWHoS/pNRbyxbHh+cxRFqLlMZEmxA5vXOM9fJmBMSsKKZZeHQvNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gliBiOZd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68171606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 08:56:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68171606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gliBiOZd
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a2a394335so11520223eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 00:56:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798793816; cv=none;
        d=google.com; s=arc-20260327;
        b=oSIWzs7MVPxYodyRa0unAZf2YzOzwfVttD+GH4vEJPQbh/+Z2zsr2Lk+onT1dR82LI
         cHrLoOtb6EuBvPcwPiluUBvAFGlZRVHT9f4tN0SH2R0nI6UzI08bF13zKYTElh9scyNn
         +kIM7htHSH47enoWFxRV6MMfiYvA8Re1BmypbvMILKrnvaOrAVhQ4PF2nURU/zI3QmvR
         M0p8CEzl0eCREExvq0do4hryZuX5rCsmNtF/ZB3Z4rnr43gVzS4VKIioYF+9m90kUPp6
         /tzg6FCX+cmEtlnPgz7Y/rwPgUc2GHl6GJAGzC9GgkSukHAuBbKKe2kovNBJNtboaMEr
         Gzkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=HDR17ENme7b2bvyzelMCiX8lMaypKrPgiQIdX0Qg1qQ=;
        fh=fVcwO1GSvcG159k2DQFaLRHbgJL7o1r9jKEmjVViGDI=;
        b=kDZTx2lQcYYihQ5GWblffJRPWURzc8NjTxD/a2IaGGE36k1gQ7zErLJraiNq5wl/4k
         BjpVi0kRjYyXYU17NmPNw/kc7QeLFfNXgXPiA48irVMv0hzDsw3rUD2sI3NkLq7nGnNi
         5ZQzLUaejYctx3Vvfwk2ngNBinHsDU82/BWl729DAJeM7LKojCcpx1CuV9VtfcK2sriK
         cxQf7w0d3dbIkQ3Ow4yurSzrjGmXscOm7mpjwwTxMp3kgy4Esvsyp6ubESIEYeQ0UnJF
         xG4xzUQzf8OTN+kpuTjD5McwN9bVvu6o3baEOVI19Ijnxe5yUh16Kk3HaAr7jsmgyrac
         ZX7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798793816; x=1799398616; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HDR17ENme7b2bvyzelMCiX8lMaypKrPgiQIdX0Qg1qQ=;
        b=gliBiOZd1oxZB/3L5DrTN8tni+cBRJKazZmrOAgHJdbEgLAHoHNt+Q9ag5k8n2Z3YE
         rj5tIpuUy+euQKxqHPSccoLMHa1yUnjbcEIb0bmmCNuPbWmfpcoggwcumbk3qNCXAKYs
         zblmTyHIP19LfQ0o7xB/3/yVMWvk/8+QhN3iIrsbsmxAx2ITJv63D6I/hkwLSkIfCIvv
         dJO2SCcHLh07wSHzT+tlZ/dRbprnpBZtWx74nU9/8ar22wV5IGUfYl3pGIZ0o40ow3GA
         73wXGv/4E7rX4iv/fCW/coIUuPl0mUfWk+ZBjWmyMMNIKHteSAO4xTwvZrMzSm0BMuKD
         tD1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798793816; x=1799398616;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HDR17ENme7b2bvyzelMCiX8lMaypKrPgiQIdX0Qg1qQ=;
        b=qDyutO3Z7FpI5Z2Ho67kTkZSjbHBDLsfZ6Rgf1QuuDqKSM9QdSR/5L2AprnMD5UP16
         z5Tvh8+Vt2ZX4PrwE53jpNPMk+N47TiUjef4mZv5o1bRcobITZThsuyOTOZPPEa9AoMj
         8NvUC4oqpb+uvj/nNIIL0+fAZvMEWCc1aHo6ma26FQ63cRw+cAmUvqTi34PHwFfN2ln+
         KDWlQo4q0kQ9It1k/SXG+lFEChZeEKc8smH3OaTHjpyVNHNh4ox98NLzljnNXmdCoa4S
         eqJi0m/8aYVlvVrSNCmHntGcIfhOa4tl5BXjZEkDObvAABgJtjDUCek/O4r1Vs2yZMqi
         bj/g==
X-Forwarded-Encrypted: i=1; AL+hErH5Hr+TCfQaeDNM0k6ACCDbImPOJFU6xm1pCrqSVAiAUG8jZOFVpIV+riHyR+KfTJfGbeP4fiI23rMkrQs=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7HGXy0L4R/cleOybyG7R7C9HwcZw8IZVjF3fO4QXLgzPlO+qW
	+FrI4NXbqQz79VlQjxh6wgvnfqPYYerEtKzq/V5iC+p2zXQx1RWra3N3CyQl/iKykG7xfWePISH
	oVRmM0NZqhF66WVSTQbUw8gtQp+E7iHY/HyWVc3C3Zg==
X-Gm-Gg: AZFdTZcCnO+5lhR210JNpq6+6p7ZNG70h5PkUlEB1E8/dBXL999egA8fPtxNht7URF8
	n7UX4DtLAOlvKa30A8Xn8AN4FC45nsHeOnUKNZ0W2Zh7jWPHmGT15xcS8Jj+keBmyv7G0w20kge
	Z/B+yTD0nvwRBuU4KoQ1BDK1GZay9jQSz85bAAzwrsGrSzfs/5v5EJjUdKl/gyhLtKdegjOS2CH
	Oe2ovb0cZPuzrXvnvpFLJX589kapOkFUJjO9CD2XN0rXmLPc/o7Mm1xu8zM3TKM9VZbPrgWu64U
	W+cOmyd1PU94OEOOsjUbShlSqzbQXm5mOF8n2fhWAEKAC3pVJ2Okdetr1eDz0jbolSfLt/y6pzL
	1eIvD3Wx16/UV2SGUcUkwhBcxzSdEqwbrgt4bnWmkrpidbamcoOVmwfxGyg==
X-Received: by 2002:a05:7300:5b88:b0:387:4c40:b7a0 with SMTP id
 5a478bee46e88-38b182a9d4amr42868285eec.14.1798793816417; Fri, 01 Jan 2027
 00:56:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Sarvesh Mahadevan <sarveshmahadevan10@gmail.com>
Date: Fri, 1 Jan 2027 14:26:45 +0530
X-Gm-Features: Aa3M54qPH-Rvv4YZHn1NzJAErBBjjXgcWr6ictU71tR4elFxhX7UK0HIDG-8Gv8
Message-ID: <CAJ39bUtZib0oRpvYcGp4koJaMWe3_b_U0jLdVHygU_wc8bgggg@mail.gmail.com>
Subject: =?UTF-8?Q?ZocoOS_GNU=2FLinux_1=2E0_=E2=80=94_A_lightweight_student_Linux?=
	=?UTF-8?Q?_distribution_I_built_solo_at_16_=28looking_for_contributors_=26?=
	=?UTF-8?Q?_feedback=21=29?=
To: info@linuxfoundation.org, linux-kernel@vger.kernel.org, 
	ilugc@freelists.org, contact@fsftn.org, distro@distrowatch.com, 
	news@itsfoss.com, debian-user@lists.debian.org, xorg@lists.x.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello Linux Community,
Happy New Year! My name is Sarvesh Mahadevan, and I am a 16-year-old
student and developer based in Chennai, India.
Over the past few weeks, I built ZocoOS GNU/Linux 1.0=E2=80=94a lightweight
(~11 GB), distraction-free Linux distribution powered by the Linux
kernel, designed specifically for students. I built it completely on
my own from the ground up with a custom PyQt6 + Openbox desktop
environment.
Key features already built in v1.0:
=E2=80=A2 360-degree RGB Neural Identity Gateway (custom LightDM greeter wi=
th
circular user avatars, live theme controls, and multi-user management)
=E2=80=A2 Custom PyQt6 Desktop Shell featuring an instant GNOME-style
Super-key Activities Overview with live window thumbnails, a 3-mode
interactive screenshot overlay (PrtSc), a built-in Zoco Photos gallery
viewer, and a one-click Zen Mode for studying
=E2=80=A2 Built-in Student Productivity Suite: native Zoco Office (Word,
Excel, PowerPoint), Zoco Teams, and an integrated ZocoOS AI assistant
Because I built and tested everything solo at 16, this initial v1.0
release still has plenty of bugs and rough edges. I am sharing it
publicly to get honest feedback from experienced Linux engineers and
hopefully connect with fellow developers or students interested in
collaborating on v1.1 (Python/PyQt6 UI, Openbox/X11 integration, bug
fixes, and ISO packaging).
You can explore the source code and README here:
https://github.com/Sarvesh-zoco/ZocoOS-1.0
Any feedback, code review, or guidance would mean a lot. Thank you for
your time!
Best regards,
Sarvesh Mahadevan
Founder, ZocoOS GNU/Linux 1.0
Chennai, Tamil Nadu, India
