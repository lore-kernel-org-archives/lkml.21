Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953386;
	b=CfDRXvXngTR9O7BB6VsU5td0mw0odJZgx6ZdOAdtmNXJ4R+3UntV0LeBmPL2uLJ0b3b5
	 qzJqnhrSdUjgMsUQ0B56eCvtpF4G7rkqHdndFh/82e5VRsdLHY1G0M9Fn+BLIomXMCxTO
	 Jo25l9E4ZFa2kQknfAhAxlXbUFIoFyKsf3Ui2gVSo96/2pwon/eiufttehuN24YHN15C9
	 DI9OEURS6ZIdcR0fr1leEnBi/SI1uZ1E3QR12J7xZiuze4p/2H/6greJ2Sh3+FKHSRz0O
	 xMNWsj9xdzQOv63WE+c/1IIkLBGzyhsQ2h8fHIM/NWyUfvPPVo4Wxn57tB77bMumB0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=rIuEN5JUmQHdhfrSUEW7yJhrounUg58VE/LMMCcAZ68=;
	b=UlUphkdSABY00Mn3z6qfj3LANIKEofuPtkU0J6gMV4tf9nWXciI4xnH6RD3yYNjOxuxO
	 HYlCB79T1FFcCcdj/6wP7im28HiwhYlGdrjUZmWAaiMwDz1m4FaewoQYcVQxuAUel02s1
	 9YIG6aBXiHJDYabF3sDiu3qvkQJ9WjmW5plzg7CxLx90g/qcq1xn8prdyOQWy6TrgFzKH
	 apcEwhtoYZnHMvdDjmcA3Ul4atNIF5ovKes/Mx0V/1pUzJODA2W7QCsnYvhPyzMcPB4di
	 cEfdBThLb2+mecTq0DK4vVRLCvZX817ESpK0DivGmvzjeVJluMKRTIq5AVxf14tl+hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jglow.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cyzl0yQF;
	arc=none smtp.remote-ip=209.85.208.69
Received: from mail-ed1-f69.google.com (mail-ed1-f69.google.com [209.85.208.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6843C606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:29:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6843C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jglow.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cyzl0yQF
Received: by mail-ed1-f69.google.com with SMTP id 4fb4d7f45d1cf-6bb067d094fso1074892a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 07:29:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797953385; x=1798558185; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rIuEN5JUmQHdhfrSUEW7yJhrounUg58VE/LMMCcAZ68=;
        b=cyzl0yQFkky/nLA0nU7hVupmW+cquKyAodcOgAFe6A40KKrI2UMdMBlRbbGb3e8+fk
         Ql5aHB+NO0/E3WZcQ/GITSNAM+e5q0ZtEWmtt57WrpGGKRLguxZhkrE0p0KDgplSRPx/
         DYQxGdK5hjNXkOZk3R2LSWDaSl891xgY30orcXoqDyYIcZY8Ug+QrpzTiHYwAAwiAhlq
         wVNRYxyafiWcOgirjyx9jgQnUzXLBdrSjtMxYZJi/fY7L4OQsNFPOp2qgJYtv0SprjTU
         I1fXIl3fL2euE05HtzagFEp4SUET2scj4qjSWdUAKij6PMSAZDl3Ws7Fq/0WZfKYjszL
         BqYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953385; x=1798558185;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rIuEN5JUmQHdhfrSUEW7yJhrounUg58VE/LMMCcAZ68=;
        b=NwP2QRHnO1exhK2oDsAfwxZnb+Va3TqCTFCH+J5xVToDxzdmZkcG14gpl7BwU8HOC9
         73c3y9HkbbHhYJx8oRiMWNKpqeTj7PpZMB8bPVWOPIHHw3eU3/lK2tu5tsbvl6rGEdwt
         Sdt6FXIOOfasPN6+zkY2NilbQ3XDMkXrKhnfc/1OW26sC2mShS9aFVzEHFljgNTcZoSU
         ahcyY+dv8hyQAhXPnOuyP8B0iNXmbFVg+36tFLlhnLd0WTES0pgMFpH1hzjz0VfUERza
         UnCMKEjq1ZMeRXIU5hvzhKbb9cRoI0yY95zKzkuVsLuZe/FgmRlBpJlA+zTKquc6r/sT
         bsUQ==
X-Forwarded-Encrypted: i=1; AL+hErHCZIPz6TjZQOaveIHQJtftT1svj8ovJNYyn5UNpqE+KpcIzoBlPxtZVY/hZYzMZMsAEUH2u28WuFPeXH4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHac1Wj9E7hfBKcwNgyGOgWQkheKAt9aiZKV9Ewhn8mQUT2j1MM
	8gcVGTApQo1REjhc94QtMuQzzQ/kj6jQXoaeCxQ/zDBRo/SOP0NhCfJVsTilFbFpGSvRdUkWQFI
	EGg==
X-Received: from edcmr17.prod.google.com ([2002:a05:6402:cd11:b0:6ba:be12:6cc4])
 (user=jglow job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6402:2b92:b0:6d1:34e5:37d0
 with SMTP id 4fb4d7f45d1cf-6d2672331e8mr2301325a12.19.1797953384521; Tue, 22
 Dec 2026 07:29:44 -0800 (PST)
Date: Tue, 22 Dec 2026 15:29:30 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222152931.4063677-1-jglow@google.com>
Subject: [BUG] pmdomain: core: Overlapping runtime suspends can leave a domain on
From: "=?UTF-8?q?Jakub=20G=C5=82owacki?=" <jglow@google.com>
To: Ulf Hansson <ulfh@kernel.org>, "Rafael J . Wysocki" <rafael@kernel.org>
Cc: Brian Norris <briannorris@chromium.org>, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Ulf, Rafael,

We've seen this on multiple Google Pixel phones: a shared power domain
stays on and wastes power after its last two devices runtime-suspend.
Both drivers drop their last reference and both suspends succeed. On an
arm64 development board for another Pixel platform, a two-device stress
test reproduced the problem in 337 out of 3,000 rounds.

The problem seems to be when genpd checks the state of the other devices
belonging to the same domain. genpd_runtime_suspend() calls
genpd_power_off() while the caller is still RPM_SUSPENDING. That's why
one_dev_on allows for one device that hasn't finished suspending yet.

Suppose A and B are the only devices in the domain:

  A                                  B
  RPM_SUSPENDING
  genpd_power_off() sees B active
  drops the domain lock
                                     RPM_SUSPENDING
                                     genpd_power_off() sees A suspending
                                     drops the domain lock
                                     RPM_SUSPENDED
  RPM_SUSPENDED

The domain lock serializes the two checks, but B can take the lock
before rpm_suspend() sets A's status to RPM_SUSPENDED. Neither check
can power off the domain, and once both devices are suspended there's
nothing to trigger another check. The domain can stay on until the
next resume/suspend cycle.

I reproduced this on the next branch of the pmdomain tree
(c27fbf5a02c3).
I've included the KUnit reproducer in a reply to this email. It first
checks that the domain powers off when the two devices suspend in
sequence. Then two workers on separate CPUs each call
pm_runtime_put_sync() on their own device. The test waits for both
puts and any pending domain power-off work before checking the result.

The test is timing-dependent, but I hit the race in all ten runs on
QEMU with four vCPUs, between rounds 3 and 21.

In each failure both pm_runtime_put_sync() calls succeeded and both
devices reached RPM_SUSPENDED. In five separate instrumented runs, I
confirmed that both calls to genpd_power_off() counted two devices as
not yet suspended in the failing round.

I tried queuing work in genpd to wait for the suspends to finish and
retry power-off. With that change, all ten runs completed 2,000 rounds
without failure. That still leaves genpd scanning its device list,
though. The domain lock protects the list, not the runtime PM state
of the devices on it.

A PM domain provider can't rely on matching ->runtime_suspend() and
->runtime_resume() calls to track which devices are active, as the
runtime PM status can also change through pm_runtime_set_active()
and pm_runtime_set_suspended(). genpd instead checks
pm_runtime_suspended() for each device in the domain, but as the
example above shows, even correct reads can miss the last suspend.

ACPI, for comparison, keeps a reference count for each shared power
resource (drivers/acpi/power.c), so it doesn't need to inspect the
runtime PM state of other devices to determine when the resource
can be turned off.

Would it make sense for the runtime PM core to notify interested PM
domain providers of transitions in and out of RPM_SUSPENDED, or
would you prefer to keep this entirely within genpd?

I used an AI coding assistant to write and test the reproducer, and
draft this report.

Thanks,
Jakub
