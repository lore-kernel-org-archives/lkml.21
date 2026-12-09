Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833971;
	b=KckmOeg6qsB2PPGP6o27jOAv2/iD1OkOyfA1Jtoo/kVoRVsy9LWhFFOINkqf18S/WcP5
	 gBYvu9j2qqpcO5vtiOKZ/X385sK2KSu02msAX10BJU73RUIa2IHA99wnqgY8+KZkrQ7La
	 h7bnZOcBU2slTqOML+ZTSLtbIUIGV90Ik7XRgtpcjQwuMIRCkTL57HtpK52FRbQr8tqnF
	 wGuRIKkUevTag9ExXtfcZySi2CZ3KElp4Wtlw3AryxWR9gRGjBgwSWu0UnshbmP62S1oa
	 ugn4t5HH/MccTf5BR7l8WnEaaAbpJT5Z+scukhu+v1erimrTEVC/5dCdbCJs6IrYQPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833971;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CqgUnrmC90GNqOsKF/jjcWxdBdPQofUX69LchMAMGI0=;
	b=B1qaAdhZa6cKVwWmVs4lisLQYup7GYF9xn9L8pRiT5LkpBhkG2xRXJP32/qmKmPOxyJO
	 7bXR8s+DUwR5NG3MF4S1ES6YBVgDpuO/G1DSyABcU2/5jnplWIz4+gkwPM4aP/UjY6z78
	 rlvqCxORmZghCfovwZJTnBLxETa2aOx2F3J4PR1v2a/O1KQG3cevMFdNhpZQ7kEYHcc/0
	 8euQ6QIH9T88G8+6nq/yOSdLzfSLpLXqAlcDejrNACnuYRrYbS46Of5UkeRJdvHfxNQCK
	 TAI6gFjWlT6cRdO9YlHRkoZn2GeLPJjjN1p0Y9YR+5j891DsqeMPzDZvP0RxTEXxFxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hxgz1hbx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C3A9606A334
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:32:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hxgz1hbx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECA041F00A12
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:32:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796833971;
	bh=CqgUnrmC90GNqOsKF/jjcWxdBdPQofUX69LchMAMGI0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=hxgz1hbxim5hR1O2peTcmcspu5YGs+KMisum1UAtQ7wooBb3PDYmfC6IBno1FPG0Y
	 7fPO2+hLzaT6rmDoad3OxaFrVEhOZTQJyziP+4+uKzvLtJRv7PVR/rOOKJWk37dOuD
	 TA/eNDJaEfVSqczcqZ2gH4T7iOCiaPgqk67K8QCgoAqXqxzNyURlNldAtC6bLjjo64
	 mQVjShJzmY+0PYwMsR4jepMe1gxPVovTRlRxt9luEL6Dj7YknT80UQ81malzOy6m30
	 Nq/X88jgNca3ngw25Avm0QOKUrHyskSIMgsNhZjWENtQwAWSKLiYC0WCB56FbFrOhM
	 dXmRmZ8Ni7pzQ==
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so183474766b.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:32:50 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEwRWIktiOhum2Gpg/t7aKRkhm9vWI3KvhS5UkJLTUch89lvP+99ennN/9fsM0U7wC+mGId0hLUK4OFdxo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTmIQRH8fe5X2TlbAhFInRmGy2V286m9MHB/6xs0IiZFyJcLpT
	9qe+Wp3409a6DqFpCCu750lrgKc63Jse6mfRFaj2ny2xB5p0JmtyLNePpAU9KsTGGSNqIZF3Fge
	rc0IdVieS4/holLuRGzk5WJvp3M4NEA==
X-Received: by 2002:a17:906:38c7:b0:c4d:906:e979 with SMTP id
 a640c23a62f3a-c5595994c4emr191904266b.3.1796833969391; Wed, 09 Dec 2026
 08:32:49 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261105212412.591931-1-elder@riscstar.com> <20261105212412.591931-2-elder@riscstar.com>
 <179665171109.82809.12982423677725704055.b4-reply@b4> <b41ae534-a4d7-4b49-90ce-19a5f23f697f@riscstar.com>
 <CAL_JsqKXYDCDQpYu-uimOHpXhdprwW80fEQrU4gUjeS+tnMDpA@mail.gmail.com>
 <axeNsj2UpTgSCjji@debian> <CAL_JsqJ8ZgZ3+S__TB1602s-VvEDjSbZfYhyiZCOYs_dSSNAMg@mail.gmail.com>
 <73a5a2e7-d772-4401-a2cf-479d8624c6b8@riscstar.com>
In-Reply-To: <73a5a2e7-d772-4401-a2cf-479d8624c6b8@riscstar.com>
From: Rob Herring <robh@kernel.org>
Date: Wed, 9 Dec 2026 10:32:37 -0600
X-Gmail-Original-Message-ID: <CAL_Jsq+xz6oywHrGe9evnh66ggCSuoGtRGfUZ7QL=3P2Px3CrA@mail.gmail.com>
X-Gm-Features: Aa3M54oUGPaMLOIATAgKJnxMJ8jwmJaJlCgtQZWu-ylmm_MNxdDR002EZwJnQGo
Message-ID: <CAL_Jsq+xz6oywHrGe9evnh66ggCSuoGtRGfUZ7QL=3P2Px3CrA@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] PCI: of: introduce of_pci_build_prop_ranges()
To: Alex Elder <elder@riscstar.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>, bhelgaas@google.com, krzk+dt@kernel.org, 
	conor+dt@kernel.org, daniel@riscstar.com, mohd.anwar@oss.qualcomm.com, 
	lorenzo.bianconi@oss.qualcomm.com, linux-pci@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Andrea della Porta <andrea.porta@suse.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 10:06=E2=80=AFAM Alex Elder <elder@riscstar.com> wro=
te:
>
> On 12/8/26 9:40 AM, Rob Herring wrote:
> > On Mon, Dec 7, 2026 at 11:04=E2=80=AFPM Manivannan Sadhasivam <mani@ker=
nel.org> wrote:
> >>
> >> On Mon, Dec 07, 2026 at 04:19:04PM -0600, Rob Herring wrote:
> >>> On Mon, Dec 7, 2026 at 2:57=E2=80=AFPM Alex Elder <elder@riscstar.com=
> wrote:
> >>>>
> >>>> On 12/7/26 7:55 AM, Manivannan Sadhasivam wrote:
> >>>>> On 2026-11-05 15:24 -0600, Alex Elder wrote:
> >>>>>> Move the bulk of what happens inside of_pci_prop_ranges() into
> >>>>>> a helper function that builds up the value to be passed to
> >>>>>> of_changeset_add_prop_u32_array().
> >>>>>>
>
> . . .
>
> >>>>> The encoding of the 'ranges' property for an Endpoint node is not p=
roperly
> >>>>> documented anywhere. Even in the pci-ep-bus.yaml binding, only the =
constraints
> >>>>> of the property is documented, but not the actual encoding. So the =
driver is the
> >>>>> only place where this property gets a proper definition, which is w=
rong. This is
> >>>>> present even before this series, but since this series touches the =
same code and
> >>>>> tries to extend it, it is the high time the property gets a proper
> >>>>> documentation.
> >>>>
> >>>> I agree with you.  The 3-cell "BAR addresses" are clearly different
> >>>> from 3-cell PCI addresses, and I think it might have been helpful
> >>>> to have had that better documented before I began.
> >>>>
> >>>> So I will take a shot at documenting this address type (and
> >>>> the use of a PCI function's BAR number in its first cell) in
> >>>> "pci-ep-bus.yaml".
> >>>>
> >>>> Is there anywhere else you think it should go?  I haven't really
> >>>> reviewed this code for a month or so, but if it seems like the
> >>>> code is lacking a good description of the format I'll try to
> >>>> improve that as well.
> >>>>
> >>>>> Please update the 'ranges' property definition in pci-ep-bus.yaml t=
o properly
> >>>>> define the encoding. Especially, how cell 0 should be defined and c=
ells 1/2
> >>>>> should be zero.
> >>>>
> >>>> I'm not sure the last two of three cells is required to be 0x0.
> >>>> It makes sense to do that, but it seems to me *someone* might
> >>>> have a reason to use a different BAR-relative offset.
> >>>>
> >>>> (Maybe I'm missing something though--please correct me if that's
> >>>> wrong.)
> >>>
> >>> I suppose we could also have more than 1 region defined within 1 BAR.
> >>> I would tend to define that it is 0s though and we can relax it if
> >>> someone needs that.
> >>>
> >>> But wait! We do document that the cells are 0 already:
> >>>
> >>>    ranges:
> >>>      minItems: 1
> >>>      maxItems: 6
> >>>      items:
> >>>        maxItems: 8
> >>>        additionalItems: true
> >>>        items:
> >>>          - maximum: 5  # The BAR number
> >>>          - const: 0
> >>>          - const: 0
> >>>
> >>> The schema defines the encoding constraints which is better than any
> >>> freeform text. So what is the ask here?
>
> Quick summary:
> - I think Mani is right, there is room for improvement in how
>    pci-ep-bus and devicetree "BAR addresses" are described
> - But for now I'd like to deal with that in a future patch

Agreed.

> What "pci-ep-bus.yaml" documents is properties within
> a PCI *endpoint* node that are added to support a
> pci-ep-bus sub-node.  Despite the YAML code describing
> the constraints (and a comment that says "The BAR number"),
> a sentence in the description that mentions that the
> first cell in one of these addresses is a BAR number
> might help.  Just giving this type of address a proper
> name would make it easier to talk about them.
>
>
> There are two ranges properties that matter, and maybe
> that could be explained better too (somehow--but I'm
> not sure where).
>
> The first ranges property is in the PCI function node
> itself.  That needs to be updated dynamically (which is
> what this series does).  Once it's dynamically updated,
> it will contain one ranges value for each of the PCI
> endpoint's BARs.
>
> In the TC9564 case:
>
>      #address-cells =3D <3>;
>      #size-cells =3D <2>;
>      ranges =3D <0x0 0x0 0x0  0x83050000 0x0 0x0      0x0 0x4000>,
>               <0x2 0x0 0x0  0x83050000 0x0 0x4000   0x0 0x80000>,
>               <0x4 0x0 0x0  0x83050000 0x0 0x84000  0x0 0x200000>;
>
> In each ranges value, the first cell of the initial 3-cell
> group is the BAR number, as defined in "pci-ep-bus.yaml".
> (I agree the address portion is fine being 0x0.  I see no
> reason to define multiple ranges for a single BAR.)
>
>
> The second ranges property is within the pci-ep-bus sub-node.
> It works together with the PCI function's ranges property to
> define the pci-ep-bus address space.  It might not be strictly
> necessary, but an example could demonstrate how the two work
> together.
>
> A single pci-ep-bus can represent just one BAR.  But it can
> also represent more than one, and in that case the BAR spaces
> should be mapped into distinct local bus ranges.  I *think*
> the ranges property defined within a pci-ep-bus node that
> supports all three PCI function BARs on the TC9564 might
> look something like this:
>
>      #address-cells =3D <1>;
>      #size-cells =3D <1>;
>      ranges =3D <0x0      0x0 0x0 0x0  0x4000>,
>               <0x4000   0x2 0x0 0x0  0x80000>,
>               <0x84000  0x4 0x0 0x0  0x200000>;
>
> That is, each BAR's space gets mapped to a distinct region
> within the pci-ep-bus (child) address range.
>
>
> The easiest thing to do right now is to just ignore Mani's
> suggestion.  In the interest of getting this series accepted,
> that's what I'd like to do.
>
> I can be responsible for updating "pci-ep-bus.yaml", or
> (possibly better) creating a different document somewhere
> to help explain how this stuff works.  This would include
> mentioning the dynamic PCI endpoint ranges property, as
> well as providing an example of how the pieces fit together.
>
>                                         -Alex
>
> PS  As an aside, I think the @[0-5] should be dropped
>      in the pci-ep-bus node name for a bus that supports
>      multiple BARs.)

You will find that that gives warnings. If you have 'reg' or non-bool
'ranges', you must have unit-address. When there are multiple entries,
it should match the 1st one.

Rob
