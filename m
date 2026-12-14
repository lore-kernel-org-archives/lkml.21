Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797282582;
	b=KVyBHZocGezd4BwEjkgh+BsRsC4uFbqgbE0/r16zLPH4k2pF4oEI2RjGOta6z9unbUzL
	 QDABIRZn7VcqzFlPf6WDhzz6pOPXWErSoDAnBpU7ukKhNCbclHy/EAGstPhD3ZLwGBuNp
	 oFyG6lBIyGld5Q0O3Yc91Ao8ApjtgHh4HKGNu+nxUwHyax4i58cH2X86fi4V3jc5x4n6Z
	 uDPI9y7pC9VRQbqJjIZzwXFDlMc36Amr6Fu4icwQJdHLi9ofkoU2sVIu0hFgERmH13clQ
	 zf3PU+X5eNrjcMdGGUwQAf/rMPbcHEqBMQDI0qo36cCe7ZTGPaY6m1Hl/pn2FgrPX7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282582;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jjByXjq0YKRl5Unsx7dyu6vhasHZxxtVOqg9+QzAx50=;
	b=tON/DzJXrhzuPNc4NrAGexTInumPfOP6A9Vcl5LfsrgCkTGukmMfSVB+x96U8bRC9R+F
	 FTWGsRqsTjE349UrCSZv4uLhKGsoRV/gfJKnzw7aRf4/KPkm/MQ/27oEa+rWkS72Lj6zD
	 Iv6+MM8nWLQhbajEuxQ7NCzfCQ33kuWd2skKtgl0Gjp+Um2nnXFGjNOmCvFH3kINt7+dr
	 /6JRc5xpeWhOpRsIUyN+U2iTZ96hOL5ii2STD6IVh4Kbm3K3u+S5tdyPKB0qiyjJpE3NS
	 wf6PN3Sf46Sma5tyLFg3G1GMMzMOPnNQ66ZfUbGUBqYkmqn5Hh/mTkpvuQjmczxG6sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PD9Y64zp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56EE0606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:09:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56EE0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PD9Y64zp
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b02ef6d489so956401fa.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:09:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797282580; cv=none;
        d=google.com; s=arc-20260327;
        b=jTEacFCp23JwxtHNTAvtJRSsv5zolrkCD0Y8SQPCaoF/jyjNneIpt4/ODLKbRS+7wc
         Nu/0XL4D/7vzJM4QQ2AQlUP18r129EoXkw/GtQ8dWYaapJ2WD9Rn48a2HySsagdrryJ8
         pHZKi6gBDRHZ3UFLNkC5AcyDVbITpWCRfMR92meci6YgTaq8X7u3flvl8xFC+F1aCWDj
         hgpUZbmGDLxs/uuTjE41HS3XQdujm7emuit4Mi/X9yVky2FlauAdfEQTtCre25rwh7lO
         zfrtPsfrgZ4oRUXevcKigY1/Smf7GGS8VlbX4icR4hzGcENa2ZMfnz6WNMlZyPDnI186
         m5Ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jjByXjq0YKRl5Unsx7dyu6vhasHZxxtVOqg9+QzAx50=;
        fh=qtN2kRQIziM48hn7uAZiHHRYWc6JeQ02vgK+GVujSGU=;
        b=EIyA2xQf8TSRocNq22WYeqq/UrfojogRegJdq1NY9Ng02KegRw5Mzk4Rf+zLINBv26
         7NbRQetqCy1HS4rD9wrJP+EL5KiscCyhKW+Z8yKQLintJbcT9NQ55o2Hvws9Sx0vpOEi
         dUr4i2NQ96O6CIhbpsYCus25BpIE1izKNsZNgPerqNmiyeqbrVlH6LNJJOWS5umeF0e1
         Fsy8bpwycwYKFsctKqDdNJ5Vo7rKxyE15R7C0AAnyBf4SYL/BO8cfca6zEai+R5HTMrW
         +N89hVREemDiltNV8OpB5V/wAxiQr+STRRQ2nbJBWfNJuVhMSs0/zbF9O3hG/7Rx5tAb
         enEA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797282580; x=1797887380; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jjByXjq0YKRl5Unsx7dyu6vhasHZxxtVOqg9+QzAx50=;
        b=PD9Y64zpNTkTwEGnixEshBmA5lrbvFyyxS4K4U0IF1Ahc4aN52MYygL+tCwn4eageu
         6p8dtoXCN1vC7eyopdCoti3ElC4nl4WlSa038JaZbtgDy7Fp+ND3GAnoasy2LPGXBTkX
         hDLKedlZNmUIN4YKEwykDKtAgtlDFC4MHKgWuHuCSxHJFkXe1cbgTh/vnzAD7sggxNNM
         ktBru6q/MCfQPppMkAod56D56L/pBUrnjn/iRhRsGKycpBHlD5WCseby0NhR46jrliYi
         1Ge7y6F+inpiCUHOc6HjFl75pF5/7Fpi/ZjtH6LGBK3TOVYYR4yCgNHkE7SUDU7F+x4y
         5Y0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282580; x=1797887380;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jjByXjq0YKRl5Unsx7dyu6vhasHZxxtVOqg9+QzAx50=;
        b=ktGVFLIGMmBhMd1lAX6TZ5FjF+Zt4mH5T9FSlQDIS9ulh1bgbKhc1zB2fQcXt9SeXp
         DFlNvvqFUz4kXi+IHFRnJDrl25D0XJHQYkabspi821WIkddiHyI+Gq1cLMEne+KtiTke
         BwGfPOt/hL+uXPgwrHzhbRZV872JiPG3/1NTtP7ejZpln1qUic1A513yiEQnhduqvvY/
         9PkCp1E4VxfcCoXTcvPgax3NgQE4gv3lFx+lCUZLUGl6kFdqyNOdY2UNI2iL8GNO6gjV
         8URXr6SbpNitCpUJSBLvwlGG87llOegdCQHjEtbY6SdmJBfo0s6AVxAecQEYkN6/sYER
         I03w==
X-Forwarded-Encrypted: i=1; AL+hErEAMfYT9LwmFEfXwjKlolh9xN7F6cN3FfZpU+pXiBm7eSysfR/qM4inv/+UJGn3kqm4Oj6ktpMrtDvy16I=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1MXLIQsa4seirmMhxUxbMvxKyzPdA5snRpwU8f+4e4JGRdwwy
	AMcWIVUnbWW1sZ4SbvRJ5AqFevbVj9R6pOB5WypbbXIDM6jc+4qij4O04lpM9Zqg5cyF0amqPTK
	YVz6ygoYQ11Tz62FLiCXd5whDRPcf+Yk=
X-Gm-Gg: AZFdTZcymVvrw1IYheMfhnqbS5psIBwTCnTZWSp613DCOEwOR3iswZukfELaHJGpAkM
	P9jxMf2tRQoLPZshZX4JElBllUrn1d9jUCHdiB8kyPyPdCaQjq4zjZSq3QuyQnAULrItao+9WpS
	0t6GW9hTw5jADKdJWyyb63i+Bxpl1c6v0XfBJ8k2bGJXHdoD3ugYf0dV5qa4und73EVC2QZFQRv
	6HJ+H5O47so/ssnmtaBU0gNzcZE26MKm3jjle2GE8l7SbAaH4B/fW419lRnUlY+Ot4dfQtMJJ4R
	zpQDfMBznqU0ajKCKSln3c7DRg//bp1rPf/AXnAj1XNTaHifFYPD2t9flH7X1aqGZHBFz2mbpW8
	Hi9KZl6AZGuZuG0b0z/112Wyc9V74xP4fS4Hg/WmNVCqixP1bt7TLAZz7hxpK8CM38zv7mkzRfC
	/i4o+0E2QJrESto0frPwNK6OkOLfUJlnJAqoWOHERGOSr9M0FjA7vDBuUR7+h13YZHPyIgeeFrX
	Jcuk1KEuMSmNO80pr/LeRSz1kXaa5gDaA==
X-Received: by 2002:a05:651c:3127:b0:3ab:2d74:720 with SMTP id
 38308e7fff4ca-3b4c294ded5mr18149251fa.19.1797282580236; Mon, 14 Dec 2026
 13:09:40 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-amdgpu-devcoredump-fixes-v4-0-e9f6e2f55a06@gmail.com>
 <20261214-amdgpu-devcoredump-fixes-v4-2-e9f6e2f55a06@gmail.com> <c29076b6-0375-4c03-a361-45d4d4078956@amd.com>
In-Reply-To: <c29076b6-0375-4c03-a361-45d4d4078956@amd.com>
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 16:09:27 -0500
X-Gm-Features: Aa3M54rfLKClbSlFRP5mXJ5Tv2oP5pg-qkBA8Rnn_nuo8mzPpYyyVm8gUoDJtqo
Message-ID: <CAEdQ38FZ_67DXCL5PwchAru3_OgJtxZQO9UPuA4giY2z5T4iWw@mail.gmail.com>
Subject: Re: [PATCH v4 2/3] drm/amdgpu: don't read VRAM for the devcoredump
 during a reset
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, 
	Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, Le Ma <le.ma@amd.com>, 
	Lijo Lazar <lijo.lazar@amd.com>, Hawking Zhang <Hawking.Zhang@amd.com>, 
	Jack Xiao <Jack.Xiao@amd.com>, amd-gfx@lists.freedesktop.org, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 1:48=E2=80=AFPM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
> First of all the worker must only be sheduled after the reset is
> completed, if that isn't done then that is clearly a bug.

Right, amdgpu_coredump() queues it from the timeout handler before any
recovery has been tried. In v5 a separate patch fixes that:
amdgpu_coredump() only captures the state, and the worker is queued at
the end of amdgpu_job_timedout(), or at the end of
amdgpu_device_gpu_recover() for dumps taken during the reset.

> Then it is correct that we should hold the read lock, but we shouldn't
> drop that until all VRAM reads are done.
>
> Otherwise it is possible that a new reset starts while we are still
> trying to dump VRAM.

v4 held it across the reads of each IB but dropped it in between. v5
takes it once and holds it until all the VRAM reads are done.

It still has to be taken after the VM and IB BOs are reserved, and as a
trylock. amdgpu_userq_vm_validate_and_restore_queue() reserves the root
PD and then takes reset_domain->sem for read in
amdgpu_userq_map_helper(). If the coredump worker took the semaphore
first and then waited for the same root PD while a reset was waiting
for the write lock, they'd deadlock.

A blocking down_read() can deadlock as well: amdgpu_pci_remove()
flushes the coredump worker with the device lock held, and a PCI reset
takes the device lock while holding the semaphore for write. If the
trylock fails, a new reset has started and the dump just has no IB
contents.

Matt
