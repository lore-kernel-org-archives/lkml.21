Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228929;
	b=sKsJsRWwXvPLuJQh347eww2TlfmLUgebSUpWZJfKVXWG9LQxVos7aXCLR/UwbSEH4B06
	 n/sj/rlnMoVCHnmQ5DLrpGCIVy632JC07C0AsNPSP04suSgbO4Z+gjufxTgbsLDDScEoC
	 TJBt8jVmJmNnWOTzXtn/fuO/nqvkr1NTuU7qSTfvofUSUtUV8FKQNyu2PcRGe57VzHyje
	 G2KY8VBMEEHlYXbcjLXshBj2ftozptYIgZpBx4N0YarcSMWGsPHVUHlqCE8bxJubFpdac
	 FrfnrDvwfR5VzkwVx+G3kcxS58hDsmpjV3zbzjX6mO59xu87REz7xOLE0HBSMWAkOCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228929;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=dwEfj1L61R1tW7Fl/ZUFtNQcd/6zqAgWI1kuB1FdW94=;
	b=0FdyHSNcd9plULwupm9Jo85dWD7x4JzrJOd1SKqLK7D/k6K5RdmtUAm8r7y+5yx7fYAO
	 f+laIzWXMgGIn61YhIfe3Jh4TEESr6mKZVElWMa099kE/iAgMSwkpjH8vuGduzUCnWhNc
	 lnlzln8tlsUG6QVbodfNYOH5TjOrLrl5JsaPP458rsD7Rym/vbmGaDeaNHyVFx5K9ooNi
	 zunl+d/GQNH5yhgrguB8N2uhZtJwjNBj8ScFH4FpUbhedHX2RaJK+VGodyOkXgPWHJVNA
	 hMVe/o7rSs0fCBVhemYeT1tmUFqTgiJgX8LtqxQUgMo09AdqGKrbjLqF3yaYqEzjWBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dhupeGuC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2D37606A329;
	Wed,  2 Dec 2026 16:28:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dhupeGuC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D7AB1F00919;
	Wed,  2 Dec 2026 16:28:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796228929;
	bh=dwEfj1L61R1tW7Fl/ZUFtNQcd/6zqAgWI1kuB1FdW94=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=dhupeGuCHzCXIeRUHylR7ht2A60Izxn+zocRdDgSLExh7Kn6K1DmwIW8zog/Ss7b6
	 7CmoUNeNARcaNxpCELgnXmA3iiB5hLD8sKKfYpBLdB4zYMztvYl7lYh6IuWnj8+6FS
	 EeDzSkHn9hW73oNUgnAfadrsh6f8jKKXrBiuYzSEUBZNDCZpthrpIhQwSVXKaz3WVb
	 3qHflM5Csv41y6vgEbgEdTFoawf8GaYzvULv8ssovykiCACofYCf8PCUZmy8P+NxF6
	 7fK13goZ4pAHqP9bUWOsgYHGPLfareqyr1HvZbw01YlfGcXIlG0kODOyRjj9OmeXUu
	 TbRJsYLkDYbkA==
Message-ID: <7c3d76ef-3f87-478b-889a-cdc6e321d83c@kernel.org>
Date: Wed, 2 Dec 2026 16:28:46 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 0/3] nvmem: Add byte-mask support for non-contiguous
 byte selection
To: Hongmei Xu <hongmei.xu@oss.qualcomm.com>,
 Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261202-nvmem-byte-mask-for-split-macaddr-v4-0-039f1b0afeca@oss.qualcomm.com>
From: Srinivas Kandagatla <srini@kernel.org>
Content-Language: en-US
In-Reply-To: <20261202-nvmem-byte-mask-for-split-macaddr-v4-0-039f1b0afeca@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/2/26 11:36 AM, Hongmei Xu wrote:
> Some hardware stores NVMEM cell data in non-contiguous bytes. For
> example, a MAC address cell may span 7 physical bytes with one byte
> unused, requiring the driver to skip that byte during readout.
> 
> The existing 'bits' property can only selects a contiguous range of
> bits within a cell's declared region. This series adds a 'byte-mask'
> property to the fixed-cell binding and implements it in the nvmem
> core, allowing consumers to describe and read cells whose bytes are
> non-contiguous within the NVMEM device.

This belongs to a custom nvmem layout driver not in the core.

For that reason NAK in the current form.

--srini
> 
> An example: assume a MAC address is assembled from efuse registers
> 0xFFFF4320[31:0] (bytes 0-3), 0xFFFF4324[7:0] (byte 4), and
> 0xFFFF4324[23:16] (byte 6), with 0xFFFF4324[15:8] unused (byte 5).
> Map the efuse region as an 8-byte nvmem device and define the cell
> skipping byte 5:
> 
>   efuse: efuse@ffff4320 {
>     compatible = "...";
>     reg = <0x0 0xffff4320 0x0 0x8>;
>     #address-cells = <1>;
>     #size-cells = <1>;
> 
>     nvmem-layout {
>       compatible = "fixed-layout";
>       #address-cells = <1>;
>       #size-cells = <1>;
> 
>       mac_addr: mac-addr@0 {
>         reg = <0x0 0x6>;
>         byte-mask = <0x5f>;
>       };
>     };
>   };
> 
>   With byte-mask = 0x5f (0101_1111), bytes 0-4 and 6 are selected
>   (byte 5 is skipped), forming the 6-byte MAC address output.
> 
> Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> ---
> Changes in v4:
> - Add nvmem-layout eFuse node in Nord dtsi to expose EMAC0/EMAC1
>   MAC address cells using the new byte-mask property
> - Update cover letter usage example to use nvmem-layout style
> - Link to v3: https://patch.msgid.link/20261117-nvmem-byte-mask-for-split-macaddr-v3-0-c02177658f66@oss.qualcomm.com
> 
> Changes in v3:
> - Align cell->raw_len to word_size in byte-mask branch to avoid false
>   unaligned error log
> - Remove redundant nvmem_validate_byte_mask() call from
>   nvmem_add_cells_from_dt(); validation already happens inside
>   nvmem_cell_info_to_nvmem_cell_entry_nodup()
> - Fix DT binding commit message: remove misleading "multiple reg
>   entries" comparison
> - Update cover letter description for bits property limitation
> - Link to v2: https://patch.msgid.link/20261116-nvmem-byte-mask-for-split-macaddr-v2-0-96f4a0c08264@oss.qualcomm.com
> 
> Changes in v2:
> - Move nvmem_validate_byte_mask() before the nbits block so byte_mask+nbits
>    is rejected even when nbits is set (mutual exclusion bypass fix).
>  - Run nvmem_validate_byte_mask() after fixup_dt_cell_info() in the DT path
>    so the provider callback can adjust cell info before validation.
>  - Set cell->raw_len = fls(byte_mask) instead of nvmem->size - cell->offset,
>    limiting the physical read to only the bytes needed; avoids large
>    allocations and read failures on providers with protected trailing regions
>    (e.g. sec-qfprom).
>  - Tighten the device-size check to ALIGN(fls(byte_mask), word_size) so
>    word-alignment cannot push the read past the device end.
>  - Zero-fill output bytes beyond the last selected byte with memset.
>  - Simplify compaction loop guard from i < raw_len && i < 32 to i < raw_len
>    since raw_len is now bounded by fls(byte_mask) <= 32.
> - Link to v1: https://patch.msgid.link/20261113-nvmem-byte-mask-for-split-macaddr-v1-0-138f715f18c1@oss.qualcomm.com
> 
> ---
> Hongmei Xu (3):
>       dt-bindings: nvmem: add byte-mask property for non-contiguous byte selection
>       nvmem: core: add byte-mask support for non-contiguous cell bytes
>       arm64: dts: qcom: Add eFuse nvmem cells for Ethernet MAC addresses
> 
>  .../bindings/nvmem/layouts/fixed-cell.yaml         | 21 +++++
>  .../devicetree/bindings/nvmem/qcom,qfprom.yaml     |  1 +
>  arch/arm64/boot/dts/qcom/nord.dtsi                 | 22 +++++
>  drivers/nvmem/core.c                               | 95 ++++++++++++++++++++--
>  include/linux/nvmem-provider.h                     |  8 ++
>  5 files changed, 141 insertions(+), 6 deletions(-)
> ---
> base-commit: d26955e57475434b59d43ba372b2a50d33d5e0ed
> change-id: 20261110-nvmem-byte-mask-for-split-macaddr-a4698a128057
> 
> Best regards,
> --  
> Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> 

