Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797455045;
	b=2u7Ut5WauMgTgQ4dbnQsDaIy6vnsgZ3UU+Cc4n+a+7kAL9Iq/Hapxg/dhSSu/iY/VH4F
	 LvAQ3XC0XBautDqVGC2dkwUHkT9hF2P8qqDpLiEv7V/VlCrgKrAHrM7tQz3fU6osh4IIn
	 S48i21e63TyGzB9uYW/B37TJ6Q1iBi/0TanD+L8TXE77kFbH8lpYkRB3P3D3qQ7K8I05b
	 4M8R2thAO1b3dXzKn7ZueTgglvgoqTPijZR3yaBaAHas6a53Xm2em+dB/LxQ7iH3ADcMe
	 Kb6qoGVCej0IaX9M00kXOfA7thvY/O7nHjatMmGK7rbC7AmYMQhoZ6/O3MQuvwrWwJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ywsM4fN/tvGGcEh0VbtBJ5ygDzjniDeIirWhan2+nb8=;
	b=u5274QHpANxD3t2fdlaWXR+oMDxDuRXzts59zgFT2Upnvcsu6SKjz/J8lVwM7cQob/E7
	 qGcVeLQYUU7iPGWX+lJf/DR/CKQPVfTgrpuK4Ejn9NxJx5L9AHIa/VH8mhxz/MfCmiPn9
	 AQ8eWP+cg9xxxh9jFmEYvjC3hcuZvl+8tRzgy1opTX5leXYtvxS7TP0898JP2COg4D0Lr
	 RNkmNKS0KePSrEjplTDGpz0Dy/qczxbbfOns0r5aaplZ+K2mcuyc7qgUiqYkxJhmihqhN
	 P5NHZLYJ0ho3UB9KgJmzDW4cByx+rvhq0ARU5idlEGUYwC+EFQMF+vk9dYp35evx7nA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cMQINhDS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B0D6607434C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:04:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B0D6607434C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cMQINhDS
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3aff86b9d91so870091fa.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:04:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797455044; cv=none;
        d=google.com; s=arc-20260327;
        b=n0K3OEBTjHNj7I38vMQQSR0T54iXnDTAMW5aTu/xiSiuc9pWkNJt3feDkBIVzP3axx
         NZhF52OGx+6YNXAEokwmuHURU4tVwymw6ZSS+QRARyX3u4RXqwaHASOWCj0rPdedSKPa
         36aUF6sUHl2E6R2khMK+M2iY+eJXTEl2x1gP45Q4cKcHmxOKVuNE4+PHIIwHQDxlcbKE
         TsSJfBT7/Gqd+ofnOPWydo5oWCiki/D3wbX7HeEAbc77hHhRIzSqcUoUVhQoE0iJE15p
         gTXdoTbJycFNnKij3piBu7hWocwpW+lPT2J/UgvhHj7oSTtTP7sNoDnYLnoikF2K1R32
         gG8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ywsM4fN/tvGGcEh0VbtBJ5ygDzjniDeIirWhan2+nb8=;
        fh=qEA3fMJ1FgbrSxXx3cZTUNKOtr/wRgNxM+BKT+E6KqY=;
        b=mn8BvU6morpL11GiOLSfbXsa2oaoAUKf4/FolSwKc+vvtZcdOtnlUWgPO+UUBqJh9i
         NMFvVqyBn2g+g0/ahxxn80aWDV8UoVh4fJYktl55g2ZPwlfL/wSrL7lMO2fBv7alaNpy
         HYWhrmBigLNyfNU71CRb+6B06Sc39hZVzxe2CwHxqtqbOglVU9E6KXm/UGbtrdoz+5t8
         o41I3JQjk4v542jgOhgjVUxIZxxvvPF6P1QoP5EGbfyMOlIMWn9/OEN9uKvux9hU9qx9
         V9jPtAtv3FqABbtOEhLWKu03rApQOgkdB/UgbPAYAgTc4mOkBKi0MPCcSISnMpaTE9lO
         2Rxg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797455044; x=1798059844; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ywsM4fN/tvGGcEh0VbtBJ5ygDzjniDeIirWhan2+nb8=;
        b=cMQINhDSps5bG7kukSysJPYDAvf5ft2ZJD8nvYPehR6gCxszEeySsMV5pvN8q1Xf1f
         G3VqiZ7ceXxxCeqJxLOccP6pBVDam/78F7nUTAz6bNbyMCeCxNZJIYO11O5UshhFFfwv
         kVYU2g+5OKAWQSCUa5YR1Cty78lgGRy7mr5Nv7AC/ydjkVgR00KWylTXIoK4dLy8to9G
         CeUGPR9IeGYKFwN0UC/bmiRP2xI/BHQFMwl6gUeoRUAztMVFKMnO0/E0b2OZfksnu1VN
         qYvC16ikjNkDo3E/ZaA9/fEEgWEbpeFlQN0bK74ohtrl9yD60AmrlvymW0OuysNy2zbb
         MpAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797455044; x=1798059844;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ywsM4fN/tvGGcEh0VbtBJ5ygDzjniDeIirWhan2+nb8=;
        b=0V0A3KKlUCcJf8lAFGLx+koNcZY1MbVZVBVkzAiU6hlkZ2e26c63rxzSg+Q/j1Kx6E
         0mIuxsqiaN8hTGAU/IkBxdYdiWFX1q8irVa9+ACzHG1MWw0swR75/KDOlTYsr/oGHUuj
         UlXVhZSboZZYSDYdK0a1SSx9lVD4NLNUiqQAH8Iicabk6APeI1iQ051cfE6faskVUo/b
         8ihxLU6xhIn34/mIsi4VWNlvMXZFMwbEZ4Guvo6SA1+rkQfZroMFZrLp/JbqZi6AqpHi
         yy1BpAy8UeHBnL+0EMqvQn419KHIpqg0BzAFRJ+zFeuasiKMMOHRN4dUNECJxvBwKNb3
         kOEg==
X-Forwarded-Encrypted: i=1; AL+hErH9B6dDjWJg11BI5JZTk77MhYfDQJqyzL4d+y0/x3enRhadH1c0NJ4st/CP9Aqt3fNoRm7x/NcMWm7RBcs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVABaXzTXujOxE4537nZLS09dm3izmCfMFLef0dhd+c55zPREY
	pGonsEIrLbMLAFs4JBlAbMSQ0Fqaox+hGIULwOf6pAl3THY0t5rJZKc9RYpYUK4VnFbHPsNARk7
	tk5nQNBQyoYlbsVRc5ZxjMEq1bczUUP4=
X-Gm-Gg: AZFdTZd/ryZKsDTMYyHr6ZrERVBAJrfof3c2vAFnr9uDmqOgf375EnX/w5et2UzGyMx
	AmBBA5j+D6lUiq9OHR9ilDmr1PzzhKf2FJgUo2e1ri1mLEQp7KMzBAeHHrhx79pj6gHhimdb0Tu
	sL8YB397EvntJhjr1gkhiu5GBh4E13m+QKEi8ONSgq/uJnS191v8qm7PCknPJGfehgrea++GRVa
	eSVTXVAM9Dks5pNDw2xncpA0Jh36ZcjvsVqjue4LoZ2NRnXcZ+7sv588tHUppUAkfDsUSwUVrKC
	eCLOyjXy0pq8pCfXWgb89iW1FuqJBNWCS+O/y2ke8T+1Z6K95vo+IT3Zf8+y8ijkv7UHmrkHVeQ
	Lg8cc5xAEbGhCXG0jU2sw7lFvTpdh3YEqU5wEnDZdtJr6VRh5LT/d503l3+7uZcXJD0xwDXQkUW
	ZZ+aeU5vlmyRxBllw147B8czNR1gQsW+mFUQUgjJ/S4ZYTbPOzvGeyycj0Of2yQjxjOkDfHraKB
	NMwVrw6R9nIukR6UAGA8U9Ykdf2CqZ2yg==
X-Received: by 2002:a05:6512:3087:b0:5c3:a142:baa2 with SMTP id
 2adb3069b0e04-5c54dd2262fmr995813e87.14.1797455043453; Wed, 16 Dec 2026
 13:04:03 -0800 (PST)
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
 <20261214-amdgpu-devcoredump-fixes-v4-2-e9f6e2f55a06@gmail.com>
 <c29076b6-0375-4c03-a361-45d4d4078956@amd.com> <CAEdQ38FZ_67DXCL5PwchAru3_OgJtxZQO9UPuA4giY2z5T4iWw@mail.gmail.com>
 <a38323a3-dfcd-4e12-b482-a777bc325cd2@amd.com> <CAEdQ38FwrHdLCi27JVqgi=owg0uu6Ldg2bY613xyaCTRf_sHjA@mail.gmail.com>
 <8033f8d5-6c97-46c8-8a58-e831ffb2b5a1@amd.com>
In-Reply-To: <8033f8d5-6c97-46c8-8a58-e831ffb2b5a1@amd.com>
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 16 Dec 2026 16:03:41 -0500
X-Gm-Features: Aa3M54qhxHwYdbopSp9zdaeSCEegbuU_a79KKKncnvSNpiiwz4_KraZ81tO9aiI
Message-ID: <CAEdQ38GjvX0wK4nMRyG6Lz6N2smYZAvoAqzDghJu9kSaXiAW2g@mail.gmail.com>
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

On Wed, Dec 16, 2026 at 4:13=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
> Instead I think we need to stop waiting for the devcoredump in
> amdgpu_pci_remove() and make sure that the core dump is wrapped in
> drm_dev_enter() and drm_dev_exit() so that the underlying device
> structure can't be freed up before it is finished.

Thanks, v7 does this:
https://lore.kernel.org/r/20261216-amdgpu-devcoredump-fixes-v7-0-e74b556769=
ce@gmail.com

amdgpu_coredump_fini() no longer flushes the worker, and the worker
takes the reservations with drm_exec again.

drm_dev_enter() doesn't keep the drm_device from being freed, and
holding it across the whole worker would make drm_dev_unplug() wait
for the worker in synchronize_srcu(), the same wait as the flush. So
amdgpu_coredump_queue() takes a drm_dev_get() reference that the
worker drops when it's done, and the worker only uses drm_dev_enter()
around the VRAM reads. Since nothing waits for the worker anymore, it
runs on its own workqueue, which is destroyed at module unload.

Patch 6 has the details.

Now if Sashiko will just stop finding new issues :)

Matt
