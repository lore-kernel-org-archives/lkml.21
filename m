Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263018;
	b=g715Kniv6D0vggmLNSIUfjCN+YKzxO773UGHkA34NSKb8o/O14UEhp4bA99yQJzMZmHb
	 E/fAPXfPizfOw6Hgjzszs27uchYU71xsNxvfPD7U+3NVDjoXNT2vsTqqQoLfOYMK0a/NT
	 dHVyLXY1t31ElA2rUeS9gq0L6k9HVE2t1Ztco9pArf7VErGEk/XeWGS9ahJGERaBE9Bx3
	 vyllkHEyr5W0yH7XaKi/smrZs0kgXSrN3PJ1YheUgWgK/2/at8Fy4g3wdRDOCdQ4nyA0Y
	 C7OoDMZDCbt1sW3iZgaY0/89Bd13ofHAXh9+J5gk3z+iOalJigyOKt2ea006hDn13Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263018;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=67CmDDKDaHSn28PhT2q0mJzmUfhwmLDhCDmhlbEEgI4=;
	b=3Eq1sk1/K+dyGhoRHDfFXFLZqvn93vG6aOagQxIjdqN0PtweiY0PBRT2XFpCUtuGYSwB
	 m41V1pZf7kKpbZgAsxfG8bx3ZhsFOQuUNesFkIetbaj12yUSQRGOo2Gzu1DXEBmfrNShu
	 DrvCGYdwj5O/DQAEhtpquNnM/5pbt9fDiWFGvQ6Y7b1MPKjQP9waMrjgtz5KogVgLCpCw
	 /kTSZta3qEdm0/aYplagb20PitsEZAWz1EPQOi4fZ2A3xhpyfDiXbFJ1GXSZ/KgJq8WSx
	 GjrKf/bVdKo/cwjZV3Tw7w+gS4NmUfREK27ERDLo/hPM7KAcdNoxupo4uJtkxfHYY8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gjcSSLjk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B5E7606A322;
	Thu,  3 Dec 2026 01:56:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gjcSSLjk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B2C51F00893;
	Thu,  3 Dec 2026 01:56:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796263017;
	bh=67CmDDKDaHSn28PhT2q0mJzmUfhwmLDhCDmhlbEEgI4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gjcSSLjk7theHIeReDnKARYkftY9glGjzVmB4dSrV52c5WU0fu1JHMNBlKeKrDBHi
	 ayvZpJy3tC8GEzd/r9Ro+2dzuEX0uH0XnTfCK24V7LOVgo/Tmj8UfEV4ic95rHshMz
	 FKHhMoIN0ICd+1nQNVU1fdgJ9SS3G1aEnNYR0YDTbINrTlPpsALTpmAPx0EFjyaUv4
	 Ra5jHflta5GWAlDbb169rOX/QHFL2LXr4WQkKIOeaSG4aOXgoF9Sjk7aAsyvp8ZkNX
	 6meeiOPqi5+lhRcDmOnoUS7hLu1iBNbnn6Rd1FmjXbyFWCHXHSrukU8IXb1T3JqGSx
	 FWIb4uyigl9mw==
From: Yixun Lan <dlan@kernel.org>
To: Vlad Banea <montrealtango@gmail.com>
Cc: Yixun Lan <dlan@kernel.org>,
	troy.mitchell@linux.spacemit.com,
	wangruikang@iscas.ac.cn,
	guodong.xu@oss.qualcomm.com,
	jyc0019@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] riscv: dts: spacemit: k1: give each PCIe port its own DMA window
Date: Thu,  3 Dec 2026 01:56:48 +0000
Message-ID: <179626257418.1486840.13614782804229175990.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261113023158.2872492-1-montrealtango@gmail.com>
References: <20261113023158.2872492-1-montrealtango@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Thu, 12 Nov 2026 21:31:58 -0500, Vlad Banea wrote:
> On K1 a PCIe master only sees DDR: bus addresses 0-2 GB map to CPU
> 0-2 GB and bus 2-16 GB to CPU 4-18 GB. A root port does not forward
> upstream an inbound access that falls inside its own memory window, so
> dma-ranges must skip each port's own outbound window; the other ports'
> windows reach memory.
> 
> The shared pcie-bus skips all three windows, bus 0x8000_0000-0xb7ff_ffff,
> which leaves CPU addresses 0x1_0000_0000-0x1_37ff_ffff unreachable from
> every port. Give each port its own bus that skips only its own window.
> On boards with more than 2 GB of RAM, each port can then reach another
> 512-640 MB without SWIOTLB bouncing.
> 
> [...]

Applied to SpacemiT SoC tree at 'dt-for-next' branch, thanks!

[1/1] riscv: dts: spacemit: k1: Assign PCIe port its own DMA window
      commit: 35ecd04bc97e15cdad049cfcdee43418e68fd280

https://git.kernel.org/pub/scm/linux/kernel/git/spacemit/linux.git

(With slightly ajdust the commit message)

Best regards,
-- 
Yixun Lan <dlan@kernel.org>
