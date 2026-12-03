Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796262040;
	b=gFIIrH23AdQYOLjwBqLy3CReIiwEms/sZGOVwWUHBvCErmJUgRAI+EaDXnB+v5p+kfwO
	 xZ037/ZXhy45Guqaj0LMoh62mr8jqbqqewsI0yCtSOKzjm4Lilz711yz032wIJejkXW4d
	 E4p8J0G1L+TBGm71uUfTrztLhuvsk1mUOazCjJLyTCC1Tsv3+9O6A3JTanhiY+hJB4WNd
	 gAujor8vvfmIYRzKuQ5c0qSulCK7sqBNkFB9Aqa8Dk7+r5vfiySZGaoeBJCZZi//tYqGh
	 GIg7DHlLpbuKpKegBX+dH8bIBR3tUj4qtFHrTO1G0sx8Grbg88mUk0ti7P49VKt++xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796262040;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=huC0mFuE9hgIizHPyb9CsOzvHs54HVj3+0iJOPmXQNs=;
	b=s2U4JI9thkMESj5Jd5tuk0YdPVFHS2xkEmymUVzBp4WcY7m3RxGnk0jjVPwDRYjHlO+O
	 ic9kjBJqxy1z7hnJUeSdh3kPhpAFa2dKMRklxKKuPpR0cnostAgeAgerc53Fz0cOGZwud
	 G1mvse2fEWBKcAh95rUfvdwKyKOGho32VuERYmv11hw5yElRR+iyWSORRNImRGlhoFFoU
	 +m7efLYfnScfnBnC6kEKEsK01kTZ+kjVHt6cUDtAyDwTl6ct/jpHncvV+siJjHMvzE0+3
	 1325vQ8gUH7yV/8caWqiWEVGLMzSScJAkvEdVnyiLaJpVPY5QoWrwSykLb7jmpuFk7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iPHA27A3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBBB6606A322;
	Thu,  3 Dec 2026 01:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iPHA27A3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DA731F000C1;
	Thu,  3 Dec 2026 01:40:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796262040;
	bh=huC0mFuE9hgIizHPyb9CsOzvHs54HVj3+0iJOPmXQNs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iPHA27A3ZlnIyveI2LKt5bTUWYwuG2Ok/io7gsNnr3XIGXMPe3ynWQXe6z3pWGYAh
	 7kdd7aejanOpCpKAj1iENAwN4rdD/BLIvbCoWE+IvDx4UZ0fZfo5Al8oqO+e7/z72e
	 RxEcmhd/i6+vU2njwIV1oWgn1SESTCL8Qbszv9i1lOWd6cThxdNWeFEy0Qi6pSFnf8
	 tqCuaAvxAIncSKZq8TppPq7iais0aeNmtNfeLPH7yNQ4hPDPh8qpQKDAFT6oSCKNm9
	 6WQn9w8aeBpKTXZAV2/jZESj5RwmvfqMPo0mfqD8GXP0aCIYOIUPUIMEv3quMpGwhd
	 G3VjDKbhCkIyQ==
From: Yixun Lan <dlan@kernel.org>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Hung-Chun Tseng <alan.tseng.cs@gmail.com>
Cc: Yixun Lan <dlan@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	E Shattow <e@freeshell.de>,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] riscv: dts: spacemit: mark K1 boot nodes bootph-pre-ram
Date: Thu,  3 Dec 2026 01:40:34 +0000
Message-ID: <179621270331.1046624.5197123054883667308.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261024092558.143621-1-alan.tseng.cs@gmail.com>
References: <20261024092558.143621-1-alan.tseng.cs@gmail.com>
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


On Sat, 24 Oct 2026 17:25:56 +0800, Hung-Chun Tseng wrote:
> On the SpacemiT K1 the BootROM loads the next boot stage into SRAM, and
> that stage sets up DRAM. This series marks the nodes it needs for that
> bootph-pre-ram: the SoC clocks, UART, boot media and the two I2C buses
> in k1.dtsi, and the board EEPROM (which holds the DRAM configuration),
> the PMIC rails and the SPI NOR in the board files.
> 
> The vendor confirmed that the BootROM itself does not access the
> EEPROM [1]. It is tagged because bootph-pre-ram covers the phase that
> sets up SDRAM, and DRAM cannot be trained without it.
> 
> [...]

Applied to SpacemiT SoC tree at 'dt-for-next' branch, thanks!

[1/2] riscv: dts: spacemit: k1: mark boot-critical SoC nodes bootph-pre-ram
      commit: bfce125f1a9d61b3120973caa02f464d61d2d6aa
[2/2] riscv: dts: spacemit: mark K1 board boot devices bootph-pre-ram
      commit: bbc743e6ff16746fc2ec9654b64d64906151552d

https://git.kernel.org/pub/scm/linux/kernel/git/spacemit/linux.git

Best regards,
-- 
Yixun Lan <dlan@kernel.org>
