Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428467;
	b=4JoCil4yGlfK8HwRbXl8f+/O/mEBWASKYzVu9L93AIk4DkjrnQVD1ax7q7N3hmRChDiC
	 JXzzKhh+B7VQMqFjH2SYv218aj1EjoM97YHguU88wHMtO30xUjOWquu/6CODqthO2TA/2
	 OZeP4d7nXnqzhwAfKD6zgVgYpj8SHXdSPtgupOeNSKZ8qdVLOYveuGjJi8PDeaZLxGMLr
	 uMwQ1vfF3RbaDlfmbmPI8Cxj8vgmSMUXAXv1wgYl/Gqckth6nOUSBwUzpDYk15QzPSCVi
	 iMt+vKIzPvdpIcFTUBm8I8ulQRBr8uAk6zY86QsiaqTJnR6tL0lrBQ8FliIyYkIDF4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428467;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=dJClKh9D715jhbTV5bbBlr4do8pDB084K3cJuyegaqY=;
	b=OXDz8tltmeB7xUxw1ZqaFZ0P/Or4zMt1cfcWC/PKTcf7rrUNUXOqJFKo8t6lXQlVvCHc
	 gnwgONf4DHbj8e+xrop5I8lhDzN11hBpyrHoISFjQRWeM0sTd8dqDjw3oYqnJiwVfmAJM
	 CsfwnYW45GTMCgJxVb1KLVfJlD4hZOYGEjs6tVcM9dQaBgILvHMYadvRbCrOK3Q2+cMGK
	 CtQXUeEBKSkqrCEyYAMGhJRgLYNvHY72LIoehFXHDHc3w1i9MGZTZX3+ceZG0p/+7M+Ve
	 hPzjkJvURAbART/xVbg09LWdG2itZ+CDgOkwArU/mxU9fowQz1trYla4C11lCMylvjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=WySJwruY;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=P1Tryb7a;
	arc=none smtp.remote-ip=103.168.172.143
Received: from flow-a8-smtp.messagingengine.com (flow-a8-smtp.messagingengine.com [103.168.172.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CED8606A324
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:41:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CED8606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=WySJwruY;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=P1Tryb7a
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 667CA138033B
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:41:06 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Wed, 16 Dec 2026 08:41:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797428458;
	 x=1797432058; bh=dJClKh9D715jhbTV5bbBlr4do8pDB084K3cJuyegaqY=; b=
	WySJwruYGjQH1+YFxkWj/AS06DWo4kvfu9eNglSnrUYoE0b5nKf87G3Q1cMWX0hp
	Z7R5AmHBQrcpS8XH5RRbV/3z9cGE99p9e+53kLNZ01PI9le2tYQwumSzxeXaDdWV
	dXBZmJnQj75WCpWl6XF6JbWMPFgSHXblE6l2AJXd4jxZ7R9fWvIMn/IVhf4F40p5
	oNrBGTvyWmtxuW5dfPc9PhIYkdV0ltMEBHzKqxpRFaaj//kcO1DBOlPN0NmrTQyY
	02FEPkIiqpNyw1YUBeAwksy8/JE1L5Gzzst6fLGj+XfTsno+lCdF1ZW/AMpT4d0k
	hcmR42PNTeEoyFlOx9K7uA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797428458; x=
	1797432058; bh=dJClKh9D715jhbTV5bbBlr4do8pDB084K3cJuyegaqY=; b=P
	1Tryb7aS5nRqz/h/qARr+RHn6KPNNlhmkmr2PNwmAskr39TOrCZZUOBh2bVG265b
	jpOFj+q3LdFJOMYQTIhRK6p+tjcEE76pqMTDLz2TlgQXc2/EbDOzoPPfo7EiHQDz
	6BijW9uqa+HwDMUH6rQkN3U3Yo9XQsEgI7TlNP+bMnQPx7/Yni6gvOFTBAbpeiw/
	ZUe6YV7Jsl2vyUzIq4SHeiO+mK/minVodGUC5SH5MzZR6H4jwT8lMwYkhc76xDTa
	4n2Tsd2An8sDsZoSOUC4zbGTOnyRUiPhFBQBg3Hn7C7TTNYqVafdLkyXc7Q3/p0q
	bccCZZgg10ssq/nJLDZ4w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797428458; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:j399Rf1lI+brWedQysj+sRZ4M4QpJ/Qxl0AxT1oZ5NcTucW
	U7K+9Gg0xFDlaTraizNWV8aT+WpwRA8XKGlJaZN5dxMRtnoAzMBrkqnqJ65NQ00R
	HryAfMEI8V65RHZ1RLTHuTaWrIT5J1ZhCJJwErG5kLPCxJoFIinZUDB4q1054W80
	aInJPi6COvRL/rFB5JJrQWFCRBE055k9EOKnHykUx+XMs39imD7WiimFGmO3mcov
	34O+8h8T3CT8xxLEMhz0BLpqxBgOuPZ/7auYkT0Jd0mjlmuyMfDhzA9/Zp+8E/ii
	oIDtXqAorYvO49Z5LMyXrn04ifXN6dMdKptUyPA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:jNr680Crp2hL1Z42+VG9WMmp40ooapZYZkvP29nlg9c=:LKrqJ4hLcrXIiNXfT5fNBRprkmDquR+10jNVg4RKI8c=;
X-ME-Sender: <xms:5JQiawHSaCqYI9lbY5aQ67G0SguWS8gH1IucE_dft4Vy_YRNoYENpA>
    <xme:5JQia0IkyY1EMFIaKHnj_nwZq74k6HCV4y8Kfuu22n-g2m3gH9cBSptwEe9BND8_-
    Kom3Mqr7vuGFqIlV1ivQA-LzM78T0kMjpCyV0IzkXYFiLKYiPNeHQs>
X-ME-Proxy-Cause: dmFkZTEN8kUqn3XAYVDyGVZlYeGHab7JVvQ4ytpBisOdy+hZc8Qy6o6CSvOMFKiwvyMkvB
    kSNuIE32ygS4TOLFWa/5SBy5AfzjcRH76nM9JtrkH9g/YlseSE3+NmlLvcK5gMf5z5DGCs
    OHIRMRfPvQ0C2qp6LZdMnB/uNmCWreDGPlVzY949O6A3jJC73sUEeCdIXCl7+zpirZVUtR
    n+O312EvXQDGuXFS9EWVIEGSOwWq0nErmXKeF8crNlnPqTBArrF7Djzfwg5HsiUQiOMN0C
    jYDyoyybwseDdyvBRNvzgWoa4KdNOAtijE2AYbOywzEGFtf3YmHN9Xde9p4bTVUfYzOkNv
    zCg1UGz0mIhTNhbnIqkrr+1Ah0p44+i+0CbjYmORmSDboq9Z99wJu7l3faDZe30FRgeGX0
    o4NksoaHXATN1JmPhehB5SNGZnKzDZJPSwPekem2hEMdre7RTu/kEDdhD8xjY5BScle+ah
    sxqMS9vsmQvYTyaiQhcL/BBZkJyt8obiqLCSDkl1w8EHkyvuYGtE+XBg5cMsUYsTsHUiqF
    A3ngytEk7j8gCEB/nHcs2h8EUfSzHEWc6zcGx+5T7L+T9rgOlg/2tn57/psumgsEIQn6/Z
    t8nn073VVLqGbs5Y0yV0RWwIdMrCcP51jsAce6vu56SCzId9boZnSIGX9CYQ
X-ME-Proxy: <xmx:55Qia3o99Tl_aiR08Fa54W84rDgFo9Qz93APLeBzG5AhQzwmZuTYCg>
    <xmx:55Qia6ZkRxin0iYdhguSqXJhvry6IvexO13WQnxX8Z-uNG-swOXegw>
    <xmx:55Qiay4eeoLEA-e4QXtgM41tp0Lp4tXn67kRiwIxDj_g6B-JhhkgdA>
    <xmx:55Qia9TEnl3sqQxywDF13v3_QftEzPg4x6Z6wxdVYLgEpf83tre3Qg>
    <xmx:6ZQia-DyCk3JnTe9QLMa_kJlraq6ljEEsa2vFP4pgrXrVEX55h6sm_ZT>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id AECFEF8009C; Wed, 16 Dec 2026 08:40:52 -0500 (EST)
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
X-ThreadId: AnFnv81FK2Dw
Date: Wed, 16 Dec 2026 14:40:32 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Randolph Lin" <randolph@andestech.com>
Cc: "Jonathan Cameron" <jic23@kernel.org>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Paul Walmsley" <pjw@kernel.org>,
 "Palmer Dabbelt" <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>,
 "Alexandre Ghiti" <alex@ghiti.fr>, "Magnus Damm" <magnus.damm@gmail.com>,
 "Lad Prabhakar" <prabhakar.mahadev-lad.rj@bp.renesas.com>,
 "Randolph Lin" <randolph.sklin@gmail.com>, linux-riscv@lists.infradead.org,
 devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
 linux-kernel@vger.kernel.org, "Mina Hui-Min Chou" <minachou@andestech.com>,
 "Conor Dooley" <conor@kernel.org>
Message-Id: <89251764-3288-40f9-965e-8e4bc24c3d2f@app.fastmail.com>
In-Reply-To: <20261210100008.3628967-14-randolph@andestech.com>
References: <20261210100008.3628967-1-randolph@andestech.com>
 <20261210100008.3628967-14-randolph@andestech.com>
Subject: Re: [PATCH v3 13/16] riscv: errata: andes: allow ERRATA_ANDES_CMO on all Andes
 SoCs
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Thu, Dec 10, 2026, at 11:00, Randolph Lin wrote:
> From: Mina Hui-Min Chou <minachou@andestech.com>
>
> ERRATA_ANDES_CMO depends on ARCH_R9A07G043, so it can only be enabled
> for RZ/Five, although other Andes SoCs, such as those using the A27L2,
> need it too.
>
> Drop the dependency, and select ANDES_LLCACHE and CACHEMAINT_FOR_DMA
> from ERRATA_ANDES_CMO instead of ARCH_R9A07G043, so that the errata
> always comes with its cache driver.
>
> As ERRATA_ANDES_CMO is default y, it is now also enabled in the riscv
> defconfig. It only acts on Andes cores, so other platforms are not
> affected.
>
> Signed-off-by: Mina Hui-Min Chou <minachou@andestech.com>
> Signed-off-by: Randolph Lin <randolph@andestech.com>

>  drivers/soc/renesas/Kconfig | 2 --

Acked-by: Geert Uytterhoeven <geert+renesas@glider.be> # renesas

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
