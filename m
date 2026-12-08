Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765897;
	b=Cq5cbKJk65hUEYiqAv2EiSsPvN7KlJl4cm9BBCW31nqUNMEQkERUOyoHHkYCdAemx0F8
	 uEWhzGREemFsxF49R4kK2QAe2XP+rJXkVQdQlwORYyZiTn63Jw9OBK6I2gtPdDCYbHuL0
	 N6WphmV3M0BeqDraqiHDlSBMN8WwwNPbM6fnVlql+9StemtuLG4T/h3XxDHYRpQA6mUW8
	 601Tm+0t/XY3Tb4OhV4PQoTmXGdkrm3YHgXWI9QDH/w3qvj0yrbQ/hV4TInMsyMp7LNHg
	 7JT0rvZ92Vq50J1BjzFrqkRyiiDZRCJarMz5GGlUNgYbsU957VPW3KIgcuAoQgf9ecg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765897;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=iKecUkbd2mB1rO/nAl2ekFcQDPdaQEnqKToEHs6NcCM=;
	b=XiVMEw8bTM0/ttsYjMipamyqAgVuK3Wk2HA6CbaOihioNi978RiCnp3QaCA1kd9Exe/E
	 7HRnKrmQ2HOgJ7UPCmYZjAML3oqCkVryByazh7rDu4Fpzn10LBJVj7uT5vkpiDWWfKCau
	 iFxLf7s9cEcwPoaY8117fYCG00BidwdRwof31B5vBpsbISME7VdrjBMYqc3AwRYuAQkiJ
	 G8U6PK1lKk+bi7cVN+xaY14YnagXycmGlTsbLMOWLo+GMcyRygRKIW8nvGcKXDvBnyMvM
	 8xVi3DdH4rkpminZOV+SfEI2U65Cg+PLiX5ul67ZC35JfL3qZ+3scQeDSSEws0yC3CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=17z5WHKw;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23D68606A330;
	Tue,  8 Dec 2026 21:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23D68606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=17z5WHKw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=iKecUkbd2mB1rO/nAl2ekFcQDPdaQEnqKToEHs6NcCM=; b=17z5WHKwo5BQYZ9Zy1LhkpzWPB
	8UKQoV6zGvdc2iZQGWjGP3Xn3Zs67Jv6oU0VhP8pRKQKwli5cSMFOdaPdrLx2lkpA4KqatmQwb1WA
	xjuI0TP0R4b+xxDDQ9sM1erx3oPQH6KGHVXDdHiu7t2f+lG7fFTUE25yWUboZ8UF0dGpjIAfU3sI4
	A24aaKuFrqX6XHi0/Z14Q5yCiA6693C3jmj20i9232XyZO9xUZ7zU7W2+H1GWk9oY65CFTlnoNTl7
	RQxZyEXQTgpxlFGdGOs2w0LO1j7XLx39aEec68xCmQCUDz4FhqLjHKSzhMtCMg+GxKnr8j/Y1DF9L
	6KJd1Q4A==;
From: Heiko Stuebner <heiko@sntech.de>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Igor Velkov <iav@iav.lv>
Cc: Heiko Stuebner <heiko@sntech.de>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: rockchip: Keep the PCIe power of Kobol Helios64 on
Date: Tue,  8 Dec 2026 22:37:58 +0100
Message-ID: <179676587326.2470885.1614317076832690833.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261118-helios64-pcie-always-on-v1-1-b77dcf4f01b4@iav.lv>
References: <20261118-helios64-pcie-always-on-v1-1-b77dcf4f01b4@iav.lv>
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


On Wed, 18 Nov 2026 23:01:05 +0000, Igor Velkov wrote:
> The JMB585 SATA controller needs PERST# high for about 60 ms after its
> supply comes up. If PERST# is low at power-on, the chip stays dead
> until the next power cycle.
> 
> At boot pcie_power is already on and PERST# is pulled high, so the
> driver only pulses PERST# on a running chip. On unbind the driver
> switches pcie_power off; on bind it asserts PERST# before it switches
> the supply back on, and the link never trains (LTSSM in Detect.Active).
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: rockchip: Keep the PCIe power of Kobol Helios64 on
      commit: d1102aa3fb6fe0769c156dba7967aef523fd9cd2

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>
