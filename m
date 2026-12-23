Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798040777;
	b=2ViavN2Otku482m2QCvZqe6uzWmPjEgHJTVursMpfUqR01vi8/cif5BBxANo1svA+YMA
	 rFPhHJtvSrTzczaBeWJSLmgh4Vl74rHZ13kGEhG6NR873ERcjFYciwW/YhgJ6lngz11fQ
	 JKODCygJulMDoYLJfH/EhiMnyv86jSxF0L3SZEeIQ0Irw8iBybsgoROxrXE7+jerDaLdP
	 0WCaylYNuRp3PG5fsZVuMxuH610L+hDsGbd5j9/dAStbdvHXbZwmDe21OBtVVXd8ZrpzJ
	 3XtOU8M1nDSaHISqKRPe3sMgFFuqQLjmi57XJc41uOuQSvy1Wajek15ZKmAeOnhmA+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798040777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=Aoppmli1AkuwbpFM+Z8gCDAE9V8XmP5VLi2PBivRSHQ=;
	b=Qd8Ec9KIag91fyL8qscrzx+iC9NRraJ2xHY2R08z+9j4Fywru848MmgBTtzGEusmBbeq
	 eEwQJHk0zOq8ZnESTRXqkGgB5UvJ8lrfedf5BN+JhYauS7Xhp/LfAWSOpAIfsR5HNxkeL
	 W11cGwD7OPElk17ZpY/CJd440Cq06/k9Hk5NVZRs2hixk5Ur7m1WiL7BjNNA391FPYNnA
	 dV9djOd8l6URBwJnBX7IWNakFunAjAS+236vxoDFikX60M1op/AJNNtoBUMLcYyXPYCf5
	 9zaPLBM8sQtFk4zMJlfJ3Vg6E3J/xEz1wdacjAVvPaYxWYN8I2pQRrPj5PVCNHkGa6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Qlddmppr;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A6C606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 15:46:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56A6C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Qlddmppr
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so16171005e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:46:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1798040775; x=1798645575; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Aoppmli1AkuwbpFM+Z8gCDAE9V8XmP5VLi2PBivRSHQ=;
        b=Qlddmppre5pWbQOtdMoKVlNt/zySUG2vKpBOojiiZipFHAuaCR9dP6p6EkaUE5XvBD
         uZdbUBQK5iCmEa2VHrFxk7K5/Q2r8Vfsz9o4iWK4pSpopDOPEu91H4aY5jUWSc0z0fqX
         hm+3HJmfhfBD2lBopPb6a+n3rQC6nsYlBpO/g+8FehUuYYRXvWu+GMIeW4taMETM3KiH
         Gj1/vLZC22c7cf2c/3ETdZbLDqn31ywF1FjUFYrunH65RFHSeoxpQu719MwiBJfCyDe/
         p9aGEXM5tu412dXB9Ul+mllA7/gDyUQcRTTw0MkjA3K37tHi2eBJ1DqRmY8xKkncxT2b
         3w8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798040775; x=1798645575;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Aoppmli1AkuwbpFM+Z8gCDAE9V8XmP5VLi2PBivRSHQ=;
        b=osQ/ZhcFbRFSx9H2LUCnPMP9hT33Izt2uFhauCV+XxP3GsvgEAxq/h0LtajRTbcn0y
         TDKsL9ZnvFSTwNs2pewkh6OAsMI+5ABFaxzhMoFQzxor6yS8IXnjgtGb1O8Em2kYAiHC
         vlGEVP4wlJ+TSdkPL3IhUZdewY1wBVawMGRWCrpeRqiQ2/KWaFokJDHR9I0CfVyd3zZf
         vEFt8QokDPadwLOdhz62JPmgm3mBesOr01OkJSNILLiBPYJmIJi1QHu6gkjqxYEPiLkt
         VJLDcMaYjwzALoxo+BSxWPqWeSiNThZ5uJ1ZLnd6ZkWEuNVLXnmHwvusOcADJgUFnUqD
         Q4ig==
X-Forwarded-Encrypted: i=1; AL+hErGuc2rcFfVaa9leBDfE3Zyay9DI5eNgXryjwJipiXiE+F6ndUg3YHVML+1kwjPb3JJZJ6kk8p6REEScyiA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGguTbEhp5eTdGbtE8waW/PFui5vyzScJKWt+ldKZbXFSlw+6ju
	oX33UYqDwlJXU/jSDpfuwt1TQ5Oc6PTVdE/qYj3+ZUBV3lnhEYRV82XNYwld6jeT6Ero
X-Gm-Gg: AZFdTZdULZ3q3mzqXQajygHBszsXLQ6d+QqFFbq6jeCOW0W2/2i+2asERv0+yfIGhse
	sfnXzlstT9Jv+V/webHLH3BB5VCiCoIhc6loW84gHgTiCz0O0wNe1mi6BYJVZX1hgpgMoN5UfF3
	zOzM6QP6ZWDFnI5+XSpA41rSro83zGgcvuNSOEzkJ42tCGYoSmVdw75/spBM4/EuHv6Y8BeFz0h
	aG5SO47oWDqP0zxT+3iSXMJx+5rQBTPvx2dKxEsQwrYMjaQWU0/GFMH8t3iDB3mHLCKtc1gLZ2M
	cwRuZK/v6CyzOiKKVCtM/j9roIKqLm58olG+1MYdVksaXnLaVgYkFh9PEaNq7QMcr9xvQ8CrUJY
	ufEu+oA8lSkeE9/OuJma7eCbY4ExsjecxbL7Wdd1wyG+mE45Yw6SN7WhHzrnRv46AFYIxQU0TQ/
	ltuSVbgIVsPc4e+E84L8VNuyN5trXYm2H3ESPVom29ES/+ebkt1jQP6xS12CQ83OXGo9a13xs8q
	azqClC21hnOtGQwsPugiXSmiOXXXejfi1LNKNF+y+627TbVrA0C8ihH0iZZ2LSgODytn8AGbb3b
	rpEN7+i2xfkxvKjeKH0EneKPHMoOWzYW097ZCrEHz61HQF4dTEzSLS58lmJOEkBNQMWzHcV3Ie3
	NKXffNZwGCjzOM1bbRDC7+SKe0h51fY3TNynYzRzLDuVnq4sJB65DCmD1vZi4cFhplif74pfqi4
	XeOA==
X-Received: by 2002:a05:600c:474f:b0:4bd:c336:88d2 with SMTP id 5b1f17b1804b1-4bdcf8bff47mr114825325e9.34.1798040774669;
        Wed, 23 Dec 2026 07:46:14 -0800 (PST)
Received: from ?IPv6:2003:cf:5713:9e00:93eb:9a9e:51c8:7407? (p200300cf57139e0093eb9a9e51c87407.dip0.t-ipconnect.de. [2003:cf:5713:9e00:93eb:9a9e:51c8:7407])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm384538985e9.0.2026.12.23.07.46.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:46:14 -0800 (PST)
Message-ID: <68fee64c284c51724458aa4b23634b0f5d32791f.camel@amutable.com>
Subject: Re: [PATCH] nsproxy: fix pidfd setns() TOCTOU between access check
 and snapshot
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Syh-Xiong <1850029304@qq.com>, brauner@kernel.org, 
	ptikhomirov@virtuozzo.com
Cc: alexander@mihalicyn.com, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org
Date: Wed, 23 Dec 2026 16:46:13 +0100
In-Reply-To: <tencent_567FF1E7BADB5A499E9CFD7884ABD0024106@qq.com>
References: <tencent_567FF1E7BADB5A499E9CFD7884ABD0024106@qq.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, 2026-12-22 at 22:17 +0800, Syh-Xiong wrote:
> validate_nsset() checks access to the target task with
> ptrace_may_access() and then snapshots the target's nsproxy, active
> pid
> namespace, and credential user namespace. These operations are not
> atomic:
>=20
> - ptrace_may_access() only holds task_lock() for the duration of the
> =C2=A0 check. The target task can concurrently exec(), setns(), unshare()=
,
> =C2=A0 change credentials, or transition its LSM credentials between the
> =C2=A0 check and the snapshot.
> - nsproxy is sampled under task_lock(), while cred->user_ns and the
> =C2=A0 active pid namespace are read afterwards under RCU only.
> Credentials
> =C2=A0 and nsproxy can change independently, so the resulting namespace
> set
> =C2=A0 may combine state from different points in time.
> - pid_task(pid, PIDTYPE_PID) can return a different task if a non-
> leader
> =C2=A0 thread executes and takes over the thread-group PID in de_thread()=
.

Dear Syh-Xiong,

first of all thanks for your submission. Good catches :-)

> As a result, the permission check may apply to a stale target state
> and
> the namespaces installed by commit_nsset() may never have belonged to
> the task state that was checked.

This statement is incorrect. Correct is to say that by the time we do
commit_nsset() task state may be different and namespaces may be
different too. And your description sounds much more serious and
dangerous than mine ;-)

>=20
> Fix this by pinning the target's cred, nsproxy and active pid
> namespace

Can active pid namespace change?..

> before the access check, using the pinned credentials as the source
> of
> the user namespace, and verifying after ptrace_may_access() that the
> pinned objects are still the current state of the task. The pinned
> objects are immutable and cannot be recycled while references are
> held,
> so pointer identity proves that the check and the installation refer
> to
> the same task state. If a concurrent change is detected, fail with
> -EAGAIN so callers can retry against the new state.
>=20
> Fixes: 303cc571d107 ("nsproxy: attach to namespaces via pidfds")
> Signed-off-by: Syh-Xiong <1850029304@qq.com>
> ---
> =C2=A0kernel/nsproxy.c | 40 ++++++++++++++++++++++++++++++----------
> =C2=A01 file changed, 30 insertions(+), 10 deletions(-)
>=20
> diff --git a/kernel/nsproxy.c b/kernel/nsproxy.c
> index 2dcf105e8ee2..2b2746cfd33f 100644
> --- a/kernel/nsproxy.c
> +++ b/kernel/nsproxy.c
> @@ -14,6 +14,7 @@
> =C2=A0#include <linux/nsproxy.h>
> =C2=A0#include <linux/ns/ns_common_types.h>
> =C2=A0#include <linux/init_task.h>
> +#include <linux/cred.h>
> =C2=A0#include <linux/mnt_namespace.h>
> =C2=A0#include <linux/utsname.h>
> =C2=A0#include <linux/pid_namespace.h>
> @@ -409,6 +410,7 @@ static int validate_nsset(struct nsset *nsset,
> struct pid *pid)
> =C2=A0	struct pid_namespace *pid_ns =3D NULL;
> =C2=A0	struct nsproxy *nsp;
> =C2=A0	struct task_struct *tsk;
> +	const struct cred *cred;
> =C2=A0
> =C2=A0	/* Take a "snapshot" of the target task's namespaces. */
> =C2=A0	rcu_read_lock();
> @@ -418,11 +420,6 @@ static int validate_nsset(struct nsset *nsset,
> struct pid *pid)
> =C2=A0		return -ESRCH;
> =C2=A0	}
> =C2=A0
> -	if (!ptrace_may_access(tsk, PTRACE_MODE_READ_REALCREDS)) {
> -		rcu_read_unlock();
> -		return -EPERM;
> -	}
> -
> =C2=A0	task_lock(tsk);
> =C2=A0	nsp =3D tsk->nsproxy;
> =C2=A0	if (nsp)
> @@ -433,13 +430,14 @@ static int validate_nsset(struct nsset *nsset,
> struct pid *pid)
> =C2=A0		return -ESRCH;
> =C2=A0	}
> =C2=A0
> +	cred =3D get_task_cred(tsk);
> +
> =C2=A0#ifdef CONFIG_PID_NS
> =C2=A0	if (flags & CLONE_NEWPID) {
> =C2=A0		pid_ns =3D task_active_pid_ns(tsk);
> =C2=A0		if (unlikely(!pid_ns)) {
> -			rcu_read_unlock();
> =C2=A0			ret =3D -ESRCH;
> -			goto out;
> +			goto out_unlock;
> =C2=A0		}
> =C2=A0		get_pid_ns(pid_ns);
> =C2=A0	}
> @@ -447,8 +445,26 @@ static int validate_nsset(struct nsset *nsset,
> struct pid *pid)
> =C2=A0
> =C2=A0#ifdef CONFIG_USER_NS
> =C2=A0	if (flags & CLONE_NEWUSER)
> -		user_ns =3D get_user_ns(__task_cred(tsk)->user_ns);
> +		user_ns =3D get_user_ns(cred->user_ns);
> =C2=A0#endif
> +	if (!ptrace_may_access(tsk, PTRACE_MODE_READ_REALCREDS)) {
> +		ret =3D -EPERM;
> +		goto out_unlock;
> +	}
> +#ifdef CONFIG_PID_NS
> +	if ((flags & CLONE_NEWPID) &&
> +	=C2=A0=C2=A0=C2=A0 task_active_pid_ns(tsk) !=3D pid_ns) {
> +		ret =3D -EAGAIN;
> +		goto out_unlock;
> +	}
> +#endif

Can you explain this chunk? In which circumstances
`task_active_pid_ns(tsk) !=3D pid_ns`?

Kind regards,
Alex

> +
> +	if (pid_task(pid, PIDTYPE_PID) !=3D tsk ||
> +	=C2=A0=C2=A0=C2=A0 READ_ONCE(tsk->nsproxy) !=3D nsp ||
> +	=C2=A0=C2=A0=C2=A0 __task_cred(tsk) !=3D cred) {
> +		ret =3D -EAGAIN;
> +		goto out_unlock;
> +	}
> =C2=A0	rcu_read_unlock();
> =C2=A0
> =C2=A0	/*
> @@ -522,11 +538,15 @@ static int validate_nsset(struct nsset *nsset,
> struct pid *pid)
> =C2=A0out:
> =C2=A0	if (pid_ns)
> =C2=A0		put_pid_ns(pid_ns);
> -	if (nsp)
> -		put_nsproxy(nsp);
> +	put_nsproxy(nsp);
> +	put_cred(cred);
> =C2=A0	put_user_ns(user_ns);
> =C2=A0
> =C2=A0	return ret;
> +
> +out_unlock:
> +	rcu_read_unlock();
> +	goto out;
> =C2=A0}
> =C2=A0
> =C2=A0/*
