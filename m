Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797399898;
	b=de75E3Oea5kbvVR8oFa5CYpoJiQkLESzCNlGjq+T2eQ0TZGl02rkKH9pir3BBzmhrGCH
	 Nc28vkDBQiXRKWLytC1mbXOS1rmAwq9zn+gu9pz2HPZvWiWMXx6Wyz1zQV4X4EfoZT3Gw
	 Mf0nkYhXyPmWH78yB3sf494GoO+fw+NR4NMRQtmD6auGrq0Nlib7bJcIwTfYcDuZ7mBZb
	 hfTRpbePigdX7oXgLN+BsKZROijjP6OtazuJYHi8TiLNXh4BN0rbpfnN0blA+RpFn52v2
	 BdEPKNZhiofhBa6CCsflELy9sQyb2JNK4EFPHW6FQHnLvLCPU25QSkI1F5rxkPTvCuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hv2zu9VZXIvL0aYVB0WjAMYSpR2U6VNgdI1zjrssTPU=;
	b=bJo6B3GBc600oajTlaY6Fpc2jUlGYHhzxBSSAv4wTJW62CQvq0pWF8K3Jb/YOO8ETe/W
	 fVuP4KM7kI0X0Xi+usN09OrisNT/NIporZksl9CVM9rpVnEd0KupsyGfvi+EvPhFAjo/W
	 9zqPncsmeAHY1JCxAYYkr5ZQwG3XRVkAvBRHPwfvWR3RRf9ABEVHHkJch2pB1j9YnoSj8
	 F9CNqqyZCXBjfBcrJth06Unua00QXTHjpwT/lQ+1r/VnsE/lOYbu//PK5vBcyEdZkpMAo
	 ddDZQk7uo+WSZZWUC9Rk3rLA2tFQumxua8kw7u2ZDXlJSARE9tFIpHjDZMEAJGhvJbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=nnIfQWhs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EE48606A32D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:44:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EE48606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=nnIfQWhs
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so9515965e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:44:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797399897; cv=none;
        d=google.com; s=arc-20260327;
        b=jircW+A/y68FLYkg6UoTl+HhBMSVms14WZnBAo764zFQoOfQKNq/gsRFmIvaxTtNlG
         alAuTmuBxY/fQEFg1xd8o74EXC5RyIJB4rs8GfcR2IEiMEnOUEmuCTfOVsli9ecnXExa
         P+dQoNwIN6fEtgx9Sq8h+HxSe/P8ilLnJZcilkwShT4VeRsrrJPpYNDbjZ3zETWNe4Nc
         whTIr9mrzIdWpfdwF9V3igFrfmpM/xG0cZkmWn0TCefCkbhqiXtY93PgBb3/SCQzdGOP
         D9SyS/byQcJAEj4G67jtUPjA/YZNfTZLDFVNwRM1LATOpjBvo0rswdzQSLhg2uP8XsYp
         Vl1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hv2zu9VZXIvL0aYVB0WjAMYSpR2U6VNgdI1zjrssTPU=;
        fh=vFCsTr+1MVcLRPzcCK7QSnB1SUI3pnUWQQG9NtnxuDY=;
        b=nkWcNaf61F3DWxLs3XcCCD5TKJ2gcQeCuOJCbRtfj8SSnKV8CKDGgg8+bU55WDKnQs
         6DsMpVJ5Ay3ERN0eSgyakz3v+xcQs00oYa2H4aMmepTQe2DUu6hup5WVvo+2jgUh4n1K
         /lvnAY2XAdI5ab3IrqlQA9WRj6z9Mf5WsihphY5dir45YMZ1u4yaM93m4lxRJpIXll1N
         hGlfEXYAzpxF7ecONFkFfhUrGvj4C7fA9301ndB0Q5TKkb7Z6gKd4zOsyfbZkoQ1bX6I
         e6kvq6VJjsrzOM1WaLHC1OjQ604KBEv9xLjJvO4oRhT8iyuZT6D6TIk6AATu55mI9jnp
         TvSA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797399897; x=1798004697; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hv2zu9VZXIvL0aYVB0WjAMYSpR2U6VNgdI1zjrssTPU=;
        b=nnIfQWhse6KDPwdQtYaAIzJup3srN3OHNij7iNTEQccOyHsDLLDJb7TDITm8OdJnCR
         HtUILS/CAxwvhqn2wXhzGQ8YWNZgIySJX1fkJV3ag1IHRlS+47+5U9bwZt2x4k80pUoN
         qe/8cv+xNtuowNaCYrQj+O7TO0xSlMpmRW8kwu+LFpmT8iZJ7+G0YmiI7cTSkdVNk8q1
         HjzbjqZY/QADDvtE4UBwPltyV3L9Nax/AhWVjuRnNQLgIO69YtYAefd4P8ua1EJV/tTG
         MnDWae1cS9bisCfW1ErOkESUHhedJjhjN5G/vmnCrCmUz2tRjIDe9tbetE13XyLcu8J2
         dsEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399897; x=1798004697;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hv2zu9VZXIvL0aYVB0WjAMYSpR2U6VNgdI1zjrssTPU=;
        b=WQx27Iv+PIA34JXxkoMxKirFALvIl04PV/+XxjJGwipruEp9r8ctQeAePlEI1atsA9
         DMBHs8Zm3wQZyPFPbccuqxjzlSduu/5rv6cyYXFDu8MVyUpQfmm4MOA9ppYXShZBG7nw
         bUk3A6NdLXbWK4s8wZ9176GuZ75KZGYk1RSyhKFfKzY9q/p29n4quyr81/xvDk6acIzR
         uYj1FQIPbJZYxVCGlNni5sw6lUM/fiGoFPIIPGhyrgZWhMZh5DMKLHo8cmF1qgSMGAD4
         JxJBrEg86aUfLFlHTIaom8arrVMY/t+gOwC1baNJi62QzCu4T9vlYReg92gHDrIeSErB
         /YAQ==
X-Forwarded-Encrypted: i=1; AL+hErE+QGIVTT1YXg6JD+SM35arjq2bLBx0f3XVql8OO5ZQ829W7WIHMkPH6HzZfbayPFOx9Y/X79ZgHjQ7aUw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmNhQzodVhPMvNRHZzDGqpWkD+hEb1l7vYwDpjBQ52toKaWeNf
	ZdGJ6xi9kQlZSVsWxlOus3IazSGzAWZ25dz9r5grWU1MywQd4opC6m+Hj3KB7e2qcTAMXal+w3l
	TkouBcba2xI+wbTSNMSQea5CZ9O3T6BUVvLijWIySyQ==
X-Gm-Gg: AZFdTZd22VzvueVi1XVOil3rCvUl2trqEkohBI0Oizb5TZN5LqJPR0cUcqwW2U98WFJ
	oTpEMSFGZNX720yhrQLc7hv4kxjdGg/+c1kvPdVwULLyaUE/GqB070tlqKNayp5BcJMnVTuIgzg
	Nes60Kba7Ig8y+qQ4ImMVf+92CZrKhFPbgsgHvAPz8Ss2euLFxtanvTMHWsEa3b+0/zKLcMyWrb
	nrSyWPFd0ERJJdzbRqupJVl3GTz4eDtfOKgKqJnco+WF/PogBw1LIHYlcXU0oL88hdse0sDZrsE
	d/p04QfKJ6jTcmDn2XMb0sqPzv5kYIXrz/H088HUM9GFn/oJQVkHSALNUTpxoEiNbW8a8dz5h/f
	h1TW87AI0WMrTvDHv4/upsI688erjSYb7h59Zy01Z7zDn1o5p7ueWBQfFvkcdS6vXgdb018R3XP
	hxYPqZdLIE0S81LOqpaUZNfOdu8hE1ACHqIyLFEy/tcccwQEK2+k/itTqHCo+8hTjdzFIgxmk3m
	AFR
X-Received: by 2002:a05:600c:3496:b0:4bc:1347:f92d with SMTP id
 5b1f17b1804b1-4bd92d0cb95mr24018955e9.8.1797399896605; Tue, 15 Dec 2026
 21:44:56 -0800 (PST)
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
 <CAAhSdy2je4-1+9dyv3CtUjURFXxJbNDmBZAA9j+PkztGDmZ+nw@mail.gmail.com> <CABb+yY3z4EcZn8vf5aDNtoOUH-8xmNgg4dhFktDdxdGB99+2UA@mail.gmail.com>
In-Reply-To: <CABb+yY3z4EcZn8vf5aDNtoOUH-8xmNgg4dhFktDdxdGB99+2UA@mail.gmail.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 16 Dec 2026 11:14:45 +0530
X-Gm-Features: Aa3M54pEqR_TpYlNenSmnrexVzgjQ4HU0XFBEG0reGhbdk303HT_Doe8VoGKbhc
Message-ID: <CAAhSdy0-KB=YigZtZE-sQpiOr5RDeVa7PeeF4W2E=MToxke2vw@mail.gmail.com>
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

On Wed, Dec 16, 2026 at 1:57=E2=80=AFAM Jassi Brar <jassisinghbrar@gmail.co=
m> wrote:
>
> On Tue, Dec 15, 2026 at 8:16=E2=80=AFAM Anup Patel <anup@brainfault.org> =
wrote:
> >
> > Hi Jassi,
> >
> > On Fri, Dec 4, 2026 at 4:45=E2=80=AFPM Anup Patel <anup.patel@oss.qualc=
omm.com> wrote:
> > >
> > > This series primarily extends mailbox framework and SBI MPXY mailbox
> > > driver to allow sending messages in-parallel from multiple CPUs. It
> > > also serves as perparatory series for the upcoming RISC-V ACPI EINJ
> > > support and RISC-V TEE support.
> > >
> > > These patches can also be found in the riscv_mpxy_imp_v3 branch at:
> > > https://github.com/avpatel/linux.git
> > >
> > > Changes since v2:
> > >  - Rebase on Linux-7.4-rc5
> > >  - Added tx_len checks in sbi_mpxy_send_message_with_resp() and
> > >    sbi_mpxy_send_message_without_resp() for PATCH1
> > >  - Dropped last paragraph in Documentation/driver-api/mailbox.rst
> > >    added by PATCH4 since it was citing a non-existent source file.
> > >
> > > Changes since v1:
> > >  - Rebase on Linux-7.4-rc2
> > >  - Replace PATCH2 to factor-out per-hart MPXY shared-memory acquisiti=
on
> > >    with a new patch to Use irqsave to prevent interrupt when accessin=
g
> > >    MPXY shared memory
> > >  - Adopt Jassi's implementation of mbox_send_message_sync() from:
> > >    https://git.kernel.org/pub/scm/linux/kernel/git/jassibrar/mailbox.=
git/log/?h=3Djsb/rfc-synch-xfer
> > >
> > > Anup Patel (2):
> > >   RISC-V: Move common MPXY helper routines to arch/riscv
> > >   RISC-V: Prevent interrupt when accessing MPXY shared memory
> > >
> > > Jassi Brar (3):
> > >   mailbox: add direct synchronous transmit API
> > >   mailbox: document direct synchronous transmit
> > >   mailbox: convert RISC-V SBI MPXY to direct transmit
> > >
> > >  Documentation/driver-api/mailbox.rst          | 346 ++++++++++++++-
> > >  arch/riscv/include/asm/sbi.h                  |  86 +++-
> > >  arch/riscv/kernel/Makefile                    |   2 +-
> > >  arch/riscv/kernel/sbi_mpxy.c                  | 344 +++++++++++++++
> > >  drivers/clk/clk-rpmi.c                        |   3 -
> > >  drivers/irqchip/irq-riscv-rpmi-sysmsi.c       |   3 -
> > >  drivers/mailbox/mailbox.c                     | 144 +++++-
> > >  drivers/mailbox/riscv-sbi-mpxy-mbox.c         | 415 +++-------------=
--
> > >  .../pmdomain/riscv/riscv-rpmi-device-power.c  |   3 -
> > >  include/linux/mailbox/riscv-rpmi-message.h    |  17 +-
> > >  include/linux/mailbox_client.h                |   9 +-
> > >  include/linux/mailbox_controller.h            |  38 ++
> > >  12 files changed, 1006 insertions(+), 404 deletions(-)
> > >  create mode 100644 arch/riscv/kernel/sbi_mpxy.c
> > >
> >
> > Can this series be considered for Linux-7.5 ?
> >
> I will pick p3 and p4, while the p5 goes via risc-v.  ok?
>

I think you can pick p3, p4, and p5 since all three are in
mailbox controller and mailbox client space. The p1 and p2
have a good amount of changes in arch/riscv space so I will
sync-up with Paul.

Separately, I did test p3, p4 and p5 independently (without
p1 and p2 applied) which worked fine for me.

Regards,
Anup
