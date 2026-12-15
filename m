Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797344181;
	b=v9+gjMPk1GDz6tBYA5zhRneZLN924X+Cj3xeAetWvWe6fMF3fPFm32re04hrhM/4dkBy
	 G081uwOucU9As2Hg4SpA8V2sVtw1Xc7YzeBrNEb3fScadRY0Yvn2EELRpq6zk+rtahhY+
	 pF8Dx6APqo+E/cGJZvFsuwDfb9+3XRK5q1YXMNYo4tuK+8L6mybMfK1lZdsXcA8eX3udn
	 uX3EpskF2kr8G1Md7rC8Rq+k4lhhfYoGamN0I6ITNlITJuOWCwwZW5kAyaQybE7yrd4jQ
	 iIl17Yr9g4+4UpjEMn5L5RLic9Tvp+rq8f4WRpQa4gBOxxDyP3KoVXNXpKD4u4QvuhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=izDtwFz9GF2FNRPcTkaiwD4qwY/1c/MOlTP/vYWJxus=;
	b=eWrK1fYJQjymnjeLBgdiNxvuQOsWd3ewafJPvMKgH5817cwUlhmry668DG93R/RxlSXw
	 j5OIuV0/McowK/zn56M32K0wYU1v8bQ65RZXAWfDGYBlLcKWaCYDE/Ot3ui2MSlOR8Xqe
	 /zHVvPnKTCZI1x3oEwEpLVDoM2EEtqKDSmSBjW2gQs05wIgPcXaXMRFBS6u9vkdAUyzS9
	 a2la5X6XFhO+d0i2OQ4vCYbtVmVOZ1I6PyM4d/qVG4e9LlPCsjdFa8OeqBk91Hbopr1Zt
	 cDLqB+/1sb0vv86hiahq7pm1UEG7Xjwhu3iPkEcVsy/LhdASW7DYrRdbO3N8pQsPO+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=geyU7rYL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02E7A606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:16:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02E7A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=geyU7rYL
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so7054435e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:16:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797344179; cv=none;
        d=google.com; s=arc-20260327;
        b=bwCcC9u7U187Sq2yhmzF0RN2xlTgyhn/nqetPHP/VSaEMD7Tv3JOLjkn5Sbc1GEQaP
         l44Pv5oAlUnoa6u1t20K27CBA6eF84OR43x4XkZjPNLSxl/UfLVYmaIWhec4lj+ECUDe
         K1LpKgiIa258SQeqmbs3i1fL5lNH6ugW5PNhx0+NlLy+wRlPq7VuIspbPLP5hLeOPAvV
         g+gyYNqCw5d8FKaM04eyyQ6l17vRihWnmkd8EnToflb1DZLPeeng2nlpGgorS+4hwr8O
         kBiZvOrxZ3RyXPap7wXC8LhsXjnG7ZWkjwhUlKZytvNh5oQfwYW1SFdjxfS7j2PAyxpx
         hGTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=izDtwFz9GF2FNRPcTkaiwD4qwY/1c/MOlTP/vYWJxus=;
        fh=JHOZacEaDHtBNp6ON2xgdRICzcIrC/FUz+P01InhJVI=;
        b=oPVjYR2M/Jqk3f+vBm8dihwYBJhHSlcKhN8RNYDKB3aavHFPbMqqxKeuZa6jtpL9T+
         OHr1rmbvlMeo4rFEB1ls1GobIF8nioVRgS4OGMiswdlyETr0EtqfNBu31wJHZ9TtSBRs
         FmdRk0YpETzyTlCEmb1+ldWUJSQ4EaY2RQKrOHx23z1lRxKrixFK362l+GgIDZDL+FJ/
         YIrMDMN7vJNNQnWibPanwSclJdKJPzyVAiwXBrHhILCQTim0IlrR84RuVxeWJwOImM18
         IdVtjhc9iZCQE3KcVjL9cUuoykDEgbAeNmpR4OgKToxjIAkXKndObjfw8GESPyCJBsny
         gksg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797344179; x=1797948979; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=izDtwFz9GF2FNRPcTkaiwD4qwY/1c/MOlTP/vYWJxus=;
        b=geyU7rYLeKvqWGRLV9GpJ/JpqlKYpZg5Tav7x9R5IPig3xn58ZiJVjlAUoN49rUhPe
         npH8iPet00HSo86BgDDhH99yg6LAdAue05qtuDqNHnYRC5NFN1FF6NycNQ/3zYaLh9ey
         7dAFa5+UdO8tIiSk1gRnBurckn4liAexlci7lUxGG7LMeV7lmbdITBXbp5AzUTGPIqtD
         m3oKdrE+rIDi+WYdfsPYnJ++whRoCJKbR7CB9rOXgh536/QRi5EzUztiCwO/RsAuJnFS
         xKlYHlE9kinYNO0y78QySg/086TQP1iQkbzMX+QH1+6pvEz+/s02s+V1vKmbxhmkjtrv
         RdEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344179; x=1797948979;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=izDtwFz9GF2FNRPcTkaiwD4qwY/1c/MOlTP/vYWJxus=;
        b=Kmjt+BbGmubFJfi9r8zfrDfxj62l3fmvBTJeEEVisNhx07zFB+lycDI8p1RRUHs9bI
         AyC3+697LToLxHhwBokYS8mAtvJENq41bes/mQP98/zJtUThFLAoy1kphwdLPEozrUdp
         ErpiieXNzzFSpCvAbdb5FOrscEHU8UY9EL3vLBG0y+XNyxWZ8DXw/2l9vMKzknn0dZ0x
         QQuKUvrhroWwQmG+W0vfv8l5+4d2K53LA9w5YMC/UAPajdYxpyIbWMFBIQRzbZQPec6A
         o5kThrNiZGGlIudTBT+U5utDKFp+FfHu/kOYxUNAxdp2iQJAnrCf9eNqvmhxG2b2k5Tr
         XjAw==
X-Forwarded-Encrypted: i=1; AL+hErG1K2sJqjE3l5H5JG0bde1+3y5Moo77/2W7n/G++tOF171cmS6EqxAETNJHfmQFGgXmI5+4Nw84BWxLyC4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcg+vxMpO7QshLGCwjKi8R2JQUbhh1whx2rYr5EcS1YQgk2PDP
	dVpKwnwumx1tX8McTLMvzPb7f4IYsdhkHAWeUS9O2CaAA6Mvwtt+rc8UuqX1WoRHxuJM2kXMt18
	e32vEOJ15c9g07hZOR6XxxjeI7BXdFtTS7gcSMtp1QA==
X-Gm-Gg: AZFdTZd0WWh7Jm5I+QZDQ9AzkE92OUDzT8wQb64g9llidroQw9UFbpjMtf9ljdv8IOq
	CCIlrvlEh6OtKIuvQZHOyERVQI2iM3Wu1s5vnOh40Flrwvd50SUXZ9wud/cGkdNWBdKy9MfM503
	yr8snaEWR+P/D7tpdVfq/rPc0f6G3FaANkHe7RW324rl6BmQ1hrFQrLKMK04J8OhEIPXY4oVwEn
	g53I8qhvKp5LO85rpEBwJiyF5DW7FaFYzSDItQHRmPZII87vtKLkzu4faem0bhhSOgjud1OSS0I
	BlNXRbUmEWvUAp20uqravjnaFkF604bHGorAWqm2OZtC4zsAD8CmDEJ0TPwlbHmtUXfg9V6tvCE
	cpeMl8mcWVrjgsbgcasgEtH+wXYAHXuTQa0wiHJgRp4+6uf5Y4PKV8SCAUnPi0fZXk7y/qD5aie
	aAIZU3dHG2f7EmFCpa+URjtJa4BUxE1cEoSUailE9lWpWH/IaeUW9DxcxmSP/pwuzuwb9KbkwDl
	FqvPA==
X-Received: by 2002:a05:600c:3f0d:b0:4bc:549a:d53 with SMTP id
 5b1f17b1804b1-4bc549a0fa1mr136377415e9.5.1797344179175; Tue, 15 Dec 2026
 06:16:19 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204111504.3362889-1-anup.patel@oss.qualcomm.com>
In-Reply-To: <20261204111504.3362889-1-anup.patel@oss.qualcomm.com>
From: Anup Patel <anup@brainfault.org>
Date: Tue, 15 Dec 2026 19:46:05 +0530
X-Gm-Features: Aa3M54qbjQfE-zPTNndV_gnrA_XqoZ90i_6cUOvW9Ekc15mVzZ0ac8-1yYASaX0
Message-ID: <CAAhSdy2je4-1+9dyv3CtUjURFXxJbNDmBZAA9j+PkztGDmZ+nw@mail.gmail.com>
Subject: Re: [PATCH v3 0/5] Parallel message send using SBI MPXY
To: Jassi Brar <jassisinghbrar@gmail.com>
Cc: Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, 
	Rahul Pathak <rahul@summations.net>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Sunil V L <sunilvl@oss.qualcomm.com>, 
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>, Atish Patra <atish.patra@linux.dev>, 
	Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
	Anup Patel <anup.patel@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jassi,

On Fri, Dec 4, 2026 at 4:45=E2=80=AFPM Anup Patel <anup.patel@oss.qualcomm.=
com> wrote:
>
> This series primarily extends mailbox framework and SBI MPXY mailbox
> driver to allow sending messages in-parallel from multiple CPUs. It
> also serves as perparatory series for the upcoming RISC-V ACPI EINJ
> support and RISC-V TEE support.
>
> These patches can also be found in the riscv_mpxy_imp_v3 branch at:
> https://github.com/avpatel/linux.git
>
> Changes since v2:
>  - Rebase on Linux-7.4-rc5
>  - Added tx_len checks in sbi_mpxy_send_message_with_resp() and
>    sbi_mpxy_send_message_without_resp() for PATCH1
>  - Dropped last paragraph in Documentation/driver-api/mailbox.rst
>    added by PATCH4 since it was citing a non-existent source file.
>
> Changes since v1:
>  - Rebase on Linux-7.4-rc2
>  - Replace PATCH2 to factor-out per-hart MPXY shared-memory acquisition
>    with a new patch to Use irqsave to prevent interrupt when accessing
>    MPXY shared memory
>  - Adopt Jassi's implementation of mbox_send_message_sync() from:
>    https://git.kernel.org/pub/scm/linux/kernel/git/jassibrar/mailbox.git/=
log/?h=3Djsb/rfc-synch-xfer
>
> Anup Patel (2):
>   RISC-V: Move common MPXY helper routines to arch/riscv
>   RISC-V: Prevent interrupt when accessing MPXY shared memory
>
> Jassi Brar (3):
>   mailbox: add direct synchronous transmit API
>   mailbox: document direct synchronous transmit
>   mailbox: convert RISC-V SBI MPXY to direct transmit
>
>  Documentation/driver-api/mailbox.rst          | 346 ++++++++++++++-
>  arch/riscv/include/asm/sbi.h                  |  86 +++-
>  arch/riscv/kernel/Makefile                    |   2 +-
>  arch/riscv/kernel/sbi_mpxy.c                  | 344 +++++++++++++++
>  drivers/clk/clk-rpmi.c                        |   3 -
>  drivers/irqchip/irq-riscv-rpmi-sysmsi.c       |   3 -
>  drivers/mailbox/mailbox.c                     | 144 +++++-
>  drivers/mailbox/riscv-sbi-mpxy-mbox.c         | 415 +++---------------
>  .../pmdomain/riscv/riscv-rpmi-device-power.c  |   3 -
>  include/linux/mailbox/riscv-rpmi-message.h    |  17 +-
>  include/linux/mailbox_client.h                |   9 +-
>  include/linux/mailbox_controller.h            |  38 ++
>  12 files changed, 1006 insertions(+), 404 deletions(-)
>  create mode 100644 arch/riscv/kernel/sbi_mpxy.c
>

Can this series be considered for Linux-7.5 ?

Regards,
Anup
