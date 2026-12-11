Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796950423;
	b=P3x0MgvEpQ4NM8SVDRSbx+sMXVoIsQCXSzQQsdrjV0VkWUhGqqU9dnfB1Q6gaJU5gmwX
	 67S0AdP8GCEMw+ciJIUn+MtK+7tUUnzxlAqYUZSPsePaDaEu7X4XWiOl8kvkZfIK+fiKW
	 2bciMrdWvdlxvqFMlvmpHEYTIMXK88gk5WvjhXX9+dNyvQouSHkASYTClRhyMF6fbfL3X
	 TbRhFLossWc8gTi0iBENp6w70ly9iCdJqVYzsalgHXpYfHbCSQUkBstnDiN336Uv7xWsl
	 oaeMBQNJ1klB8U86qPpiKJAm8eb6KfYB8hOxEl0mx46UYESk7qO0+OTEynmeozJ+JUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Q3ADcwHeImoSTDMuHZsO5tuZSxvSaSBPKb+uRuv+7ZY=;
	b=ibm7J5nvMs+6hS433duE1QCyU0XNu2JZfG4E/508JJez7ye1ZR+jem97oa3zx69TMztB
	 sOjr9SxQeO7GYUvWumS9MbQkN2K6uZEFrN459s1O7FtxfsXegEdPMXV3oAnwmgRAfZKL7
	 jW+RrxKwoZLWyY2ryhiqXk0rSs0TmPg/ORwO8qaW/AIAKlrzHn80LYGoMcR6Dl8pBSuki
	 j0cAv7xrdLI81FleOulMz0KS7Tz8WC0DeyPrbE6u7SmGp+eega/+4dk+HioQxbK/YKb3t
	 CivWiCquo1LEpQKKvNhOAHPlh/10BE0Mo6etb2ifatSnJoLJ0KsALPgwTvSqQT+5Ukw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=JXnFHnFu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B406606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B406606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=JXnFHnFu
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c55ae474103so64734566b.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:53:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796950420; cv=none;
        d=google.com; s=arc-20260327;
        b=aybJU1AQXnit/W/OUJPAQk6bSG3oIVsu7osGlq6nj26GEbEcifj8+/JGdEi0bL9mmy
         dzYkH1/Urj68XfWaGpNkS5vU/OdIfFEr1Svd5AGm6nh0uws8a79QNbsGPt4POiEa1+LL
         Ky1Y7giGC7Onsr4amtloU8y4mqVe61/iGjhu4pLEUD/PsQg2JwYbwU2mUdfAMTO92zs7
         qyKZ5tnzqamnDppZYB6i9RS4sdmHY892+xU1OSz3uZ3MvjKEoxecga0vkNgtReAXJL9d
         6NGPyHJ1FlgL5dQZzW3hIf0xeK6rBFEyOPqXvLDcUDmpFACU2Q2TBKQnph+XSKPM2eeO
         qsVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Q3ADcwHeImoSTDMuHZsO5tuZSxvSaSBPKb+uRuv+7ZY=;
        fh=PIaHuvZNdNBiKnNL/n3edVH5am061M0vtZUOnFl+iSY=;
        b=DlK73jbj73QZJU1Op5xT1BIHRw4m8+0f2CMOgrDmFCVIrPHNKC3eszQ29KZ0fDhWIn
         xGONaiXw8RtVV1T41WHcB0AvwZ1IvyBkoji+vjFZW8wIEGEllPGF3kzA1Jnal4syaLS1
         Nu93lTaqyCx7EYU90clXnKSDuHqAJ0+Bc3MHaAtj+3ZP3WYH4hzubdcAOSU6yxW85yKp
         Pc1QbQICigVCtlstLSPsXLB4AdceSClrbdEMrsbn7dBUjgM91IS27j9KvKFqExt0WGPv
         PoxsGx9qON83ohnRnc1LeRCr9dTfNOvgAPv76A1uABOmREjKREv/xYZAS6LtzuWGLAJJ
         SP7Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796950420; x=1797555220; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q3ADcwHeImoSTDMuHZsO5tuZSxvSaSBPKb+uRuv+7ZY=;
        b=JXnFHnFuidoRnJtj1RcphwrM/iY5TDdiRK7R8bsJFMC/qsFHUHtID7JghF0aKJda4M
         em26qkHZcJ+Fes4B2i4If2a/hiSNmu1rg+4162J+eqQ7iJmb5M1IGMItntaFdhob/dlL
         MXauLxL/FhjiAp7WQ1di/+ZR3dsYsmSF5mt+6ADBB2J44g+9xdNOlW5bBK7mrimJZfgB
         Xmu7KXD4GnOBc6i+pwmCt10v/6iD6HP7F4VrEhSgFlkr3I59V3ikL6HzmlFL+KYhcjFk
         roPsG4ptYAFNOwfcHRF27qS+emmphJfmtgI9NfvdjHrknzf5y32XMphP8FNUJT5mdPPb
         bExg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796950420; x=1797555220;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Q3ADcwHeImoSTDMuHZsO5tuZSxvSaSBPKb+uRuv+7ZY=;
        b=h96z5hqjasjspIHQRRDIYPowJrfGn2F9G+Nec2qePXb0BcexJF2ILSPqDUkDCkoZqo
         WECn3lnTnQpqo90DT2Lm909Spj+3YgJzUSI8UdXjNzBJ4GD9u9jHplWgcEp6xPwYz86R
         xc9VyD/B8eK4lbhKwFZu27SebqChwa5O59tVRHb5SCRhdgy99/0/oJCfuzsazolLEYGK
         qKOrzWssFtKW2gvp4rjw1lixI8Q9mo0I93VNUZ+3DK5iuOVmB13U94P9VqwXvKm94IR1
         kGh2xLVQsvO+IWGAK+CT/7MZ/X3RM9wHHMBx9dMNU33RgbU1y/NaQY5pgaRn/kWyisSG
         xuOQ==
X-Forwarded-Encrypted: i=1; AL+hErGnHJKRXIP7jnUfv8pwv/GIwv+CVxzHDq/n5pK93QkHv+PlNiewIoCxLj3zbRM5+V6BNSUPY69lO+6GbVo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRR6GTU5fARGpxhgFAd/QYFozW9xEy6DD3W0yV7luGNUocEYRr
	VLGCXZxXZY+YJIRk1BP/+n4YBMFOwm0nhTW0VVfpNwWgR1b9PHKzDGpATDo23euZ2wg7L/gIrPP
	3w3BNsZqBvbe2K/a96qYVnTIoykzgs5n3pFg3eCfybw==
X-Gm-Gg: AZFdTZeWfOFgMfVZGRxbJVy2pk1xZT/qRYKc3gZoYTxErve1OSaveOBf5n5BtVZdNqx
	DsEvJSubmEordGFDF9cWR4a8RdTptgn0UClxpAq2+aVhX3lD+KlbNaiPW11IIkHfHhRAAk3/G0E
	ZBO5Ayj6E7EcUglk7YZwNiHOdC5umtEc3Q/RsidfgtsfYCz1R08mWE1OIueiQ9x4oYsIfA+tuPX
	bg1VGS+uGCuPzxPQJ3os1slnqdVNKRND7hQ28VFgQhRqWxue9KF0Ul66grfFsZrowIYA5FpxxSb
	zggpcLJ+4i1a54Pt2wwFEgdKJFWiPMeaeUaI5P9sScBeeTGuR6QvfNTw0zjYF8l9oEynY+6T1sK
	wiUyiciaNVKDqsbhvn42SW2/K9x9/3WwD88O2Yy6tGOJy1uTXRdutApgnbxHs11vi/iC7X0QgFL
	krrrvN55JibGEdQq6vf3glpCvhU9Qy
X-Received: by 2002:a17:907:7907:b0:c51:282b:5489 with SMTP id
 a640c23a62f3a-c55d0cd3327mr54270466b.3.1796950420511; Thu, 10 Dec 2026
 16:53:40 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-ceph-mdsc-mutex-optimization-v9-0-f7719b7c4f57@clyso.com>
 <20261208110916.1851139-1-amarkuze@redhat.com> <20261208221626.2521000-1-amarkuze@redhat.com>
In-Reply-To: <20261208221626.2521000-1-amarkuze@redhat.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Fri, 11 Dec 2026 01:53:28 +0100
X-Gm-Features: Aa3M54rTD92JEjN0UFNPU_j1KTPhNpGoTjJgNUyUi2mSXBPxFOP4atckCxuhTdY
Message-ID: <CAOJNxRJo4E_vddo1xtPOzYMU_GefLTvBMGweLvxj7TGxyCe0yw@mail.gmail.com>
Subject: Re: [PATCH v9 0/5] ceph: reduce mdsc->mutex contention in the cephfs kclient
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Alex,

Thanks for the detailed review.  v10 follows the admission model you
described; the points one by one:

> Keep the unlocked build. Add a short admission section, still in the
> DISPATCHING owner, immediately around the send.

Patch 6 ("build MDS request messages without mdsc->mutex") builds the
message unlocked, then retakes mdsc->mutex and calls admit_attempt():
the attempt is queued only if the request is still registered, still
owns that attempt (a forward or a session teardown zeroes r_attempts
and hands the dispatch back with RESEND), and has no error (abort) and
no reply yet.  Otherwise the request goes back to the existing restart
and the next attempt is built anew.  An aborted request is not built
at all, so an abort does not consume releases.  When a forward or a
session teardown comes in during the build, the request stays on the
retry path, but the message already built is not queued, so the cap
and dentry lease releases it carried are not sent; as with a message
lost to a connection reset, the MDS still sees those caps and leases
as held and revokes them.

> copy filelock_change.wait into a SETFILELOCK message and write
> oldest_client_tid, then call ceph_con_send() before dropping the mutex.

New patch 5: __queue_request() writes oldest_client_tid and the
SETFILELOCK wait flag into the message, sets CEPH_MDS_R_QUEUED and calls
ceph_con_send(), all under mdsc->mutex.  A forward that builds a new
message goes through it too; the replay of an unsafe request keeps its
original message.  So an older zero oldest_client_tid can no longer be
queued behind a later write.

> That gives the interrupt path a real publication point.

ceph_lock_wait_for_completion() now decides from CEPH_MDS_R_QUEUED
under mdsc->mutex instead of r_session.  If the current attempt was not
queued (and no earlier one is outstanding), the MDS has not seen it: the
request is aborted without an interrupt, as before for the !r_session
case, and admit_attempt() will not send it.  After admission the rule
is unchanged: wait is cleared so a resend goes out with wait=0, the
interrupt is sent after the mutex is dropped, and the caller still waits
for the original reply.

> syncfs needs to follow the registered TID rather than r_session.

ceph_mdsc_sync() walks the registered requests in request_tree by TID
and waits for the dispatch owner (wait_for_dispatch()) before it looks
at r_session, so a request between a forward and its resend is waited
on, and the flush goes to the session that actually got the send.  A
request whose caller has returned (an async create or unlink, or one
with an unsafe reply) and that went back to wait for an mdsmap, with no
session, is no longer skipped: syncfs waits until it is sent, flushes
that session and waits for it to be safe.  So syncfs now also waits for
an MDS rank to come back for such a request, as it already does for a
request sent to it; a forced umount or a reconnect ends the wait, as
ceph_mdsc_sync() already stops on entry then.  The fsync journal flush
and ceph_mdsc_wait_request() also wait for the dispatch owner.
Turning a negative safe reply into a syncfs error is not in this
series: ceph_mdsc_sync() returns no error today, and I'd rather do
that separately.

> The cap lookup is independent of this split.

The only user of that lookup stored cap->mseq in r_sent_on_mseq, which
nothing ever read.  New patch 1 removes r_sent_on_mseq, and with it the
lookup and ceph_get_cap_for_mds(), so the sender no longer touches the
cap at all.

> Please fold that into the unlocking commit, or combine the two
> patches.

v9 patches 4 and 5 are combined into patch 6, with the dispatch claim
and the wait-list exclusion.  The wait_list_lock patch is dropped: every
user already held mdsc->mutex.

> On xa_store() failure, release the extra async-unlink inode hold.

New patch 2 drops that reference when the request is not submitted,
without calling the success callback.

While testing v10 (two and three active MDSs, MDS failovers, manual
session resets, flock interrupts, fsstress, with injected delays in
the unlocked build and injected replay build failures), a few more
things turned up, and v10 handles them:

- a reconnect that starts while an attempt is built: the attempt is
  not queued ahead of CLIENT_RECONNECT; the request waits on s_waiting
  until the session is open, with the rank hint it had, and is woken
  also when the CLIENT_RECONNECT cannot be built;
- an async create or unlink returns -EJUKEBOX only on its submitter's
  first dispatch; once submitted, a later dispatch (forward, kick)
  waits for the session like a sync request, since nothing else would
  wake the waiters on the async operation;
- older bugs in the same code that the stress runs hit with and
  without this series, fixed in a separate series that I will post
  next: a closed session's caps moved onto a new session (BUG_ON in
  remove_session_caps()), wait-list entries left behind on unregister,
  resends not flagged as retries (num_retry 0, so the MDS can run them
  twice), replies that arrive before the session open is handled, and
  resends after a session reset going to another MDS.

Thanks,
Xiubo

On Tue, 8 Dec 2026 at 23:16, Alex Markuze <amarkuze@redhat.com> wrote:
>
> Hi Xiubo,
>
> v9's ownership model is the right one. Claiming DISPATCHING under
> mdsc->mutex where the dispatch is decided, building the message outside
> that lock, and letting a racer set RESEND instead of sending again is
> the structure to keep. Path construction should stay outside the mutex.
> A reserved nonzero oldest_tid, including the floor from my earlier note,
> is not the fix. It would only make the MDS retain completion records
> longer. The missing piece is smaller than that, and it fits the owner
> v9 already has.
>
> The remaining gap is that v9 publishes the send before the message is
> queued. r_session is installed and r_attempts is incremented under the
> mutex, then the mutex is dropped, and only later does __send_request()
> call ceph_con_send(). handle_forward() also clears r_session while the
> request is still registered. Those are route facts, not admission.
>
> Keep the unlocked build. Add a short admission section, still in the
> DISPATCHING owner, immediately around the send. Take mdsc->mutex, and
> do not queue the attempt if the request is gone, aborted, or marked
> RESEND with a new target. Return that attempt to the existing restart.
> If construction has already consumed cap or lease releases, keep the
> attempt on the existing retry path. Do not drop it.
>
> In that section, copy filelock_change.wait into a SETFILELOCK message
> and write oldest_client_tid, then call ceph_con_send() before dropping
> the mutex. Include a forward that builds a new message. Leave an unsafe
> replay on its original message.
>
> That gives the interrupt path a real publication point. It already runs
> under mdsc->mutex. If the original has not been through ceph_con_send(),
> clear wait and let the owner send wait=0. The MDS has not seen the
> request, so a separate interrupt only races it. Do not submit that
> interrupt while holding the mutex. After admission, keep the current
> rule: the interrupt cancels a waiter, not a grant, and the caller still
> waits for the original reply so a granted lock is recorded and dropped
> on close. A later resend must not restore wait=1.
>
> The same publication fixes the zero watermark. A SETFILELOCK is not
> tracked in oldest_tid, so it can stamp 0 outside the mutex and be
> queued after a later write to the same MDS. A zero oldest_client_tid
> trims completed requests. Stamping it under the mutex at enqueue means
> that older zero cannot be admitted after the write and erase its
> completion record.
>
> syncfs needs to follow the registered TID rather than r_session. An
> async create or unlink can already have returned when a forward clears
> the session and drops the mutex, before the resend is queued. The
> scanner skips a write with a NULL session and can return success for an
> operation the new MDS has not seen. Wait on the registered request
> through that gap, flush the session that actually receives the send,
> and wait for a safe successful result. A negative safe reply, or a
> failure on reconnect or forced cleanup, is not success.
>
> The cap lookup is independent of this split. ceph_get_cap_for_mds()
> returns an unreferenced cap after dropping i_ceph_lock, and the
> unlocked sender reads mseq. Copy the sequence under i_ceph_lock.
>
> Two smaller series points. The commit that first builds a message
> without the mutex has to include the dispatch claim and the wait-list
> exclusion. Patch 5 has them at the tip; patch 4 on its own can have
> reconnect rebuild the same message and can put one wait node on two
> local lists. Please fold that into the unlocking commit, or combine the
> two patches. On xa_store() failure, release the extra async-unlink
> inode hold. The callback that does that iput does not run on that path.
> Do not call the success callback to compensate.
>
> I am not applying v9 as posted. A narrower or wider admission section
> is fine if wait, oldest_client_tid and ceph_con_send() are published
> together, and if sync and interrupt then use that publication instead
> of r_session.
>
> Thanks,
> Alex
