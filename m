Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004605;
	b=p0tXfM//khAte3IfP92sKS+bB04XI9Zrw26jwtMEUNSYwYZLU5fxTEjc5Io7Q8JhYoXV
	 3rm5gGdFsuV1UNDFet1RBigxtlUDIrPB4djpXm3KjkMQJ5VkB9w4pMIjgaRpTRVd4Sfxw
	 67NDVRWvC5mahaujg1cKb9+/ZFEUjNHxTUwudK1ujencEMafpyxDQDnius4kTF/t8XmMK
	 JWfB21GSHIBXZ5FjIdapaWD3FOaEDmUfFS1b9/AiVdM+ubrA3OOdxHRgBe9tKpa5ntEF2
	 xmPVI07DDbI3LduXZhNXbGrq6yUxK5amJyKq9RCs8fxGu/+qARco7qEgkZa1yUj8qQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004605;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cxYmCflGxsO8BIJxup0uL0Lo8LD+xpoukhnM0ZRY5uo=;
	b=ZRP3tlDjChv9P/yXkgIvX/6EhGfWZtZI6/K6RSWPRXh9f+0ParlvJRt+0xI97E+QY7yX
	 vSN/3oY1L/QYDO7mUHeuWgsNoYWBDhyOmESHiN0za4JNndT6S+Bv6ZWm4iB85Il1iEtS4
	 6n6erBDD5O7CKoSj1H8Qf4QIJY5VupE96fTfbe/CVcvNillhVCZhpZ2jZ0evkS6NVdSQB
	 RvabzwauFLOXzzdNnQm/EZOyYCXLpwExhBiWAq8XF211PKo2j4g4FdphiFlLfwFjA3OJR
	 7SoTToFmgedviBUjA0rfo9yz+GWf9qv2O6IrYpQPCF/SeQkDAURkhdll5y0ZMtPvUNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=appCU3Z0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCCF2606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:56:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=appCU3Z0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 935A31F0156A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:56:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797004605;
	bh=cxYmCflGxsO8BIJxup0uL0Lo8LD+xpoukhnM0ZRY5uo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=appCU3Z0lCPrbzGHIllCzIAW1r5+ayd4f/nydtkEuElaYZGh/GH5SYHRHaPA6vzw+
	 U1gWYhqCCQJ3f1snstMLQVlc9I/JLc1a7wTqc+Lst6lfanKSWaAk20b2Mb/O/I/v3r
	 sKCTdw8V7vZREx9JZu+V/YZhoAALKG33roQPsIGaDYJoStIHen8zN5ssGnvgt0LdL7
	 PSLrulQSSO4a0TnwKw/VPajCe1McKGOYZaoarhtX5Q/8UGkD2k1ciI/5oyX+c7QVL1
	 DhaXFAq3HdsulpbmFSd6bubM1v1IwQ5S8zkuWAj317QHPlcvlyXmrUUSwlK1fDBKRr
	 LBDU2GqDN5BpA==
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c559e9bf774so158161166b.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:56:45 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGO9aaedLSuKbcrsxVlpYtWL/Z4MAmOFe4KGtb7n6BdzoO2pVZQOt4KejOCGjBGrId78mosHJetLJmMMXo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDvHZ7wrTFwot6nSEoGgZJfentdl+o1tuDDdyNcERjRIvURoqO
	n4qJ9RUfV0S+sph94aVMXYLC56vc4M7d8rQY0wQ1QIaAzqPFwUFysOPSO/WqUYmgOvWo/RDSWid
	zF4iGo/J9PiWMEg0jWPI4fVdcADRupQ==
X-Received: by 2002:a17:906:4785:b0:c51:268c:a129 with SMTP id
 a640c23a62f3a-c55d114d551mr220449966b.25.1797004604161; Fri, 11 Dec 2026
 07:56:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-of-address-size-cells-0-v1-1-286b5257db40@etk-conseil.fr>
In-Reply-To: <20261210-of-address-size-cells-0-v1-1-286b5257db40@etk-conseil.fr>
From: Rob Herring <robh@kernel.org>
Date: Fri, 11 Dec 2026 09:56:32 -0600
X-Gmail-Original-Message-ID: <CAL_JsqLQ8ADoU9ho9jwBS6EA82H3SQu=Ey5Mhrv4Ku=zMWvpkQ@mail.gmail.com>
X-Gm-Features: Aa3M54q0m5UtsydgOYQFng95Uvhjj2tNrcOteiDZGu8zgkAPD3ZDc8lblqx4K8k
Message-ID: <CAL_JsqLQ8ADoU9ho9jwBS6EA82H3SQu=Ey5Mhrv4Ku=zMWvpkQ@mail.gmail.com>
Subject: Re: [PATCH] of: address: Quiet the error when crossing a #size-cells
 = <0> bus
To: etienne.tomiak@etk-conseil.fr
Cc: Saravana Kannan <saravanak@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 11:31=E2=80=AFAM Etienne Tomiak via B4 Relay
<devnull+etienne.tomiak.etk-conseil.fr@kernel.org> wrote:
>
> From: Etienne Tomiak <etienne.tomiak@etk-conseil.fr>
>
> Devices created by of_platform_populate() below a node that sits on a
> bus with #size-cells =3D <0> have "reg" values local to that node: the
> functions of an MFD on I2C, SPI or SPMI that describe register windows,
> or MTD partitions below a NAND chip select. of_device_alloc() (through
> of_address_count()) and of_device_make_bus_id() still try to translate
> them to CPU addresses. The translation fails as expected, but the walk
> up the tree reaches the #size-cells =3D <0> level and logs an error. For
> example, on the ASUS GT-AC5300 (bcm4908-asus-gt-ac5300.dts):
>
>   OF: Bad cell count for /bus@ff800000/nand-controller@1800/nand@0/partit=
ions
>
> This is printed twice for each device created from a
> "brcm,bcm4908-firmware" partition, and once more when the NVMEM layout
> device of partition@0 is named with of_device_make_bus_id(). Out of
> tree, the Apple iPad mini 2 prints it nine times at boot for the
> children of its Dialog D2089 PMIC, an I2C device.
>
> The DT is valid. As the comment above __of_translate_address() says,
> crossing a level with #size-cells =3D 0 means that the address cannot be
> translated. When the node itself sits on such a bus, this is already
> logged at debug level since commit d9c6866be8a1 ("of: kill off
> of_can_translate_address"). Only the check in the upward walk still
> uses pr_err().
>
> Use pr_debug() there too when the parent bus has a valid #address-cells
> and #size-cells =3D <0>. The translation still returns OF_BAD_ADDR, so
> device names and resources do not change. Other invalid cell counts are
> still reported as errors.
>
> Link: https://lore.kernel.org/all/f4d9a3e1-bb7f-353f-44e1-501fd7985b37@gm=
ail.com/
> Signed-off-by: Etienne Tomiak <etienne.tomiak@etk-conseil.fr>
> ---
> The OrchardLinux maintainer suggested asking here first whether this
> should be quieted in address.c, or whether the creation of MFD child
> devices should skip the translation instead:
> https://github.com/OrchardLinux/orchard/issues/713
>
> This patch does the former. It extends what d9c6866be8a1 did for a node
> sitting directly on a #size-cells =3D <0> bus, and one change covers all
> callers: of_device_alloc(), of_device_make_bus_id() and the NVMEM layout
> devices. Skipping the translation would need a helper similar to the
> of_can_translate_address() removed by d9c6866be8a1, called from
> of_device_alloc() and of_device_make_bus_id(). I can send that version
> instead if you prefer it.
>
> Testing, on top of robh/for-next:
> - A local OF unittest case (not part of this patch) populates two
>   children of a node on a #size-cells =3D <0> bus, on QEMU arm64 virt.
>   Without this patch the boot log has 4 "OF: Bad cell count" errors,
>   with it none. The device names and resource counts are the same, and
>   the unittest results are the same.
> - drivers/of/ builds with W=3D1 for arm64 and x86_64 without new warnings=
.
> - The BCM4908 numbers above come from the code and the compiled DTB.
>   They are not tested on hardware.
>
> Tested on an Apple iPad mini 2, with the OrchardLinux kernel (7.3-rc1
> based, out of tree) plus this patch, booted from RAM:
> - The 9 "OF: Bad cell count for .../pmic@3c" errors are gone, and
>   the boot log has no other message at error level or above.
> - The same 11 platform devices are created below the PMIC, with the
>   same names and drivers. Lockdep reports nothing.
> - With dyndbg=3D"file drivers/of/address.c +p", the 9 messages are
>   back at debug level, while translating the 4 child nodes. The
>   other debug messages with the same text come from the existing
>   pr_debug() for the PMIC node itself, which this patch does not
>   touch.
>
> The analysis, this patch and its changelog were prepared with the help
> of AI coding assistants: OpenAI Codex (gpt-6.2) for the first analysis,
> and Claude Code (claude-opus-5-5) for this patch, the test case and the
> changelog.
> ---
>  drivers/of/address.c | 9 ++++++++-
>  1 file changed, 8 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/of/address.c b/drivers/of/address.c
> index 499d37cea..4f3c1ce67 100644
> --- a/drivers/of/address.c
> +++ b/drivers/of/address.c
> @@ -560,7 +560,14 @@ static u64 __of_translate_address(struct device_node=
 *node,
>                         return OF_BAD_ADDR;
>                 pbus->count_cells(dev, &pna, &pns);
>                 if (!OF_CHECK_COUNTS(pna, pns)) {
> -                       pr_err("Bad cell count for %pOF\n", dev);
> +                       /*
> +                        * #size-cells =3D <0> (I2C, SPI, ...) is valid, =
it just
> +                        * means that the address is not translatable.
> +                        */
> +                       if (OF_CHECK_ADDR_COUNT(pna) && !pns)
> +                               pr_debug("Bad cell count for %pOF\n", dev=
);
> +                       else
> +                               pr_err("Bad cell count for %pOF\n", dev);

You could have non-zero size and be non-translatable. Just change the
pr_err to pr_debug and be done with it. That's what we have farther
up.

Rob
