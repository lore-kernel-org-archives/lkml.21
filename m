Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274912;
	b=AsZakC2vwOoYCBDZtnJW6ULqDnrfddYDOwgzWeRWVfipVVj0hW3chdHwuO2GZyCuQQZy
	 PrhfGN9zWmujIeTjsptAIt8ja5VwRSSDJtoXp97oSmIGGAgeIr0pV5F7EGUj3iC/NZH72
	 Nk9/vwBfC8fuRZc+Zz7cQ7myliTjMtxvagAy9Dg7o2U4stF6BAk7skHaJJg0Ft4n7hGsh
	 W5ax1N830yIRgzsPJtcs+q4I6m1P7X+xIjnV4ddPxDrSISEA9R2gAiQvZxjWKx7lFHzlA
	 Ht4BDAiABvc8C9WQBMenxLvVtXtjBUg3Tc7cdkzx+uav1V8NSluxI4Yd/waVpjUggcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274912;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eiNP1HH9Mpe7BIhTgy06WHo5cIZ8OaPFebBQMzhljlM=;
	b=Qp7X5916H41SULYShJwHFIkZRwxayLr7E3g11nHUYbaTK2sMgSEISXf2Txy/cw9RLNrU
	 Dy/Q7F2rFyqrsX+qmh1MGp0vLF7a3TWpBwyaJ+gWCUqqyPewnXbikb8urTQXbecaMv4z/
	 EcyPLR8gdb/XzoJJvPj6bVC8uBvZWyFcRZS3f+IPY6Y7wTfew06+W1Ooz9BkNugwsrq8w
	 E9FytYqSSRqUVkH7qN80El2Butpb5nSpKcKI67Q8v0GcSQhmji5CEQtkXuB9l74HKrhg8
	 miSFIsY8t4y81Ebqvru0WsNzTM+H5q+qfEck2ekh8vIfwrgd0o1i46svoqIMZNhzKew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FW3wRJDp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A229B606A31D;
	Mon, 14 Dec 2026 19:01:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FW3wRJDp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43F751F00936;
	Mon, 14 Dec 2026 19:01:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274912;
	bh=eiNP1HH9Mpe7BIhTgy06WHo5cIZ8OaPFebBQMzhljlM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FW3wRJDpPUaaQr0ZqWTETRxC5OEuGcMAWtGF4JC2Rpmzy2vwtXUPqR00+kqMk288f
	 VCzaLuVs0os/13zD8Tr/AvWLl4E2vGJdrFwwfFXBm40UIjlsU4oAu3IyIHZV4ZtYNG
	 FPZw5b0vmyAjrfPr08/E9zx1ub1QsRq3nYOMjoMiC/M78RMzoxNpsXUGsKTYI4lSdw
	 DfuLaryrQzqXjl1AaVBBv715rXQ/NjGd3JRPxyO7ee6eHe/2bWiBVJ+sK0zflYDXXg
	 tiNpK46e7WhHaHeok3kvfQ8bmutWj6xfXxaZRaPQ2AWaEPo2scdxpZG/czyZo+0l6l
	 uAjPQOga7aNVQ==
Date: Mon, 14 Dec 2026 13:01:49 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Etienne Tomiak <etienne.tomiak@etk-conseil.fr>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Saravana Kannan <saravanak@kernel.org>
Subject: Re: [PATCH v2] of: address: Use pr_debug() for bad cell counts in
 address translation
Message-ID: <179727490888.1533971.11864605251413623752.robh@kernel.org>
References: <20261212-of-address-size-cells-0-v2-1-2aea4f96976a@etk-conseil.fr>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212-of-address-size-cells-0-v2-1-2aea4f96976a@etk-conseil.fr>


On Sat, 12 Dec 2026 19:36:37 +0000, Etienne Tomiak wrote:
> Devices created by of_platform_populate() below a node that sits on a
> bus with #size-cells = <0> have "reg" values local to that node: the
> functions of an MFD on I2C, SPI or SPMI that describe register windows,
> or MTD partitions below a NAND chip select. of_device_alloc() (through
> of_address_count()) and of_device_make_bus_id() still try to translate
> them to CPU addresses. The translation fails as expected, but the walk
> up the tree reaches the #size-cells = <0> level and logs an error. For
> example, on the ASUS GT-AC5300 (bcm4908-asus-gt-ac5300.dts):
> 
>   OF: Bad cell count for /bus@ff800000/nand-controller@1800/nand@0/partitions
> 
> This is printed twice for each device created from a
> "brcm,bcm4908-firmware" partition, and once more when the NVMEM layout
> device of partition@0 is named with of_device_make_bus_id(). Out of
> tree, the Apple iPad mini 2 prints it nine times at boot for the
> children of its Dialog D2089 PMIC, an I2C device.
> 
> The DT is valid. As the comment above __of_translate_address() says,
> crossing a level with #size-cells = 0 means that the address cannot be
> translated. When the node itself sits on such a bus, this is already
> logged at debug level since commit d9c6866be8a1 ("of: kill off
> of_can_translate_address"). Only the check in the upward walk still
> uses pr_err().
> 
> Use pr_debug() there too. A bus with a non-zero #size-cells can also
> be non-translatable, so do not single out #size-cells = <0>. The
> translation still returns OF_BAD_ADDR, so device names and resources
> do not change.
> 
> Link: https://lore.kernel.org/all/f4d9a3e1-bb7f-353f-44e1-501fd7985b37@gmail.com/
> Suggested-by: Rob Herring <robh@kernel.org>
> Signed-off-by: Etienne Tomiak <etienne.tomiak@etk-conseil.fr>
> ---
> Testing, on top of robh/for-next:
> - A local OF unittest case (not part of this patch) populates two
>   children of a node on a #size-cells = <0> bus, on QEMU arm64 virt.
>   Without this patch the boot log has 4 "OF: Bad cell count" errors,
>   with v2 none. The device names and resource counts are the same, and
>   the unittest results are the same (438 passed, 0 failed).
> - drivers/of/ builds with W=1 for arm64 and x86_64 without new warnings.
> - The BCM4908 numbers above come from the code and the compiled DTB.
>   They are not tested on hardware.
> 
> v1 was also tested on an Apple iPad mini 2, with the OrchardLinux
> kernel (7.3-rc1 based, out of tree), booted from RAM. v2 takes the same
> path for these nodes; it was not run again on that device:
> - The 9 "OF: Bad cell count for .../pmic@3c" errors are gone, and
>   the boot log has no other message at error level or above.
> - The same 11 platform devices are created below the PMIC, with the
>   same names and drivers. Lockdep reports nothing.
> - With dyndbg="file drivers/of/address.c +p", the 9 messages are
>   back at debug level, while translating the 4 child nodes.
> 
> The analysis, this patch and its changelog were prepared with the help
> of AI coding assistants: OpenAI Codex (gpt-6.2) for the first analysis,
> and Claude Code (claude-opus-5-5) for this patch, the test case and the
> changelog.
> ---
> Changes in v2:
> - Use pr_debug() for every bad cell count in the upward walk, not only
>   for #size-cells = <0> (Rob Herring).
> - Reword the commit message accordingly.
> - Link to v1: https://patch.msgid.link/20261210-of-address-size-cells-0-v1-1-286b5257db40@etk-conseil.fr
> 
> To: Rob Herring <robh@kernel.org>
> To: Saravana Kannan <saravanak@kernel.org>
> To: Marek Szyprowski <m.szyprowski@samsung.com>
> Cc: devicetree@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> ---
>  drivers/of/address.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 

Applied, thanks!

