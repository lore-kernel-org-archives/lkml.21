Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796290599;
	b=wkk0c4D/VWEY7LEZ2y4o5AMQx8QypgkHL5wQad4B1aX7ouDr2dU8LmssKUcOFnG2+5P7
	 wvjAAVubcj8Ps7KJqGv4r0nD7gxKlZY+bvV1r+/6H1MbhEcYwaf21YOsvLTjediBgqfj6
	 +ECiiDb6oIU5GZUrmLnLQ41D1kktiz4ux7o2vMmq5weBaFIid6SXObpDk6ngz+1DG/1k/
	 d8n4BGgt9OvZTYs65IvQwkBiETL9RS2/K+RGZ0A4rceCkUtQS+WZFfXO1FesMEQV0IbzI
	 XYCqnKvVaT3zBKb9c3V2PdIugKgS4fspNj2xmfT1B3zYTk1QwnPuDCpySB0ZksfNdfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/HMWM03HLviqgWtxXd848u0XPRr4QRylqhvIL3tzeAU=;
	b=ILGA2gpbXdlCXbWtQMOdLN2zYvLPoCelZ0cO9FL55UwIF5zHK8DFmeOZci9JdcMoK9zL
	 2WYc1KKDLX6BZJrX94SgtONI/wP1iwugD8MF1mPXL4XEHNWMM2ZVtVXGdu7QPbdCKexIm
	 gG9iLR9DlrIjADRovqXFeOooGVVQbkM80l1uCbS7dzPN/AcNrq+OHFvaHw+0pwp4QytTQ
	 gozM8bYYEilIen3Ei81mYRK/Tb4l2OAIffRcajpOoU2SkowZ/z/sgYSGZ/lwnrmamIeQ8
	 LMTGD8COtbrlDOEa8cfdEWDN6J2WyQfBydSscfocrF0mlywYYg5KgyCv7ZFIgswG0EQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fBxQvL7a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BDEE606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:36:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BDEE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fBxQvL7a
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5bbedcdbeso4618589c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:36:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796290598; cv=none;
        d=google.com; s=arc-20260327;
        b=RLhzGmLliOGW6c1Yi21D5mJWIv+MkbfBigiTNogQNn5RKEUt0bqW7WhiW5GxdyKE0+
         ZUzws87CqPiRFE/SlUUfuVHgfdJaU6TeALwpxnezocPfdKo2cqetNflk0Zjw2uutSBT3
         qJJDzzAkMgcJ3EEWxVehqpRGtvXfEjL45/nCeSj2DOoHBJT+gxs0UQRnKzDK2oSRczjE
         d709BfXe6nzuBtALtK0RmAJLXxUDCz//ktZt5mLCXr0UHWgr73GKgoteM7P8DhMizLez
         HZYCTXfDXWxsJxCml8XG75JmA1AdHlQpGZ13itpf9QZhFIh2DvAx03dps2HsiZuiighy
         9etw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/HMWM03HLviqgWtxXd848u0XPRr4QRylqhvIL3tzeAU=;
        fh=3TWnfukvq2WHhwDxNtmS3KhRzCVJiTWP427IzebJL18=;
        b=mlaORu2QCDwwfA/HqUffo10QZJkg7nCApAm8XbX3HZ39Wv0b3VDH1Y1E5cFExCSUzz
         65M94/RSoLuyBdOvltcWesLXt1Ln6ku7WdRdoDCIz5bA5VqYEO9+HF1jYNAk7zUyuE0t
         vAHQP9WsFjzqshJs7xJknWDVJV4NfjjNDnlcBGBoXoyRq9SvLBeVsQdUCijm+eEjQCd4
         14NM9XoTHZ7ZGczcSpveOvSUAv+dBqfyIW1399vrjM3jM5NRfllt8P8LbuRV+72hDNcQ
         oFUUQVMORHXLioQCeBHXWkCLcuWvHIoTsjd/h4+IbfDz9oLrAIkK8eXOd+edKz+5Px5a
         L1fQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796290598; x=1796895398; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/HMWM03HLviqgWtxXd848u0XPRr4QRylqhvIL3tzeAU=;
        b=fBxQvL7aZxaDfIv+kJ/BjPC2p6gJReqK+SrFBSrQC+2F0z0P3T+F09mLVuo/VokdMa
         M/XX1pOT5RUfOMqBmiK+yzU0syKVlxLZoI5L/R+S4UavulQmQuz31Mna6BMAdYwvuM61
         Oi3cfAQILzVkWBbukyFkyHZgRXW//n4zI938FYorRs0v1dVIvzJpXR/D/R6/n9qYnbmS
         2I/GzHrjsDs0Tb7VY8DJ/46X+UbHAaHEmKP/Qq73iM9unRCpRJ2FouSuRiNcxa8nyoRu
         IGXj/r80n6+y87kr32+vT5h8tWbudmX9XpiABX9FqEdgxpXfc8rX0q1i0UC/zBkaziSt
         bv2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796290598; x=1796895398;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/HMWM03HLviqgWtxXd848u0XPRr4QRylqhvIL3tzeAU=;
        b=YiNZP1ZT9L6c20JJfjMRHXMDHhurk/UXB51goDxhLn3QxhPJVWAWX7sDIBrXaqyM3H
         0Awu0F2lvQLH6Q6QcFiPtt1Oi37ADwFBH+c35zo8TfiktCNOlVYcwCzGtx8J2K2PVDZV
         nsr0e+W/F8CfLQdLMyUGmDKerBd8UC2SIrxikyiPGLj559GOoVru7pONfxBE/F5wVZRy
         90yyB+7jvU1zZxmJX6R/P8kJRh7SAZpnTLmzgzruYuaIDvPL/EGq7miiTc/Cg0GwcaGX
         Lpx16IZpCVZW9NMe4aOZX5mROjbjLQhc936534+3Es/6E9RX+fFxYNs5kyDa7rZ3SKZM
         bdNQ==
X-Forwarded-Encrypted: i=1; AL+hErHZfDNY/9amt/1XCgftF3gQv8XEQNlP8nVKtn0B78VxvLG9sX4IXEgn7Zu8i4kR28Aqyr11cCmOkgjLDmw=@vger.kernel.org
X-Gm-Message-State: APuU4Z//Gxra5UkBqnxuaUqcbpH3D6BeTZowdH7k3wZ9/w1y4jYThe21
	/8bam5JU5uXtYHeSbN30vcupNGh3kMHCK5vsCSXfXeWvIbIqT0kHqzIEGxiCfLuS0/tbQMLOfii
	0/b5dquOLZ4Va6ZoJhg/SYmWKtZ53roeBj/zG4nWT
X-Gm-Gg: AZFdTZdUEriKcw6BpzFxz4S6snZfeiBXD2YvP5rOfseiUrf4/KksqYDgDB69JsWCwd5
	d0GPuZrwlO4WWv81pE4jxiIgVmCzkfKtNZpQzlW0tMzB4Bf1oPEY85+TBouU5LJtLtEm8zueL9o
	q90bBuwdJy2GF5KvpYIzBXcbkT/oKoa6IA/XmUwIosS8wktPwMIjOLwPuDJVkGIdSHHSl+dFJWB
	1qz/0gJdNsTAA90Bp4j68IkiWcmcRr0BLEGV4yD5fvko1x/SR6jzK6B33Ulnmkovn7rt03yVxhz
	MMnEHZpUm2TQN+i6xXHtpJ5wJCs1QUg+BlJqHGb+bBCyVr0DEFbnw2ePu/UfL42GAI1T9X2Lz4U
	eWOikbQ5hCmRp0DZuZNPUOUgcQm52/KQnJq+ZmMqgcG2ABejpqpIIWDcHY75Q2aUx1A==
X-Received: by 2002:a05:7022:7f01:b0:1b5:1a6c:af64 with SMTP id
 a92af1059eb24-1b5568c0fa1mr41351636c88.17.1796290596641; Thu, 03 Dec 2026
 01:36:36 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125033635.3990-1-evers_chen@163.com>
In-Reply-To: <20261125033635.3990-1-evers_chen@163.com>
From: Alexander Potapenko <glider@google.com>
Date: Thu, 3 Dec 2026 10:36:00 +0100
X-Gm-Features: Aa3M54qovHatZoQka41gOKKaSUoYDnBbaCphxBe56tkNDAgYxB5ymkHTtGnmy_k
Message-ID: <CAG_fn=VW8a9dwSp=TS=pZo+4r5OeYGPimrV80V1C0TNF=nOt9g@mail.gmail.com>
Subject: Re: [PATCH] kcov: Defer PC canonicalization until tracing is enabled
To: Xionggui Chen <evers_chen@163.com>
Cc: Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, kasan-dev@googlegroups.com, 
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
	Xionggui Chen <chenxionggui@lanxincomputing.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 4:36=E2=80=AFAM Xionggui Chen <evers_chen@163.com> =
wrote:
>
> From: Xionggui Chen <chenxionggui@lanxincomputing.com>
>
> When CONFIG_KCOV_INSTRUMENT_ALL and CONFIG_RANDOMIZE_BASE are
> enabled, __sanitizer_cov_trace_pc() may be called during early
> boot before the kernel's virtual memory mappings are fully
> initialized.
>
> Currently, canonicalize_ip() is called before checking whether
> KCOV tracing is enabled. On RISC-V, canonicalize_ip() calls
> kaslr_offset(), which accesses kernel mapping information that
> may not yet be accessible.
>
> This causes an early boot load access fault even when KCOV
> tracing is disabled.
>
> Move canonicalize_ip() after check_kcov_mode() to avoid accessing
> the KASLR offset when KCOV tracing is disabled.
>
> The comparison tracing path already performs this check before
> canonicalizing the instruction pointer.
>
> The issue was reproduced on RISC-V with Linux 7.4-rc1 using
> CONFIG_KCOV_INSTRUMENT_ALL=3Dy and CONFIG_RANDOMIZE_BASE=3Dy.
>
> The fix was verified on QEMU and RISC-V hardware. KCOV PC
> tracing collected 124 entries, and comparison tracing collected
> 63 entries on the RISC-V hardware.
>
> Fixes: ded97d2c2b2c ("kcov: support comparison operands collection")
> Signed-off-by: Xionggui Chen <chenxionggui@lanxincomputing.com>
Reviewed-by: Alexander Potapenko <glider@google.com>
