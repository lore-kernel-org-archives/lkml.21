Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797269466;
	b=umhXFOeo/08uk+1x+CyniACKCgXD2Fe0x0ul1IZrsDwFH6yMNxC9l7zLlmx8Sd2b5KID
	 Qo0EYomjCSmgyPEYSIMZypX93Qa0zG7k7HvI+xM2nV7OVQ0Qn0K4j8C8dIPufTEa1ngsk
	 JgyzkwFhWdoQjAcRiKvtVZR4GNS0+M3yGOjyrPCZzdT/6FmUgnDLQzcUvmH4MyRjnIFs5
	 rJcfU12UToXadXqbM8tH3S5oCBY8tM/9Yz4qx+NAKNifYh+gkNlatk0UWgTIlXJhtGPRj
	 8edZ8Mg6arrtFzbpM/OnwRSRPU9/fbHX3Hz2I4EXEGytnmWzyR4lcFOgzLTCLWjX9TQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=t53CrOVMqckw8R/N75/GdEq43vI8XmCxbHSnTYTH6/4=;
	b=39rhrZNkarabpsWJwXzgUmHuVT227rDEm4xPsm5ScxyD22SLlJvIZwJ0Qg73Vy0yMues
	 1EmwKMYw5wvbo6gA0mUC15IsK1jh0Ue2tMWShbCy9vhQMW10fmmcRYEvDTT/O/w3QbJeG
	 0qaeIL7bgd73tJVH53B18ocHUgTtqLwyo5d8cAJ5f9HM0YKvNtoWxpGdK9jFD/wOUp7zu
	 oEtiLwR0JhU5MfctLeM4SdvDJaZwY62jzLVSYQ+vR1Hd9GJpbbHCV7mbB68xYjsJ5jvAe
	 Wvzwx9TCI7EVdJuCeB72BM0MTxtFkiUYRDPRkm5aZf/DY+Ix3X02WAStETRCj5QfvKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SXKRjkT4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 388DF606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 388DF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SXKRjkT4
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c39fd557d5so3183747e87.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:31:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797269464; cv=none;
        d=google.com; s=arc-20260327;
        b=ZH95Dnfhez2ekQ3TsWSsvwVRixEgqWParZfXAcIkEIJJ/aMC+zVDVJNlOT6ioim4pX
         ilL0+Qjwb7A2hEZ+KcqSx1BJpJ95cPs/PyU8S9E9+WgBW3LK1ipjzKp6g2kZUw2CXDJt
         tPitliYWC9DW3dxo+b1n5kxUoqvR36hUl8mz6iNIIgClXbUGVcDXevtKnnJA8Eh24XNe
         v0r51geYf8KwUDboR3F0W29mQoQOiylLdhVbUUE03TxWJmIQ/O3R+5LXFjGq2W/E8bnB
         AM4BKHvqx1F7ubDX0+Z6CJ1JvHyFgNUBoq5/ehUggqmb+SwEWegdRI/kiuvratE4VfG7
         UCdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=t53CrOVMqckw8R/N75/GdEq43vI8XmCxbHSnTYTH6/4=;
        fh=oqoe6s0SadYDPINZJ0nt6WFrSO3k2cU4nrHU+NIrD2g=;
        b=aZ5ksrpbNc/XC94CK8WuDNLN2WZxodauaiCI0SPN8NFi0cdJ9YA6jvt6cVuFuVcCcI
         p6Jpk21g5I2OO4JrAaXwRWgMChXDtzCt3E9csfeqXoP1y2BCplgWrNgQ3v27TvNJ88PC
         fPmww6RshSCbxqhwztVFaGEacZIbnyt24jwkUv6H8VKzvSkIpy7bA++/MF18TcnwyW0r
         jW1Vd0qzmiUxrR9iMJtF6vAk0S61yPCqPN2r8iMEf8yrymYqdDSermn+orxAgSoDiHey
         ps7CL0+/JmcMk/HsaOBDyx/km7xgwbzOje/znyNkyu8PoVbjG2kL3HQT1MwRTItLxuDg
         haIg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269464; x=1797874264; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=t53CrOVMqckw8R/N75/GdEq43vI8XmCxbHSnTYTH6/4=;
        b=SXKRjkT4FHpE3UID5fFaMYZUR4L5QJvxlx/PR34N2j1PzdE9ZeJA3YuXEDGYA6jo4/
         n4BAKzQIA2bzaZft+pFBPyDp8CsBYi70Y1+G9wQdkyIxLcIHztETLFit6pBjxPetRunS
         A37m3Jlkiu9GrlHMECh6ihcBPyiN5wfpfRKoTLsubjvYoWc3En3CjCCJw2B3SA4s9Fn4
         Xzc6hPe+S5WOmxVP33OBEUS/uogF71omPLFDWn56mNRrElejVHaFs2ekeOjPWUl4gd49
         sM4WawtJoYZbAENZcyz5DBLEJM8tCfer4gpzoTDiwLNE8B0IeWAvNacxd1HZCuhEEbUZ
         ER4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269464; x=1797874264;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t53CrOVMqckw8R/N75/GdEq43vI8XmCxbHSnTYTH6/4=;
        b=C+rCJLQDHD+d6AtPlFgZOOlu4k4UfSRsSaSFNKTc4CZti4/LzOCNYFR3+EQs8frJC6
         +K3nIbAAEtBvZol2KIt4a5hpdd9dbx8+lzW4ZcfZn4yhDo/TMo58IDsMbd6oU1vCrHwP
         rprDqL8mR/HnbEmFhXzuSIlHgxv+Dgq8i06Ev0TsV+WohuzLuuIJ92hi9mU+1gY2SvKZ
         viWD4onKVSrsCVN8U2+35sif14ZjoDf603oA07N2VB1QlOiLXOh5+VmMvM3GCQBlNSjS
         x5etUbaJI8pTjNkMLBh3hAcypw9gwPCqyMVtOfVwmazULKb+fTx30I1H1TBLlWGUpmFi
         r5pg==
X-Forwarded-Encrypted: i=1; AL+hErHW1kGL7d8lfgt+Cyp9ywCnXtTQmLmR6UBikKLH2wEFb7JaAaeYfutNRJTkzxGJ91dsklgKVHb1+Siltfo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfivPU6JMtq61IP/y12/90qJDJNu9byghmn6QG5wKkYFACdl4+
	FVYNigsLYN1Zg3pYJsjMp3zsGO5GrRifzsEiZ6ITjnyfCEU1h4DU38nJdlDJZ6DAwYmSrbbZVK0
	9VL6j/aD2RNVDdcZgZX9sxaaCOoVtvWc=
X-Gm-Gg: AZFdTZdnkV1ve8PnQlY+2Mrj7gGx056SdA7F1G0XqfWe/3MMC6II1jb1GaBpwi+aAgG
	PqpxzZ8T8sRc+uQrEdNgaXvWW1alDkI2UXHZEYR5Y6R3K9/vkFvSSiCiz2R2w9kkZPRd0Zqpjje
	f/t/0Uw3NMc50icWjFdShwmahVTVnNdwFtBhWImjQLvRLMEIpM/w9EToigVUrw6Yke1Wc9qjRAh
	5wmObUA6yrkj7z8NsJobupOb7/f6/+4SjLjsHGM2vuh6S56He2z7vydiqjqeKVgCA5SuNFQCEzo
	Pi3O7ZPZLYL8Qmq4PD7xP5OkSKfUMc3Zig+wzqbaFB0rNZKVWZEehVjrXgjPGaVLPkrm00+d0RA
	JDygbLIay71gw2+KYGOdp1nKtCmaQ4Hh+f4OUudfhLeAF8bf73BRIYPW+eImioSpxjg01kCjL/x
	MuZ1RlIOebllCOZeUrimbqL/iUXwyYl/RxL5o2qjYLrB6LIC9l2HhUgU8wt8mvBC65cFQRtVWIi
	0oqm5x2H8ir
X-Received: by 2002:a05:6512:2209:b0:5c3:7b2a:f83d with SMTP id
 2adb3069b0e04-5c5160e5301mr1798287e87.47.1797269464325; Mon, 14 Dec 2026
 09:31:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-amdgpu-devcoredump-fixes-v4-0-e9f6e2f55a06@gmail.com> <20261214-amdgpu-devcoredump-fixes-v4-2-e9f6e2f55a06@gmail.com>
In-Reply-To: <20261214-amdgpu-devcoredump-fixes-v4-2-e9f6e2f55a06@gmail.com>
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 12:30:52 -0500
X-Gm-Features: Aa3M54o0ONwE41sLzf5qiCgGaqCZ4Xkref9zB3-aH_quSRdHGUI8y2-pWnOLDhA
Message-ID: <CAEdQ38HkW4TEnfGnKxacFG8jRXYp=HwwEg2wauZNShrcWrNavA@mail.gmail.com>
Subject: Re: [PATCH v4 2/3] drm/amdgpu: don't read VRAM for the devcoredump
 during a reset
To: Alex Deucher <alexander.deucher@amd.com>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, Le Ma <le.ma@amd.com>, 
	Lijo Lazar <lijo.lazar@amd.com>, Hawking Zhang <Hawking.Zhang@amd.com>, 
	Jack Xiao <Jack.Xiao@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 12:05=E2=80=AFPM Matt Turner <mattst88@gmail.com> w=
rote:
>
> amdgpu_coredump() queues the coredump worker right before
> amdgpu_device_gpu_recover() takes the reset domain lock, so the worker
> reads the IBs from VRAM while the GPU is being reset. Through the CPU
> visible aperture that reads the BAR, and writes the HDP invalidate
> register, in the middle of the reset, and through MM_INDEX/MM_DATA it
> programs registers of a GPU that is being reset. Both trip the lockdep
> assertion in amdgpu_device_skip_hw_access(), and a reset that loses
> VRAM leaves nothing worth dumping anyway.
>
> Wait for the reset to finish before reading. This has to happen before
> the reservations of the VM and the IB BOs are taken, since the reset
> can need those, so take and drop the reset domain lock first, and then
> only trylock it around the VRAM read, skipping the read if another
> reset has started since. Skip it as well if a reset lost VRAM since the
> hang, which the VRAM lost counter recorded in amdgpu_coredump() tells.
>
> Fixes: 7b15fc2d1f1a ("drm/amdgpu: dump job ibs in the devcoredump")

Signed-off-by: Matt Turner <mattst88@gmail.com>
