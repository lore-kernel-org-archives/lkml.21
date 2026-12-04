Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389881;
	b=IGdFzQtOSdSwV3lWJom4SKms/kPjFDRtuZFn+ym7SOaN1/Ih4kgLt7aICjMmZRhzbm3G
	 HMeQtDrmQ4UKhvZCOMxc+8YlBrQNI/fmm8zRryV6WUMdSYRkg8gg8cIIC0twdcnaL87dx
	 XyyeFsmxVHi+K9S+3qOlitoLCw+O76oLsYk0LR414JDalh5Bw7TLoiL6mZuE8xKnP2OAE
	 7fn9xqS3cwEv7QtlPY3P0r4qjqDPMoeSVZdG61PIhIjdh6y7eMwSzxgS/9h/d2L+rkbWJ
	 F5XBe3UodtPIrbP3pAouVJxazLvXopOF5VELvDxs8XgFG4QkZUi7tlY/TdDQMSVAPsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389881;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=QOCHHqpjRa/oLy/1PQ00Ito0hlTKnhxRpIiW1VBB4p8=;
	b=qljmOemQEhcQUL2W/IftDYaxhPVsKJC+Xf+TblevcqYnPaHuRceugtoI/98v9PQ9fcW0
	 keGUqXnBLsWmPbmRp4NWn2P1Eb1/YqJbEuRDyXAKd4gqSk0bI5n+fbbX4hFFCa1vUD9gm
	 DMimoGCm/dpWMnheUcG5OJOONBpXfS4N8leZeguFgdwo88sspNsDuThjLatLLBq+wHXI3
	 Fr6xz7VXPSeSpElEdHBXQ90Hsz47ZjrZEfORk/fFhMcsx9YeS932Ban9CgC8+w2Fi7bLk
	 s1ORwaFZ3/vUJ9W7GssVURPnhCobe+5RRKzePe5+erbGAbkMUA4z0+aGu94uFCK8qtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=FtlWKdFv;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=rSqX49yY;
	arc=none smtp.remote-ip=202.12.124.145
Received: from fout-b2-smtp.messagingengine.com (fout-b2-smtp.messagingengine.com [202.12.124.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D219606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 13:11:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D219606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=FtlWKdFv;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=rSqX49yY
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.stl.internal (Postfix) with ESMTP id ACDDA1D0014D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 08:11:19 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Fri, 04 Dec 2026 08:11:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796389869;
	 x=1796476269; bh=QOCHHqpjRa/oLy/1PQ00Ito0hlTKnhxRpIiW1VBB4p8=; b=
	FtlWKdFvJh8b8ksBpbSKB0y78M/IdXAz56MKRDbWh3Q8/gpbumuES9V2ukr54WGI
	JG60Ri3koYwHeicOvNR7PAk7akqttyDaGPc7tQAw3DHkvi7nwHHarC9ilGPd2TdC
	Mh3EfseYnYUPsJE5/dMTWlBLqLKdfuiP81r6UrQHP24t/lZpqX6OUrnzPBZ2nAV8
	1TyPyLVYEMqqgjyJCtlWvLKPV6i3zGmOOzS000TebvPZWwM4/2afbmnLd3cFCgze
	Y1OWEZrtjADqzIxXVp3XlQqP4qwQXRO163nefagzA8MCvq2GRhwTQbBGOU/dKyuf
	oilZzj6z4IRIV1xpUKGdSg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796389869; x=
	1796476269; bh=QOCHHqpjRa/oLy/1PQ00Ito0hlTKnhxRpIiW1VBB4p8=; b=r
	SqX49yYZqyN5lrvJbwGoo+nIPu9mKO/unAIU+tGPkXRL1FPac9KXo8BcBf0l4bcB
	yp6kYFgpC93jCicbgNsWkBpawO8bc2K5sChy482GLpX+UCAFgWY2Rk/N5JZbL6uQ
	A+9qXOMTcXCWy3LU8zCmJGyheimQRnK60xPljRFeOJchF9IAx/hSTQJWXvf9U8BY
	mIHxcOZNVBDgSCVt5OJxBo7YJc6P7s9bO7OYdohC+dJ1wZJwvuUTwYIko2mSmSwN
	KimV+NfLSZ2oSt3szCkQLCe/FKFMlVu9k2rMzZr+w+WPn/4W/dCprHpTNcYm3MHT
	5EUkDNmlXW1PtxltVFzSQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796389869; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:ZfqYyAwI2pKdySg3O7IDiQ5WbFfjjSzuEjIncYDrTqNfPHV
	8NYeSf3noPFeZhKzgORkI1A9/lKJMYRaC6RhfgVGTMGB9J+oeUqVcV5v08QZBQXd
	Bg7bDcY/hQ9PQDIRjnqSbHkrpQ2egxNkgxGPwGUXjyWykmP/yZ2N9EScFlOszhn1
	PgtF3kv+wG3eUIZTQW78oDCt6LunaQkzYoPHBdCwN7idvNr9FujMBEqfnHkEk6c0
	FbhjEenJYAhcvSO74GcYleFjBtz2TToeO4j0NbyExjZIXWct2TEGBfkq4ddyhaLl
	ZMQsM8gKvApC9XSrtNz4IKYQBozeRGhQPZ9cNZg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:gO8SuFhSNueUzoD9VBa9QrepO8N/C17W7GM/GoPuSmc=:UnjT8t2Vl6oIeClo311DHS+Y0jPATwSZm1HS/gXaP1Y=;
X-ME-Sender: <xms:6bsSa4l3G-3lpqvzFkP0JpjETWqHC2PG1Ria30-AleNXsQ55ok40WQ>
    <xme:6bsSayrP8X3WuFbRZTy5zE_2cnQxK2XZbAbKFkovzMAAloSkfaSyZet1M6bfWWXqt
    2OmJy0XYoQIbNZljzU2H821Q0JjjlP4guPRff6fy7oTeDI7HzDpgpPF>
X-ME-Proxy-Cause: dmFkZTG4PAfAc1CUnJ/1oS741Zqbqud3XjDlSRO0nI4XtgTKTB232iW+S1gV77eDmJbFC9
    rm9CVYR9r3svJ3mU/0kxYUHmAco2QXQuWVBCzsPfnhigvPlw8CEPXWaemZpYKtdhDvI6ik
    uJqPkGvV+UgPVzDqGst5dKtiXJcBNdLIT4RWDJDEVJe3vglnn8yBJQ/ySuFTLtsbTUc/2V
    kH89ZHJFbgvHR3d9zJejikwYnGTxVPWX4BW8+7PyY/GQ+4hqrFeohP18IsGsJOwped3Pz9
    Fj3QCzqRO9erXeN8VVtIO792z+MEWMMm0PeH/X51eAHMUSPHabsyNFtA/dZw0YpbZh3/A7
    nRdAoHAfx6XSXloQJGFjNPauzvCVvsk6Qe46+PeXCpbAIY8aQyX6eFIERsJzMgawuls6kq
    2gFzfNYCkAAalGfIOG25ijK4p/U98sQFnkdKWh84vg5WNsh5dr9GUMVTC49eBsqOYygqVW
    hd3lVzdmMz00S+uNt9XhU1+VMionAfeqPyNToufjUzAGwePRGlMXYOIK/nlAy2IPmrX5e9
    WJDQxFgyvCxpzEL4lqkKxj4lPZlJ/9dgCvqnZJFMm/7Mi9rMTlj0n+iUR3XxmHw+Lhz838
    om4w/Lntc6iLTR2EHTo4ai4XOcp0DwgPcmcco026He/o/gU/cnf60n9KqHAQ
X-ME-Proxy: <xmx:67sSaxsXUx812fasQMx1c8pozyp8df9eGROcipPyF4LmsUPCeTZOlg>
    <xmx:67sSa7aWP_DRPz0UntpAqclmzAiOsd3nNbkgeDh22fqgphni8s40RA>
    <xmx:67sSa1G17w5AkBOrFYnpIUyvFPfogzJmyU-GMl66y-zv7tdttshmRQ>
    <xmx:67sSa2rDJMufZcDkAtWIF_pOXWSCfUGRbFGWKKjQjGJbSZkREKzmFQ>
    <xmx:7bsSa5qwtBU2gL9X2zZYzqd0OMnFoBHS8twDGrc6ihpzWn8NJ_pbeXf6>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 7BD2732A0099; Fri,  4 Dec 2026 08:11:05 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: ASOO244DLyLR
Date: Fri, 04 Dec 2026 14:09:29 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Harry Bit" <idleassetsd@gmail.com>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Will Deacon" <will@kernel.org>,
 "Mark Rutland" <mark.rutland@arm.com>,
 "Catalin Marinas" <catalin.marinas@arm.com>,
 "Alexandre Belloni" <alexandre.belloni@bootlin.com>,
 "Linus Walleij" <linusw@kernel.org>
Cc: "Drew Fustini" <fustini@kernel.org>,
 "Lorenzo Pieralisi" <lpieralisi@kernel.org>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org,
 soc@lists.linux.dev, linux-kernel@vger.kernel.org
Message-Id: <0791f7d3-67d7-4146-8f05-b70a7ece1a7f@app.fastmail.com>
In-Reply-To: <20261204005905.29740-1-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
Subject: Re: [PATCH v3 0/9] arm64: phytium: add minimal PE2204 SoC and Phytium Pi V2.1
 support
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Dec 4, 2026, at 01:58, Harry Bit wrote:
> This series introduces initial minimal bootable support for the Phytium
> PE2204 (E2000Q) ARMv8 SoC and the Phytium Pi V2.1 single-board computer,
> following the SoC subsystem upstreaming guidelines
> (Documentation/process/maintainer-soc.rst):
>
>   1. Add the 'phytium' vendor prefix binding (Acked-by Krzysztof Kozlowski).
>   2. Document the Phytium FTC310 and FTC664 CPU compatibles.
>   3. Document the Phytium FTC310 and FTC664 PMU compatibles.
>   4. Document the Phytium PE2204 SoC and Phytium Pi V2.1 board bindings.
>   5. Add the ARCH_PHYTIUM arm64 platform Kconfig option.
>   6. Add FTC310 and FTC664 PMUv3 support to drivers/perf/arm_pmuv3.
>   7. Add minimal bootable PE2204 SoC dtsi and Phytium Pi V2.1 board dts
>      (CPUs, PSCI, one PMU per CPU type with GICv3 PPI partitions,
>      GICv3/ITS, architected timer, memory, firmware reserved-memory,
>      and PL011 UART console).
>   8. Enable CONFIG_ARCH_PHYTIUM in arm64 defconfig.
>   9. Add the ARM/PHYTIUM ARCHITECTURE MAINTAINERS entry.
>
> The series is intended for community review first and subsequent merge
> through the SoC tree once reviewed and acked by the arm-perf maintainers
> for patches 3 and 6.

Hi Harry,

I see nothing wrong with your patches, and I would certainly
welcome a port for this SoC, but I am worried about your ability
to maintain this longer term: Your name and email address do not
show up anywhere else on the internet before this submission, so
I suspect that you are either using a fake identity, or you
have no prior experience with the code base and are just sending
someone else's work under your name.

Can you tell us a bit about yourself, what your interest in this
platform is and what you plan to do for the remaining device
drivers? Do you have a git tree with a complete port that you
maintain somewhere? Are any distros using that kernel?
Are you coordinating this with the maintainers of the
https://gitee.com/phytium_embedded/phytium-linux-kernel tree?

     Arnd
