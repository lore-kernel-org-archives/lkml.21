Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796182470;
	b=M+W8P45s/dwIFMdd0xp6xV3/0l8+3mrraOV2P/I494/sx5cMKO2+p9rmcPBlHtrNjVfM
	 tIFheXKsvsDf3CDVdXBznGnYSH73+IvwXI8oIISn40401NgiGfxYjqqXTO3aR3W6I59Gb
	 +4QRhEcbvT9l5NX+WgzRf4SI1GJ7eFwbdcJbpngc5Tt4oqLhWOtGQZ6cMbvxWQDk3Y4W+
	 8hV++/0VGMcvX2aMWr5A/HnU5mVJyc1mJiz+XgQHUIbNonP6FQRXOeftUizwppujrm9cs
	 Irrkr375Knakji2YZ3we0reHzxn2kv9Z5ZAKp8QyhVCy2CtJnXxcbjFqM6WtI3M0g1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182470;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FIJ3veDEUu/t1ElDOIIQpVSM0J9rZPcNMZXoIKhHO6Q=;
	b=IbUUCiN8N5nFhsIMrnA+dx3AzInyAE8g3sOuXGbT+YkRy45WrNmc3SJ8GWsGIU5MM84m
	 5/K1J1bEKDYjqcLYcqrzsHYxUpmgGvDyogTBHU0JJlNSvzUnwuOkBydd1cdKzTfJMhg0v
	 sT1t13bT7DZUwzEzQM2j/AJbbFdhCMDYV37cDJTV+QFMtM8ZEV7meTk+BmIpI/qsuYfcr
	 EVMrYlKK8vQ43HJ5cCGfAc3WGxP8odU3g0ymEULx1vfLoRWcJTWN+HOzDKvPILgk70M+U
	 8UhlEwq4fa6YdWdnIasO/8/N4zdXqt+/zwPrSXaKTaOTIwDVCXtaXVQWaMhSrIfLLhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KIl+3767;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA1D606A322;
	Wed,  2 Dec 2026 03:34:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KIl+3767
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A19041F000C1;
	Wed,  2 Dec 2026 03:34:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796182470;
	bh=FIJ3veDEUu/t1ElDOIIQpVSM0J9rZPcNMZXoIKhHO6Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KIl+3767xYBaCz0yVjwIhCqrYmjPQ3rXvsWmQFlESw8t75w1co8LpANX0i8AciHzO
	 d9FDak3aVt32ir+t2P74Q5g4cILi6t1vKVS9bOlbn1/T/W3vNfME5i1Zbma2j7Z9+L
	 /azaWvwV+euSN5LilnVBDNCbszXE98VrKB2MYlKPffVddU3ALE+mGPtCN730dBwYfl
	 Myl8aNWOG89vNOOYSErgHinEuseEZV2MvWS4o+636XOEk3iz7LVtFvdVl+/XimGTO+
	 dxZo1/AZ8Qvk11adLX5VV2R5HiN0YKBBEP1d0E/rODREUF9zQ5frta85TgnLDjSkSN
	 0R+FQNMR0ZX0w==
Date: Wed, 2 Dec 2026 03:34:27 +0000
From: Yixun Lan <dlan@kernel.org>
To: Sandie Cao <sandie.cao@deepcomputing.io>
Cc: Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Conor Dooley <conor+dt@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/5] riscv: dts: spacemit: enable WLAN and Bluetooth on
 DeepComputing FML13V05
Message-ID: <20261202033427-GKB92497@kernel.org>
References: <20261116085725.951253-1-sandie.cao@deepcomputing.io>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261116085725.951253-1-sandie.cao@deepcomputing.io>

Hi Sandie,

On 16:57 Mon 16 Nov     , Sandie Cao wrote:
> This series updates the DeepComputing FML13V05 device tree to describes
> the console UART as 115200n8, add rfkill nodes for WLAN and Bluetooth,
> model the 3.3V supply of the WLAN module, and enable PCIe node.
> 
> The series is based on next-20261113. The DeepComputing FML13V05 
> device tree depends on [1]. The PCIe driver depends on[2], which 
> in turn depends on [3] and [4]. The PCIe node depends on [5].
> 
> [1] https://lore.kernel.org/all/20261109033154.361399-1-sandie.cao
> @deepcomputing.io/
> [2] https://lore.kernel.org/all/20260929083755.458238-1-inochiama
> @gmail.com/
> [3] https://github.com/spacemit-com/linux-6.18/commits/k3-br-v1.0.y/
> drivers/pci/controller/dwc/pcie-spacemit-k1.c
> [4] https://lore.kernel.org/linux-phy/20260904083709.425893-1-inochiama
> @gmail.com/
> [5] https://lore.kernel.org/spacemit/20260727094726.890179-3-inochiama
> @gmail.com/
> ---
> Sandie Cao (5):
>   riscv: dts: spacemit: k3-deepcomputing-fml13v05: add 115200n8 to
>     stdout-path
>   riscv: dts: spacemit: k3-deepcomputing-fml13v05: add rfkill node for
>     WLAN
>   riscv: dts: spacemit: k3-deepcomputing-fml13v05: add rfkill node for
>     Bluetooth
>   riscv: dts: spacemit: k3-deepcomputing-fml13v05: add WLAN power
>     regulator
For 1-4, I will take them
Reviewed-by: Yixun Lan <dlan@kernel.org>

>   riscv: dts: spacemit: k3-deepcomputing-fml13v05: enable PCIe
> 
Let's exclude PCIe for now

-- 
Yixun Lan (dlan)
