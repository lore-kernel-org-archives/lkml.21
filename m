Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671871;
	b=UCGHzYO6eQuWkLyTJwzS3k/ifJYIeaaA8PemQrtyBb+l41leSsjRKJt+XcObiiYXlBQy
	 rRLe2y3nvWfoDd/pyHleLpj1OI0kHle6+PHFY0/moJWGiEFBM8jULVnmT1SEf8yvb6ze0
	 dklEWXymJbw0GwYJUI3XwPVQdGs38y70UotlguOSgii27wYBA/zIUgVRrZuZxq9quugWG
	 LFySMabyi+LugQlJqVgMgdwDKMZ3ewcBxSoeBG4iLFcwY4eBxHY5rhXi+awhjUlzXV69r
	 L/8Fwmdq8hYdMV7iUf5VSZiMIm/wAFnp0wg3caA7DdsJwEOZdUeyMqwrzV23qNMbfqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
	b=EfphMf8E80ArTT3vGdXBec3BV2aaDS5cMlhItg+Hf9lmC2KLoRkHZZflIfqiIyPygYlU
	 jpvtg/q6/BVkbkfUJFrpy8CXcPQsqEVh1AAh5Avr5JR752KV9be+hxHGTQlV+OHRAMCse
	 6ETyoaQnzmLlxBXvovgB1IPf952ec3cekmQaUmuiAVY8t3m06KDYqiWbC5BzYdGrpe1Zd
	 oQXuvj4ScrGOmM2fE/o21Y9177mOpZA0ccwHHoKTYL8tUIixr1Ton6X+FJQlcivHPCNpV
	 7Ijs8tPCm2dr6yG9uYdSzvrKdRJLAwwgd2F/R+GUZkzqnrvQKOP+IV7lkx7DAZaNeMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ONomxHEW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFF21606A335
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:31:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFF21606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ONomxHEW
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55be673e029so42131cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 11:31:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671870; cv=none;
        d=google.com; s=arc-20260327;
        b=auaoIYP627qz5TXAvtgBljTaC2U8yedTC3jbC7tXYA+cTz1nCQ0U5lxA4kIinNmn4n
         mn36v2wE4HgOmOHwenvNWKyrDeTnPFS2frMOedyQdtpkabmLcTbu/66lvul2umpTVnUz
         DLBnbwcQwK2RkUMOam7/2hKlqJ7SsgTIeh+4SrqfPaKK+HuHezkcjv1reeYPRhncUoyY
         /eM4oSFANyel+E7c76jFUkMvV78z+Irux7vp8rCPkerF+6w+/TNw+Bcuf6QZpVYM8eS1
         fdft2zZzGH4qm3gYUIkmqiRfOI0thgmaZKVYWLzNGVGfEHerksZKpQC64pjyrVAaDz8H
         9GMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
        fh=aMBqwrF7pqII0VOifgj1bumiPNyB7HRmAkKJZS6m9OY=;
        b=bIwhpNXxIjBMQZtuZfUHaNiXSm//BNcy6ZOYAAl0trL9hb3D9GCr2mEknjWSwcK7Ng
         lZw4OYymiptFzg8p22qj/+56vxY4nByvJGjq1Uh6PxQHI04eezs+jaRtNfix3EdhnnVa
         CqpxeT6nr9Xzi9U4Ozo6bzHw/E+2/mECgiOlK5E5ZsINZhdPB1x5A/md10NP5zukKIrV
         KEaKicOhG0Kx5+kfIrT5uA28TUMAOdr1erUpVLysyaaZM4lSiPSnpu6qUGpvx2Xdwmn4
         PMxaMH08tiOHoBJVrtlkINP5b/2HDluDBvdZWfrQTHbvmAAEzPkIMqP8sOC5YGXiZrM2
         0BFQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671870; x=1797276670; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
        b=ONomxHEWgBbbP96n5WIbrwDVEY2pRmkoiupVrqvyALuQKL+AHTsuu/7HVJZK6Zvf1D
         ZBCCl2Mns/2ES9MYm0rCyXet+SeaIYLdq+Zdn/jlTK0bL2NYig2G5Lvobyj/9hG7uQcC
         XXL3/GrLYOF/45EJXzLYHOnugxKzNb7bPSENtBkTEHQt86xamBptRSB6ACRQ3Y2lDrDj
         HKRgVdAH9zYE8xWzjMf/FesJoJW4eiaLAzqm5gwHhKbxM56y3j5ZK5W9kAwxouBh8se2
         x4Z+DbmeKe4uTqkYLaJMO6BxiidtSw3MeVlrKWuW+JnoWG8nFfXU4TQom+ZHa+x9pzd6
         09yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671870; x=1797276670;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
        b=1yT+qQHZZ3jN3N/kOn25fZvYQooLTVJMvq71FTjvssnQbqCNynPUYQPVEEEiqUTYVH
         oav2sVdptFh8uOuVdsY9UYes9gEVag4XF0jQzoL6J/YM9sktj8BvzDuHyoZmp3BaCcqX
         50QxJ2uRTQkegbWm492FqEyTLcOFN+KsenbRa9bgi3HxQTNN+rifAFgpbF5jlVpeVzEz
         3vu0TL8BOSdqykQvP4sRAYy9Ojd2OaBARPMKCVU5gCG/WoLiuclQkq59LI6sVqiML9Ne
         KQCymYDVUUs9Z5URZQxSUdT75aAF4u4KITXDh13fQ3EBG5VEE+udFtUOBOpYeoWsicjq
         MFQA==
X-Gm-Message-State: APuU4Z8CMeEs4QLUYhCeWJzKjOCwdtLXYTJZhkFmOLuz7H7rQuKCVI5V
	hSHsR1SJsKsnSQA7Cn+tIN4ZgelP5dY0Kv87y0DNNnfIuJQ2Ojdk1rfY2viTNl0YUyNaQC+bRKW
	3tqapdERCORZ8Gd+UTD4piD6UUP2zpEqd+eqcyDyx
X-Gm-Gg: AZFdTZfq7WhXO4hpR3yZw49enYZsEDkIiaoUePwG4k0wnZInDtiiJnpBh+s9qylfDQP
	TT0rlDPb1npYn6iMUOVgFG3hdZgkkJoV4Odrpnq3fXSDJNlylWIvpBiVBVXYMbXcgJed+so2GAe
	wL8ImZHWQBfswpv6u5rN60IwHOk/Q2nWvNunmgE5rsMP+AQTARukoF2irEYAOrRy3iLoDaMTPPr
	hDCd3uFbJpThhKANeZxi64bS8pVYEu3FHNb4w3S6C1yM/iVRq8AU+Ry2MjTHJKg7LmPBs6bDaDU
	ndyIgMZgZTiud2BIEO4CFVUIcmsdH/JIlVVPDZRcwwqdO4Yix38z9NAY5UpkAm3BCrbKbYxTL4v
	FPlw6vy/zkhGhjTDZM+nKyF6LZc2Hkgd+W1UmMO2jCt27AAF6ESRurNfGdlNgjHXE9js=
X-Received: by 2002:a05:622a:228a:b0:55e:36e8:b804 with SMTP id
 d75a77b69052e-55e684967e3mr972951cf.21.1796671869369; Mon, 07 Dec 2026
 11:31:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261125061523.1540234-13-irogers@google.com>
 <a07554af-f6df-4a7f-a656-d01b8bc6ab6a@linux.ibm.com>
In-Reply-To: <a07554af-f6df-4a7f-a656-d01b8bc6ab6a@linux.ibm.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:30:56 -0800
X-Gm-Features: Aa3M54oiid4ObWsFgWQoeJVMnFdShuU3NwdSZHiJrJXvzTFxbw2Re707CP1dkAo
Message-ID: <CAP-5=fX7JTcMOo2pxVzdzQvj9SDoRdmnCkn1=8QO4GLCGL0R-w@mail.gmail.com>
Subject: Re: [RFC PATCH v2 12/30] x86/unwind: Add Minimal DWARF CFI kernel unwinder
To: Jens Remus <jremus@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	peterz@infradead.org, mingo@redhat.com, tglx@kernel.org, bp@alien8.de, 
	dave.hansen@linux.intel.com, x86@kernel.org, catalin.marinas@arm.com, 
	will@kernel.org, mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, acme@kernel.org, namhyung@kernel.org, 
	linux-perf-users@vger.kernel.org, mhiramat@kernel.org, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org, 
	nathan@kernel.org, llvm@lists.linux.dev, nsc@kernel.org, 
	linux-kbuild@vger.kernel.org, ojeda@kernel.org, 
	rust-for-linux@vger.kernel.org, ardb@kernel.org, linux-efi@vger.kernel.org, 
	maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, indu.bhagat@oracle.com, wnliu@google.com, 
	dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"

On Fri, Nov 27, 2026 at 7:43 AM Jens Remus <jremus@linux.ibm.com> wrote:
>
> > +   if (row.ra_rule == DWARF_CFI_RULE_UNDEFINED)
> > +           goto the_end;
> > +
> > +   if (row.ra_rule != DWARF_CFI_RULE_OFFSET)
> > +           goto err;
>
> Good: For RA rule only OFFSET is supported.  SP and FP rules may need
> checking (see below).
> ...
> > +   if (row.fp_rule == DWARF_CFI_RULE_OFFSET) {
> > +           if (!deref_stack_reg(state, cfa + row.fp_off, &state->bp))
> > +                   goto err;
> > +   } else if (row.fp_rule == DWARF_CFI_RULE_FP_OFFSET) {
> > +           if (!deref_stack_reg(state, state->bp + row.fp_off, &state->bp))
> > +                   goto err;
> > +   }
>
> IIUC any other FP rule falls through and is implicitly handled as SAME.
> Furthermore row.sp_rule is not checked anywhere, so that any SP rule is
> explicitly handled as SP = CFA.  The implementations for the other archs
> are similar.  Maybe I am missing something.

Good catch -- you're right, implicitly falling through on unhandled
sp_rule / fp_rule values (especially once VAL_OFFSET and REGISTER are
supported) would silently mis-unwind instead of returning an error.

Following Peter's feedback on x86-64 kernel CFI unwinding, the kernel
unwinder patches are deferred from RFC v3 (keeping v3 focused on
user-space unwind_user). In the user-space unwinder
(kernel/unwind/user.c and user_cfi.c), all CFA, SP, FP, and RA rules are
now handled via explicit switch statements with default error returns
and a clear comment for DWARF_CFI_RULE_UNDEFINED terminating the walk.

Thanks,
Ian
