Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798510477;
	b=bWrwu5D1Zex+/5Dk6JUmjWR8LRhvjvM8bEH27IFXsv28jFtqsxuw79WlC59MEEH3mUX8
	 lI+0jGf4ZkQDaKGb3EqkmykDCSet6H5VKIiyoDXxeP06LAhacsMTuS6Kfb9ho6IcFl3OP
	 R1rrtIuroS0R2pSmMhxDv3gJodMUjLJy4EAPl05l6WTYSxpm3x2EOhKYwn/tTmzZoKHs1
	 nq6nW3seZOrf0u4BEZ1nm1YoWazksiecNleeBnWkYqbhg9yueSMYWHM4sa9GoPZCp/X31
	 OoUKywJRe4DSJClvkswW9Oh4ei72iVe5xTxrsraBNcw9zyvpwdlClCqROqFrJONRgCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1m2vhNmP3ecoiZ/0X4KI5RYqtxoCj7hACpyB8rv4t7w=;
	b=PENuOM5RiUXasD4XQ/hOb1fv+Gap9/boJ35kN+Ww0F6VAaIuI9CVudpKqUTK5gLpoB/f
	 hNnZo+xnUYgqPUdSd8KXtBJpszEGf1MeI61W03vj+cnUHAZkDSENIDOKG6pRHjvEnJTN+
	 TLCd0gZd0viu7AuwqmFRGUmPVsFChoqYy/+0+ioJwA5DyzvaoiD4/qzVQ3Wqt2OaySG6O
	 PTV3Cox7yg5t3zM0LQeN+LI4b77EEXPV/5aTRjIqLym1ijtLwdTTr+Ic2vPJJ7hdXw4HL
	 IWt79XJVp6wA2ZtLqfvIYu1MEqaMY1BMu5EBJCaENlffsYfQ+9fVPojhwjqfMQu5EMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=kolivas.org;
	spf=none smtp.mailfrom=kolivas.org;
	dkim=pass header.d=kolivas-org.20260707.gappssmtp.com header.i=@kolivas-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nUxSDKT9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A48F606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 02:14:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A48F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kolivas.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=kolivas.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kolivas-org.20260707.gappssmtp.com header.i=@kolivas-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nUxSDKT9
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-526bb00d4easo1787035fac.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 18:14:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798510476; cv=none;
        d=google.com; s=arc-20260327;
        b=EMrWhw0coWp+tsQdlYPi4KDjdXe93caz30Fg0+Wgbp3Bb5+cnW6OmdYhE4v3iYw3Zh
         1aj48Qeb8mG57BdVlOZHlRsiHbYJjjTtXi6+7FVlvsn6mN69NLaRgSpzVAJV6r4uDsKD
         XFjCIA6uMDXublQ4RlDRsAugYZ9ukqL0YR+KcoQvojtF24/FsJzl492gLwanyIQ+0mwc
         P8qgPWW5UOR3ouj0RL7sDExZpJ8G5USLyKtM3PFc5FRVV1I69CoNrlyexeyHft++N7A+
         9o/UBiBOtQpiuXnpcR6yV8WvMUrgBDqiS1u+n/bpbyuNIwhIk6/uNGS98ZGW5jCxKeF6
         fynw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=1m2vhNmP3ecoiZ/0X4KI5RYqtxoCj7hACpyB8rv4t7w=;
        fh=B474tINvBy4U6CIGna0t8Sx/4wgBHL3wFMHQqyNiStM=;
        b=kEv6qlTqdyFnX/PCIbVsvXgYB3yJlRIXwQ5cfHdKlaGBLbdbdAFslWJ1ATtknBzync
         +alPwZIWS8uBxrDx0UNvCq01Z7+kmfN8a54bXgUg/c0uYDqquVAgHsQXbF0u004Ty3Nx
         dO0VnrFzsYnkT9jqcIVKEyJ3ZMq43IlNzQZ3PITuYXjVnD0f6dSBf3jkaRqhiomIsc8r
         o0s+xsA3UYi7mcycCRMPs/5U1xElSy+mw2QswpNHo3KgYW52OdxT0/Ujlk5pgUiGjHzy
         9J7utrhIRSwfWuNZcMZ/DbYNMVo9yQos12TVNfDTcdtof8mNQqHc34q4SU7/w+1aTWdv
         HIRg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kolivas-org.20260707.gappssmtp.com; s=20260707; t=1798510476; x=1799115276; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1m2vhNmP3ecoiZ/0X4KI5RYqtxoCj7hACpyB8rv4t7w=;
        b=nUxSDKT9bZRw0LCaRozq5Sl+3A8J6kANkOUpFkfFVp0XAG1XXjApe6bOVnPuY6L9py
         /hxd6I7gfA/jbuM9c7pkQnWxejUEl/NuDS6dVhjXbsRFbfx/0++5lYZkJE0M3r4zc9C1
         Xl0SkZazrucL0rWvY4MhHbfj692NSsfTwSviWnMKDLhNydqcm8aRS8UZ/MqR+WkgCPwO
         S69iCzhAWQxC0RgPsZ5ahc9vVu5u1ddl1YSoVQDsSSYOhKGrP8W9MP5eSY/hTzq6wDNv
         2vCBxqDlMXTEmrGYsfvA5ziapPZwHGYVP73UInlM1WHQ4igbuYWdNUNMXi4oBK/sg/yV
         XD8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798510476; x=1799115276;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1m2vhNmP3ecoiZ/0X4KI5RYqtxoCj7hACpyB8rv4t7w=;
        b=GD9+/KOd0IF0nqT8dzWPBUgD68qV8zzgnPIrPW+OyRiFdHm+lY7LXGReS+l1sI/yUz
         NFU+dr1tDncQRDmNROrL1cdZ3AYLdoOoHvyjauBOc5yPDI4dMtRRsL6rV5ezTbQoG0/K
         8LkJn0eKlgdGcb/Exz92+vGnlubLXdNLDop5STlIqbTRxqaNVFUf8kYlxG7ep+Nv87Bh
         X2XHvbID0Tl/ueQYk4z5Am1rCaDd+ijzZuGJeZ/caFOysbVl1SmprZbPsIcbVMzqlF9B
         xGtfqgy5hIx6vrXYqU8u2e9eoD+HQXX3Ley/ppbAasDXwvXTk3rZf/1sUQ3V0Nfole6I
         /2Rw==
X-Gm-Message-State: AB4q+uEwe0M5420TevkGv+saCT8WWJQ2eg3YTKnOGVC0/J+l+bXSe4Z+
	H05hSNpn0UztH1v7oOQvZJotQgijmIKmtFkgDRW4/qAzBwyFBy74AHShqb8mMt4AdPCl+NjHvEs
	J62lx2VAKmnYcnqIDD6lt2XLSd4D8kJbccZoxtfVOGOQxh2TS/gFBWw70
X-Gm-Gg: AZFdTZevOkuCk80w1TYHf9TJs/sbU0Lor65NvJyv+hp5eIiPkSbknfFNwEaSwILOBXe
	zjzzdGDhiHYuDy7RXQQTzQqNgpaccIvAF88s6W/N+GI/w2qDAKc2SO7srIOv1iYizAOn+GoEwyS
	NWrYKb1h8gYIMXnFAXwebDJ4u7oLywhc9GKswhlYUURbu2BFc8JthVOln8YK13nv1WiNLpMeqlJ
	qfi3/R572rsoEhtkPfrs82rfjL73vXQkD5EniUudSW0CHgAwzB1fwBEV0R7fLgGwlZFddJYjH4r
	X++ZC+D2z9LVXD2DEfBCi1cXDOz7WI83VSnUkbHdGD5/UQUKfLHsrDULQ42UasNdmgQTrqdRQS/
	RI+USUeCu2+MqzJjtHHRpn/7ZkkUBEqk3EA8dkupkO/EwTn40rilbu7N8DtdC/et2Ji2FMB1f9L
	Pv60rJxFsrBZzsHyJKBD0WYAnHzVT/s3qnS4/dhyTCLYhBElL30veXFvTdEl+Rqs6+uv5qVxhSJ
	uKrEehLLdZhkG+SNXo5VX0k9HCluLWgH2F2JZR0DhmK7NPGne2ZBSw=
X-Received: by 2002:a05:6808:14d1:b0:573:b059:4d5 with SMTP id
 5614622812f47-5899c4c04bbmr20286116b6e.11.1798510475932; Mon, 28 Dec 2026
 18:14:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Con Kolivas <kernel@kolivas.org>
Date: Tue, 29 Dec 2026 13:14:24 +1100
X-Gm-Features: Aa3M54pS3MBIwbioMDuEDgBoo0oRWy3HZtyLQKdxWKKd7Dg5GyEC1Tb3zDpX0q4
Message-ID: <CABqErrGSmaTc1oaqv=tM__y70UAm67NtxZnU5CiKSWnWH87aQQ@mail.gmail.com>
Subject: [ANNOUNCE] linux-7.4-ck2, MuQSS scheduler v0.33 for linux-7.4
To: linux-kernel <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

These are patches designed to improve desktop, gaming and mobile
device interactivity and responsiveness, mostly by replacing the CPU
scheduler en-bloc with the MuQSS CPU scheduler.

Tagged release:
https://github.com/ckolivas/linux/releases/tag/v7.4-ck2

Git tree:
https://github.com/ckolivas/linux/tree/7.4-ck

MuQSS only:
https://github.com/ckolivas/linux/tree/7.4-muqss

With thanks to Steven Rostedt who's been working on a scheduler
governor for linux incorporating MuQSS, some minor issues were
discovered that were fixed leading to improvements.

Schedutil and intel pstates in passive mode were misreading CPU load
(pstate active is default.)


Changes since -ck1:

sched/MuQSS: only arm the slice timer when tasks are waiting
sched/MuQSS: default MUQSS_IOTIME to off: This is very much workload
dependent and probably best to testing rather than being default on.
change the default rr_interval to 2ms
leave tasks woken on an idle CPU for that CPU
CPPC: run the FIE kthread as SCHED_ISO on MuQSS
run the schedutil kthread as SCHED_ISO (no deadline support_
do not take the cpuset mutex to set a policy
give schedutil the load of the CPU

---
Enjoy!
-ck
=E3=81=8A=E6=A5=BD=E3=81=97=E3=81=BF=E3=81=8F=E3=81=A0=E3=81=95=E3=81=84
