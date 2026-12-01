Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796150373;
	b=qMVNTSC1H7EFemvC+qAg5GOxcMS4V7+lH/d0tPqTIP6vAr9E9HKsCZPXzvX/tesp2YDp
	 H407/J51wDLnn7qMj2H6ExKMNk4JxV8xHE7ft1NOqfY0sALOUo0gP3agu77ZzWg6KNLmS
	 RsdVcmyDb4cBjbB1lZqQ0BHJ5MFan/fdgvQUaHO+q0apQOU4Ay5xbpRfN09FLSE/ET4I9
	 sk2GEqi23pnaaVoyo/wT+EhxnognWHKkEGg8VJH/vbbInxY7NjwkfRfFReP5ZtmqrZL1M
	 Wdaqkuzn/rr21xKWpuAd2oGAMD3RQ/pmXlfE3leqcLx3SfYKzz61N9ThfWgKFYXiQvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=bAn0+LNvxFKKEGmwD4IsgbHbocprhSq7kVJ+YZCxOBc=;
	b=LsIgpiRRmX7AAnD8xakHoIxI36eVp76eriqu2ecFDsYiOJVuy9H8bJtap0hxzh/pMZjw
	 Porbz+MWyXRFllrtrfIywxIcag4HKXROzMBvyzGL3X+NMwBWrYxKGICT4P0ss3e8Ke0Pi
	 6AR8a1rOkzWubO6eIM5OhAUnyMiom7TbdIhPjvr/Qxa24PWLb/iZe8DsNf5Ns9sxOZVzW
	 xv+dnKQ1DnE4unOmSk04LXWyp0UvcbXWTXKacfLpWtJZmWbOsr8V0WOJUs1DQALubUi74
	 +bWb2ZE8S4FXfKSe48teMkri7FbL1jv3QW9d2kJn2NXRinxRebMLV5AVlZi45Jki+Hw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G0QCkGAK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8037A606A327
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 18:39:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8037A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G0QCkGAK
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f020d0169eso60507465ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 10:39:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796150373; cv=none;
        d=google.com; s=arc-20260327;
        b=mAZ8JikPkUgs75/jBNaLuTmyg1zvvMcmKXp/RaTCwBnnCaU2ciaKjEo8DG3tYr7ZBJ
         YBHDKVGibllFqXZwaGAxJOfnxnRoKVsbKdNpoHpVuma3pjavJN2Ce0h4/I2fwOKPxEuy
         qlh8oXuzwM7B58gVginxI67MpQCXoTddoVeCIAswRvG5p2mJtShbKYYPRC5wFgtISWDM
         Qow3zL0QrrLL62gdztvLbwChXo7QtGC6xQPsAaKa3fYzQBAQD3v2Rf7krez8N6QMygL+
         loSIU0hi8tBAKRNmIwMojPywyFp1sX7fZF0FFXC6L6Mpzirh7yIZUXuYDQUIdQv9a/5v
         RRtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=bAn0+LNvxFKKEGmwD4IsgbHbocprhSq7kVJ+YZCxOBc=;
        fh=V9AeBafJgTW96HdC48wsxGAfd7Fe9P2uAL8tLCjpUN4=;
        b=rbGDKh9I19XwsOeyUI6ISFtc0GIH/t9r6EJSWYgqiuQl+NDkYoL0iq5IHE+Buew0ie
         sTByVUsEaPKX2y2X4FLj3W41qCbtFZ3m6ZNoAqBXr5p1H5zOKiA8q84uCCHZS+bo2qqd
         I44ZOEGNjuNnROnoTmxriVyq3M0fdG/iq7L3Ea7VHWOxljlPtVZWguYGD8oI7ZTy/WG9
         l72zq1d3W7OpFMI+UZS7eOfyhuN73BFjzhA5B64zfjvkioh+Fm1UjT251n8yP4lej5i5
         VrtjpSeuB/y5Gr1M7koyJVrGzfb/wGkD2uoB4MCsmCpyuiT1rDMbvwZQl/L2kbvl7zsJ
         0jqA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796150373; x=1796755173; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=bAn0+LNvxFKKEGmwD4IsgbHbocprhSq7kVJ+YZCxOBc=;
        b=G0QCkGAK0i39At0TwcuLeNFfK9dzt3NKCQm7ADN5DNrMFs3+tuasriCvo7uizqAR/X
         1uVKQOL8wkJajCAp2dsq92BhQPQbuhbme/Sn9og+XPf+N+7095lnGreqs74+0Qp4jty8
         bkTYL8VA1W5Q/IntXGt3AF5GVFJ2JomWvh48gKfb4mhkfsmauI+5q3rYOJ8AVx4pUuqv
         NFEaW2sfXfP/j/ZLtV4smr1QCZbeQMIJHob2pQh1CxzzpJ33LtjyU1JXLPhW5Fc9bsH5
         AGNueC07oySEOTVg5V4Zw94lvrsbEPNyWRv/qTM4b9b5G+ruVECXlmVL1nia2Jp2jwKf
         x0Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796150373; x=1796755173;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bAn0+LNvxFKKEGmwD4IsgbHbocprhSq7kVJ+YZCxOBc=;
        b=hN1COfL0l2rXCa/hPwrUJPguDCvUFpmgrACVU6vQHJHuMVf9yWzkoIpSwPt5rg+QcC
         wDwm7WW98hOj1y7Uv8a4fjv+BbDeo37Qf3olM0x7yQqCgOgiXDrD3GciDkoRc19P2d5X
         Yh8jTV0xkeL7wIhXRAEdzz9JNagBNQ2pKjwVSC/F1gdl0cu+VYP69jrom+Yh8F+aWPJ0
         HNpmiJQuk0D78lVrkevvxJCqEg9sdvgn4/r7dE9h8BXeBVww968z3GSghl3GHFPZ9DIn
         w8eRgwiW9dCY+bE7D1MZWFRA0uSZMym2APO5Utt28r/1Xum/8T+2zdXSVfKm+i2F2o6m
         DtEA==
X-Gm-Message-State: APuU4Z9SGpcFc3AbunTbV71P+wV44CRA6Bpp5ry3KhjYI1RdZfsiqYRX
	rodqyDKMRIlzt9Oi40L25OennI720FX0by4lvXYNNwztQUdBxcjVyog/oKY9uykUg0jz031rxBD
	HixRypA3cItKqkwy3HqWTysN9JARjU27PDw==
X-Gm-Gg: AZFdTZcLShNZdrjKl/Mf0tbn04+ad5vV8uddvaW0FQWT1FNUrDhEZ4c20r062BMDEGv
	nhYLYiio6SYADDYNpN4uNqfSSx7tCgtHy48KEK2vzEkdG9dTpBU8HKwuVTmenByQQmGG1LVd9zk
	3sUQOtm4EolPsbRZ4dhP+brVOE2ZR5MCkMuA2jkItyyplR6mWJ1rEC7NMsX06WAPPScR9/S0R1Y
	QfBCxPQjYmb71koJofvqVwTqTjMhX8aa9EMkJTaVk+wy12APOWG4Xy7crwBsbROLWK8dbTSRGSM
	rqSjXs0015hZLHKeqTlvXHmpHxO1LzyHm2Tbc/x7MYeQz1p5lnQOty6ir3ACS0FAhHSYGyESe/N
	BliAby9F73ASWzREvTX59Ln3R9ZQb1hxhePbi
X-Received: by 2002:a17:903:94b:b0:2e8:93b1:49cc with SMTP id
 d9443c01a7336-2f03f1bf19amr409637015ad.35.1796150372601; Tue, 01 Dec 2026
 10:39:32 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 18:39:32 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Artur Onysko <onyskoartur@gmail.com>
Date: Tue, 1 Dec 2026 18:39:32 +0000
X-Gm-Features: Aa3M54rMk7aumgYTQFibOKereFwW6010FBfIeONNyiQVfaq1Uqihuyadvwq46rU
Message-ID: <CACarHMschY0GvUcJOrgUfTd0H_A-nuZ-Mf-1516vLSzkSpmcVQ@mail.gmail.com>
Subject: [RFC] sched: clarify why cpu.stat throttled_usec deltas can exceed
 elapsed time
To: linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

cgroup v2 cpu.stat exports throttled_usec from cfs_b->throttled_time.
The CFS unthrottle path accumulates elapsed time from individual per-CPU
CFS run queues. Overlapping throttle intervals add to the same group
counter. In the simple example of two run queues each accumulating 10 ms
within the same 10 ms interval, the counter can advance by 20 ms.

Could the CFS bandwidth or cgroup v2 documentation say explicitly that
this statistic is cumulative run-queue throttle time and provide a small
example? A reader computing delta(throttled_usec) / elapsed time should
expect values above one. The example would make the existing units usable
without proposing a change to accounting.

https://github.com/torvalds/linux/blob/693c2e04e3f1d4c59af236e1211b7b8cb165a790/kernel/sched/fair.c#L7240-L7248
https://github.com/torvalds/linux/blob/693c2e04e3f1d4c59af236e1211b7b8cb165a790/kernel/sched/core.c#L10404-L10423
https://docs.kernel.org/scheduler/sched-bwc.html#statistics

The example is source-derived arithmetic. A delegated multi-CPU runtime
measurement is still needed. Source review and this RFC draft were
assisted by Codex.

Thanks,
Artur Onysko
