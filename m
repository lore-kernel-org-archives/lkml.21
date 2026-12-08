Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754316;
	b=V0ZIr/IbdZbmEtNx4lLtDGYoLWXapvUpL2eVXweayug5bbM06NDwjKrZ7WHpsA9uV7DG
	 UZ9XRGRHapzIpX6XPq4xOGm/5ac18LSe1CPBcusNuCBWbmMAhHd7Y99OfFVA5Dm+PYjgX
	 bejCO42uBBDoaskpZDVIslqiaYzWlSQQaWZBiFSW9jtilQUd7EAh78Zc9Wrcx8im6ODjN
	 ovBLXwXeYgcBXg/OuRmHxwQU2iRmmPqtguglALBHq91WOslOy/zjzhmRfU1lY2YnrW4wV
	 6RwOhd3BBj1uL1vB4NZpixywob1nU+NHDaIQrYo/YEom85cGC7nJ2VLvHrLpWnhchRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754316;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=S0iYqrY7cJcEEmp0HxKkI78n8Xbz/REmb8z1E63q7jI=;
	b=Goix6TGXDT8kEdkGGWKrwJhK4JehpG47k854vBb8dlj/N8m62k5rzOM4zWkGGr/nQUMy
	 jLAs5ykNHYxa59r+TV00KSYOMidkxG76i7GSBvu2szoQ3RJYkA4s+Zcmf6nXj4gG/+LQ6
	 9Z2RsnHaw/m7bgh5ADpid1jSKhVcGPuTYrlfJrT2Gpn5SuekpzZTL0Qn34SfmGzkzxkPl
	 AOBA+KFtAsp4RwwwaKTPyEYLR3C6xUHHN9gv2P3AR0hD6gd/t3Up/nbcrqX2Z636OAVmt
	 mCEcgJW6wOU7MQb/jvFZyuNPCvwulRzyH1c0bz+EEEjN9Msyy85j06VAZK7chNuxojA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=i+kcRR6B;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC4B2606A33B
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:25:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC4B2606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=i+kcRR6B
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id B9C524E4190B;
	Tue,  8 Dec 2026 18:25:12 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 70F9660259;
	Tue,  8 Dec 2026 18:25:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id DF19111ED0085;
	Tue, 08 Dec 2026 19:24:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796754306; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=S0iYqrY7cJcEEmp0HxKkI78n8Xbz/REmb8z1E63q7jI=;
	b=i+kcRR6BKvQkjdj4rCEP6VJOiis/onKs2U+l4/4tOWwkOklIRR2uvNpVThQImV58zv+Z8n
	vLrZtoxqdg39vQNY9t/M8bfBe5ERb27YI2jcHuN6JpZoOBGInHI99qf2psjzgcc4X/Date
	URMsAh82cf3urAElrHxUJCptLptEJbV5qA1m0u7H1cHQdUzaPLDtRib1nZnQcHgU2mCjWA
	5PbNlHdSWzpVvZY50JxXVpp882hoJDYoXL7Stl+o7Tb4FqOPl9HtMkoP5bADB8T6UhDerT
	f3yUan+4B2ow91nJ0+UPex2FY8MyVzvhTpnTTHp7LlE9L9j4Br2nS17tq3QkSQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Lee Jones <lee@kernel.org>
Cc: Jacky Huang <ychuang3@nuvoton.com>,  Shan-Chun Hung
 <schung@nuvoton.com>,  linux-arm-kernel@lists.infradead.org,
  linux-kernel@vger.kernel.org,  Abhishek Sahu <absahu@codeaurora.org>,
  Andy Gross <agross@codeaurora.org>,  Archit Taneja
 <architt@codeaurora.org>,  Artem Bityutskiy
 <artem.bityutskiy@linux.intel.com>,  Bastian Hecht
 <hechtb@googlemail.com>,  Boris Brezillon <bbrezillon@kernel.org>,  Brian
 Norris <computersforpeace@gmail.com>,  David Woodhouse
 <David.Woodhouse@intel.com>,  Gabor Juhos <j4g8y7@gmail.com>,  Guennadi
 Liakhovetski <g.liakhovetski@gmx.de>,  Harvey Hunt
 <harveyhuntnexus@gmail.com>,  Hui-Ping Chen <hpchen0nvt@gmail.com>,  Kees
 Cook <kees+treewide@kernel.org>,  linux-arm-msm@vger.kernel.org,
  linux-mips@vger.kernel.org,  linux-mtd@lists.infradead.org,  Manivannan
 Sadhasivam <mani@kernel.org>,  Md Sadre Alam <quic_mdalam@quicinc.com>,
  Paul Cercueil <paul@crapouillou.net>,  Richard Weinberger
 <richard@nod.at>,  Stephen Boyd <sboyd@codeaurora.org>,  Vignesh
 Raghavendra <vigneshr@ti.com>,  Vipin Kumar <vipin.kumar@st.com>,  Viresh
 Kumar <vireshk@kernel.org>
Subject: Re: [PATCH 00/10] mtd: nand: Fix 10 critical and high bugs across
 NAND drivers
In-Reply-To: <20261208140620.GW12361@kernel.org> (Lee Jones's message of "Tue,
	8 Dec 2026 14:06:20 +0000")
References: <20261207133948.3527519-1-lee@kernel.org>
	<87se086p5y.fsf@bootlin.com> <20261208140620.GW12361@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 08 Dec 2026 19:24:54 +0100
Message-ID: <87bj6v7hqh.fsf@bootlin.com>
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
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3

On 08/12/2026 at 14:06:20 GMT, Lee Jones <lee@kernel.org> wrote:

> On Tue, 08 Dec 2026, Miquel Raynal wrote:
>
>> Hi Lee,
>>=20
>> On 07/12/2026 at 13:38:53 GMT, Lee Jones <lee@kernel.org> wrote:
>>=20
>> > These issues were reported by Sashiko.
>> >
>> > This series addresses ten critical and high issues across Ingenic,
>> > Qualcomm, QPIC, Renesas FLCTL, FSMC, and Nuvoton MA35D1 NAND drivers,
>> > grouped by driver.  The fixes cover ECC register offsets, return codes,
>> > and buffer bounds, raw read and bad-block error handling, command
>> > descriptor validation, DMA completion and unmap paths, and per-chip
>> > subpage buffer allocation.
>>=20
>> Thanks for addressing those. I believe patches 2, 4, 5, 7, 8 are fine
>> (at least), there is a bit of rework required on the others so I'll let
>> you set up a v2 for that.
>
> Would you like me to submit the whole set again, or just the reworked one=
s?

I haven't picked up any of those patches yet, so please resend the whole
series.

Thanks,
Miqu=C3=A8l
