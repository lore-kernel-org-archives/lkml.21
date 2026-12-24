Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798107631;
	b=kGMxLHL1+KUpMIe09W95IuQgxrnSi+G0RLDKEPt3/NIXYRlyT5iLKyjcYO8T0NHhTGCh
	 54J+OBhJuiSHpCih4VK4frCk8jVLSDGuhTrM3K21oFo9O+fY7yQwIs50EPl6z4FlTavZc
	 HZtIPJf2tHzaIWDl1i91Bj9AN4KXUfsXKJnxPc+uRrZPaw52YdIwUOUN4ZdkqzZ2Gsm4F
	 w66FlAvcWwnXhVPR1l5fdPCPfHQlF+YySv4WlO//PgMC2dAUlcczCzLLteVq/IrwBvln2
	 T9RvRpudr5GCqcuwYkroG9nlk36SF/al3asAw2sFi/M+LYsrEt8oduca51c1WajyRTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=P132KJkm5588c5oEVx/6KAnr63JgcTezwdJv/tJUyNE=;
	b=IiSvBXt5xj4SwARvdThhC4DI7OlcaFFlMb9jjfcMe8AU5v6Jse944jRamSLHudoU/ihr
	 d2zgasA+oJn4meM703gzONgx5X1O0OzoWmnoXCYJ0tLD2jVcPEb6Gx6RMEA0RoIYBnYtv
	 i1eZyag4I8ovRaGzDa8nFDWuhTIMAD53uAZYQDlsSqWitLHTw7qR/8/Vib3YEVtSG9iyE
	 f27Qo2iHDjTATuJtqLdFQ0Yab2v+DJlQH2Bj4SlidTe8S0wqSYoSiunIkfjBjq4h1fNU3
	 3OE2eGBEpZ5rgNfqs3T4XbBTHFDgDob9iHVmHowKTXCYoZqn4eRFNMI8tB3aayw7zZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ayjCtTi8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0562606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:20:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0562606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ayjCtTi8
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-15ea896ddc8so3299133c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:20:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798107630; cv=none;
        d=google.com; s=arc-20260327;
        b=kLeYAorZen3joaiZeV9HjoMCSuaeMCLjo4m0o3yYdbSzyLY79uy45M37otWAEXNEiE
         eyhkaS3meDLrGXHF2rzUlY7pbC6SXKVyTWidbJH89467PH/0rRKLoplxEQFljB74B1nA
         Er3/5o58fhpAPIEuxAFpg+S4zgybYO0i7fe/S+uSODTbZLKPYFvB73fK2pch576uqkSU
         VpCS8mBrRf1PrnQvCj2HqEAxtvTnPg9GXNub5bP8YA6fvNfG3fUgs828m/t2R6dAGELT
         ot+dIVUi6yYBrrcXdkf/XVQGVvWyz6PyK/f31GgGLD5FqW9s4e7W+Sg1B/wr13zRUJns
         HrWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=P132KJkm5588c5oEVx/6KAnr63JgcTezwdJv/tJUyNE=;
        fh=L4K7ApfLbbfDfX1Blwv0k5fzmZv+nxKpEPvRBGDhQAk=;
        b=X+2shDJ9jQsbny4rG32/64ZaL0UgsTWKr0FDksz5r/A2mYylJIU0qaq0oF80T+Acwq
         ppYscMpUDkYGr2k8vEWvuQJKQZCtiiV8GwonZyBpqoVoRNrEJ00WkVq6i04LNgNJ4iKr
         w9OwUGZ3YAwWsfQq2tTgLxfLP/7GvM/oh3Okg3mIWZAI0cupQHjJNSUmGbHJrvHovX+t
         3jNHYZm+DiHlfLjhdDzez+Y55N9xGZKtT8dRDWm1OOQrAfGlBlq49Vi6BRYkjoS1Aa07
         28bHuWeGDZGsvO40ZEKpSwkwdfEQ1CeYtLwrvoUcVXTB+RnjCPwmD0r6k/+yzef1LCqb
         XfhQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798107630; x=1798712430; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=P132KJkm5588c5oEVx/6KAnr63JgcTezwdJv/tJUyNE=;
        b=ayjCtTi84CFQU4CQdpevEt/qvTiYED697iusY+XzvFcpe/JHS6R7mM9QdA2puEXveo
         Aqyj3wicKiB8mxheNGzqP8DmJFSrfUMmYlnx9ZY/krJBNp0t7WL/U1AiuuKs1nFzx66r
         odzixmTrMQ0tuWCOmTyI50/ACZVHo6bdHGy9wQErCMWagelQg+a+liiu372KrUipIwm7
         UIg99QAd4HTBwQcyfsXiYEwGcIrmvGjenmytpgvCJMQRE4Ao9+IlcxXaoIVrJP1k92JH
         j3CSNrt+QzKK3O2d7ZvzDXFaS1CDfTl++SQdQBT6nJiUGaIbZIT8DlgWlgZ3o3nRnmvr
         PCiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798107630; x=1798712430;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P132KJkm5588c5oEVx/6KAnr63JgcTezwdJv/tJUyNE=;
        b=yubT+YqHF8lbIXGgWE+tIpRowr+gRpuocYtw5+khoUrFjFfcLeCorGCAwlFPNsKgVE
         qVvAQQ70cgrJXf9ARKusAiINKpS+0rH7hBzmVgQRS/+77O7Pjp96cUSWRHS7Eck8bov/
         /1hBBB7KNXUPteDTHbvjeFRezeIf5iPwhluey4J9i2tZz/cUE/Sh4PpNWvY5f48dH8jU
         x98NcuFTOHUgUmEwSI/xg/navs40xqSmA57+2nYmxas7sGySLZKT77LFIKas4njg0fp5
         zVb5fPS3sGXS5iYJKMOOkphkwlZsrAl14dE2pDw6T/mVKSgmjXZi5b1mPDNDqOEpPR8y
         xBgg==
X-Forwarded-Encrypted: i=1; AL+hErErp4AHJ8INbkn3OZhxD1Qd2PugZZbhNO535JVB2nsriL+7mssYY6cUMoyrNhMCrLosqOVgVECLj3QmSSA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUyAd/37NiXTWt9wJzk1bvXzLdqk87LwJHn6QpE05erC54fxqq
	Yw4jn0vQgmpZWdjFkeyWBM9C87DFYYMrdiOUw5hSDATA0u02K5ZK1CQECWyl/VRJcpI+kwilcbf
	F8auQ1IiqEXYxyEp9LJxaG5drlzUp/++mK7be7Ks=
X-Gm-Gg: AZFdTZflilTvTTq68Rb/J0VxYvpN73iiXafZX9lBAnn8Dd+9ZZvEH9FUkVd1zzeUb3K
	XMaL7Scdqs2EyZdJ/CVLg6aZMLrw/yChUvVZBibj75N0Y5t3K86+1o0IPqcbGpaXk/JlmjFhhI8
	GHBxBOkr9Ji+MFFcn0eoxXQZF+EyiQmB+ny/cRYEuVL/2Kd7ldSunw9frT6wYWt4t+F0fJu5Euo
	CeyLljuUlnEGXDeeOVGvoCF6H1+A97OtYsFmoLUDYm1Ad3q/8jB2PjzF2RnwR4KraU4Em7frRM9
	AWJ50DjDgacYHTrm2yZW+3N57KjShVDHWq1wPSY/zF1PEPmwRqrqcpgwSXrp/2Vz+D/f3QCTsbb
	vNWDQnHi4SFed7OGTGQQz0TYHCD6k3eGVWtQd6MjPLZ3gcI9BUU1n1NzPYhGlZKRmouty1y2ylj
	f4/WC0Jjetks1rsx7tOxAkj65Kh1mmy+kdp8fEln7flxV77+ZRLNXxvy5oPKCfZaPSiy06K5S8H
	kMCPvBefIiQ1rI=
X-Received: by 2002:a05:701a:cb94:20b0:1b6:21d7:4140 with SMTP id
 a92af1059eb24-1c9b893cfadmr7513768c88.28.1798107629869; Thu, 24 Dec 2026
 02:20:29 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Justin Mascarenhas <jmascarenhas1998@gmail.com>
Date: Thu, 24 Dec 2026 04:19:54 -0600
X-Gm-Features: Aa3M54odpotAXU5r58GeuyOwDO3ZtH7Dah5xGe96x5IffpptUk0RzBGjDCJ1_tE
Message-ID: <CAP0n5wBmJDXQZNYZvJJLW=7Mgr+zWLhZ5dMeF8shCoajjgJEoA@mail.gmail.com>
Subject: Re: [PATCH v4 0/3] iommu/amd: IVMD handling cleanup and ivmd= boot override
To: iommu@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

[Sent to the lists only: they rejected my earlier mails as HTML, but
the people on Cc already received them.]

On Tue, 17 Nov 2026, Sairaj Kodilkar wrote:
> [PATCH v4 0/3] iommu/amd: IVMD handling cleanup and ivmd= boot override

Hi,

I tested v4 on an ASUS ROG Zephyrus G14 GA403UV. It fixes VFIO
passthrough of the discrete GPU, which is refused without the series.

Hardware:
  ASUS GA403UV, BIOS GA403UV.311 (06/09/2025)
  AMD Ryzen 9 8945HS
  01:00.0 NVIDIA AD107M, RTX 4060 Laptop [10de:28e0]
  01:00.1 NVIDIA AD107 HD Audio [10de:22be]
  Both functions are alone in their IOMMU group.

Without the series (Fedora 7.3.3-200.fc44):
  The firmware's IVMD range is reported as "direct" for every group:
    0x0000000097d32000 0x0000000097d33fff direct
  QEMU fails to set the group container with -EINVAL, and the kernel
  logs:
    vfio-pci 0000:01:00.0: Firmware has requested this device have a
    1:1 IOMMU mapping, rejecting configuring the device without a 1:1
    mapping. Contact your platform vendor.

With the series (applied cleanly with git am on vanilla 7.3.3):
  The same range is now reported as "reserved" for every group:
    0x0000000097d32000 0x0000000097d33fff reserved
  A Windows 11 Pro guest (QEMU 10.2.2) starts with both functions
  assigned. The NVIDIA 621.47 driver loads without errors, nvidia-smi
  sees the GPU, and the guest desktop renders on it.
  I started and shut down the guest ten times over three host boots,
  and the GPU was handed over to the guest every time. The first two
  boots used a reduced config, the third the full Fedora config with
  Rust disabled.

One observation: in the first of those boots, three guest shutdowns
logged IO_PAGE_FAULT events for the GPU, for example:
    vfio-pci 0000:01:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
    domain=0x0021 address=0x3808008ad604 flags=0x0020]
The addresses are not in the IVMD range. In those runs the guest also
had an ivshmem device, backed by the out-of-tree kvmfr module (Looking
Glass). The two earlier shutdowns without it logged no faults, and
neither did the five later shutdowns with it, so this may be unrelated
to the series.

I did not test host suspend/resume or the GPU's physical outputs.

A similar report for the GA403UI (v2 of this series) is here:
  https://bugzilla.redhat.com/show_bug.cgi?id=2559096

I can provide full logs or test further versions on this machine.

Tested-by: Justin Mascarenhas <jmascarenhas1998@gmail.com>

Thanks,
Justin
