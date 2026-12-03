Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286393;
	b=f+bWV/SJQgRZMt5tQDtnMe0qEBct4n+yKkqpVgKjOeAQXcsqs+Hh6DGenD9dgv1W3IDV
	 z8Pb80kw6/KCKSRtXQRU7I6ui4syQLjaajw+GOOF8EsP8jg5SeIMxHR9XAALeLu/BUnLt
	 2CJqee7SYN98u4XwWLtwkACIcmVyQukCXPfPUndFKmtLAgCc9FKO80jFVcvwdHPM8hoUm
	 QtXKD2wjVXC78ErtTWZNqhKStgkW5fH1adSh7F9Y/Qc/O1EA65CF6TCFHqEZRgoirYwA/
	 8DZX7rXPIusbjrHpkibUDkIljsKa8DBdTupO7XKCV5DsYkcE+gg+BUPAzMlrfB3Ie6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286393;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=2YsT0AHH2C0b9L6CNP4Q0/1yP7LYgxsPsL9c8Dnvo1o=;
	b=ZKIeKhiHD0AcqJpZwCtQ5GO9TEjEDn1Je4g463MFwSkU6tue5pFiECptqJQyw/aYS30l
	 HUAsMmAxcFK57+bLMhVSJs2NmC5wKmmZWMlhjouPTvWs08uC1gnj00QOS3gwncuOLm+9f
	 jTJBLcnWZIRwlKnA/AHvvyeXThO6cjsU49H0Nrl3J1iEzR2ZznijHWYVWcZb79rLKGIXl
	 8hiA7TBlLDqSJpllY8fi+CW8swPvSkO2CEWlAujK6mP4i3HBv79F6g9qD3A744wsTDDhL
	 7LZvwrKSCNSWFZH1KOqzEKOy4fDE9DMv5DPt1U+Vn7rJoRn8QihrEemXjzhmTOczAeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=PNi8aE3l;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=a+ClWVM4;
	arc=none smtp.remote-ip=103.168.172.139
Received: from flow-a4-smtp.messagingengine.com (flow-a4-smtp.messagingengine.com [103.168.172.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95AF5606A6A0
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95AF5606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=PNi8aE3l;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=a+ClWVM4
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id A980313802D6
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 03:26:31 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Thu, 03 Dec 2026 03:26:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796286385;
	 x=1796289985; bh=2YsT0AHH2C0b9L6CNP4Q0/1yP7LYgxsPsL9c8Dnvo1o=; b=
	PNi8aE3lvHgzcdVBFx3e91Di0RHptR/UtIXzb1DLhdbOonvY+Am3UvEjPvsk4u6z
	7NbzPcM70vd2AQ21zLhRlz+6Bztyzzcq4R5N8xiww1jEd1zFjMTNVWDBWrvHFBq/
	Vz37Hx2jwgFlXeweggN8gUUJmv1BXgJIGfNrr8HbvQSKZgREhI+1SWgxsvIGHYv2
	XbJ32qaiUJbKcsAlTdzQNqFW22Kz4umleMrQsuIHmfC0cZqVJABoQLItY1ndWe98
	VrRxI3561miJtv2zTdTR3uK+ot8bh4LsxLBjk+BIZ0GgZ3fXPyM8kW2+DUmsrBPT
	96kdqSwenxL1ltEYw66uJQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796286385; x=
	1796289985; bh=2YsT0AHH2C0b9L6CNP4Q0/1yP7LYgxsPsL9c8Dnvo1o=; b=a
	+ClWVM4I0e6wGAwAffMp2h+s6eJV1sZmHAdbVWR9LQM2+NFknMo2ptezZXMtcELK
	YKtYVmIw4HLk83NQUjTO5AKiwuac3JW4woj470cQ18TNdWPPtWaOpMg16yd407Cu
	2r52sJGtg4f+cveoZEE4lhbKY3UxAWF1IAl7fTaZRM+IRG8T6qhWjCZ06vrlCAER
	LAL9VWBiMC0ey/h1zG9k8keauww9DIlspu5NQYRp9cVNnjIcBRgaXUGlM/+a79y8
	xmoGs8SrpT9jf3XslMp+r+8RZtIJSyO+qb4j8k/q8ahoYkskMdvO/S1FWfhSzlUb
	g4k3F47cTjgd2hS1m1BKA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796286385; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:EXIYvOP0hkdJNSIrcmiKNMr+oh6WYVtTIFBwPXH+dCFgrfg
	BYGdYwBdXNxsBAvhuVglm7tZTOK8nmSzYDe6/aGQ/ZVkFiJvWDPQacAv+riHKgTo
	7AjZvMceuDkZbYSqn6SdO/Z4nBIeYvL2LVaLHl0d03gGqb2dogAf+gfswbmoT3Ib
	m4u1015NYlstlF7rWm08BArOSvoQMZnv/2AFiv5oQN1eIlztwYrtGhZoly/FzNGn
	iyp92lLwF8K23A3zOfdk3WycoOsM/pWE7kfl+jg/oq1PwdCmeHOVZM9zSF9c6RUB
	5Onj4aEDfd33sGuj/dOQcGalyy9wLV9xXz9H0ZA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:8qUejsGkPD+sLq5ZKfBS0QtUInKHBcELSLeHFYjMawM=:LUHzohodHkZxmN0TONgJrC3hqW8XRVPQZYuIbQnew0E=;
X-ME-Sender: <xms:ricRa7WurVDrvWJyLcxujgPHEHrIJ7XlnsSjYFFf5ECiq7_bDT-duQ>
    <xme:ricRa-bUVEVHn1tjmjckg2p4yvZ1A3MK54Q9xLdH8rKWTox3TBWZdjr07GhhjrzFS
    vs6VqUVzPVeBT-FBwujjtSGA7V-VT6EYqpsLK8iV8w1IKyDN2bb3sY>
X-ME-Proxy-Cause: dmFkZTEeKGBt6JSt5K8o6qb33WrRVrv3WA15uW9lmgNJcIFDHw+SAhbXeDyzt+/liAheYL
    CB39ALPQeSE12nIVkVSSk3FceJ9PEoS/ur2SVKzwG4PyFghjWfZMz358ZjX5H6Q88Z6Xod
    T97ktS15jbaa5BwfN661i44LrZ/drg8TOfTFwl9M5n+jNNDYOQ/VwAeFcsVAhsspgiCXOL
    u9KNRUO59PlZOnlfCQ19e135sMtr+el8wpj/W64fZ8YDnsdv5eUJZLpE1PrvZoNp74lcB5
    xbPVNeRe2Qd/5y9IMT/2HyDnPH5OLC+CdwjAAQuYjSfWrxyKMRTKROL4wiWJ2ZJN0FsOr7
    +0iPd8bvDR0xrynmTQtEyCWjTazkpF/Per8cCc+WOoJbQ3i2icikJL3ZLb/ZB8Kv65eZUF
    3awc0xuwGNNPndj7Hqs1w9Wq5jww7iRSNrUcvyiHxuLS+C46EfY05umoJL0cD34OWYTAaz
    gbT/CXzqS/8OIHWBe5BwN2hsU4X0yAzlk8NLZebYQ5fXltobkr2YWBRx1sP8cu6Tts83G8
    E1NVKQhx1FBIw7X5O6vv8iy4x9kcwhMhmyBZgX3bEQTACVyfSafi4HqN5HeuHUkAQxRLAn
    h77kDxDu1dniG6Tqc0A9QJ0Sx85WSqcx38pTDg6tQCZp/q/Mhi30FxckruJQ
X-ME-Proxy: <xmx:sCcRazj5TyZ00-c5ZJBWvBNN-TDZw9fZvKiro9gOQIWW145Qb7V-kQ>
    <xmx:sCcRa0kAEVyJnIAVjKsNv65T2WWuho2YBt7AASNLAyZFI61SovaQwg>
    <xmx:sCcRawM1q0v-RBYevUKsZpZ5B3etgddko5zPf7_XJzJyl7TDzMcodQ>
    <xmx:sCcRa3HVBcWlrTGtD7ZLOzs-qKiVifAB2HmAau2DNtSal-1QJGYKEA>
    <xmx:sScRazqcYw6BJATUXdGEtqgiPwZf3mDyrIrhq0S9hltLS-ublLHb0CKA>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id DC599F8009E; Thu,  3 Dec 2026 03:26:22 -0500 (EST)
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
X-ThreadId: A_ORz6yItLwZ
Date: Thu, 03 Dec 2026 09:26:02 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Lad Prabhakar" <prabhakar.mahadev-lad.rj@bp.renesas.com>,
 Prabhakar <prabhakar.csengg@gmail.com>
Cc: "Magnus Damm" <magnus.damm@gmail.com>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>,
 "Cosmin Tanislav" <cosmin-gabriel.tanislav.xa@renesas.com>,
 "linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
 "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 Prabhakar <prabhakar.csengg+renesas@gmail.com>,
 "Biju Das" <biju.das.jz@bp.renesas.com>,
 "Fabrizio Castro" <fabrizio.castro.jz@renesas.com>
Message-Id: <b044bcee-efaf-4d44-8870-060e2b436120@app.fastmail.com>
In-Reply-To: 
 <TY4PR01MB4439297A38953121F8BA3837DFAA4C2@TY4PR01MB443929.jpnprd01.prod.outlook.com>
References: <20260929124829.237997-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <20260929124829.237997-3-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <CAMuHMdUCfhgLT19hyARVdQMkpv-=5ULPpaG4=631NXDoYxCz6w@mail.gmail.com>
 <TY4PR01MB4439297A38953121F8BA3837DFAA4C2@TY4PR01MB443929.jpnprd01.prod.outlook.com>
Subject: Re: [PATCH 2/4] arm64: dts: renesas: r9a09g056: Add ADC nodes
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Prabhakar,

On Wed, Dec 2, 2026, at 17:51, Prabhakar Mahadev Lad wrote:
>> From: Geert Uytterhoeven <geert@linux-m68k.org>
>> On Tue, 29 Sept 2026 at 14:48, Prabhakar <prabhakar.csengg@gmail.com>
>> wrote:
>> > From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>> >
>> > Add the three ADC device nodes to the RZ/V2N SoC DTSI.
>> >
>> > Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>> 
>> Thanks for your patch!
>> 
>> > --- a/arch/arm64/boot/dts/renesas/r9a09g056.dtsi
>> > +++ b/arch/arm64/boot/dts/renesas/r9a09g056.dtsi
>> > @@ -626,6 +626,150 @@ wdt1: watchdog@14400000 {
>> >                         status = "disabled";
>> >                 };
>> >
>> > +               adc0: adc@11c00000 {
>> 
>> Please preserve sort order.
>> 
> I will fix that and send a v2 (along with patch #4)

No need to resend, I will fix that while applying.

>> > +               adc1: adc@11c02800 {
>> > +                       compatible = "renesas,r9a09g056-adc",
>> > + "renesas,r9a09g057-adc";
>> 
>> > +                       dmas = <&dmac0 0x25b5>, <&dmac1 0x25b5>, <&dmac2
>> 0x25b5>,
>> > +                              <&dmac3 0x25b5>, <&dmac4 0x25b5>;
>> 
>> 
>> > +               adc2: adc@11c02c00 {
>> 
>> > +                       dmas = <&dmac0 0x25ba>, <&dmac1 0x25ba>, <&dmac2
>> 0x25ba>,
>> > +                              <&dmac3 0x25ba>, <&dmac4 0x25ba>;
>> 
>> I can't find the MID/RID values for the second and third instance.
>> Largest DkRQ_SELn value documented in Table 4.7-22 ("DMA Transfer Request
>> Detection Operation Setting Table") is 0x1b4?
>> 
> This info is missing in the current HW manual the next updated manual
> should have the updated info. I got the below info from HW team[0]
>
> [0] https://github.com/prabhakarlad/img/blob/main/adc-dmac.png

OK, thanks!

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
i.e. will queue in renesas-devel for v7.5.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
