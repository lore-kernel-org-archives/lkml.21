Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.167.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797366445;
	b=T2Rsg5Z3ODeZ66TDtUwGsxGoDA27GQYga6+I8WE1oXJlRdyW7KRaKHRzQooU/ybUWwQK
	 mXgrct/YgCoXo58a67X3EwGoNumGdThbllaLBLMM/1xIxA9riV4zY93aehMB5kagUQf89
	 nHl4AR9nO+pYAZsuW0eRY6bVGe4vsWYAUsPxDJK3jk0PrRAAk+vyyqUzKOwpFjokh8iWH
	 0FwHNxGesVVHliCLtlx6hcYpNB5I0Pluc740VejtVDgj8/rk8aW0iE7Qu3zHu2BQGb//u
	 V6KeP5O45NdSI71eJF1SQPcwLsGxerGae9hF7Rw9PrM0IPLLkqONQiX8Xnrs7nX6Z3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3GMpgr+p5x0x1LLFY/NqEzSNNnmrVQc+AO27BPnRKr0=;
	b=Ngcfm/UlFPMrS7bXh45R+U6EVP4MFIuST+iI9Rzd6ZI14al6G0cFx6/BHbrnNMomxRLT
	 G/pjYHYzJI1XG0VQ7o+h1pwXa8PvOX1phNrs6bXNXyuKirxhE4oMFAvxWfbbQxNd26Mx6
	 ic9+b514/rQ02726rVyuSFiCxTwkqd+JLDFfUj5ohkhEoU3H+2XNK6Z4O/hDMhP17ThGk
	 PxE1HJCcAP2P9Nj3XqSyljs4Kn7w8Oapp7YkCraERHH1u+Twc2wU09wbciYWE3SmlJH8r
	 Wmv6GbYb3lezN4s+cRmNJPiIFxXt/IoUFMfcSNWesKWp7TUsTGhDfAJ9YSLdxCMU0qA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VLBjQ6eB;
	arc=fail smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4FAD606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:27:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4FAD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VLBjQ6eB
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-55650fe1f0dso728975b6e.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:27:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797366444; cv=none;
        d=google.com; s=arc-20260327;
        b=UoauZxMdd86Pui1tFr/V3pyYkiNIjNtPO4TSNp76IKIXvXkknjO7yTKyjZWEmjtqOg
         dXXpLSmTnBhsgJAOUdrl+f8x6wFsMQB5fzo+XfwZNvkXh7baMss3WzH2Dbuafuw+/Dvn
         ddEEEBb1XWKJ164N8IVO1uodOzFDThYHwOPCl6KCm2DPYuBhHAW9aoCGdvqfyXvsuIbQ
         bPvhPrP2m7aATu+Xo4QWOG4ICViD4al3jWGvNypxzy5gH/0lN23vzUzYN/0UToXJzmW4
         hj+y75q88vKMMlPJ4wjkeHUKWLo3zc8YyI9A6zwG+pDGVXtVU3ECWnw+fKppzrSo+uJ5
         2Xdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3GMpgr+p5x0x1LLFY/NqEzSNNnmrVQc+AO27BPnRKr0=;
        fh=OPQzRVWn7Pu7md6K5kdP5VbZCa3w/4yxFk4tsJ2spvs=;
        b=pIlriX5Frqh7RiS8eTFIOufp7hlM5wYEkGNsd70c5zWP0e0h/v9QFdsYeCWaJwNcqL
         DXqH+Fc7nMlsnS7yiwbakSfN74eW59Y3W74WL8FMZhoNjKkRsenGHaSSaTq72AlnaLXu
         fejF3R0iJKDk/8KiGnFiYX6p/8azRSdiY9BqAf9s1eNrUZ72fnVn6bvXmBmVlDaML43f
         pR+VRDQuG4yMEoMA+rOYiN4gtWPHzfk/xUyg8EHQwiXG01tAgt97xHZXJ2d3TUQLa+AL
         X4GJxT8TjK+xtLO9JOKh2TFhKLGcMVJZ3xaT35V0mEBVmiV6cilcb7++aTNuMR2rpsGS
         Ggow==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797366444; x=1797971244; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3GMpgr+p5x0x1LLFY/NqEzSNNnmrVQc+AO27BPnRKr0=;
        b=VLBjQ6eBjdm3m698p+l4D/FYCmx8JK0jaq+IgVSt419efZcajOFnn7Gm3kjjUD0YL7
         MPcwbBZWIBtbaVGg+HGEnovasBqR4OoTtuqcUJuLh82TEL+v797y0pKO8Aog4lcjhWKP
         zR61Iea9igI1QKSnFW2i2vQT1KEIJb5UZdaoO3rzMIKwD0rbcazT2boFfqf37Quodo3b
         rFhGoU6lQeTv+1OpBzdo1BPzBNvO+grqgyFLFJFn02Lz9pRuFhU+DOmyMUzv/9xXd21F
         fPlJUolUThhf7dHqThbwlab0K9FM/qCDtmxGThiGqMROO4yfY84D+oz8HvkqlHaG4Tet
         LYPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366444; x=1797971244;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3GMpgr+p5x0x1LLFY/NqEzSNNnmrVQc+AO27BPnRKr0=;
        b=Ay+35pidNjgIw/SihIP6QqdAU/3p6XMq2C/vTyNqX8rNRs/0N0+cK9hgRaoMHv4VJv
         gUrkAvczoWGujJ9fvjbNjQMvVWX90/oq6q/HrZpfcljAzf3UYbwwBkKtrTtZE2oyu+CW
         FiDSH4qz13xvUXd7d0r3jVWLtPBjvG8v/tTa7SjlpuIN2jHTux2TG+MoKCBFVcCYUaCv
         rlQc+M+mK+BYM5FjG4DY7hkNt7sHWP2c4FBVZ4B6DwCIpVotCOgBxlKeCFTxEXdvef6m
         ZtbtX73tOT/AbRmHLi+lMTqqTwLYWfLnyXygLt8Ao4CIiwNEMUxHZZDBTTed9c1utxKv
         UuNA==
X-Forwarded-Encrypted: i=1; AL+hErGXEasChfnlU+dNUegKPMRB1p6fVQibrjtHCpXeLCviS/quMP1u1H5wiF+rwcKW91K34HohFNeDqCVqFFM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuu5FyQwkyxO4oO2QCr07rRZ41SVeFL7pqBcFGVVE9126RZzsQ
	9rgzcQC/oUZDaMs4s31HaN5XKOQc8jpDJGUNUKirLV5w9d+VC4Mg6cPCGVUm0KePt/UZG0BAXW/
	332XcJ9jLxfPg9Z/JYKAcCc34ztnMY5Q=
X-Gm-Gg: AZFdTZfmx5/j0XvJDZfteKK6XIQNaVmNHcnDUawEaXNsL9V90k5eMStiZEN0enk8a8G
	SYwKYNGhGdSz9ftcBdLZVqhmMzGGbQg4zz9b5IeqYlXCoRs2oNvXOdSlQkFebIlsJZ8t2Nw8z2v
	cBEy3T9I7YgO0vnCwnDcK3YNLJFKEJMKpLxJegw9UabqxFfN/Qyzpj5MxgBOSVryTJ8gP5mMISD
	93Zov4D+x9W2xbsTbmxmWudvoN5LVXf40Nf7cmU9RyX8JqC23u7GdXRj1c2bJG/6dhAq7HEuFOe
	U1grFNZCJngO5OKRJiWzBcyYUWamRjBIVuKkTyCcDKVV/xCYEUsP8zngm4F3JFAwvXpk/E0BAMH
	fb2h6K90d/MSL6Lh4vbSx/A8o7IKp1IInXpCsq2MDxe+uI0q5QUF6XZxcA7wHrH7NZCt5rZl5
X-Received: by 2002:a05:6808:320c:b0:580:3763:b385 with SMTP id
 5614622812f47-581f2248550mr769529b6e.63.1797366443656; Tue, 15 Dec 2026
 12:27:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204111504.3362889-1-anup.patel@oss.qualcomm.com> <CAAhSdy2je4-1+9dyv3CtUjURFXxJbNDmBZAA9j+PkztGDmZ+nw@mail.gmail.com>
In-Reply-To: <CAAhSdy2je4-1+9dyv3CtUjURFXxJbNDmBZAA9j+PkztGDmZ+nw@mail.gmail.com>
From: Jassi Brar <jassisinghbrar@gmail.com>
Date: Tue, 15 Dec 2026 15:27:11 -0500
X-Gm-Features: Aa3M54qXqiR9U4HnGtvCM-wzCNmTrkQrLm2HcBvpEz51qsI3VpQExQGvgXsrYAw
Message-ID: <CABb+yY3z4EcZn8vf5aDNtoOUH-8xmNgg4dhFktDdxdGB99+2UA@mail.gmail.com>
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

On Tue, Dec 15, 2026 at 8:16=E2=80=AFAM Anup Patel <anup@brainfault.org> wr=
ote:
>
> Hi Jassi,
>
> On Fri, Dec 4, 2026 at 4:45=E2=80=AFPM Anup Patel <anup.patel@oss.qualcom=
m.com> wrote:
> >
> > This series primarily extends mailbox framework and SBI MPXY mailbox
> > driver to allow sending messages in-parallel from multiple CPUs. It
> > also serves as perparatory series for the upcoming RISC-V ACPI EINJ
> > support and RISC-V TEE support.
> >
> > These patches can also be found in the riscv_mpxy_imp_v3 branch at:
> > https://github.com/avpatel/linux.git
> >
> > Changes since v2:
> >  - Rebase on Linux-7.4-rc5
> >  - Added tx_len checks in sbi_mpxy_send_message_with_resp() and
> >    sbi_mpxy_send_message_without_resp() for PATCH1
> >  - Dropped last paragraph in Documentation/driver-api/mailbox.rst
> >    added by PATCH4 since it was citing a non-existent source file.
> >
> > Changes since v1:
> >  - Rebase on Linux-7.4-rc2
> >  - Replace PATCH2 to factor-out per-hart MPXY shared-memory acquisition
> >    with a new patch to Use irqsave to prevent interrupt when accessing
> >    MPXY shared memory
> >  - Adopt Jassi's implementation of mbox_send_message_sync() from:
> >    https://git.kernel.org/pub/scm/linux/kernel/git/jassibrar/mailbox.gi=
t/log/?h=3Djsb/rfc-synch-xfer
> >
> > Anup Patel (2):
> >   RISC-V: Move common MPXY helper routines to arch/riscv
> >   RISC-V: Prevent interrupt when accessing MPXY shared memory
> >
> > Jassi Brar (3):
> >   mailbox: add direct synchronous transmit API
> >   mailbox: document direct synchronous transmit
> >   mailbox: convert RISC-V SBI MPXY to direct transmit
> >
> >  Documentation/driver-api/mailbox.rst          | 346 ++++++++++++++-
> >  arch/riscv/include/asm/sbi.h                  |  86 +++-
> >  arch/riscv/kernel/Makefile                    |   2 +-
> >  arch/riscv/kernel/sbi_mpxy.c                  | 344 +++++++++++++++
> >  drivers/clk/clk-rpmi.c                        |   3 -
> >  drivers/irqchip/irq-riscv-rpmi-sysmsi.c       |   3 -
> >  drivers/mailbox/mailbox.c                     | 144 +++++-
> >  drivers/mailbox/riscv-sbi-mpxy-mbox.c         | 415 +++---------------
> >  .../pmdomain/riscv/riscv-rpmi-device-power.c  |   3 -
> >  include/linux/mailbox/riscv-rpmi-message.h    |  17 +-
> >  include/linux/mailbox_client.h                |   9 +-
> >  include/linux/mailbox_controller.h            |  38 ++
> >  12 files changed, 1006 insertions(+), 404 deletions(-)
> >  create mode 100644 arch/riscv/kernel/sbi_mpxy.c
> >
>
> Can this series be considered for Linux-7.5 ?
>
I will pick p3 and p4, while the p5 goes via risc-v.  ok?

Regards
Jassi
