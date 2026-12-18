Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603171;
	b=J7e/zP0qRTYPlzxPEOwQdYj+h1j89MLjD9dP55uHrsHmhIlcscntGGchhqsBVJOTXHgT
	 QMJg61O+1wJYDOAlXI+fO+v0JoRmAj/hYxh4ovIDKP8pkJUQmvblcGlQieSEAQka7suwu
	 ncw1L4kph5K04+Fc8FCM57yG34WpiBn3H2JBnq5TSMmRcrYJ4rlll0XMNA28PJuD2LiAe
	 B3utXrlOGnFEEzlfctH1AUjJuCrOBafb/vOxnCzEkt/oyI6Tn242K5N91F2AA38RYIRG0
	 MR8cUzGfCU3HqvxQD6G/ylHBYZmipsC52SKAICLQZxx0RAKRq1z+/1bOnncFip3izHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603171;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=kdiLFgzz+SSA7SAAmmraQ3N0/Hqmrt06kMlFKxqbwi4=;
	b=TH0P29/8g2wQM1AcRFyNbAkkth5pIV4wnus9ClA8eWg7763piA1r5ym2w/Kdiqyy4g52
	 wtBKB0zs/ybbCTV19OKsj4Wo/DQS05Q4lMc80Yv55Et/D4+pucJMXuW7I7FhLThiLVFJr
	 2kYj8SuExofgzQfcFq4ODLwqhcUOViPCvzKjNabfxLz96FAJ0HqrOOZ/TSmYpCawF7h5l
	 0SVfOfjONVOHHuAtIPzwmMJN8vXRscaKyo1cSMZLawrAgVkEf7xgcqaLP3TtaaMvxxrdY
	 tNgIMnc/OMPTzHInUvrDGcNMsNrjKmTMrjgUE8hrBBKrm68OrFAJYl7LxJXffxfFSwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=D22eJIzm;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=wEmNM66j;
	arc=none smtp.remote-ip=103.168.172.136
Received: from flow-a1-smtp.messagingengine.com (flow-a1-smtp.messagingengine.com [103.168.172.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3F89606A682
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:12:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3F89606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=D22eJIzm;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=wEmNM66j
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id D5EC3138074C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:12:49 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Fri, 18 Dec 2026 09:12:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797603164;
	 x=1797606764; bh=kdiLFgzz+SSA7SAAmmraQ3N0/Hqmrt06kMlFKxqbwi4=; b=
	D22eJIzm7MO0KEwnORrnf9FXQAV/l6hpyX4WM6Rw0aj+AK+q5GCHp+JZTitU3JqG
	/RAvAr5s5y8C/rIkxJXRZVRPhiWDMpcM9ogEIPkN+vO/FbFPPc6M+Ohs1CYltWbB
	mctAjHukO0GonGhKLizbR/G2/4YDgOt3HnyseZXKIh1txacMTH9gm85YpJRaos7J
	Rm/3L2wqRfhmgzPGUqXOJqXSR/KgSt/oTdrOTl7TWWmfSzSg/dQdtoR8tnpzNqV8
	tqTBnLwXw/JkOrlkw/80MV6esFVbspmMDKtSmIe7iMplveZ86aZsi/i/W7ZpuaMl
	Aau3vROht/68CQa+wMbFUQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797603164; x=
	1797606764; bh=kdiLFgzz+SSA7SAAmmraQ3N0/Hqmrt06kMlFKxqbwi4=; b=w
	EmNM66jJqYYuqGIKJneisVVyJ7e2X3pkD4IRmE3CjnawZ4M0bTRiHAgodJCSgtqu
	E4LxSQlO9qF0XOVS7FaDnAwpwmwJfa001nGMuxJLG0GY7di7nGMMp6EklZizMPT5
	ryE3+ivw838I3muSsoJwsaLH3rOeulG5HsiVlBjdPgsPBjYLZ8T31QZzs89D28p9
	1c4l30cxVPpNzFP8mMaLg7QGdnc4Az/griO0H/Zze4hq66WZFXrQ1GCTHAv/PsuE
	vviWXUG75vT6ac8tFGKy216s012XgxbfbtIUqvghugcIg2fjLDStSaCNSq6RpIL3
	ixTTLZRYHQ4qA7Arb5sgA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797603164; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:HthmGFNszQn446No4dnSeEDii7v080S3a20DnU+1PIdRsEa
	Mc1Tv3ThvV2yXqfX+1eBX6Aw/TPB2kpCJD6kwxeKdL3174AV0DidbjhtJZRj3e1+
	botGoor/cifpAt/+y0Rnik5JW273WBN2cgrpBAdWZ56rgp5vnC0RSD9ow/sae7ZR
	8vUP6SBOnkXbe1PvljiIKBgo3GX2f3rtg0lcoZ8aFIW8zLlYHBNV49jYNDCMhAe3
	Eoesqiv775Ka3zoTba1OEhwwHPMo1JE51ivvWBQoYNSyuEOCLvKM4yJsgcVmeLXb
	ImngFiq5jeCgWUeCO8SBeAQ1nW9Zs45C7qALf9A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:m7PdB7jng39HuiePaEVZGsc8wanNWEfFJH0NGSx3q3A=:oSPsnWkK1dgdBxBCc4kR0VBhb49HCB7Xjus0Wv+ETXI=;
X-ME-Sender: <xms:WT8layKsodkNxHTWM_mVkbnaja0oopKUC7jndj1qIPk2Tx_ywl2m9g>
    <xme:WT8la0-qY_FEcKnCMwvqj7Wl7jplBtTLyUHaocvwKVfT_CyMUAV7exs1BLF0RIb6A
    wxuYbQn5Cd3OZfDwrnGRCRngs5coKV97kTich92HYgSlaP9jRRkRQ>
X-ME-Proxy-Cause: dmFkZTFqeJ4M8Wtt5UqitYuWxarOnPIOP/CKqROudIaOBjggmBgjxf9lDyDI5BZn9+0A+/
    5Dkja+8Peq9bBAaoJT4/pv9XFKC78LmTHveRchGRHyv+KYqML46xF1tpf3mX27W92F32+S
    7f/vJ4mdsErtu9aEnyoNbLQPjvkHFaKlzClJHB0nnlq/Ihf96D6shGLxJ7B3Ktjo8SzUIm
    0yOXg/HjMPmthlIldwIMaR5+lrt7HT+qxJLSXpxC9VICPYG19WgXlKszv3fiNLUEyAp8YJ
    t/C6DJ2qFOEJoD1kk+hY3AE1cXMFK/iY98f/NiMJ0ihc06bKmPpxcySifg8LlW2QeQZZHC
    2zNQl61dhhQWxpYIXc9cqd5htEj2E+74JVLunnrdNH0lvTlV+Ae5viKIdT/CYroL4BzdMG
    J7ieGChDtHzZcAJejff1mJn9TVtQ6CG0Zy3gmdVrj64BAopRlmjigrxqOPekoL4ewhAXCb
    OSGZgL9O2S79ZCwjV8vzSkYm8Oi97/K1feeT72IsgX8AgUWeFuSDhisvfphB6oI5+96eNa
    n4ydF938o/x4iYtVyKvhcBCjo4wdiq8ezin8fBnBxfJJ1kSMkqNFV2rEOhrE5DhC7mi+Nk
    aQyMmlOjwAjXCzsrCouu1Zd+sO853GBcz1iW6YbWuB2v5LmxmkPqosHysApw
X-ME-Proxy: <xmx:Wz8la1xXi_98dxUfbQZfuGKCvuF9CZDDpIVBCFXKmdoP0RNyFKW5zQ>
    <xmx:Wz8la1ZrXJLRMj2cYvPfxvki3IXWZqkg_nCZ0Qu3-zQE5SgNd9PCNQ>
    <xmx:Wz8la2wMRmipnKmxA1I8rkBXOwCsYAORuU5PLBmeCgaMNZIlzWspTw>
    <xmx:Wz8la-HxUh12XLnclK5e74nXq2-NVFNNZQlSyCJsfKBW7QdIoLM4VA>
    <xmx:XD8layOvFHX1xgPkzyaOJZ82f4g8fSR1yLzyzfFgvwEMuzy64M5va35n>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 3C4C7F8009C; Fri, 18 Dec 2026 09:12:41 -0500 (EST)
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
X-ThreadId: AgHKF-0oevH3
Date: Fri, 18 Dec 2026 15:11:54 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Biju Das" <biju.das.au@gmail.com>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Jiri Slaby (SUSE)" <jirislaby@kernel.org>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Magnus Damm" <magnus.damm@gmail.com>,
 "Lad Prabhakar" <prabhakar.mahadev-lad.rj@bp.renesas.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org,
 "Biju Das" <biju.das.jz@bp.renesas.com>
Message-Id: <30cb4b08-7678-4902-b32e-745862cd5967@app.fastmail.com>
In-Reply-To: <20261218-t2n_serial_bindings-v2-1-043164b3527a@bp.renesas.com>
References: <20261218-t2n_serial_bindings-v2-1-043164b3527a@bp.renesas.com>
Subject: Re: [PATCH v2] dt-bindings: serial: renesas,rsci: Document RZ/T2N support
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Dec 18, 2026, at 14:42, Biju Das wrote:
> From: Biju Das <biju.das.jz@bp.renesas.com>
>
> Document the serial communication interface (RSCI) found on the Renesas
> RZ/T2N (R9A07G076) SoC.
>
> The RSCI IP on RZ/T2N is identical to that on the RZ/T2H (R9A09G077) and
> RZ/N2H (R9A09G087) SoCs. The only difference is that the PCLKSCIn clock
> source mux has an external clock input. Hence use the RZ/T2H compatible
> (renesas,r9a09g077-rsci) as a fallback.
>
> While at it, drop the redundant "# RZ/T2H" comment on the fallback
> compatible.
>
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
