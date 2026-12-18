Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588808;
	b=Bq9MSydnjDbkv/vjiiBVbKW3ERJGMGBOfCytuo2tq3XU9H5N+zVPxI1Zt55OMsy83GO+
	 oPgu8lJDJ89+7TJuje6EGnJAOmIKjetYCFVC1GsMdOujan9mgvfYKtgvKiaF8zN96/QHC
	 KVwKyU8oBA/DUdKLk2GMFWvpzwrkNXFjSHTAoBjAxYD8SJ7Gv6/8nfp41RTyA1eZwPSiJ
	 5uzRNe1HOhgZxoLasDP27cqh8kAMhWGTTc0Sj7tt76pwh1EfoYWTn6SYFKXC31DjyA7Gz
	 sqWsgPiZoZdbtkgFLPuwkDylJWDhUG8aWZmA1s2/rybWzj7c5XxC2k8DAWk4OCinkmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=n+dsv51dnSUBb6hw8LGmodP+bY9tQuONTQEQlQGmR5I=;
	b=J5U60+fuXwB9QAoN+1cRo/QIt4M67ry+mzOlb04LzmmS6WuEvMa3qDJCa5zACBYEGEhX
	 AAcvr7c2q6EGpMMNl2G3klaW9gAVSU8yFmpZcA1AMSiBJb3IlwGWl8vLooBUyH852bLys
	 CJj+9ORCmRAqRgO8rc75lBQz2fevpcEAmQYMlQ4HDuM1I9AeQ4dkM2/OoDOq3QdnWwJyg
	 QhEny0kNsi9gLI3CDjF767LIPOYO2iR+S1kA3huplm/qOtluA0W96vnAfTA5bigNJiV8h
	 ufxDi5xmESt4+yXQCTkTWoRkCkIMpUM4baQj4+YR5hd6DPZap7V3YuiW6QMj1Tbel8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=feEfcKsr;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD679606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:13:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD679606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=feEfcKsr
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so4794355e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:13:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1797588806; x=1798193606; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=n+dsv51dnSUBb6hw8LGmodP+bY9tQuONTQEQlQGmR5I=;
        b=feEfcKsrg2PIoiUw2Kbp9cUk5ldFvyp6KelSc8RTxdtkyuSn/xhp5FkpFFJmSO7APU
         rIPcS/WmuVkodVm6DqWTABbo5Cl8HvDwaqiAJbmEpdEVz1ZlBE9GwCI6mxDL8+0Q6Ak5
         Rc0rUEit8cuGGu0agk0G3xY1gT/jcyO/aoU29cXldHIKfHrcTHsCJZ44IIfNabF5ll0X
         W3N8A7y0Km6lE0jBQxSHj8LwsAZAY6wFmHye1Jzt2dHK1BSdMpcbr75t/UwE4uWZqCD6
         sjqGyfE3OC8VWnwa6rH3MTvHHQ89pd5uNvteNBAa56W7ooaIe0W1yG2bAgXTkyK1ePav
         kQ/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588806; x=1798193606;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n+dsv51dnSUBb6hw8LGmodP+bY9tQuONTQEQlQGmR5I=;
        b=ACfXuA3CQ+yLWHgB7oYBmuwpPLq9TLN5kfSBa0bQmQM3LkEGhQNEzyoZi+LuhcPl2Z
         v+D+cuWHh2op1ITk/FOucFsbV+BDfwcZ2RF/+BPxzWhy1h2K3hnEwo4tzNazGbIT0yrC
         4p9DGz9Xpv3xT+iTJW5qd6P1BWzqlg3vbjlLUDCkHtxO1qo8l5kKXhVVfIV3Z1trACx4
         XLoYCCg5xwi2tVHfPt1lbCGg3IPYTHgtj6Cxg3iZfUDzjbZqJA1hnlCd5EwC90c1OBO5
         wf4/kyZATllUSXzZvfZDcMMlz+ZLHyFUL+omgwg0SmV862W3kiQCxB4XbZO7rU1Ar3VG
         1BWw==
X-Forwarded-Encrypted: i=1; AL+hErFbtoeiAB2BZWrNPAfE/Z1NoAu6bR6PJR2XsUlZS1aCASMP9nFUB4wwIjcM/0naHKngW6Gtzz2zrYDNdpY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvK+V9MIfUyuGIKN44OFpFF4MqRy1vmENKkN/OiCju28ec/4k2
	NoULj7AAN13gantyT6fgDtwlgeNA6MjHfV0zHV46lF+HR5HgN39UZ3NmMRhbQJzEo9CFuqEPIJK
	mIz4cxOAV
X-Gm-Gg: AZFdTZc+No3DcFbo1t0P5IE9cWdkVwInADr9fBStbvBx8AOWh489Ai3w7ltEUGJhTL3
	5tckcC4qxjVOObO4VCDc2qB++kQpKzZHrYEttsbiVMQ8KJB3HbyCZVKeKqt7G/YShXiQUmNgYi1
	wnZML3hHARsvYDScUdwbCBWliX4wTQWztnCyW6wwi33ZEhQTbcUKrwiCEowymE1ID80kfDY2hUO
	QnTuH79pFQMz4IteLaWplssjRSJbfLfD2VnyUPC9saL1SoxeOQsfq6hqUBy0Trix9Bn86Yda2I1
	RyGc4tHLbh5h6DTeRjfpoduKa/zr/wPfo6gck1VK5SbzKzUw+oirE0VV3PGYQf1YcE/chmg/+vn
	dVC9aBTHL5DkYY5BiFZJdjUOezOvoGe5Mj0rnJG7VS0dOVUgynDZNUO2MzQIj6RIULGccBO6rH8
	MiIiuXK1Oa0KQOT8hmXi0Y89OzAgHDydcknh2kTLzvGYMmIAb52DaT9bzMBYVCTX2uK3242Xfnl
	BV5cmDYgrG4ngkThqx2mINHnbBgmU8+Qaih8/H3FdEwi0QlnXZMXHtFvYLUkOWh5AA4PDVUy8ap
	rJeqdtFmjDiQlmNMBJ1ZX55AtithIa/NVyMRLpkd2DqatCDLNBoAcF1PmSNTgiBy8DTIt8/dX2x
	/aXSZWna/W0lIO2sfcOKNBH4jJh7+BA==
X-Received: by 2002:a05:600c:3510:b0:4bc:6f51:e8cd with SMTP id 5b1f17b1804b1-4bd9e0698f7mr81678395e9.1.1797588806171;
        Fri, 18 Dec 2026 02:13:26 -0800 (PST)
Received: from [10.0.0.233] (tmo-074-49.customers.d1-online.com. [80.187.74.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm29182755e9.3.2026.12.18.02.13.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:13:25 -0800 (PST)
Message-ID: <b7e5e531ff7c4fa5d274ecee96cb03c9aec6f1f4.camel@amutable.com>
Subject: Re: [PATCH v2] audit: translate the ids in IPC_SET_PERM records
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Josef Bacik <josef@bacik.io>, Paul Moore <paul@paul-moore.com>, Eric
 Paris	 <eparis@redhat.com>
Cc: Bradley Morgan <bradley.morgan@linux.dev>, audit@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Fri, 18 Dec 2026 11:13:23 +0100
In-Reply-To: <20261216-b4-audit-ipc-set-v2-1-e104eb0eb032@bacik.io>
References: <20261216-b4-audit-ipc-set-v2-1-e104eb0eb032@bacik.io>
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

On Thu, 2026-12-17 at 10:32 -0500, Josef Bacik wrote:
> The ids in audit records are those of the initial user namespace.=C2=A0
> But
> IPC_SET_PERM has the new owner of an IPC object just as the task
> passed it
> to msgctl(), semctl() or shmctl().=C2=A0 If the task is in a user
> namespace,
> that's the wrong user.=C2=A0 For example, it logs ouid=3D5 if the owner i=
s
> 100005
> on the host.
>=20
> Translate these ids like the others, but only when the record is
> written.
> Somebody else can write the uid_map during the call.=C2=A0 If audit
> translated
> them before ipc_update_perm() does, it could log 4294967295 even
> though the
> call succeeds.=C2=A0 Afterwards, if the call succeeded, it always gets th=
e
> same
> ids, because a map can only be written once.
>=20
> An id that isn't mapped is logged as 4294967295 now, but then the
> call
> fails anyway.
>=20
> Fixes: cca080d9b622 ("userns: Convert audit to work with user
> namespaces enabled")
> Signed-off-by: Josef Bacik <josef@bacik.io>

LGTM. Please feel free to add:

Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>

Kind regards,
Alex

> ---
> v1:
> https://lore.kernel.org/all/20261215-b4-audit-ipc-set-v1-1-c52abc595e3f@b=
acik.io/
>=20
> v1->v2:
> - Translated the ids when the record is written, so it can't race
> with the
> =C2=A0 uid_map (Sashiko).
> - Fixed the Fixes tag (Sashiko).
>=20
> =C2=A0kernel/auditsc.c | 8 ++++++--
> =C2=A01 file changed, 6 insertions(+), 2 deletions(-)
>=20
> diff --git a/kernel/auditsc.c b/kernel/auditsc.c
> index 552ba9f4fb0a5..c1a8266f69e80 100644
> --- a/kernel/auditsc.c
> +++ b/kernel/auditsc.c
> @@ -1390,6 +1390,10 @@ static void show_special(struct audit_context
> *context, int *call_panic)
> =C2=A0				*call_panic =3D 1;
> =C2=A0		}
> =C2=A0		if (context->ipc.has_perm) {
> +			struct user_namespace *ns =3D
> current_user_ns();
> +			kuid_t uid =3D make_kuid(ns, context-
> >ipc.perm_uid);
> +			kgid_t gid =3D make_kgid(ns, context-
> >ipc.perm_gid);
> +
> =C2=A0			audit_log_end(ab);
> =C2=A0			ab =3D audit_log_start(context, GFP_KERNEL,
> =C2=A0					=C2=A0=C2=A0=C2=A0=C2=A0 AUDIT_IPC_SET_PERM);
> @@ -1398,8 +1402,8 @@ static void show_special(struct audit_context
> *context, int *call_panic)
> =C2=A0			audit_log_format(ab,
> =C2=A0				"qbytes=3D%lx ouid=3D%u ogid=3D%u
> mode=3D%#ho",
> =C2=A0				context->ipc.qbytes,
> -				context->ipc.perm_uid,
> -				context->ipc.perm_gid,
> +				from_kuid(&init_user_ns, uid),
> +				from_kgid(&init_user_ns, gid),
> =C2=A0				context->ipc.perm_mode);
> =C2=A0		}
> =C2=A0		break;
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261215-b4-audit-ipc-set-7bbeedd84748
