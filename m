Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343549;
	b=lE3psIxXnsLHVTcjPDmflSefiieqOCxj13a9/Eo23JrJE+wxNluxwyjZBEeTe7ONWmM9
	 L9qnaxV/owcGHpdXHOWT5c+f/4rmXD5s82+O/qwizPkT8suUAFTP94yEJy+/cSIfZUmxQ
	 9YT+GGjvFneIceqQ1UFKno6EDT+zkLYQ4jlHawB+LO7PhVuG0tZmHi7/43tVaoKhrkwsj
	 gnI3M3pz2/6DvgMB8NwYFCaQGUInPLsy2DssE7zVNuh2Sfv37aa24zzVZ/S/5K5nSjvmX
	 aHUwzsYgr+9WP5l/LROL5SfetH3a8jsGtNwzK0E4KxSrrCdURUBLZI01H2pM87nHa6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343549;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6zTcgF6wCSiSWQ+mNENdjQ+rU75SN7uC8kYs1fbXa2U=;
	b=vpJVT5xGAF2K6Q783DpPsILFhPkNRqjSW9m9y7uZtAwpATbSrDcT2IhUgupKjDXhmW8V
	 3StXMcMQXwQVPPswCONUQwGdqo48BxJwxqtXenryYASHHnuf1X2pckcqGxDz1212W7g/r
	 q26RO7Tmxus527mnWam35wClnd1zI7B0GKLftjHImuS/Cginjk2uO8Zi1hLluUo/jn/ne
	 E4ghLDSBtdd7TKZ8S/6PqpKzQNZ8JSSkkm4Y1bHzC/kx4tk+0n8Vak8RPx+HCXOu89rFX
	 Wc6bIZQ+n0OcUPlecsxvcYSvxsGlYALmSlu42o5ADX8qNy232CIm8UHqeE0vfAxjt4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=in0UfI5p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47211606A32D;
	Fri,  4 Dec 2026 00:19:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=in0UfI5p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E6EC1F000C2;
	Fri,  4 Dec 2026 00:19:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796343548;
	bh=6zTcgF6wCSiSWQ+mNENdjQ+rU75SN7uC8kYs1fbXa2U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=in0UfI5pCQSgSIG4UyObsf7OpMggmIVyOLZ4XfuVDWg0fgYloW8XA6Fu2Kv9zR276
	 PHoKPASFehvzhsHJKCnU1sBkEuTaSP5l070B0+I5wJ0cV4MlS6t1ibwyzThgm3yCMJ
	 mzLGVpZSorze1c8HNXg5CnnJI29oyIHDRwdMEBCrcLhmHsB56AI2TFQYS/oIEpBRpK
	 TFkvYTsM7Tm4v9oDevF+mjxsZJl5WwicO1MkwLCFHjQvs2RQV6dr2DUpM6ONVK7BTC
	 IRs1CpjKA22XhqlwP93A1CnfsqG+7ppoBGepeJX6Aurqr2YYa95c9QWm1LoyIcITfm
	 dDhcaVXOfvg+w==
Date: Thu, 3 Dec 2026 18:19:02 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Jiayu Du <duge1256@gmail.com>
Cc: krzk+dt@kernel.org, spacemit@lists.linux.dev, dlan@kernel.org,
	linux-riscv@lists.infradead.org, pjw@kernel.org,
	devicetree@vger.kernel.org, aurelien@aurel32.net, srini@kernel.org,
	palmer@dabbelt.com, troy.mitchell@linux.spacemit.com, alex@ghiti.fr,
	p.zabel@pengutronix.de, linux-kernel@vger.kernel.org,
	conor+dt@kernel.org, aou@eecs.berkeley.edu, me@ziyao.cc
Subject: Re: [PATCH v4 1/3] dt-bindings: nvmem: Add SpacemiT K3 eFuse
 controller
Message-ID: <179634354242.1912410.2978491904051732087.robh@kernel.org>
References: <20261129144250.3212056-1-duge1256@gmail.com>
 <20261129144250.3212056-2-duge1256@gmail.com>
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
In-Reply-To: <20261129144250.3212056-2-duge1256@gmail.com>


On Sun, 29 Nov 2026 22:42:48 +0800, Jiayu Du wrote:
> Describe the SpacemiT K3 eFuse controller, its clock and reset, and the
> bank-based NVMEM layout. Banks 0 and 7 provide configuration and
> temperature calibration data.
> 
> Signed-off-by: Jiayu Du <duge1256@gmail.com>
> ---
> Conor's Acked-by from v1 is not carried over because this version changes
> the NVMEM address layout described by the binding.
> 
>  .../bindings/nvmem/spacemit,k3-efuse.yaml     | 63 +++++++++++++++++++
>  MAINTAINERS                                   |  5 ++
>  2 files changed, 68 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/nvmem/spacemit,k3-efuse.yaml
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

