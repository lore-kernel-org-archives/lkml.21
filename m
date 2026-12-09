Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.37.160.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823289;
	b=J/pPizVvHFx5LMDqkGi4qXVZahIEU3GBbJtmsNvOB3VkWKmxcZPwCQqbjLz4RKVlQn7H
	 ozhBcgM0amA1taiZMCi8wokGFkiOkaV4M48JnQ6EdlccMqzDmQyVMc6eqkYJqQzqM5Vcb
	 CWab9SYewQ4R49QYgfRCnpaFFtmOtUnNX8Hi9xS4OzgIbub/N9HMROwAWuvH/mCzQitLC
	 ilvSBn0DuiqbpTBKYudedtRS0vIlBOKVo9z+4UlL/nppG/MfrP6TqSiexwQARWcq42uW7
	 TfrhNDyFxybXVaCZmdaTpPYp791lALsw5xEThBpBJCC6up9PpMb1tR3aGSKrjWDZqyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823289;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:
	 Organization:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 Sender;
	bh=eJvZYYvh0T0J5a+Mb6YqR1i10CbO0AId+DQ+kPYyrps=;
	b=0Jr1ru9C2ri4p81ve3xPpajsHKfAqGjt2kTxmPpxdv/3fMPDaBPGE0Om/4V73Ye7890o
	 GomfcP/1Iub0IQvsAev80XOIRss81tT9YGo5Cs9BsI1BNxnle+Vb7b3NV/vLA0CdlEmJN
	 oRtfMivegqI3gX2svO9c+iAlovTz831v5jNUMjZWHTAelMqg0AggZ/OwsgZZ30MpCW5P6
	 V5D1IJleF07Uh90aGfSlXd88B03TILj/+gDwPdHxTU5nObn6QTkjIhBD+XlWFwvOehgU8
	 TkmAHi0YvLr5RsGrXcQnW5y1DNi62EZkgyZjnmy4OfBEf3wo/qxKSQkey8TiIeFTBpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codethink.co.uk;
	spf=pass smtp.mailfrom=codethink.co.uk;
	dkim=pass header.d=codethink.co.uk header.i=@codethink.co.uk header.a=rsa-sha256 header.s=imap6-20260915 header.b=wwbOGsOa;
	arc=none smtp.remote-ip=46.37.160.117
Received: from imap6.mcr3.codethink.co.uk (imap6.mcr3.codethink.co.uk [46.37.160.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94294606A33B;
	Wed,  9 Dec 2026 13:34:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94294606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=codethink.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codethink.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=codethink.co.uk header.i=@codethink.co.uk header.a=rsa-sha256 header.s=imap6-20260915 header.b=wwbOGsOa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=codethink.co.uk; s=imap6-20260915; h=Sender:Content-Transfer-Encoding:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:
	Reply-To; bh=eJvZYYvh0T0J5a+Mb6YqR1i10CbO0AId+DQ+kPYyrps=; b=wwbOGsOapdIB5RDt
	qiEQKk2Xmn5GohilSX2K/xb1XYEqqzbwYHMqhTWUfBq8OiRzypbwIB1Awlt8TrS3VR7VFKR9VNMj6
	xFq4sAfv99af2eHOLTjJWTYIgoXRPfl2PxILNaMVSAV3d1LKvezzNGc0LeubPm2S/QpZCor26XQQ/
	c752BG89GmH+kAVF0GfAc3DOQVdi8gBr97LwAC180sX2gM++SakpkLT/nkN1a5QpCSjWCrrJIzyTQ
	enek2S1SvSQcBkTrp9y1sYo5/D5AGZnLk6OIqVlf69a4buDdEGdi/8LZEMKlBrcUUJ3K8WjZaSmOv
	YvL+8VeHeZggbT3Rvw==;
Received: from [63.135.74.212] (helo=[192.168.1.241])
	by imap6.mcr3.codethink.co.uk with esmtpsa  (Exim 4.94.2 #2 (Debian))
	id 1xbHoR-006ERo-30; Wed, 09 Dec 2026 13:34:27 +0000
Message-ID: <06b9c2c4-1a8c-4660-adb8-7598106cd399@codethink.co.uk>
Date: Wed, 9 Dec 2026 13:34:24 +0000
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
Subject: Re: [PATCH v2 0/8] riscv: add OpenHW Group CVA6 APU on Digilent
 Genesys 2
To: Conor Dooley <conor@kernel.org>, marouene.boubakri@oss.nxp.com
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Alexandre Ghiti <alex@ghiti.fr>, Daniel Lezcano <daniel.lezcano@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Anup Patel <anup@brainfault.org>,
 Samuel Holland <samuel.holland@sifive.com>, Radu Rendec <radu@rendec.net>,
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261126164632.978624-1-marouene.boubakri@oss.nxp.com>
 <20261127-portal-sulfur-cf29c003666a@spud>
Content-Language: en-GB
From: Ben Dooks <ben.dooks@codethink.co.uk>
Organization: Codethink Limited.
In-Reply-To: <20261127-portal-sulfur-cf29c003666a@spud>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Sender: ben.dooks@codethink.co.uk

On 27/11/2026 18:36, Conor Dooley wrote:
> On Thu, Nov 26, 2026 at 05:46:24PM +0100, marouene.boubakri@oss.nxp.com wrote:
>> From: Marouene Boubakri <marouene.boubakri@oss.nxp.com>
>>
>> This series adds support for the OpenHW Group CVA6 APU, the FPGA SoC
>> built around the CVA6 core (https://github.com/openhwgroup/cva6,
>> corev_apu/fpga, release v5.3.0), running on the Digilent Genesys 2.
>>
>> Both configurations of the core built for this board are covered: the
>> 64-bit cv64a6 (rv64imafdc plus B, Zcb, Zicond and Zkn, Sv39, 1 GiB) and
>> the 32-bit cv32a6 (rv32ima, Sv32, 128 MiB). The SoC description is
>> shared in a dtsi and the two board .dts files only carry the core
>> specific properties and the memory size.
>>
>> The peripherals use existing bindings: 8250 UART, Xilinx SPI with an
>> mmc-spi-slot, Xilinx GPIO with gpio-leds, SiFive compatible CLINT and
>> PLIC. Patches 1 to 5 add the vendor prefix and the compatible strings
>> these bindings need, patch 6 the ARCH_OPENHWGROUP Kconfig option,
>> patch 7 the device trees and the MAINTAINERS entry, patch 8 enables the
>> platform in the defconfig.
>>
>> The lowRISC Ethernet controller and the PULP timer of the platform have
>> no upstream bindings yet and are left out of the device trees.
>>
>> The bindings and the device trees have been validated with
>> dt_binding_check and dtbs_check. The v1 device trees were booted with
>> the cv64a6 configuration on the Genesys 2 from U-Boot 2026.10; the v2
>> changes and the cv32a6 configuration are build tested.
> 
> I've applied this stuff, should appear in linux-next soonTM. No b4-ty
> email, I cocked it up messing about with the new (to me) --resolve
> option..

I'm considering going and seeing if I can sort out updating my qemu
work on this and maybe getting that merged if not already sorted?

-- 
Ben Dooks				http://www.codethink.co.uk/
Senior Engineer				Codethink - Providing Genius

https://www.codethink.co.uk/privacy.html
