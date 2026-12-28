Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798464186;
	b=zUuwqav27bPRNSp6ocfJL4fbAZDYIhfIFsxZwolvvK9ZIv3uviuYpPo+oljw+IFIdHtc
	 rSp6uT6LU0eWtpUfXrsZpQmz13Hs4oWsy5UImD76wDHOuwRAO/wyrhTeZjEKDT/CxxR3c
	 JrwLUTLSQgwT86F/wdkZE6dnHy2ChwHFLpjsyMhz9pm2a+fwynfgapNgHWBEYbwZou/jR
	 TPXK1K4KA+YWxyzlQfMLI6qMwrQqs+Lt0J4htLOP3mJBYYb99CgQeAW55iREU3Kt1uCnk
	 HyV77tL/hoawyuNdFPO4Xa1dtpCceirRIOmFMKMdjuVE2VnNJ6eQttyMpXwFNr1knYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798464186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=PcwqaeHEmUbp24IW0SsiVdMLAE07X9zdq8SXZqRQdVw=;
	b=PWMZnb5VAksdqhLbHKTtH63BzxCSg+YPWXEHOfpQS+a9XRoZld1aoe7Q1EfTxykmA+Lz
	 wiE7TDL6eVpRVL1RyvxP8inAHNyyVaXrA8NM7TFf+/qgrr06yBfd0MOe5JKiXFre8VxSh
	 e6IgV4BCrdhpRdQwseVx8uqTyRfAig4c6Ls9d9se7CXYwVcNciUpjQ8TB+Uz+BxV+X1+w
	 7vCdETtCV6s7R1/bkXQSucI+clJRRxdkA41iSOalKU5fNRbJrErqA5FIHvNV0Kyk6sd0e
	 TLgJb9iNnjQAFc0VVAV5mB5/fd8Zg1pc3a88qLJRvSpX2SNG7zqn2rZxKdDcoAuol6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VF5bwawF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B45D1606A683
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B45D1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VF5bwawF
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so6561167a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:23:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798464184; cv=none;
        d=google.com; s=arc-20260327;
        b=LM3xACr3a5+nHpLxVKs4LvWYaqNI87dOakajytn6alWKTQcc6fySSNXRze773xmiK3
         9cZK7nsy7H7bLH8DLafJCldL8hlhiNUYsYZZXk/N593FCj5zeptfdy3Jk178UPPJqBIk
         2lUM7s8IpkMPXEIgZSUOXHyOSfCkQr7ovhKpAFjqA8kXkleuCt3GCKahGiVJLMPNkiaM
         7DiakCNr1Uo+bgmwGwJQD4oAytoKfAvDR2CmavcBv+ecwq5XuafDUvnQOTOgkc5CWhXU
         MBj2zKyCimrbKXJi7IGExUYVn2BQ8rk1kQ76i9fmiLPEQG5JzlM/3iBon/apNDe/AgxM
         DiDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=PcwqaeHEmUbp24IW0SsiVdMLAE07X9zdq8SXZqRQdVw=;
        fh=vYwpmpn8vY0HcOnzaDbQSVVlUydsoFHcW41IgzStIRc=;
        b=sw71+6yii9HZAPmLCgsckPOWZRguTLZe1p1SitiC4X5eo2hE+tsC3jcfVG9V0ddafo
         3t+awZxJgr8onmTMaQspsgL+3nvd0y7SVhkEBE2VCRnogoSPWRWdpQ0h9B9IAfuthxI0
         7R51egrNU+RVT3LYWVDtJ6+0+Qf32LAm/XjZUA3nKDMBoxDM3L4lq1WndeJB6STGaIvA
         tFDnx4DUbSX4LnMlKY2/an50BbQ+xzqMavmg7E4qE6qdPRMqjv9X7WJPclsMeCJg2cZj
         wuiV4/GenF1iR1B1+STthn2JpfyNgdx8a41biL0tq/7tzL3MgNVv/ZG3nBtvAZshPzOf
         rmDA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798464184; x=1799068984; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PcwqaeHEmUbp24IW0SsiVdMLAE07X9zdq8SXZqRQdVw=;
        b=VF5bwawFlicl6UO/4eEBxyHoeX3qTmB5FjFDyNhCKZNKW4yqbTnevSO4dVBOdud1Hi
         yuGzgB76TDfaUVQge9LCoNwcOWM5TqdD1isr/Wqn40JVeYViBdfIxVCUXIj+lu9CIp12
         IKIymbU4TroIlQsWRnBlGIwx1UEpyYTqBSkeBfRGv5K8XExGMt7qGFPnOyLD/M5MkYUr
         dl2qJTvKhBrK6mN7AANTq2/9xEH/Gl/xSWB/fqy6U37qzFooNLLI5gPfOJleDCdfmYb1
         L/U1zSAwvR+CIyJBABUCcPB1R3VALrrpin4LZ3y0k0cjPn+9ruas1EDMRRBWk5OEXmvl
         J49Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798464184; x=1799068984;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PcwqaeHEmUbp24IW0SsiVdMLAE07X9zdq8SXZqRQdVw=;
        b=yLnjFDrZukYZn3gpVBMMUXjUJ1YB4VTEmBSUJLDDEuXZ2Sw2ifj0gtShcFbdyu6hd+
         QfUjO0TOugrkkZ0CdixuAh78XxUf+7vK+yiOi8Hm8zjSyhMyzi495pCW4822Y+DZqztP
         O5bCwEyhkgehSNxBrzSuyIILn7u46LkDWSk9ukNaONGzk5urnOCCHgzmzg999OhrXO+u
         AbGQ8om5nMHQh0OcOatnjqkMH5b2auOfSACO948+lhO1L7/OkzJtkzGed+KgkGUWwVjX
         nCsBE81pY/gk+sbU0ykGHXnFPx/VFWEc+gpjgXAsSKZK1Z5DeTc268CPUw44h9UZy0Ap
         zngQ==
X-Forwarded-Encrypted: i=1; AL+hErFNSebTu+ALUdyYVKbAaT+eO/7zUpZ8KGrVqJwSKGDo9E5uMxaHOca9+D/qfXQSBzR6gWAMzg7gN2n4IkI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiiL7L9rxgfwWHdB1g6ihn8uKTU+qI5IbHZ/qZczPGA15RarR1
	+DZW7dYPQWYtARk8yfIep4q6naNsNQkZmc0qg+zZ8GTjOGEyW+jc9/DPxE81h3mxBVASiiFx8Bt
	JycT/2AgpVYNr4SUKwsmm5Qzj0aK82HY=
X-Gm-Gg: AZFdTZdAU9G9os1jZjnadV9Qknao7T6/DiroJ4shNc/Vi5yfXIJ58VPNEOMRetlPLpm
	FaQku8CEnfPGu9y3YQlDbXPMXCEnLO0FXaB1RJKf16geJpiiNC1AAbLgW5gWgt8BLtu2qgt2256
	xyQBmLaY61XsJi2E+6P8vGTftgLgqJfxX6vN5jGNok26niYsnMCpObfu+HHKK4Z5byEF49bQYnd
	1JWEOFxeq+y6AYJoZTRDCC1qQP1M4NTtfcbyHPyH1y9Rpd9cBX84a3DSX3YusvwERNIAUhgHZoQ
	SItUivSnjdVT4JfcSJSOucehK7RV0MgFpAPt1JockzAIw3HkKpJuW3FlCbuBxUELJ65h0xS9mhd
	GyjvL6d6bdYRy4Tes6xKqpkQ5Y2TQvK+NC259tm74VsDu1UDds1aWIkPzkOsKmPCVJOIhGhO2el
	RWqccmFQt/aMS0ig==
X-Received: by 2002:a05:6402:4347:b0:6da:7d63:98f0 with SMTP id
 4fb4d7f45d1cf-6da7d63a2a4mr3172751a12.17.1798464183773; Mon, 28 Dec 2026
 05:23:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Vincenzo Palazzo <vincenzopalazzodev@gmail.com>
Date: Mon, 28 Dec 2026 14:22:50 +0100
X-Gm-Features: Aa3M54pLLyXSW8DFJ6X6pGuGSIGMEnbojVxsc4y3fGwt4H6xPtlveDbBXwQq51c
Message-ID: <CAKy8djRxp33J0PgR3yBhefF93Ma1Yv6riNC+1Q3ab9gOsgR+Vg@mail.gmail.com>
Subject: Re: [PATCH] wifi: mt76: mt7925: fix NULL dereference in CSA worker
To: cnfourt@gmail.com, nbd@nbd.name, lorenzo@kernel.org, 
	ryder.lee@mediatek.com, matthias.bgg@gmail.com, 
	angelogioacchino.delregno@collabora.com
Cc: stable@vger.kernel.org, shayne.chen@mediatek.com, sean.wang@mediatek.com, 
	mingyen.hsieh@mediatek.com, lucid_duck@justthetip.ca, 
	yu-ching.liu@mediatek.com, leon.yen@mediatek.com, 
	linux-wireless@vger.kernel.org, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Oct 25, 2026 at 10:01:18PM +0800, Gris Ge wrote:
> Reproduced the panic by injecting CSA-less "abort" beacon, works well
> after patched.

Hi,

Adding one more data point, this time on aarch64.

I hit the same NULL deref on 2026-12-27, on a headless NVIDIA DGX
Spark (GB10, MT7925 14c3:7925, mt7925e, WM fw 20251210093025). Kernel
is Ubuntu 24.04.4's 7.0.0-1025-nvidia, tainted G O because of the
out-of-tree nvidia modules. Ubuntu backported 7900da40e315 via LP:
#2129209, so this kernel has the bug.

Same shape as Andreas, no injected frames. A normal roam, then the AP
starts a channel switch, then the oops:

  08:03:46 wlP9s9: CTRL-EVENT-CONNECTED (new BSSID, 5200 MHz)
  08:03:47 wlP9s9: CTRL-EVENT-STARTED-CHANNEL-SWITCH freq=5200 (80 MHz)
  08:03:48 oops

  Unable to handle kernel NULL pointer dereference at virtual address
0000000000000000
  Internal error: Oops: 0000000096000006 [#1] SMP
  CPU: 9 Comm: kworker/u80:6 Tainted: G O 7.0.0-1025-nvidia #26~24.04.1-Ubuntu
  Hardware name: NVIDIA NVIDIA_DGX_Spark/P4242, BIOS 5.36_0ACUM027 06/12/2026
  Workqueue: phy0 mt7925_csa_work [mt7925_common]
  pc : mt7925_csa_work+0x80/0x190 [mt7925_common]
  Code: f94c0b02 aa1603e1 f85f0260 52800004 (f9400042)

f94c0b02 is `ldr x2, [x24, #0x1810]` (dev->new_ctx, NULL, into x2).
The faulting f9400042 is `ldr x2, [x2]` (dev->new_ctx->def.chan). Same
bug as the x86_64 reports.

On this box Wi-Fi was only a failover. Wired Ethernet was the primary
link. The oops still left dev->mt76.mutex held, so rtnl_lock wedged
the whole host. 133 tasks stuck in D state, getaddrinfo() hung (raw
UDP DNS still answered), and new SSH sessions piled up until sshd hit
MaxStartups. Power cycle to get back in.

I filed it on Ubuntu too, linux-nvidia-7.0:
https://bugs.launchpad.net/bugs/2194385

I have not run the patch, so no Tested-by. Hopefully this helps the review!

Cheers!

Vincent
