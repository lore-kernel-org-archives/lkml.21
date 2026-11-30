Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057657;
	b=X26bXTGU9hthHaaIPqPbJIRQSwpThwRs2xlByKKKMKHpz7GtKvsIUc/dxbKJXXGFio7r
	 Q7asHz3cOkFxzHE4Rg0I5Cp2Hu73E8+pSJzLoMSsXn8/OiEyUjvcvqU5qq5KvX7k9815M
	 Lj7cTPzXIWqvTTKmkWTpDgkj7MsQauOQpcZA8Yb/eyovMf0VrDhwikPfVuyqxhmAsQd9d
	 c3zAEOy1isKlzpNsRDbTE3SDygEHATVc9gwU/9j1ueWLS5xzEKo+ovXnZzgOxnic/un5k
	 mrDYnwl2tb5vQGm6yqhKNlzfD5RpzUMLjV8EjV/+R2hr5wMPxNC7jbO7uPY2jaSmH2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057657;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=NjStlu0DsmZe/tsl7TPMCWF4GCt1EYGX85L2w0kMyRA=;
	b=uSk18qkTW9skGJNikpdo/rr4hTS5aNmff7LQAx4E0lLAxPvwOuRKoPWtfJA2EcwpMb6Q
	 LiKU/UW66zCeny3DSPQJkv4aozKDDuY1WxMn/USHuRRGjVaGkGFcZ68q9oLRjzUkONHwY
	 KgBoKTLxXIf442JvNaH+32YaI+evCTIlwT3V/A1/eQnrSUoIhY27GVN45uZ42XCvadkBQ
	 OplTBDXoO/OPBp/1YqgAzEIHahcPnYcmNdgXYVTMyc4sTBTj6aK6Dzjx0L+99L/PJe46o
	 Jjx8I6obCcUthOmQj2KuvKT8EHQsOBbBKOqVO7yIVeorVVIbmHk34v8qacGmZyjl0DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=hKJu0lU0;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b="3CA/XT8W";
	arc=none smtp.remote-ip=103.168.172.141
Received: from flow-a6-smtp.messagingengine.com (flow-a6-smtp.messagingengine.com [103.168.172.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D081F606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:54:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D081F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=hKJu0lU0;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=3CA/XT8W
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id CD50613809BA
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:54:15 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Mon, 30 Nov 2026 11:54:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796057650;
	 x=1796061250; bh=NjStlu0DsmZe/tsl7TPMCWF4GCt1EYGX85L2w0kMyRA=; b=
	hKJu0lU0xD0G46E2t+uweclAfHW61QCtk8CjHKqOgkRF/pHpyiskHUH069/0NYuB
	YWMM/vSR6c91haSUkViqyiNrp80waqF5TSjDRcC1DRbq9ayqUHGkUEtjn7irGQSr
	uKVrlP8kYR0r15fpGTuRtmR0dIS29nLk1U6FJqnFMyJEoASixiizVWtiZN6+ed4u
	5d2IA0QQIfQIvwe6rFgocKSjKS4LDVWMLDHzgo8MKpteQ34ftPmPBx2sen1hlqOK
	hVfI+1MWSZoSNZA6NnrY0pH0GWnXP2oOVJh1Zvljl1ZqMAfPNQs1hT/YxWka5sG3
	/MiVNVA6e+pT3KfWj3Ns6Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796057650; x=
	1796061250; bh=NjStlu0DsmZe/tsl7TPMCWF4GCt1EYGX85L2w0kMyRA=; b=3
	CA/XT8WJ76X+4mmJWJZUpQfXEyjuFEBfIdqHJR8O1pwVIesj/LW3jMxMHPUZGQYe
	/7hg8ITblCR27+ZP2BNB7rMRthKv11NxmRhOxGI+3XQfA/kVYDRczuWtL4LCXR93
	EUTJKRrqALRPgYkPXGgtNGgU7jiMabBkReaadOUbS/Meyy2X4WdEVDLO7YgnR3dc
	lsa2Ut/fbikGVJvaVbNIA/AjPlo78W146NNCFUFeOUfcPHbRk57NZLMO1Xg2BaBq
	RL1D0Cm4pkCeJTnmn1IP3WoiaNOHpqAjQiVO3S7uX0REc6PrfEJosTWortlp2MWZ
	dVA07zjktXDYiYw1oRRyA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796057650; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:K21VBGQg31dF8PJA3dbGx2ImubsGBs4DSagHXVveIVDNdaE
	jVyw/hNLLkADvRe1DykxKrTiEvxgQu5Ew3brKZhxNqJvJ1747DN5SU+mwwoFr5Ex
	e6/OAucBtuWMD4VjSFTONFvgDdhI43At+HTDYPWOQlZwf3QPlo5NZ4cHXofhiRfa
	DylHBCt/cAyC6bCnt+VuUR5+1Mvby2JzDCL/bqf/F3P5Hj2nbRPXroXhtH1dU2FS
	iWgbKZW0638kSpa2u2qE59FjRvvGLRtY68T+KVdG++S2/VfapOQzIgCWFzdlPogd
	xypFrs1cTP332jNlZKHlF9QCSImH14hb3URS3bA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:VrM9skrkEmc2olznN5iFbvSpK9sMiPONabSSkV0akUs=:Fv+Itjwoc4a2VCsNN/X/2FM1uMUq3ZDsy2r0Ui0N7zg=;
X-ME-Sender: <xms:L6oNa6-I2RrfBEQlpdYhaWhYuy9zgIMtwdrwy4o9mbcn97u4Jxrrdw>
    <xme:L6oNa1hAT37dEGfZDdpuaxiecKNigj6b6pl0ip0DFdW79YNEi0jaCROeXBVBK9W-n
    Fx35FSpAebZEvUeiPg9pU2AUD1mQbIjijXnzNrxtTKKEbe9RC5Km94>
X-ME-Proxy-Cause: dmFkZTFDVnTTggqEDH70DcThH/lq9TgsES2p6hAGFrybl9jI6ictQobPuAadvmCSc8WJ6i
    KXtS3fPCFuObjDkdUY18PMoK7sYstPvHNJqpySnm2PivA4lBjzS213vGiqFZq5THh1CPKA
    Ub92QD/QdlJb2EYNrwtVRCSR9tAg9jqe4t7/bqJZNRrRyJshYFCQqdaxw9FOudV6gZyL3U
    mNflLrgisn4YrfnzUVR1LDLnlQvGf8EVnF5WG1GStZPVoP0v2jM5NBSihUVEwlteOaZPO5
    xHjn5ieFQNEp5r4VuTQGi/fGPCLC6cHvbliWUvfXYd6LhCzWSrMde34Gc8MyUEB7imHmXP
    OZwVk3tf0UAddQ0ZGY3HdgAmoAJmVmfLbCAq4VZY+r5kZbVSH3ALQyDOZUXasQ9NMOfm7l
    0AsGhzOTJKK1i9cPdcFdVduv239IZfXSVRxKEe3wxeJruREfSlENRlGiylWUKCm7bKUrrX
    oBH4DmzASOEQ3N3Ua6OvQSmdBQA+75xwx+81GqQQm7BNEQp077NkHYH+4UcFb1Fp/e/64m
    ArItKdIlGaQnIUMFSfujCFUKw+oTMOr06ZdrXar2X+0dNUjCo/dkPVbYVgj9kqKEoGgIZ5
    qQlr5qivY20djiobYWTlpxZj3RxEejsIVMpt/1AqQA0oC4Zp1ojolhQUYqwA
X-ME-Proxy: <xmx:MKoNa2dzcXNr5EMXy4LabgGlfKbBD6bRnFsQxtDoPwH1f3sB84qdBA>
    <xmx:MKoNazSuZfoUs8t3aZdKVMgRz9YjxZsvga1hELJlHFUKQj5Vgb3ilQ>
    <xmx:MKoNayK82wO1EJqP9ZMKJOK2hQVD-kzNa0FdICi_-NedjMH9OTX36g>
    <xmx:MKoNawIe8NPXwlPe4sFtI72FM7Z4AoFDvMYleJ2--zDYVTEweAzx7Q>
    <xmx:MqoNa8C938UPJHtxgLDor_Abm0DfhAkoXBmKGBBgw1xsZ7UOa7yXwoT9>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 69593F800A1; Mon, 30 Nov 2026 11:54:07 -0500 (EST)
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
X-ThreadId: A7T842otLhjs
Date: Mon, 30 Nov 2026 17:53:47 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Biju Das" <biju.das.au@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, "Biju Das" <biju.das.jz@bp.renesas.com>,
 "Magnus Damm" <magnus.damm@gmail.com>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>
Message-Id: <8e31dfb5-a483-4edd-98c7-a938bfc361bd@app.fastmail.com>
In-Reply-To: <20261129-usb_rzg3l-v10-1-35311c80e9b2@bp.renesas.com>
References: <20261129-usb_rzg3l-v10-0-35311c80e9b2@bp.renesas.com>
 <20261129-usb_rzg3l-v10-1-35311c80e9b2@bp.renesas.com>
Subject: Re: [PATCH v10 1/4] arm64: dts: renesas: r9a08g046: Enable TSU
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Biju,

On Sun, Nov 29, 2026, at 12:02, Biju Das wrote:
> From: Biju Das <biju.das.jz@bp.renesas.com>
>
> Add #cooling-cells to the CPU nodes, and describe the ADC1 (used
> exclusively by the TSU) and TSU nodes along with a CPU thermal zone
> using passive and critical trip points, with CPU frequency cooling
> maps for thermal mitigation.
>
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
> ---
> v9->10:

Thanks for the update!

> - This patch has dependency on [2].

But it's no a regression, so safe to apply.

> - Updated the IIO channel to map to the hardware channel
>   specified in the TSU node.
> [2] 
> https://lore.kernel.org/all/20261126134826.46044-1-biju.das.au@gmail.com/

> --- a/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
> +++ b/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
> @@ -381,6 +385,37 @@ scif5: serial@1004e000 {
>  			status = "disabled";
>  		};
> 
> +		adc1: adc@108c0000 {

Moving below gpu@108b0000 while applying...

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
i.e. will queue in renesas-devel for v7.5.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
