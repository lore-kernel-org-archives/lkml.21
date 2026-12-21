Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849446;
	b=bv6aNwuvfR9X+nGfilL1Zutq08YMm/UC3357U7uU0ra7Maw48d/8lFAz/7EX9F9E7GdT
	 p3oRs4d3WrHld+Fe7ST29UTSKITH2iuC4JLLop4DXglYgaSasrUSdzvcBVPH8CsnQnwRN
	 v3YG/lJ/NOkfLiHRoEQj5fAJr08RNW5STTtbOFFfeDk7ruOwXC3N9DzdASEnuW9n0AJwD
	 8JQzJ2kdpAO97bcMKf80nxEkb6V05KDKt7tyrJtpsQUdGqJjSRLvFtinvugMX0Z2WpmQS
	 8RSv7/vNOHlXyFaSMd5Q6hIXBmKPxkJ+QXNyZLwv6OiBYLV/LfxwgBo84x8Gps6JrRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849446;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XRKbUdeAJrA7K+ysYUqjwANo2v3x8yy9lw4TI1a3AsI=;
	b=k6tMLLLFCI4NU1W7VS+bij9sqy8N7oFIvlc0FMs613jmQh1xXpP5XeJDVNFt3bSaOnDm
	 /5+2UCJ4a8+/HF1dcQ+uurznDrL/ujBwWoMyaUa01sLsyw8skd2hUhjnhoIq1ZMSmJFbT
	 LOOJjCqBur4UMUxnv62hEoHhxbgfr2UH5Jv8efdV5A2C6IssFHECN1Vj+tSbGDokpUeVR
	 1ccKtSeGX//GAnHda/mkWKgKHiIjhaBbULTko5oNl9kMFa4HOhNKb4N5KkkOLrPjI+Wpi
	 P/VhxQEIwfZIn2f2uHpkURtFABiP9z7FFgmglf/CpdrXH7DLw/OSxwcbXY1TEO9rlnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JyX5wXEt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AD21606A31A;
	Mon, 21 Dec 2026 10:37:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JyX5wXEt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECD221F000D9;
	Mon, 21 Dec 2026 10:37:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797849446;
	bh=XRKbUdeAJrA7K+ysYUqjwANo2v3x8yy9lw4TI1a3AsI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JyX5wXEtMF/MjGrt84rTMgrL7B9GAO/LW6tR7t1fMXpIn7blI30daNOgIYDqNnPQM
	 hjFsqn75x6ISelh2vk5EZYyBHIux23ipdP133rDtLO0yQXbB6o+xk2g4CFnr8tBTfS
	 i/EM1rg+YFh46Zyj2zw+ZI1Dtt77DXGtxX/547wUJWD7d9EMSSnqKcJRG2Aha45VZg
	 q7+nmi16vAxAaVO0q0aQ2wc0XOS+2hhYTG3YiDZCec23Q8XWCN8zY4JYqQeK6W+7ZU
	 zmf1lBLpuqQ8sZxeOKJNLyn3wFRtkEr1edrMc31mqgZYX+XxlsTsjHgDVBYcVUe46H
	 pACVt5LeI3Klw==
Date: Mon, 21 Dec 2026 11:37:23 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yu-Chien Peter Lin <peter.lin@sifive.com>
Cc: devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	pjw@kernel.org, samuel.holland@sifive.com, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, jim.shu@sifive.com, zong.li@sifive.com, 
	greentime.hu@sifive.com, robin.randhawa@sifive.com, raymond.mao@riscstar.com, 
	anup@brainfault.org
Subject: Re: [PATCH] dt-bindings: access-controllers: Add SiFive WorldGuard
 Checker
Message-ID: <20261221-inescapable-bipedal-boar-af7c92@quoll>
References: <20261209104031.190581-1-peter.lin@sifive.com>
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
In-Reply-To: <20261209104031.190581-1-peter.lin@sifive.com>

On Wed, Dec 09, 2026 at 06:40:31PM +0800, Yu-Chien Peter Lin wrote:
> Add binding for the SiFive wgChecker, a programmable access controller
> integrated in the interconnect fabric of RISC-V Worlds-capable SoCs.
> 
> At this initial stage, the binding is designed for M-mode firmware
> to configure wgChecker partitions during platform initialization.
> Linux typically runs as an untrusted World and does not require a
> wgChecker driver; instead, it operates within the constraints enforced
> by firmware-configured partitions.
> 
> wgChecker acts as an access-controllers provider, with consumers
> (protected devices) referencing it via the standard access-controllers
> phandle to declare their access requirements.
> 
> Link: https://github.com/riscvarchive/security/blob/main/papers/worldguard%20proposal.pdf
> Signed-off-by: Yu-Chien Peter Lin <peter.lin@sifive.com>
> ---
> Note: This patch is split from the RISC-V Worlds and SiFive WorldGuard DT
> bindings series v3 [1]. It is submitted separately so that the pending
> RV-Worlds ISA DT bindings do not block the review and integration of this
> SiFive wgChecker binding.

Also, you did not respond to existing feedback, so anyway dropping from
DT patchwork.

Best regards,
Krzysztof

