Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535912;
	b=qVrobuWPcebf37xGmwBbITv1qzejdTg+8nmhnHf9xBeXr8VHsuz0EyFzM8E7QQZVi8Hm
	 o0JAQOCRZOl8aJg+9bgWo2wyirDcj/yR2n77I0hOGGRp4B7EdxvtvKjnixhDnsZWvhBbh
	 NOxd+OajcISkjh5Q/1fHsAE7n274nNHYtRPKM2jKbKuxyR76TqX/LKBoSr40E9csDwEhI
	 TZ6zYOiGh0Ou3u3s0tzBBVeSUtnB9xITwIKPox4Gnlt+RqJmfsCZSxHIZ7tO+qKhVLq4q
	 iIHZ2PqBZDVEv22ZtRBL66DL7fMbEpRxaCtTB6ugC/GK4Ra0DWW48b4gDVVXNK9QMNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535912;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=FNIsbJFXPR17hftTDQn5OkdLfBB9IMxJ7+DYptbaEBk=;
	b=Pvd6RSE5Q7SP+vmpdZKMAhEQp0gYloih1pEwCxxjgmw344WnMP0noxvLltRir2qOSY9d
	 v6Tl2+6bRTnVvH14f0un0j8BbvfeUrOeLmfbqUU+HSrnxVZEEIx6IfDLN5G4fI4bBziwq
	 CYumEnj69Ak/MlypV99DFZJ6fkkci37tzgey395TiGGOpgt9f8NQzJFPBsZs1K4FFdxkm
	 ANJQGW3eLQ1PraCivFZGOcihH+EWSjWSaTAGPqxwLfmsCNRSkmW4us059ObbWoKkOJ1CS
	 pg0FhuhJov7ADInJdePb5+YhdimHzSMFBZ4MXyeMngEBKye99GQmqvSQGWUpVbAjq3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=JY8qPHXW;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=C4ku+sK+;
	arc=none smtp.remote-ip=103.168.172.141
Received: from flow-a6-smtp.messagingengine.com (flow-a6-smtp.messagingengine.com [103.168.172.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 783A6606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:31:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 783A6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=JY8qPHXW;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=C4ku+sK+
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 8718A13802A2
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:31:51 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Thu, 17 Dec 2026 14:31:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797535903;
	 x=1797539503; bh=FNIsbJFXPR17hftTDQn5OkdLfBB9IMxJ7+DYptbaEBk=; b=
	JY8qPHXW4pEcs21ZLd6fQ/yHLLcROi/26zZSh4i6hy9c6gRtb87HyISRjYQpJXrt
	lyRxjR+rPHgJq6NJWv3TXW4budKJzcyEB3jmNlCHzkTXhK39j4wOsYLtQuwIv8sv
	rG6pPoGENHg8cMF+e49fRDGyAE4sDoE8PtqNGrIfSSRmxix1RBfCWITN0XE1Unpx
	ore4P3cE4FKNKwuHk4UFzbrktFYd5bHnv46HzYdyQ372PeOtDe6FA3YbwtOIrWsZ
	7Iq0+k+nDktfk2kpEkTHT2AANRC7bCdTeCbCSTRAqXxOHfXplLrZJcWYc9MWcCEP
	QRyCpeQlOtEtsXIHNzILjw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797535903; x=
	1797539503; bh=FNIsbJFXPR17hftTDQn5OkdLfBB9IMxJ7+DYptbaEBk=; b=C
	4ku+sK+aeFBAAa5VlQheaS0Pr+c6mK3yxnM58mweX+VZS77RdefJx+3A3/MFbp5A
	SzbQumKSY/uD03jBnYfM/uQg+R9xCb5yb+xqrooAqyUDWkamEa1vTBvtyxR8s04n
	EJLHclCQSDnvz3yL7flIibstp56WUJ6cVXGhWh/qxrcfIjA3X+8zGc+gQnubMlOh
	Q94TbVAAKrcQnPCOCSYuHl35qLZ+t3jQ6PN2SLbJE100VOmWdhD8shcgXI5G4oMH
	UIW/C2UMUClmyWk38D+NdGGsxTep42yyGlrP0jSNjRN0JST77928u/XOrCVo0pMm
	BQBCNAyWyF6AyovhN8lFg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797535903; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:lO+6UZS9lrqkuCk0jJXUkDYlSfsqZruPX0Ldcd/ngePnY5i
	VgUKYalpiXLHf9yeRXC6XPYum7y7s5C9fV72uIpI7r351/D0GwonfAtm8iJYMlQA
	uM2xuUgo8zf73GVPZV12evYbuTcKNMLljoBsF7LCLXKbBDT7bVs2YYMpNUlZS44/
	GMdnALGdeP9duv+Cw1wv0Hn0M+QlPTcVp5p/LEQfLUpPSAFzoUW/dSYXQZmgUNjL
	cTnrC6v1X7eCzdtowhCVEM1VU1GoWm5Xn0Yl5dak5ypACy7dO+TtWZE+jLnB/rOe
	v/LnQGFFaEN8pCasbA/niBEORY0/e0FuGRm5EsA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:JC2PZZ+6eBabiSdICATNVRWdZTj29AbroZ/WRDTJPNw=:MJ/G1AjKkoQne2YqY5D3nOQMbPBjZ+A3i5gjvzRdIPA=;
X-ME-Sender: <xms:mzgka8sRyXVfdch_rjfsWqfhjEZJyoGpqEl31mfXaRlvXsfYCtNhqA>
    <xme:mzgka0TJSxnNtJjUs8630zo_Dpdp0mq_EjG4r7uIq0Wy19cbaS2CapivK2GV6BBIA
    s-UEOnNsdv2yh1n92ZTn1RWJtp0H5KaGJ2cXs-_Mzfb9vz7upf4BSMe>
X-ME-Proxy-Cause: dmFkZTFI/GhbATirCVo/5ozkEE3rCyHV/0zyEGK9ajPwkjyo09wPEnzJmNnEVVrNL9M/bJ
    tyQQz0nYE6iSWossgU7LQ1ZMQg3viSf0txC+s7/e1eW19fzwPTTOrWn7dlFDm7IOBP1hrI
    z192m5xvljz49n0SF6R2VpaHEBOxi0Rh2xZezYCeJSpnAUwmaWe+0hZNoR4Vry6GS4/7CE
    HnCpDwlG26cMXpKJj65Rj4H4REKsXALdHnkLgXLUE2Vsr4QbSRgh+BNWzL/5ptH4rJrdO+
    2xow3UoS9cw37Cjd5uBjw+KbvXLqS7L1zssPDZAxS6ABK2DK0GkXHEnaB8t/lkcs5u5/pQ
    HChOdCq+l3Q+mmCDglPw/Juo2MHgktWYy0CEJNE00Q3ixfU1/h9xIRX4bbpts/mAlhMXy/
    YVYIlh3lH3/9iothVWg14HfdznjuXPI6FyPyQ8sZ7rh9iK955lyJitmQAdolq15IQL74AB
    d2FH110s/JZK40OSmJeCapiynIaY7uYGpKbR2iBTjvEIxRhe5XYC53e7c7Z8GNvbljqWkV
    qK6fGOhshl+d2Ket/o62A96OZdcPo5GHjllZso61KwApo9zH613f5PibFf0FwZU/aBdw3e
    UGuaYhvQ+/EcYmlM1HPasUhOma4lZca90xcrrv2Tu8gq0mvHPvNJDsd0YrXw
X-ME-Proxy: <xmx:nTgka8PEOoll1bBvmTpAOFTVmBGy3X-_MM5yByHUuDPQDpy_SfPPzg>
    <xmx:nTgka_TCEmYJKLSUWmsut5uuj__ZxzzUUbrIG_VQ2hqPQ4wJ3n0lZg>
    <xmx:nTgka07cCVyXf5u9iouTWzRjMXrYcr_3J3KLgAGc3dA9ujDT76T1AA>
    <xmx:nTgkax2gTRHyriXOOKQ4Na1xFk3OiYl0rNs1slgIWYr2wqy2C9LFGQ>
    <xmx:nzgka7nfWAu3MwmMTqHzZ4xM5BU9osFEy6J7ANfFDG6sSZQhgSiGnBo9>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 54C1AF8009C; Thu, 17 Dec 2026 14:31:39 -0500 (EST)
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
X-ThreadId: AePQ7Ci0Wp-Z
Date: Thu, 17 Dec 2026 20:31:18 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Biju Das" <biju.das.au@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-serial@vger.kernel.org, "Biju Das" <biju.das.jz@bp.renesas.com>,
 "Magnus Damm" <magnus.damm@gmail.com>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Stephen Boyd" <sboyd@kernel.org>,
 "Brian Masney" <bmasney+clk@redhat.com>,
 "Jerome Brunet" <jbrunet+clk@baylibre.com>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
Message-Id: <5f28a4e5-13d6-4c3e-a354-2e2152e43a73@app.fastmail.com>
In-Reply-To: <20261207-t2n_bringup-v1-4-16d01baa330a@bp.renesas.com>
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
 <20261207-t2n_bringup-v1-4-16d01baa330a@bp.renesas.com>
Subject: Re: [PATCH 4/8] clk: renesas: rzt2h: Add helper to check for RZ/T-family MSTP
 layout
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Biju,

On Mon, Dec 7, 2026, at 19:31, Biju Das wrote:
> From: Biju Das <biju.das.jz@bp.renesas.com>
>
> The RZ/T2H register layout is checked in several places to select the
> MSTPCR access method (cpg_rzt2h_mstp_read()/write() with the dummy-read
> delay). RZ/T2N uses the same MSTPCR access scheme, so these checks need
> to cover more than one layout.
>
> Add cpg_is_rzt_layout() and use it instead of open-coding
> "reg_layout == CLK_REG_LAYOUT_RZ_T2H". This is a preparatory change for
> RZ/T2N support, with no functional change.
>
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>

But I doubt you really need this, as mstpcr_for_rzt2h[] and
mstpcr_for_rzt2n[] are basically the same, with different unused gaps.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
