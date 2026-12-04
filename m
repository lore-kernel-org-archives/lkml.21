Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796381918;
	b=ZKfIcJTE8JIuvdvroDoQ+lJ5OMt2LUPCvTkLU48DUhkYsVTWlU07eYtA+2O4eBAFx4t5
	 z6aDQQJirrbtkbIIsutRsQBeSQZtcfF3eR15zhzd+ks3/Bd+EOx5r7gD8D6iaTGBdvoft
	 FZ78i/id4eC3CxLGikucye7jnisDdTMtBFaFdLF6lp1PK0JFmhaYbWBvAsho9qqVK///W
	 dU0jMoHUbvLASF7UiOnBGy5E1XU76ZJ2ZHv6t0DVZhnLelWB8gsafnxYql0lXd0A6Hcpa
	 uoSQKH/WsXMknTRJwpXjKDib+Gn2FAPCQ04Ds8VW773lKNv/xEC/K0K+/wyIZeHgP1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tGd2auMMnTijwd6EOyF0fq7ozVMHBYfYptbh7pp0K1Y=;
	b=AERlcgFtJ6xjiVb1/Es1CdcsNlDf9Lljlvt6TD5uWwB9MxHbAZ/jfCT9jKevNIakgS6u
	 pn1p+ZWngnmfb6ONwPzdkvPsXuIwKw4txN3avQnop5YNOS52Xw92J6aPdsqM8OCxV9u0i
	 dWHeTfKBPbrPhWH/xXDZ1Zn5kSutuHynrb8p2GU6UOSrcRpwisSVtu/XmRuWr77HL8b8e
	 c1+vcY6WjsCNXQcrRNZvEZdWRzfc1rPxe0qj/0HdM3SIm7ZHTq6AE74Cfd5qQ5k319Dx4
	 1JxBU+FfEAA1f+2isa3Tflv59F65PaSxZrn7KQTqzK0qwEtpSWElC49IVHHCaEBX3Ew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b="l2FGAvA/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C119606A332
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:58:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C119606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=l2FGAvA/
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so730280f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 02:58:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796381917; cv=none;
        d=google.com; s=arc-20260327;
        b=UKqNX9m5GVRwv+1/RK+RhXeN9u0HW66Ya8A9Xu+rtZQm2MwX5DJ6tZ3lHdXV7wNzA/
         vMYYD9GLngEQjYjNSnsLwXL4J+XvYEaSDHLz9cbXScfpu0kTl2+9dQ5+zKXFCY9TnG3q
         LUSorabb6LGCCKkiwpNQtp3MwEmbUQ+ouLq4BFJa+v8oNpevS+37TrGEd/GUbh5KfGMT
         UVmronKyfJS3u5juqh7Pl4eTzxn+K6wvEDQK39ZaEtZib1+H1Rr7mW/t7i7Z4T/+yOZB
         BUwRdd5gWqUXWGykFq4EvpR5K8yjjZ4nL3M3aihWQD2Sh9myNP/WhcHj8DEu5as8nQrT
         HsAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tGd2auMMnTijwd6EOyF0fq7ozVMHBYfYptbh7pp0K1Y=;
        fh=HUp4GV0H8BgmZKKDlopX/3hztXKrnvA05Vamf/1+3c0=;
        b=XAGKb2V0731EGZulvoZhPLXpxMpx6DFfUb1PnqWfjZVlVKTXyL11qhtLR8L0Z+7Vb4
         bs1BbRSYfZFxp9d9Ke7v650eG3oNAqKxL55+jC/I3/HqzbZldpWbWekNOLBa25lC8sxZ
         asJI6+h725+4QCQnSt91CZhN9KpRZ2vUZMq5hfjT3ff6cwtdZg1l98k/6YzGHkc8cCNT
         eN4CoJki2Qn0NkJqGrroD17QIaTjMMlccI1buGMja9W1+BWGibOWV31RILNaQk7ipIbz
         yvJJlQGWSPXvWz6kamgBhLTn+cJYom89LkBOAIueWyuGVI+LhczhFjY4h07wLYAtaeVf
         ixwg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796381917; x=1796986717; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tGd2auMMnTijwd6EOyF0fq7ozVMHBYfYptbh7pp0K1Y=;
        b=l2FGAvA/7cyF7AKgb8sELebO9M7esrdZW8KfnZq3EjiyhEx+dWcKz501HaGonoA/ZE
         I8DZGdYRbXk08jsgsN4TJTGSQTJVMcD2QXvafKtec+qmAqUl6C02hMXi9ljUltZB5f33
         KPkAwU/iFztbsxslH22lodzkkTuWvwtvSfYTH2Rbj/YTHGq1lPw8dFvFrl8AO7/LWiul
         xiZAICt92KO6njKqDwU76QvUKzTN/hblAKCHrVclmHnJGF14Oi4oK55Mkw9PupuYcqKD
         9lg2ECyBSFWSF3M8hDWRef5HWjKYV4QRLKlib1KU2pBqcgiNiUwrqhjah1o1qfHZjXN3
         cB0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381917; x=1796986717;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tGd2auMMnTijwd6EOyF0fq7ozVMHBYfYptbh7pp0K1Y=;
        b=b4+dVAJU+gc7SJM09ZhXSZDU+8k8bg/dHWwAasFYiNDmd1JHdo/7mrJkHAyGWBEXSx
         WLyx3vcEkZctoD3oKCYmIqIMZgT3qbQUv7kPG7OZ1SxNg0b7GmiV4Dk7oaBHzSk6dyp7
         nJQ0zX0mAIE+lRU7r9XdsliwhbmkejZiPFK0luBJbXCh/6qZD3+gZbxWJh7yI0LfyiLC
         cgfQ+E71ytK7YDx9WZErthnoZbzW3la2FsNRyieqfF7OlpXgk77XCLl7ZV/XtLK9EFT2
         fvVVQdV4GBDpLqzH6pL6xZ0AQG7oN+HQkbPul01ou9F56mPMlcmoCunASQarSnqWh4uf
         8zlw==
X-Forwarded-Encrypted: i=1; AL+hErFzG+t08stn8gT57Bjq3UsmgkAOh1pn2Qj6AtoByA7khMwRabKw6cxy1dNmEbV2+xy8PxwfQ/4daHprTZ0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/r9/sCmvHrigvWAHnbPC1q3FWQ3GoGkrTupo3rdMJ+QA5rhfA2
	t3r/vqXBd/zXH45VQ6BpJ++vw8D9Iwu4hGBbx4Ep9ocogt0yG7aO6sTI33KZOo8xnboZgDf+xIf
	S8EcTmYYYDQ9wWI76CdT7qpO5Wg+T9hxPZGjjoH6qsw==
X-Gm-Gg: AZFdTZetZvoMHTeEoxzFX0WcK/hQGd8eAavUWOhxA+EK18Hzwcs00BNlwG6k/89q3Nd
	eu+dBMmnN9Re3IB/KO1cwt5swprhEU1uq3PZdAvQesxGgObo72sxvMEUF9xLUiXNxn0wNjlSKrr
	Ub01jZNJW0HrrUXYgudMNjQ5C87vBrUUJOPlfQxTnPtdRI57f5nqdLRBsfBwW1gNa1Ltfr6vj85
	FxAkrUIPFRNDTKdrZ6mA2k/ft1UCiPgxkENyl35UlnkNYjgoSvdFn6/XiNWpPaw3CFXQ1OEtRiO
	BuKDUKNQsPsu2BRLlUPrmf9xFhj2IXdMM0DSCanhQhOEyjckcr8WBafPC/golQOqPAAqciXjSZg
	PqAbE+q/VyvWsEB1LxheZZHheYZU73Nr7NbIXLnl0qBGQOHG1YLUMJHIzPKfGAMSDlzX2wRSOPY
	BSo8kKhphfoJ6XCNKYL86tjchOdLfMc8gkuRLdMXDLRRVYSIUMqRnHBlk=
X-Received: by 2002:a05:6000:2881:b0:48d:f99d:a0d3 with SMTP id
 ffacd0b85a97d-4d1eb8cd405mr2879285f8f.46.1796381916605; Fri, 04 Dec 2026
 02:58:36 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261116040049.1795610-1-anup.patel@oss.qualcomm.com>
 <20261116040049.1795610-5-anup.patel@oss.qualcomm.com> <CAFR3w357Qa1yk+Xdk4nFvaw-E9L53ieMyadanaZLqNivYPA2Kw@mail.gmail.com>
In-Reply-To: <CAFR3w357Qa1yk+Xdk4nFvaw-E9L53ieMyadanaZLqNivYPA2Kw@mail.gmail.com>
From: Anup Patel <anup@brainfault.org>
Date: Fri, 4 Dec 2026 16:28:24 +0530
X-Gm-Features: Aa3M54rz2asauvGF4yk304gGvsAFT14xqUtX2bUIVviVAiCA4ivJFQ_aVRqvRQ0
Message-ID: <CAAhSdy1n=ODNs8XFsBEu2kT7TmD4j-QF5X4ZG38adkGMzhawAA@mail.gmail.com>
Subject: Re: [PATCH v2 4/5] mailbox: document direct synchronous transmit
To: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
Cc: Anup Patel <anup.patel@oss.qualcomm.com>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Paul Walmsley <pjw@kernel.org>, Rahul Pathak <rahul@summations.net>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Jassi Brar <jassisinghbrar@gmail.com>, 
	Sunil V L <sunilvl@oss.qualcomm.com>, 
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>, Atish Patra <atish.patra@linux.dev>, 
	Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 9:23=E2=80=AFAM Rahul Pathak
<rahul.pathak@oss.qualcomm.com> wrote:
>
> >
> >
> > +     - Unchanged; it only reports channel ownership.
> > +
> > +Debugging aids provided by the framework are
> > +``lockdep_assert_not_held(&chan->lock)`` in both direct wrappers,
> > +``might_sleep()`` in the sleepable wrapper, txdone misuse warnings, an=
d
> > +registration-time capability validation.  ``CONFIG_DEBUG_ATOMIC_SLEEP`=
` and
> > +``CONFIG_PROVE_LOCKING`` catch controller bugs that the framework cann=
ot
> > +detect statically.
> > +
> > +The KUnit suite in ``drivers/mailbox/mailbox-sync-test.c`` exercises t=
he
>
> I applied this series but couldn't find this file, is this a typo?

Looks like ``drivers/mailbox/mailbox-sync-test.c`` is not yet upstreamed
so for now let me drop this last paragraph.

Regards,
Anup
