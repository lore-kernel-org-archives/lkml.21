Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797470632;
	b=ArLc3LkSkehBsspjc5vYhPH5yACsfK2cYhvbF6pkn9ds1Xigg/5TSDOk7Ozo43/znkN5
	 JBtcDdZ+EHvbTIIGBsp0ij8Uv4x5XyMiHZ+1fPiq00D98Ixt9ifj69cB8pvXmkAklKVs4
	 dGS89OPviC3SyZakZleJoCXAGJyUnlQ7J+43k/p24/0Fu95xA6AY3FEQGdev/WZOfaUgi
	 oHIdkWZtwiZRhc1f95KYPKSdgUq+LGaYM1NQnePfdrtF47aNoVAzrj27vRmSiiO8Ig3qk
	 OzbLqLsTCzl3l6iDoRJ2WkU9fk9FitteDtj5qhkDurxx0O/MCQbfAW39CObFN+hbW9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=C28Nkk4y3GQCSPf4VzDdmPU7X2hYcfZiTmaymgRT9ZY=;
	b=HkovMBLRwoT9optjw11OW9B/3pVY0Fmnfgekwc0jdSrchLEd5sCA8EtPHOLYEklFGrEI
	 nv/vErYGSbs/BhmsGsLOHoBNjItSzg6GAEFX1WuAApTHwNqQHuQgW2Jb4XAFQN33kbg2N
	 qti3BRPtEHcHFhkED6l5cRBr7jxuByEhCeG8GL9tfjIj/iHAsPJLE1k7R8NJIsLdFBXMj
	 o+271BcKb528nw8zIqcEWJhWgI+bV/9KGpaPVEPSgSE7v7Bhft46LaqNNNlJ1KpsdOTYD
	 gUL/uiGXjQYdm2d395ULTXoqywe2hGo3U/uvdH5kUBc6LZ3fvOUlIfB5VeRIua1MWcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0YcghVVa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEF78606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEF78606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0YcghVVa
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-4d3dc583029so133770fac.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:23:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797470630; cv=none;
        d=google.com; s=arc-20260327;
        b=U70U+U8nwfH6snW2TkpDCvyK9pjLNNz1bKJ1PRcg5hvhXjWRusMUt8cALT2aG1uePq
         0QfFEtW8W7EA70aIJQKtpMSHn2IghWtY6EO/Yoejc9kAFbjO7H4hckE5roJNRCqMLsNg
         ZX0t7bnIX4F6lGmAUFB8Q+8S+v/S05cJGgt6vOpB+woBr17eXKzzxLuHaSHWVMAMA8ZA
         cCCa3o0qaEdRojlo6N2rmud1jUbZO0UQUsH/ul8nOfKXSVWKPOdbS7omQrqwFQVitxet
         0W95dCtzybtYneR/r6QEcK6OvYDRFZBwmrOA1xMb69RXQbNzIAZzaHbIp90gGnsblC/G
         8m7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C28Nkk4y3GQCSPf4VzDdmPU7X2hYcfZiTmaymgRT9ZY=;
        fh=kJ9Ouz1Q5qIzzKnk1z2b35tVKXsmv+yNELNHNgrcRDg=;
        b=A0JCi6NozR2KHCrYBmP5Fs1enFZhoGTNOeW7uWwGMquGQ86ix2LwxUoOzNgTPSSJwZ
         R7zluzh2F2XEDH8xvOhTZyDFp3jFojppEETX9/XrDvixtWvpP1RBAc9/PtuUhc5uRN3N
         cxLf1fPpddF7EtaKJ4EbzWNDqAnLIJhGZhjtvU8kL/EHi8M0s3L80e5zvedAb0PsBoJy
         kxHWLzeRcBzRZy468+dJKX0GtHwMua7K0HV0BJkav6KR76TdeZoDe0sIVnXfXoTS3yeI
         e2DyJCNYlue+xFQ8HADWX6aamMdAD9pmykW8d+9T1hOnjqFUnwmV2LJSGApCqOanR4Yn
         Et0Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797470630; x=1798075430; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C28Nkk4y3GQCSPf4VzDdmPU7X2hYcfZiTmaymgRT9ZY=;
        b=0YcghVVahgO6FK6jKszdJ5aiKCImU50yv5WTz+bmdtqDvEEzHtJOo/W67p7kr+P3HF
         EVK6y+Ll4tDzOoewvfckGUfNcD1XR4rymNHqepHhBrNL+Lam0m5j3U8tA1IoKmASaUgf
         eAYXjw+W1U23hW87OZ3sPzhRmkt5PFUopKX56msEUJZ2GVbiYZ5YCN6hL10NOOzgIAGf
         5zYx4oqP+JsSB2yUAfFvVBGEcydkbJXHS1QQLVQHwhETlmzDY1fCzBJLROSezW3egySC
         X2UmDNb7NN8x/PrZ/1zB+kg1LcUDuCFvhK8HCjLoeicE2QZvI2BwQhAgfVnTCoNZD885
         VToA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470630; x=1798075430;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C28Nkk4y3GQCSPf4VzDdmPU7X2hYcfZiTmaymgRT9ZY=;
        b=kgVsnaXfIVKQG67oN8AiSDol4pNCs5+ZMKhqW6T2v2G1cdP9jCY3d8vQIoTqeY+89d
         rgKpep015hdpjbX1p3B7WSEr4753NnH3honMFlc3+wylHOY8jJEj/2sVghOp+eDTdztG
         p6wsKgQ6CErqTsMgTEF91JSw3Git5vbpxHmNo7S2AKxggthrWBQ1UGKZEZBOXS9yEvpG
         +kO3JvT/U4YcWoCbHz3EHb5EzNLJR6mos4UoQnNsYu4MBhOt5+WUTSTy90g0ZYR3Dxib
         i7iSw5NMhFtdOhvR3b4stz+LxUfJKkSz4k1Tns2EVPsE4a25Y2zYBIYx2pTg7f2Up+0B
         jqoA==
X-Forwarded-Encrypted: i=1; AL+hErHiuQUB+gJAjVAXuYqBC0FVR6b9gwNRfU/NTa4ViLB7XStCSBW1HUehzc/O5JUbv0uOlMC/dhjpQN4Pxuc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFb3JjFQup/SFGhoOUk+dQNAJt9A3aPlMySQLICrK28KJ5JUaTL
	zan6Y3QoW6UHf4XbAz7Mwbm77NmGOy+cHqRUuSCVz9rZ6K70Znb0l7/CXbeGI6qPoY899u+4mSV
	HfiE/kIDre0PtoMJUrba5ImB6ecioE7A=
X-Gm-Gg: AZFdTZeUBCtORwXh0z6j/G5+NLf7KmNQFyvfRdGwBDNQoQJhMZgh8BupLxGBH+54iGK
	AkZw4z2Tz8L3eVtIpXRPpC/K7vVEZxD8aLXBAlwzgdi45+gwKHviCZmFPw1aZ0HxR6EgfJCikMH
	45XiaDswY8Hz4qxEwuG6jhgszdsPSIrm+tK48YQZabYyQSSLcUEXvN4QEyaCBO7D3FQKRTYzXfV
	zxBj6nJCnicnVAiwSIX0LxXksDJzvhZYFO8AUcCKmDXxEs616L0mgWbkn5DwfpxvElz3B5ewTT9
	odwFRqPoEk1o26djQaPPgxSi7LhIj23lKv1uclpYpjZiuhJ8LxyCBwl1tdvHusuzZpC3zqkdqAp
	bJRe73dfQ+5Fc0PWw4o0tcdTPGrf6k/T5w6uPhfExJOGnVIzIXEE8hlSUf+vZXYieep/byU4AF2
	qv+F8+JHY1tkE0VDfTxQ==
X-Received: by 2002:a05:6870:812f:b0:50a:3032:cd70 with SMTP id
 586e51a60fabf-50c8de33828mr158335fac.17.1797470630548; Wed, 16 Dec 2026
 17:23:50 -0800 (PST)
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
 <CAAhSdy2je4-1+9dyv3CtUjURFXxJbNDmBZAA9j+PkztGDmZ+nw@mail.gmail.com>
 <CABb+yY3z4EcZn8vf5aDNtoOUH-8xmNgg4dhFktDdxdGB99+2UA@mail.gmail.com> <CAAhSdy0-KB=YigZtZE-sQpiOr5RDeVa7PeeF4W2E=MToxke2vw@mail.gmail.com>
In-Reply-To: <CAAhSdy0-KB=YigZtZE-sQpiOr5RDeVa7PeeF4W2E=MToxke2vw@mail.gmail.com>
From: Jassi Brar <jassisinghbrar@gmail.com>
Date: Wed, 16 Dec 2026 20:23:39 -0500
X-Gm-Features: Aa3M54pgeD2pxmL9u9vwLz-EKdbly8IzZY9KqBmMWIWPEMatMnFGKok1Bimmk3k
Message-ID: <CABb+yY0wQpQV19NKatYXRCCzyG24p3WvOTOoFJpXWx8jaAiE_g@mail.gmail.com>
Subject: Re: [PATCH v3 0/5] Parallel message send using SBI MPXY
To: Anup Patel <anup@brainfault.org>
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

On Tue, Dec 15, 2026 at 11:44=E2=80=AFPM Anup Patel <anup@brainfault.org> w=
rote:
>
> Hi Jassi,
>
> On Wed, Dec 16, 2026 at 1:57=E2=80=AFAM Jassi Brar <jassisinghbrar@gmail.=
com> wrote:
> >
> > On Tue, Dec 15, 2026 at 8:16=E2=80=AFAM Anup Patel <anup@brainfault.org=
> wrote:
> > >
> > > Hi Jassi,
> > >
> > > On Fri, Dec 4, 2026 at 4:45=E2=80=AFPM Anup Patel <anup.patel@oss.qua=
lcomm.com> wrote:
> > > >
> > > > This series primarily extends mailbox framework and SBI MPXY mailbo=
x
> > > > driver to allow sending messages in-parallel from multiple CPUs. It
> > > > also serves as perparatory series for the upcoming RISC-V ACPI EINJ
> > > > support and RISC-V TEE support.
> > > >
> > > > These patches can also be found in the riscv_mpxy_imp_v3 branch at:
> > > > https://github.com/avpatel/linux.git
> > > >
> > > > Changes since v2:
> > > >  - Rebase on Linux-7.4-rc5
> > > >  - Added tx_len checks in sbi_mpxy_send_message_with_resp() and
> > > >    sbi_mpxy_send_message_without_resp() for PATCH1
> > > >  - Dropped last paragraph in Documentation/driver-api/mailbox.rst
> > > >    added by PATCH4 since it was citing a non-existent source file.
> > > >
> > > > Changes since v1:
> > > >  - Rebase on Linux-7.4-rc2
> > > >  - Replace PATCH2 to factor-out per-hart MPXY shared-memory acquisi=
tion
> > > >    with a new patch to Use irqsave to prevent interrupt when access=
ing
> > > >    MPXY shared memory
> > > >  - Adopt Jassi's implementation of mbox_send_message_sync() from:
> > > >    https://git.kernel.org/pub/scm/linux/kernel/git/jassibrar/mailbo=
x.git/log/?h=3Djsb/rfc-synch-xfer
> > > >
> > > > Anup Patel (2):
> > > >   RISC-V: Move common MPXY helper routines to arch/riscv
> > > >   RISC-V: Prevent interrupt when accessing MPXY shared memory
> > > >
> > > > Jassi Brar (3):
> > > >   mailbox: add direct synchronous transmit API
> > > >   mailbox: document direct synchronous transmit
> > > >   mailbox: convert RISC-V SBI MPXY to direct transmit
> > > >
> > > >  Documentation/driver-api/mailbox.rst          | 346 ++++++++++++++=
-
> > > >  arch/riscv/include/asm/sbi.h                  |  86 +++-
> > > >  arch/riscv/kernel/Makefile                    |   2 +-
> > > >  arch/riscv/kernel/sbi_mpxy.c                  | 344 ++++++++++++++=
+
> > > >  drivers/clk/clk-rpmi.c                        |   3 -
> > > >  drivers/irqchip/irq-riscv-rpmi-sysmsi.c       |   3 -
> > > >  drivers/mailbox/mailbox.c                     | 144 +++++-
> > > >  drivers/mailbox/riscv-sbi-mpxy-mbox.c         | 415 +++-----------=
----
> > > >  .../pmdomain/riscv/riscv-rpmi-device-power.c  |   3 -
> > > >  include/linux/mailbox/riscv-rpmi-message.h    |  17 +-
> > > >  include/linux/mailbox_client.h                |   9 +-
> > > >  include/linux/mailbox_controller.h            |  38 ++
> > > >  12 files changed, 1006 insertions(+), 404 deletions(-)
> > > >  create mode 100644 arch/riscv/kernel/sbi_mpxy.c
> > > >
> > >
> > > Can this series be considered for Linux-7.5 ?
> > >
> > I will pick p3 and p4, while the p5 goes via risc-v.  ok?
> >
>
> I think you can pick p3, p4, and p5 since all three are in
> mailbox controller and mailbox client space. The p1 and p2
> have a good amount of changes in arch/riscv space so I will
> sync-up with Paul.
>
> Separately, I did test p3, p4 and p5 independently (without
> p1 and p2 applied) which worked fine for me.
>
Applied p3,4,5 to mailbox:for-next

Thanks
Jassi
