Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972732;
	b=JoQ7rjZ3kDa7V7fgyvwQF+1KoP8uIHm+3z1EWaaygfTsVRb7iD1Jlxzvds/6Rhy3wqT0
	 NnzYyX3yVqnVoVoyoh0zQ1zDM9IdONm50otNIhZSKRXWcqvRFUAAxx4XPUuvUBncyxSi3
	 n5aiqioTQ6pBZdW0YSaYJdEmCutUEGsNN6DqN/xclIpPEgsxpVTtT1EMOLjHtOwQCvg5S
	 Ld3M9WLc/J3ambdMr4Rp5na/GVBBi4nEk94eBlzhFNHOq7AT0M5mixeiSNK3Me4NqtxyD
	 SHc3UeWpnYXY2ygoPypc/GphgDhl5RfoIxropAhYf8ljOlCxReZpvS+gGiFaEpH+ecQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1dKUXqbZcYYsjEfA58z6OeUzapJZ/qET0nFSEyHX5Ls=;
	b=XazmnDvJJcndWL/sXAxubt6kO/NQ9K/ndd6VXGPxDjjmnFmqi1/jqJJR3uGNxPMFEWlu
	 mWcM+IeEatFc6D1SPytDGMmalIULd47+zFfQ/P36wmPhFzgs4B5l3nJlN/oV3sj0o61Dy
	 5WanWur8VT+XwgK5/etLJaRpxK5x8Nihx6s/GrtAMj9sVBAM8QVOY0cddXE5Nm9K4r/d9
	 iFKFAlUaj+gAhvokY+vOsZ9+pBITR8Zrbe/aARqp/IW6PrYB8RV59Oe9HNG7e40ER10r1
	 Mf0VOmcBYYDfwQx2t7IxO0NWOC8hgmEChvtpMJ8ZqdOr2tw53m2JmdUdLF2sfqqqXeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=X9GvkX09;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFFD760A261F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:05:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFFD760A261F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=X9GvkX09
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so625454a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:05:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796972730; cv=none;
        d=google.com; s=arc-20260327;
        b=o0bdYx2EtematE57K7osgy7NDiRCaG3jVdPx8fflih5tVUXod6nIHeXpfi5jwHyfiv
         XNrR5x6sI/G13ycezZCKsEgA862cLUBDp2muUY+vuHglu0RYP6NvLT6jvbS6JDpdqZtT
         oWCG3Z7hvyvOvXlno66qjHtG5s9SpjqGg8BaJiWtq0CIPzNSnDaWrkhCtAcvDf2NJr31
         xtEpXqTzGf79Mx+0tQZd0Pz2KzAIqwJSH25ggIVMEVZxoF1WinI2nQWlYhEDnB4YipGI
         IBD59MsSTD6xpaLxL2SFkDQ/SXIwHTI1Y4yxNThzG+12XVJL54lqqYxlh3yoHWEKAdn3
         8bHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=1dKUXqbZcYYsjEfA58z6OeUzapJZ/qET0nFSEyHX5Ls=;
        fh=avduvSEMtbPvXXnw3PpiPjvJodiFFDhEyiFwWsPWcVE=;
        b=ebFUG1BMm+mnPfGKnAfuU1g/UvUxtU/bp1SEpKrdS5T1WpNpUacKI966q6P1aRp7yG
         26l6Gd2z31Caq1oJOo3xcVPPk1b8Cdaq1vjkEiCMf/xeevwsiMXy+EB/i1z1NBgZ5zyD
         frwUz4IkhPaBIGrj5v4EZvEZ9hHI4qHZ98rvKr8Sn1tqN7APl9kk1ZrEzn6CF0d81Ftb
         xuH3KOOiKxS9kWv5W/nt/DJb0wSvJWPEFbIExMuJ3aWecgp8qp49uAXxluqQTW0LwdUr
         yFIYSX1SzTQGM7EWnJdVTiRcfPCEvSHozVx1wsO0Tev6vXr5W7j48zbvZqb2ik87Yeh2
         2A8w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796972730; x=1797577530; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1dKUXqbZcYYsjEfA58z6OeUzapJZ/qET0nFSEyHX5Ls=;
        b=X9GvkX09kpUmw9nX8WJ3HqDQoLdMwNuKTgjMi/iDueMKE5t8hZXWrXVsdYq2U0MG1z
         PngAR4/ER7KAg/TgTLhcsXjE+8R5MRb+udhOQR3alJKrV4910HqTPF/DhoWVHrHNn7CY
         w1sVfIZ1QuQXDby5kMSfBs1bvhRKa5fY8EQT7i1mCAEIdWVQNlKvs9SBhbAHfqKVzGPK
         VQ3UWEpNA4IMTB4I9iyRUkVtRymg6ow+tJ42n5c6frRXbfGNFr/cxsIfV6+93PWqfOCs
         8ZAEMgAEcRmL7z2npvzC+O2b9IzqBJEUSPV84YLNfTLglHLGFMcKXQKxTqhMtkc3DnRd
         ucfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796972730; x=1797577530;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1dKUXqbZcYYsjEfA58z6OeUzapJZ/qET0nFSEyHX5Ls=;
        b=CrjpY/+iu5l/yzQTaWCkxvpkr4nI/DgrPYT37h+h2F1/PmoEyKeKLzkzap1DyzxxLe
         axTLyUPx5f2HiAxEY0G+SNt1aNcUp4h4vEcaTMszdsz883AZALqWteWbdcm14V+xjBK1
         1kFQnltWnMFQ7R2NELy8KymzPK1DPnRplEIODIYYjjCh5csi9U+uLMqf1gRK6oTzJRSE
         SgewMDfSdpErFyriLNdcq+L1LPRRkZ9YIHqYHPDf0CNwoXD6Jczf5OAupYAyqvcTySQ4
         vQ3IpGnM6nPjmCvMp6j4WXfB4Ins/Lfo0M5wh4YlGjPPVQmnoHuSVeWSPkn7YlcoKF5K
         d4YQ==
X-Forwarded-Encrypted: i=1; AL+hErEQet6RRevw/A4u7eAIfJbS9CjehAf0yA3IIRYBVdGg4/9M9GTj8BvdGbsIVKyo5j/LTqFLs/5Arh+fHEQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFS4N3qtUO46ZsuRUb+0aXLNLSYGDT6OJRC+8mKEGv95je5vikF
	khI44gaGq+uVcrn7l/Y6HekhJrnBrUFKD/1WAYDi8ef2wnBMqqyENWeAqww/uB3+AwvfFZgZaLh
	vVgwpFyxFur3qrhu6bsKkiukMFApXQTqqYCkQy+M3Aw==
X-Gm-Gg: AZFdTZdZ3U3raoCmu5L1087Sp3jPOGRGPOVbs9bkMCsGqWZusF39JXglN9N7X5RlRL9
	TDjb1Swik/YkycDH7E3O/oTEEfylgd0aQoxY4iUr7T0+aRZxT47NapGI74pD1QL38v5SHXo/Kio
	cimJFqO00KeR0E0OT7aWCf4i1QBUGxQyM6mruHf3w+FKV1FbsyWIhqGhoHkP/zpHhHWlmPAgmo0
	6jDroj7PVese1loUr7DxG9OvxRf+vIXGtBErDIOru3yKxKOav4juFpUpdQ2RVzJgE/ZohTmnaFK
	urTNV+nPFw+Firh9c16Ht/KFWQ/AmHBJwbsQ4kNRW301n35XkO5X/ORYBULLRcztAh5SObYUdTW
	vSqXps44QfDGZ4LN+GBTi5yGgYS8yWhvHNC4xnIXD4/p757RufFc3CqTCtBkqlzKwtH2C3DTePA
	E9y4fw4YInq4uNUosOu7T+JNggKr8=
X-Received: by 2002:a05:6402:274c:b0:6b7:f9e0:a5bd with SMTP id
 4fb4d7f45d1cf-6c16d551ed4mr994556a12.23.1796972730154; Thu, 10 Dec 2026
 23:05:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-ceph-mdsmap-dispatch-stall-v1-1-a21fbcfb12ac@clyso.com> <20261209202317.2821065-1-amarkuze@redhat.com>
In-Reply-To: <20261209202317.2821065-1-amarkuze@redhat.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Fri, 11 Dec 2026 08:05:18 +0100
X-Gm-Features: Aa3M54qi-V6Kuos7PeI9ZoQPWPU6AVvZqVUT1OYkWaG3VdOsHuVHUoP_2kb5Kc4
Message-ID: <CAOJNxRJYvSzjFY96fiCw=MoYUnU1uHPmXZh5wdvYr0FYKwLreQ@mail.gmail.com>
Subject: Re: [PATCH] ceph: don't block the monitor dispatch on s_mutex in check_new_map()
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 9, 2026 at 20:23, Alex Markuze wrote:
> Keeping s_mutex out of monitor dispatch makes sense. After
> check_new_map() closes the old connection, an OPEN reply already in
> handle_session() can set the session back to OPEN. The worker then
> skips the reconnect because the session is no longer RESTARTING, even
> though it has no connection to the new MDS address. Please don't let
> that stale OPEN cancel the reconnect. Keep the rank-state check that
> defers reconnect during replay.

Hi Alex,

Thanks, you're right on all three; I reproduced each of them on a
test VM.

v2 no longer uses s_state to decide that a reconnect is owed.
check_new_map() sets a NEED_RECONNECT bit, under mdsc->mutex, when the
address changes; only send_mds_reconnect() clears it.  An OPEN still in
flight from the old connection is ignored while the bit is set, and
messages the closed connection had already received are dropped (new
libceph patch 1/4 lets the dispatcher tell).  send_mds_reconnect()
checks again, for every caller, that the rank is at least up:reconnect,
so a reconnect is still deferred during replay.

With a test-only delay on that OPEN reply, the client was evicted and
the mount was dead (0 writes, ls failed); with v2 it reconnects and
isn't evicted ("sopen2" in the 4/4 commit message).

> A newer map can also change the rank state while the worker is building
> the reconnect message. check_new_map() sees RECONNECTING and doesn't
> queue another reconnect. If encoding then fails, restoring RESTARTING
> doesn't revisit that map. Please retry for that map change if the
> session still needs to reconnect, rather than waiting for another one.

A failed build now sets the bit again and requeues the work if a map
came in meanwhile.  A failure with no later map is also retried, by
delayed_work(), while the rank waits in up:reconnect.  Failing the
build once, with no later map, used to end in two denied reconnects,
an eviction and 1150 failed writes; with v2 the retry reconnects 2.7 s
later and all writes succeed ("rfail0").

> Please also preserve the locking from Praneeth's cap-wakeup fix [1].
> The worker's ACTIVE path drops s_mutex before wake_up_session_caps(),
> but its cap iterator requires the caller to hold s_mutex.

Fixed: the work calls wake_up_session_caps() with s_mutex held, as
check_new_map() does after [1].  All tests ran on a KASAN + lockdep
kernel, with a lockdep_assert_held(&session->s_mutex) added to the cap
iterator for the test: it fires on v1 from ceph_session_recover_work(),
and never on v2.

The deeper review this prompted found more problems that also come
from deferring the work: the stopped rank cleanup, cap export to a
target in up:reconnect, a REJECT racing with a reconnect, and teardown
at umount.  v2 fixes them and splits out two older bugs found on the
way:

  1/4 libceph: let a dispatcher tell whether its connection was closed since
  2/4 ceph: don't read the mdsmap without mdsc->mutex on an MDS peer reset
  3/4 ceph: don't bounce an async request back once it was submitted
  4/4 ceph: don't block the monitor dispatch on s_mutex in check_new_map()

v2 follows.

Thanks,
Xiubo

On Wed, 9 Dec 2026 at 21:23, Alex Markuze <amarkuze@redhat.com> wrote:
>
> Hi Xiubo,
>
> Keeping s_mutex out of monitor dispatch makes sense. After
> check_new_map() closes the old connection, an OPEN reply already in
> handle_session() can set the session back to OPEN. The worker then
> skips the reconnect because the session is no longer RESTARTING, even
> though it has no connection to the new MDS address. Please don't let
> that stale OPEN cancel the reconnect. Keep the rank-state check that
> defers reconnect during replay.
>
> A newer map can also change the rank state while the worker is building
> the reconnect message. check_new_map() sees RECONNECTING and doesn't
> queue another reconnect. If encoding then fails, restoring RESTARTING
> doesn't revisit that map. Please retry for that map change if the
> session still needs to reconnect, rather than waiting for another one.
>
> Please also preserve the locking from Praneeth's cap-wakeup fix [1].
> The worker's ACTIVE path drops s_mutex before wake_up_session_caps(),
> but its cap iterator requires the caller to hold s_mutex.
>
> Thanks,
> Alex
>
> [1] https://lore.kernel.org/r/20261204184500.1685696-1-praneethb2002@gmail.com
