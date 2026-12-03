Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796293873;
	b=PBl9NG4PLPEGPDrs6MiD4W2V/sl3WRbjFaRufF0aSzgPMi0rN1BwX22BtD0awF9Wd1so
	 HnT0vQiL0vSK3HrH60jv/crAORM9UbipJ/IkGHy06CP3LmdygbhUNpnHkk+fEig4Mx/Kg
	 L75He6Wfn2IvHdahLcTY0P6fcl45W/hoArZx9NDn8pnTXGBs+rU6pPmYW5wV58B8VTQRh
	 bqJyuojjUv1gwpg6+gmM2rc1uj7dbv1L2HW9I4FemJyHl5ApfHaqHa4fGxAC0nF8xmxp0
	 NWKj4zyhgnBqomFsSo1hNMuGECeLl3t3YKCI+qu2sqETMmJTMbfyIbQbJB9wkRAo5ig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293873;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=W8V41Bq9cU+FHo/5Wa/m4P/sFh1d0yMCWOSN520uGAs=;
	b=t2XyU4ngdb0hwgCgou+1pizVmlJL0aiF6oUKMtcCkVHxNNVT3dTJJj2RjUUoBTtcyR2V
	 7Jn8dtkw4fp3PwA+1krOM/PxUIwFK72Vg96TseNG4ucaFsrwAJTbU9VG/yJ2mVesIZwjz
	 Hr3/OInWBE/ooWqr/WqcQPo24HHwDBZGiGhTsiaY65mf2blhB4pKeDKlBPIy/biIUOFFR
	 UgMG56NDpWbgbYSDAu6v5QhfPzjk3ueMcjUWeR5EoqwouFKY9zyZHaG6dqG9eOSUvUvkX
	 7YGchVDFOgRKa0ICUfnIfka9w6BgFU5mQ9laSKszFxDgcObWU5+wTs0oBH6rQClduRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="C3nsg/jG";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="qRu/WqMj";
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9069E606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:31:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9069E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=C3nsg/jG;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qRu/WqMj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796293871;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=W8V41Bq9cU+FHo/5Wa/m4P/sFh1d0yMCWOSN520uGAs=;
	b=C3nsg/jGA6hOcw5tn/FVG8jgtWm1MUosvg4Tq79L7Fo/huF9CnmxLom0S2W6RFqTwIZoXc
	Uqs2WGKxhVXygPOS6UMPn/oPl1d4puw9IodsRo0NIxIaUWqeOqparJkNjUO8C5x8HqHRr5
	4VJ96MtGSlah0i6PHaK40mUG7KLeBr8=
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com
 [209.85.210.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-515-zv7fR3Z6OguCLJahND1KjA-1; Thu, 3 Dec 2026 10:31:09 +0000
X-MC-Unique: zv7fR3Z6OguCLJahND1KjA-1
X-Mimecast-MFC-AGG-ID: zv7fR3Z6OguCLJahND1KjA_1796293869
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8a064f294cbso11307287b3a.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:31:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796293868; cv=none;
        d=google.com; s=arc-20260327;
        b=Jb970+dRwP8UunPLal7YRfjimJ3eqCVF9sAOFEKQ7HiGzNMmn9b96nAR9QKYqtBxIY
         9yP++eBMJtqIbB6rexCR7aSktmp2JHoB+FXrwJ//OozTexK3G0RtaYroyVhDkAqfv0bf
         GNAIP5KV5zHzd8Z49x2dTZkCnQHmHe3aDcyYDOxHHEDSaQaMNRbOU/gC0zCkTzfX495G
         1l4VtQ+Ekq98sHmYLD8kwfz6jCU9T81/4GJgES9x1dpCZaaWDQAS8u2QdT28Z1JsC2qc
         JPZp59QPNd/D2zoCWCWhlD5LfseAG/+5jsWBroWQl4kJqW027OPri5lg4w41EwAddfAs
         /wjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=W8V41Bq9cU+FHo/5Wa/m4P/sFh1d0yMCWOSN520uGAs=;
        fh=A28Yr3kLSW9Q7TORsoHj3cwRcQ0Ssi0rSKNGZky+fQ4=;
        b=PfKm5MwjqvTJm+1ulw6pYgGVxxqLbTabtuUEL04sUugqWE467n4ZrjI058FLIxUq5v
         gK+d2ol/QMW+njbgdZfDOqS+rT0HTIq+F1XkyNq1EOHGVkm20SIy/UYqLsBUH+mnaDRI
         VdoA2betwgY5FQMm4wgOIlj3Wpg410FKNJO/uS26pfDdwyrigCKfmBkLrWfZduMg0GzG
         4jh90OdqlgVePRy83nr6GMuL3m7t16myx5ENXYNaOeA+tOpOm95+yOuYw+iveJOusNkM
         LXwMUJVyQ88oSe+iF7TDs566k2b2B1Mp6Pb5TvcOrvMOYXreWJEH9dDeWJuDbAl9tasw
         vTEA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796293868; x=1796898668; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W8V41Bq9cU+FHo/5Wa/m4P/sFh1d0yMCWOSN520uGAs=;
        b=qRu/WqMjcR9uWtADPNxoMsDXTUk5eKI+oiWVlIKHF7Xjhq8Bn/Uji6E3vZozKGZW/v
         qgbgU2dmzkz6Oq25j6/G34pWOD0trwlUvzu+zFFUknRH7yJihtM1xfy6015MnViY0BB+
         adW0TQOqzzowDA/74sNSSLtKTJdac3zzlT9j+rVdxXuqbqz0WsS4kFX/RkwI99korZ09
         4AS8AFqAv15yc+eB5yRLnmKgWudygVECpAA1vUDVLX+0AP+OXmsfwbzXfitQFmGNwFOD
         U4+WuDCZsHg6tC/3tGkYmg6/saevC6eFCfTEjmEGGvxwewCq3oGd7JLRd8fnV+yChKG0
         jSxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293868; x=1796898668;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W8V41Bq9cU+FHo/5Wa/m4P/sFh1d0yMCWOSN520uGAs=;
        b=jVvFdWKHySYhJspCZZrs01Zs5iZiVTN+yxhGnKtYeVjrtPPyNUiLZm/Pa9WOFcGDnw
         UQBktc6bcp/ZTbP4VYSFmK0zSwnMIqm7gCeM03RQzEwRkOxJaYwhfq9fKHlyYMkKv5we
         rWVL1uYhogNO1b3AQxYQLDeOXhjtxDrojNq8pudM3VQzB2pIcgU+f44MqnJqQ5q/2K1d
         b8Uak7lnBOM0weD6ILmvqpnRYgcfIIwxWRTDpeCrLi4qsr5DJjwr+lJP/yxz1Dy81aQY
         fFAJguFkrtmnrIgUP/bUSPqecb4Gjlf64txLUxvIdK+1jGtbe3+M+wit6jU/dNxZRc0z
         9eqA==
X-Forwarded-Encrypted: i=1; AL+hErGL/d0xObd4Q5GqwwHq/AM+7J0u4qEEMkwA9S+y/mVrbAMAixKCSCefVl+ii4q1RJJl9eqlfR50+D2o3K8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/GbhK5j6VDMGCEXqLMoVo2pBgR0jN1Jor/sFx4wa9Ev2CravU0
	UYuXJ6pJagq+oC4jCgsNj8OSo0nCbkvOS8UIfR1xYHDCYu8ZyIwgEKH4WOi1xzhBWpp3Yi6BEmz
	YORd4w9UPcRBE8vj7wSQf/WSSwACcnnrlrUD54NhW14mOJNT6fMkxgQXwxBiWIZJec09CuxAwdS
	vUNmpxbMW0HRofZgR6VFAG1flhSfsUgbGR+siON4OP
X-Gm-Gg: AZFdTZfF5FDgCVCf5EMmCTVg60rPOFVQmAosVTg+w0CJB3Jwm028lGdq/EKnrs6EHd1
	BWw/KfmAnArppNcCh5raTJBNMii2B42u6Nknx26EV6dJEu3j0o5GA9c++CXE9bXTWqtGpVAK7pY
	DiJAoxAr2od3vsQdQZOkj+A9CThDiU+wn3+EwsQEn4CC/Gb1YFyH2qVNol
X-Received: by 2002:a05:6a00:2d8e:b0:8b5:c1f1:e94b with SMTP id d2e1a72fcca58-8c87d221e08mr45738549b3a.49.1796293868436;
        Thu, 03 Dec 2026 02:31:08 -0800 (PST)
X-Received: by 2002:a05:6a00:2d8e:b0:8b5:c1f1:e94b with SMTP id
 d2e1a72fcca58-8c87d221e08mr45738517b3a.49.1796293867867; Thu, 03 Dec 2026
 02:31:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1795262546.git.chaosheng.qu.linux@gmail.com> <b52251473d0f5f87e7041d2d2de7a7db8319cff2.1795262546.git.chaosheng.qu.linux@gmail.com>
In-Reply-To: <b52251473d0f5f87e7041d2d2de7a7db8319cff2.1795262546.git.chaosheng.qu.linux@gmail.com>
From: Tomas Glozar <tglozar@redhat.com>
Date: Thu, 3 Dec 2026 11:30:56 +0100
X-Gm-Features: Aa3M54rbqMc-Hkl4pKVdPLU6ijiXp3v0cPYNI16EsU1P_oU3RvC6tVbTQhzaG6Y
Message-ID: <CAP4=nvTHmH9tiDa2eN+WED0jgTzCACe0GjGzxpgtfN4N_+SZ5A@mail.gmail.com>
Subject: Re: [PATCH v4 2/2] rtla/tests: cover cleanup on abnormal exits
To: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org, Steven Rostedt <rostedt@goodmis.org>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 21, 2026 at 1:04=E2=80=AFPM Chaosheng Qu
<chaosheng.qu.linux@gmail.com> wrote:
>
> rtla creates a tracefs instance for each run and removes it on the way
> out.  Nothing verifies that, and a leaked instance only shows up as a
> confusing failure of the next run.
>
> Add a test for the paths users actually hit: SIGINT, SIGTERM, rtla's own
> -d timer, a failing --on-threshold action, and several interrupted runs
> followed by a normal one.  These need rtla running in the background
> while the test signals it, which engine.sh's check() cannot express, so
> cleanup.t drives a helper script and emits TAP itself.
>
> The instance directory is created before set_signals() runs, so the
> helper waits until /proc/<pid>/status reports SIGTERM in SigCgt before it
> signals; waiting for the directory alone races startup.
>
> The test needs root, tracefs and CONFIG_OSNOISE_TRACER, and skips when
> tracefs is not writable.
>
> Signed-off-by: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
> ---
>  tools/tracing/rtla/tests/cleanup.t            |  70 ++++++
>  .../rtla/tests/scripts/check-cleanup.sh       | 219 ++++++++++++++++++
>  2 files changed, 289 insertions(+)
>  create mode 100644 tools/tracing/rtla/tests/cleanup.t
>  create mode 100755 tools/tracing/rtla/tests/scripts/check-cleanup.sh
>
> [cut]

engine.sh's check() already uses the timeout command, which sends a
signal to the child rtla process after a set time elapses.
set_timeout() / unset_timeout() functions set the TIMEOUT variable,
which determines the exact timeout command used by check(). An
extended function, e.g. set_timeout_signal() taking the signal as a
second argument, can be used to pass a different signal to timeout.

I suggest checking for the instance clean-up unconditionally for all
test cases in check(), to make sure all kinds of combinations clean up
the instances (this will not catch instances left over from before the
tests run, as check() cleans up instances in the beginning with
reset_osnoise()). All of the paths you mention will then be testable
using check():

- SIGINT will use set_timeout_signal().
- SIGTERM will use a run without -d/--duration and with a lower
timeout (e.g. 10s, just to make sure rtla gets to starting the
measurement).
- for rtla's own -d timer, a general test case for the -d/--duration
option, combined with a timeout slightly larger than the duration,
will now also check cleanup automatically.
- a failing --on-threshold action is covered by "... stop at failed
action" tests.
- Several interrupted runs followed by a normal one should already be
covered by reset_osnoise().

Overall, this should cover all of your cleanup cases and more, without
duplicating functionality that already exists in either the test code
or the timeout command. The only downside I can see is that relying on
the timeout might be racy, but that is unlikely in practice, and a
small price to pay for much simpler test implementation. This should
be doable in three steps / patches:

- Test instance cleanup in check() - covers cleanup in existing test cases.
- -d/--duration test.
- set_timeout_signal() implementation.
- SIGINT test using set_timeout_signal().

Does that sound reasonable?

Tomas
