Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798855065;
	b=KhDRyxm0x5BWSwIbnV79iKkPlAPFrv7gJbx3JErxGdKiUg2zSPFOxwco5rpRE6hvLOLr
	 6AsP9SsGJ5zViYkHadUaUwY5wHo5eevXdYLYtRpsqNVAOEJ0SjjRt9Gi/E/5XS5/7UbHY
	 HnvhO5vytoqiKJkAOvP+pxlUe4yd8qlXkfL0QFadRXX1nFJMSjjz4Zm8aIvVjpkJiLKf0
	 kyQDsvBombi4NC77Z+qpDCu4wCemXqEH4E92kVXUkSjobLGf7iv+CBIKqVM8MK/dLa9sS
	 HUnKv6p8t7xzClRN7g33u9MvEv3SSKGAn89xtZL0e7/duN8F2dvDnImGIdNJXew57DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798855065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject;
	bh=8WZQtttJnBgr5V8V4LQ4P9zL+ugtCU4/ztMRshYIWgA=;
	b=r0FeIO4/8Ls/s+bE9Wj4SS1YpYMZQp/s5aMxIBvXm8r6A8vmtpBohv1OZ9YsmtpjTJyH
	 A/91orSsEK1irmlTUFkcrwROO38/FY+v7kO78PMrWdx4SGffpSa1og5xjOB/IUlrI3aoG
	 WnvF5Pm3TmVHwvo2XP1NuyAvogesMRJ5Rdj2nTNMtdVjA/rQxAX6PiB8awEJC9L7EDo5U
	 V6oftaBABcSRQYkUeQTRek4HBt1me09teUVIy46SCBzhlDFqvNKdUzkgf4i6P9qDw0r5e
	 DEkx7tPUs9CPMKQ9eOeo4ZelI2szWRv0hrGC0jLnfz9cV/O8E5bQ3kWaL8tP5eTjitg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HgHcGZbV;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F752606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 01:57:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F752606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HgHcGZbV
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-5606ff21b94so143897071cf.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 17:57:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798855064; x=1799459864; darn=vger.kernel.org;
        h=subject:content-transfer-encoding:content-type:mime-version
         :message-id:cc:to:from:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8WZQtttJnBgr5V8V4LQ4P9zL+ugtCU4/ztMRshYIWgA=;
        b=HgHcGZbVwTbAAFeju+PCKf19Rx5+jeGRKZI4gewl8jRG+REYn2Il+sWszpyt6Eu5+L
         jGVwlbYG/a8G+NllBlo8e8Pl8gKPM5nh9hedgxZSo0SMoDt5q/st5K8dqJiW08KEkOEa
         4B0CVnA0TumPPNJXkXmmDLfhxcZEbOM2hKial9iq/QwBITopemQyBgP4Js7Ayerq7Hp1
         fiuEwbQVlXdhj2ufKP+6Sut+woVtKO3Tdbxt8Q4tcUz9n1ehT2NljYgoyqH2ku9UDz0I
         oikHfbwN1ZeauAeLCMz4EN2qV+stLqE9JyeLpAoe2V1pBvbgZvko2gvdycw/ZzEqSy7i
         ydXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798855064; x=1799459864;
        h=subject:content-transfer-encoding:content-type:mime-version
         :message-id:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8WZQtttJnBgr5V8V4LQ4P9zL+ugtCU4/ztMRshYIWgA=;
        b=doGLrXzGJ4dH2WwJZRcJJEfEv0kUgx17bYrt7Gy0bSRwknKeww67FeujugWOpjvwv1
         RouS3FMspw+lDKE5WUnI1hm6WuLfLcFrL6CrODMsJOsaQb7i1eRDPyuy2VfEjz1jCr2F
         gUKlx/90KEkjj/J9tBab33BE22BzCzVPV/lavv8oAq48cSzdgXlgMptJizqBYO2Mgpuj
         2byZRC5bLGw0zbZYFfCcpB46sQfy8Mpwc0us9yAwwq5qy2NGTGwAd6dWTeCO9yJQZFsr
         cR32aD72A8QT1662HaodUKKNpB9gIy+RpvncsANtY+8r4EWfLaFZ87nnhay3zakZbKt2
         q2Og==
X-Forwarded-Encrypted: i=1; AL+hErHh17yGs/VJOPw2k89GXtzHelZYz2nTVW2IBfbV4wenm+zwMaLCRTTmO0JeswysAcMZJspP0c4GMuGcW7E=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2A0gm/kVQiXs6purpCchw72ppzt2ld/2dYrpNOnU4wCzp+l+o
	uOVKzFhoFQXb9eO9OVsNPz85eLdsitNLQmCBf/SqpzFTqdZOTBBJ6/AJed5OlCnus/w=
X-Gm-Gg: AZFdTZdWlZ6skTcMAJkN/Dci5Sm0oQr90tw4FiI4fFFlfUHBT9MG7wucsvurwujtwLx
	RAPPE4mU3Bnhs/691oqn9tDabzARHkI/dpC24JM9DAc/mUF8wkeD8WKLPsfYukpm2z1VgTCoPhQ
	efww89krgcGUjA5lnweljLCvBczOTRuMibp8U5ffTCV7Pv+FPyb3BrN0obIkeGkp7zcu/7Tyfy2
	z1g/QgiHV9KxfsjsXHv6ssZ2cx6YUp6qouv9mgULBoWK0PWbx6ld1qSa8W3mjfg8KiKt3xB03y8
	CE+/Mj5ngiosQQgT9l01d5HeD9fRCYfqhMFe0Dq4+LdqJvX6z7Ej09GCWb6umvu06DYBBXu5FxW
	PNJC2xYOgfCJFP7LwR8hVPQvR01I/3ray2h6qFCuSqaUXwFTTyQ3O0s/9zRuzA60ce/ueFNZ+oh
	VAfnibJzeIaFTfbw8eRCPTRnq2Li8xkoovUOxgJSB9sXmQS5ryJcVnl30UvkdUNgJR+SQ2sx/I2
	BWFplLqUUcE738xFOFdHu6CuUXBikf64RQFEyCnExfS6Y2KGqmP9yp+Zv02jDTUQPgICRHt3Iv+
	i0hKM0JVHzytQZsodKi5L6GwcRvjM56+DEzE8RsAWQ==
X-Received: by 2002:ac8:5fc5:0:b0:562:2990:1408 with SMTP id d75a77b69052e-5622990179cmr380338961cf.31.1798855064153;
        Fri, 01 Jan 2027 17:57:44 -0800 (PST)
Received: from fedora ([74.72.148.79])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5621e9a9b39sm189423731cf.12.2027.01.01.17.57.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 17:57:43 -0800 (PST)
Date: Fri, 01 Jan 2027 20:57:32 -0500
From: Chase Fiore <chasefiore@gmail.com>
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Message-ID: <20270101205639-aloop-period-9a6685ce811f-0@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Subject: [PATCH 0/2] ALSA: aloop: Offer only the period a global timer can run

snd-aloop can take its clock from a sound timer, and since 6.12 that can be
a userspace-driven one. I want to use that for network audio, where the
loopback has to run at the rate of a PTP clock. Two things get in the way.

Each tick of the timer moves one period, so the period time has to be
exactly the resolution of the timer. The driver checks that at the first
tick and stops the stream with an xrun if it is not so, but hw_params
offers any period. With a 1 ms timer at 48000 Hz, aplay and arecord choose
6000 frames where only 48 can work, and get xruns until they are stopped.
Patch 2 constrains the period when the cable is opened.

The formula for the resolution in utimers.rst also truncates before it
multiplies, so following it gives 999984 ns instead of 1000000 ns and the
same xruns. Patch 1 corrects it.

Behaviour that changes with patch 2, for global timers only: a program that
insists on a period that does not match now gets -EINVAL from hw_params
instead of xruns. PCM timers are left alone, because their resolution
follows a stream that may still be reconfigured. If you would like them
constrained too, I can look into that.

Testing, on 7.4 (x86_64, KVM), patched against unpatched:
- aplay into arecord with numbered frames, timers of 1, 10 and 21.3 ms, 6
  setups: unpatched only the one with --period-size=48 works, patched all
  6 deliver every frame in order without an xrun.
- 18 rates from 8 to 768 kHz by 31 period sizes, each with its matching
  timer, on both ends: all 1116 are accepted before and after. Of the
  periods one frame off, 2196 were accepted before and none after.
- With pcm_notify=1 and a 10 ms timer, playback going from 44.1 to 96 kHz
  under a running capture: xruns before, none after, and the capture is
  stopped as intended.
- A PCM timer of snd-dummy as the source behaves as before.
- aloop-test and utimer-test pass.
- 40 seconds of opening, starting and closing both ends while the timer is
  replaced under them, with KASAN, lockdep and DEBUG_ATOMIC_SLEEP: no
  reports.
Not tested: real hardware, PipeWire. 32-bit x86 is only compiled.

Known limits: a resolution that is off by less than 1 us, as from the old
formula, still passes hw_params and is caught at the first tick. With the
period fixed and the rate left open, hw_params can still pick a rate just
below the matching one.

The series applies to for-next as of 2027-01-01. It touches the same file
as "ALSA: aloop: Fix format mismatch bypass via paused/suspended capture"
by Bin Luo. I have not tried the two together, and can rebase if needed.

I have a reproducer in C that needs no alsa-lib, and can post it or turn it
into a test for aloop-test.c.

AI disclosure: I used Claude Code (Claude Opus 5.6) for this. It found the
cause from the driver source, wrote the reproducer, both patches and their
changelogs, ran the tests, and drafted this letter. I reviewed the patches,
and both carry an Assisted-by tag.

Chase Fiore (2):
  ALSA: docs: Fix the resolution formula for snd-aloop utimers
  ALSA: aloop: Constrain the period to the tick of a global timer

 Documentation/sound/utimers.rst |  4 +++-
 sound/drivers/aloop.c           | 36 ++++++++++++++++++++++++++++++++++++
 2 files changed, 39 insertions(+), 1 deletion(-)

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
