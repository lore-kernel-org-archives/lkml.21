Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796844094;
	b=3n2S9fHefoWwcR/SSkItGPhzGyHcD7gFr2m5jcb7YUV1awq9pu1OTeQJZCXocLsHaAOk
	 bWAqLHpwpPRGanshRnrEQ5ZTzCjYi/8e/HVSLCSOUiVGi/1VNGv8I7Qr86c2l+GYYLJFQ
	 cglQEqkx7i2kOSdbS88UZcYVCkCtrMCCk87vJXZfnWQ2+NfdmLeAA1okkFgEFgOh/z2Ju
	 vtdUh1sV075mwDKQcTj0wAIFxceVzmKCvu4GGc47KRC0sQ+fIesqUQZEQJk55XPkK5xmd
	 upvkTu6KfmGASQ/FNA8kUNewFkDW1Dw+XVAOYAyAsHkTyd79gozH8LyPYM4Hpj3pvaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UYfjyJ8oHE4mCbDmG8lhHLcZyeibwUs5oaY10j+zhRk=;
	b=s+6cHRG3OVmeVB2H3w0upXcYyvRVwTunh/icway1fjNu7NG636Zl1mdY/4PP+8RGwHHe
	 3P6EAoo3eK5gYg+yqxoBp5z2SQGFRfFpkfRfoS/9hUZuvicoYdqJguF/7MB6cMW9nfHa7
	 CvlwjVDA0F1IGKCTNBg7LA1j4ZUScPFJGPMbVXhQ4Dr99K2rhsXQ4lGcqGPk3+2rxXUxT
	 wQpFuoDZkNhf3hmkMktoNvFLELPr2sbHe8LQPT1pgcJ0IUKh2/L3IiiQFCOlSl1jnpNqy
	 OfSjXq+y2n5/CaWX09HoKBE1tKWjfnIivzAD8mgN9Q30qkZ0rl9CyDLdJSqTedEYPMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eMpaK1vD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E96606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:21:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1E96606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eMpaK1vD
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48dee593f18so1111041f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:21:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796844092; cv=none;
        d=google.com; s=arc-20260327;
        b=OCCQjFc9Vqs94wLv2Z7US2cvlVNLQdThe7R3/x4Ms+1MlcWMU2iQqDFvPs0nTyVRUI
         P7kJCOTfjF8fSTn1VCHZXmDL2jkSQ1yjfg+YduRIpJUXReQHUwRIOvYj4wI/SkCNJkdc
         aWnZ7ufJrowCkdWR7KzyuLpo9rVFzq0i+6X0OK5IP9LL9LRdWbIjDBGIRt/qbkcz4s/Q
         CyZVkSFEhn8HXtIajX1hJmznZK6ZjT569msUAgLCuLpORbryGx8xx+BcGtG0a+xe/KAF
         G2tDw2VDr2Sf5Ebs8UD/wDbydWfTlPUCTwmlLG8+oQKdSgrWYgvm6HHX7QVxEUEBidlR
         Hlhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UYfjyJ8oHE4mCbDmG8lhHLcZyeibwUs5oaY10j+zhRk=;
        fh=l0NoSuhIC6hf9LZodou7kAdlAB4ScUuiJDJ7tqaH78Q=;
        b=bQ36L2S2tQAAbA1+3Ud1ikX0rYll3iz36aGEXVDBUtNdzBX0M7PyugLYYD2g16DU3A
         q0EbTngx+89E9A4MBOnqmED56vnMhkBRj1H85pyvTsOk7bBLol+taEP98eK+BXSUKf8x
         CqijfyXKtMzHLJS0wDnRjuL11L5Udf+cODKmW6q9XtDd8osBFATck6A/4u+YUefQW7RQ
         lPcbFx3E9GrXfR2RnuZ9hRqzJFdiuK3uPt1sEnPugi308zTWDF65mMl1eaVmfb0LbgEM
         jeHJ5Wrm5keQatp0JX5Dh3ztVrNSa6ER0CeUVN1AiWpFL9LJvC8C9suYG8jMVce1Rryo
         uK4A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844092; x=1797448892; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UYfjyJ8oHE4mCbDmG8lhHLcZyeibwUs5oaY10j+zhRk=;
        b=eMpaK1vDy0xHu9nBsSGDURKmnVIB95ZdUu/p/CNo1V7exsRGhOb1ATc1b9ihbNHrzc
         TFI6tvp4WmYBHHzVNeHvOXlVTQm34Yed5XFf2GaVgUhfmXDA7VeWigO+Q3C/fFrapzRp
         sLg96J9U25lQ4S4eStmp1CyMGFcZn/ALg+F0wgpERtXdFjKT4r53B/J7vzSwJQivk8XL
         fqaiPYQz1hB72mOFMWeluyHMZBUX70WNgntghryihAHRr7+OUxWZWF4REs/iGDGm0RQX
         0N9oQ6SnRpq8DsqW99qGtcV2stRQPtm4GyIpOu04uI1Go3iGljKiP47ck1/dcJ24lIpo
         HSDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844092; x=1797448892;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UYfjyJ8oHE4mCbDmG8lhHLcZyeibwUs5oaY10j+zhRk=;
        b=ebmh/o48OrHpV4Q6B/syZUawxvJQZFifzbWEUicR2hDx6WZNpi//j1wdJUDUH0InF6
         YJuM35Pino9mfyUoQtJqJJiTRcGAzcUe/EU+CcINvk0L5zzXi8b4b8X3JzHaeO8WZm5Z
         FSZc59lkV8by1QRKb91+EwAAgV+JjaE5U9hp9TNgT4WBUFUQCPvWagdnc6iEw9HbRjN7
         Fh3GcBk0bnZjTOGXCCUclXa8yimzteyGXllSG6cpfoNpaEy6R2MjEZcjI/ZmuHc70xI5
         itIu/YfM8r/0qIvenoGK1mYKqH/N+IwICPptSpN1FHc221jqy2CBOCZ6WfPQqgBaXrYZ
         Chfw==
X-Forwarded-Encrypted: i=1; AL+hErFGtzTxPW+2WHUdp54LIl/xzXTXQPLBL20hgOUBIY170Ld12ZIjWMpT/EmfOytkM7tnML9iHuVJvxETBGc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8xO+oX7vy2dUvef6IadH9yL7ri3GsgNhX1VDGcgfFVA5hsGTi
	rIY43nW9VIlst11PSA2AHTYEyHBzo9jkCVYEo2DBMJfF6N+J3fxRFJKvEC4bcKrMF4t1TwOoHJE
	MOuGWciqxrCjA8t3Kt5ceqhuYP4hdvTU=
X-Gm-Gg: AZFdTZeh74Q2lrHXzp3QYiJO1oaLgTXBKtMYhErPqjtIA7LRgVOCik8VONHC2AMlSdu
	KOB/EIb3DocN0FF9a6/TCVeKQxw55UBmeZSkxwNMyh9UlEdVB1X/YQTYKWme9Pr97K8RHDLsFik
	tZyP4wjWyzxMnJoI+KvJaOGX1Lc/TZJH7fCx45l0VaBylSgBKc6TolbO/0MQWW5jzlZ3Xs7yHnW
	sEtjhzMqhTVPW/uXyD4TDZKJ70OHYJJcAMx+TLh1C4HVcM09h7nmH4siHte2O/tJqNNVyHYkM5l
	NdxgZrX8IUTFaeZ1FlRdzAfX+0LsH86rOmM286gmHE/EqNMmCrSaMua1f4uoj7AWTOa2urCi3qe
	xkOV3Z2jsk4YMqMfbZt3aHKP6uJYqCKchGnFQPbvPovh6IIRPeaft58TtPUHIQ/sdPMaKTBcf3u
	X7MRihLVY6npZOQoU=
X-Received: by 2002:adf:e18a:0:b0:4ac:f59:60de with SMTP id
 ffacd0b85a97d-4e047fece0emr6716541f8f.18.1796844091868; Wed, 09 Dec 2026
 11:21:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-amdxdna-query-perm-v1-0-1eef72bd1564@gmail.com> <f1fa2592-c531-9708-c7fe-b48822fc9843@amd.com>
In-Reply-To: <f1fa2592-c531-9708-c7fe-b48822fc9843@amd.com>
From: Wong Steve <shyckless@gmail.com>
Date: Thu, 10 Dec 2026 03:21:18 +0800
X-Gm-Features: Aa3M54rHr9Sw78ou75N-OX4LlDYZGYjeTBTkXL6OE632aMgNX1xarHBhyXFqOQk
Message-ID: <CA+X8SdhmpTUz+YgRwhpRMp=ahd4T9wv3CLLd6S6yKxwLYzW6Eg@mail.gmail.com>
Subject: Re: [PATCH RFC 0/2] accel/amdxdna: Limit cross-process queries to CAP_PERFMON
To: Lizhi Hou <lizhi.hou@amd.com>
Cc: ogabbay@kernel.org, mamin506@gmail.com, superm1@kernel.org, 
	linux-kernel@vger.kernel.org, max.zhen@amd.com, 
	dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks, that's good to hear. I'll drop this series then.

Suyuan

Lizhi Hou <lizhi.hou@amd.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=8810=E6=97=A5=
=E5=91=A8=E5=9B=9B 03:07=E5=86=99=E9=81=93=EF=BC=9A
>
>
> On 12/8/26 22:36, Suyuan Wang via B4 Relay wrote:
> > The hardware context queries and the BO usage query of amdxdna return
> > data about every process that uses the NPU to any user who can open the
> > accel node: PIDs, command counters, PASIDs, heap and BO memory use, QoS
> > settings and firmware error state with program counters.
> >
> > These patches limit the data about other processes to callers with
> > CAP_PERFMON or CAP_SYS_ADMIN. Other callers only get the data of their
> > own process. The caller's process is compared through drm_file->pid
> > rather than client->pid, which is fixed at open time and can be wrong
> > for inherited or passed file descriptors and after PID reuse.
>
> Thanks a lot for providing the patches. We already fixed this in out
> tree driver.
>
> https://github.com/amd/xdna-driver/blob/main/drivers/accel/amdxdna/amdxdn=
a_drv.h#L350
>
> We are working on upstream it.
>
>
> Lizhi
>
> >
> > I'm sending this as an RFC because it changes what existing tools see.
> > The XRT SHIM uses these queries for its hardware context and memory
> > usage reports. Unprivileged monitoring processes will no longer see
> > contexts owned by other processes, including those of the same user,
> > and a report may then say that no hardware contexts are running while
> > other processes use the NPU. Privileged queries keep the full device
> > view. If you would rather allow the same user, or keep the queries open
> > and limit only some of the fields, I can change that.
> >
> > Found by code inspection. Compile tested on x86_64 (W=3D1 and sparse, n=
o
> > new warnings); I don't have a Ryzen AI NPU, so this is not tested on
> > hardware.
> >
> > ---
> > Suyuan Wang (2):
> >        accel/amdxdna: Only show other processes' hardware contexts with=
 CAP_PERFMON
> >        accel/amdxdna: Don't report another process's BO usage without C=
AP_PERFMON
> >
> >   drivers/accel/amdxdna/aie2_pci.c        | 11 +++++++++++
> >   drivers/accel/amdxdna/amdxdna_gem.c     |  9 ++++++++-
> >   drivers/accel/amdxdna/amdxdna_pci_drv.c |  4 +++-
> >   drivers/accel/amdxdna/amdxdna_pci_drv.h | 14 ++++++++++++++
> >   include/uapi/drm/amdxdna_accel.h        |  8 ++++++--
> >   5 files changed, 42 insertions(+), 4 deletions(-)
> >
> >
