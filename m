Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839556;
	b=wqUDiTymCjVpEVTrHFvKWFpjgDd+h/ohi3BmlJVLleMGj4MIwhPR4X1yJ7fm6WEPErcu
	 Fdou79B7rguqZYG3Wa059dHzCLfO3oHYptkcZ6nIFonFFPCX+Je4f9UQ7iTNz6k+E3zJs
	 6UMPN8J6yb+UR8nrPwQOYKTxfwbPlxaaq2jaeK0SSVwJULy5axlq6USqAyVIIUVmx9YhK
	 9xpBKzfTwkWfUaOsaMJcZyAAD1wQvfrOdK79g0OwZ4e+hW1LfAy1thudP9leNz2Qks4dG
	 aE7jmqMvb4sy+O2GWul3Fs1IS91sKPSCdjIsq6dxKXbj9GwcHpSp9ZcDJL91d0yVXtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839556;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ilBcneYh7n4xwHk4GKmVoSutQuUXgXCRC/Ixj2AU6iw=;
	b=I3drsXU4BBkfK6XqaHAvc5e5FHc8wtBSSI35fvx489XNZ6prLvAwXxr1Sp8CWvsE7hcY
	 Nz28IRRfF8lNOqPDRm57hG1g/cZwMbpL34xQsyhScnRc6VLlVovECUaoV7sVTxeuJGY3i
	 LrUqHEOEbqoEetPFEH5db4ldjC9ViKMTrCVqA9NUuKsYHxgJRmm4KYYrRgkCBnkNcoy5j
	 F0wF708EckzC9a+SHb4Du7XB2p+LdBzspOC1/+mmA/78MOdjwjcSs5uM8uPdbmAdsheDp
	 bEO+y+WDMEbb7OxElQ5kIZavg1+IOinWVDYv4vEbaPmKbKrFCHdo3cIQkyAvOpU6S+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CoZwteFl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F423A60A5BC1;
	Mon, 21 Dec 2026 07:52:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CoZwteFl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE4161F008B4;
	Mon, 21 Dec 2026 07:52:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839555;
	bh=ilBcneYh7n4xwHk4GKmVoSutQuUXgXCRC/Ixj2AU6iw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CoZwteFl8HyoVFH4lZegjsKTIzdhHB9WeWHlQOvGKGtPGJEIw7RSx+iwmdcoO1NSI
	 zDYjR3VEbTtkRfF2+bwTN8wwLgvwry7zvYWgJIYICQhITnMubYHg1mNlQC6u1tcPOD
	 DYliIjxcXj+KwE1yzTWvYT+sQq2c6s+4vbDr8yhgePj1Ge0SHZsvc46M5XxABcfDlV
	 zQSVvqb5u4DTty8ENMPeSfXgMwf4x5R5gDsa1ENOiJqLp3If+rCD5GeFMl7S/mrl4X
	 o35VNk0dOpWTEVUQIjZFDQnMQPNyudbHPZUhMpvSqJq7EXbKCMZkjMHZNlUTLcQj4C
	 7HQqEi4nwFOXQ==
Date: Mon, 21 Dec 2026 08:52:32 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Midgy BALON <midgy971@gmail.com>
Cc: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
	Heiko Stuebner <heiko@sntech.de>, Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
	Simon Xue <xxm@rock-chips.com>, Jiaxing Hu <gahing@gahingwoo.com>, 
	Conor Dooley <conor.dooley@microchip.com>
Subject: Re: [PATCH v9 01/13] dt-bindings: npu: rockchip,rk3588-rknn-core:
 Add RK3568
Message-ID: <20261221-colossal-mini-ferret-df4e24@quoll>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261220231308.40951-1-midgy971@gmail.com>
 <20261220231308.40951-2-midgy971@gmail.com>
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
In-Reply-To: <20261220231308.40951-2-midgy971@gmail.com>

On Mon, Dec 21, 2026 at 12:12:56AM +0100, Midgy BALON wrote:
> The RK3568 carries a single core of the same NVDLA-derived NPU IP as
> the RK3588.  Add its compatible.
> 
> The RK3568 NPU has no dedicated SRAM rail, so sram-supply is required
> only on RK3588 and disallowed on RK3568.  NPU power gating and NoC
> bus-idle are already handled by the RK3568_PD_NPU power domain, so no
> rockchip,pmu phandle is added to the binding.
> 
> Acked-by: Conor Dooley <conor.dooley@microchip.com>
> Signed-off-by: Midgy BALON <midgy971@gmail.com>


Please finally fix your threading.

Do not attach (thread) your patchsets to some other threads (unrelated
or older versions). This buries them deep in the mailbox and might
interfere with applying entire sets. See also:
https://elixir.bootlin.com/linux/v6.16-rc2/source/Documentation/process/submitting-patches.rst#L830

If you used b4 like modern tutorials ask you, this would not be a
problem.

Best regards,
Krzysztof

