Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058431;
	b=JQsI7FqhI8tXExjGjQisB5hH+BglIQKja6ichUIKqxXFL7lkRqGqsj08R3ts9pRuPMqa
	 cq4IfUuLLsxefEQHwjFKOqyNI32jnVgaBfmgsEdPoI9/QQ7QocsMSZylZBicMa0tCqumQ
	 LQUMzUCrtqbQmA55VWpfHexYcpdWiHhfPDT3IXiEFoBZA+q7/B6XqvvbxF/lVNyw7UMqk
	 +CPXwGZ3LDlIZv+aRvQalXoLED0zdjHrUYplVT2weV07RfbCn35VmMTq4IrWvw1GWXXuS
	 U3qfdX8g9Ycno8vnTwdaNCflQdBBL2slQ9gXedad6h1Yg42tKvYmM3Wmmj43NkrtTsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058431;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=25+5Oi4DS3jtaXiot6iKA4LGbf/Owu3eEO1ka72O2TM=;
	b=CQGjlV66wmSl3ZuDUpYum3mOCLyD0CCnnG9mTdjau3E0+buFRakT/LZN2oTjR3pVaeSF
	 sTQkhBwUvb9MyhzpR45Ir58zlchZleC2tO6gmANgpEN4ftrY4IeXhsC5+QkscCd1NXFdt
	 HPJD5MksFZMaLwdc//+sK2Udlk7BDqqPfIR48q1tcJw+Ra5gYwX5+aBgr/GPfU2qNJxEh
	 nfASSctQaKd1W1DQclGTfNDnH/looGu1Y6UcBwDzpaNs2GVlrXaX5Y3RhbANn+vYZ0Ka5
	 W4hTdEFOMIrMltA6CDt6yW4RxT+sWkbITvRdklO0M8Q+L4xPWeewqbYmHTu8o7lsveg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=mfes2O3j;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=Y6r94Pqd;
	arc=none smtp.remote-ip=103.168.172.141
Received: from flow-a6-smtp.messagingengine.com (flow-a6-smtp.messagingengine.com [103.168.172.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC85C606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:07:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC85C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=mfes2O3j;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=Y6r94Pqd
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id E9BA713803FD
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:07:09 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Mon, 30 Nov 2026 12:07:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796058425;
	 x=1796062025; bh=25+5Oi4DS3jtaXiot6iKA4LGbf/Owu3eEO1ka72O2TM=; b=
	mfes2O3j1a5bnNJ2iMYv76euXZRdqGjohx+cPKY4fMFnhQDyayx2rzU5XFFUNEs+
	EKKJye6IiYc3if4vA3AoZSH6VyJILTJl9jtggZRsywixs2alkCHo6JCWtVBjRVQO
	iM8X58serhSopfjyKWHFXi3nEH1xU8swEvKJtN+ok0m7NL9ApKwLMx/U0RwnpcY5
	FuhpAmZKAakjyyg+Z4Q5kQ7dHXbXWRxQ2tBF1g/ifYj3xR9gec2MKqJVYDsdXfD1
	zEFNeK2iXqPw91K5U3wJFfh/2CZvmyUSzvmgSLNQw9g0eMaEURE/aExG/tYXAVMi
	RSg5EnLWw3eqd6Y3rOR9wA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796058425; x=
	1796062025; bh=25+5Oi4DS3jtaXiot6iKA4LGbf/Owu3eEO1ka72O2TM=; b=Y
	6r94Pqd3GAt/Bd7uXZP5nb9kl2BK7Kh0NDS6UDREHYMxv3O4/yMVSUaeh5J0bihX
	3ROEzH+iSsA7FwQsnY7DgSqIdyNTR16WzEVHe4UL4IMRSy0YGB4DCiIVKRRAj+E0
	p4JNq2ISNdKcnmrBbywJ41TwSvje2b2LCaeqSUZMn2pKygAybPgvVe/AjnKQw5Lk
	YMBKXrtQPO+l1rjFdlmxCMZWvOMH2NqiINn0tN2R2UgPxI0WDyJVfs6v2uB7z0BL
	RtGUFehJPddBmJ5SiL5F02pbLAFfNzxmRkinj1egE8APzaKcGbwH0LK0VxFaCTWz
	cklVpSl19AwdEHVL/IbMw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796058425; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:PUsLxaiTuhXC564T81ltmJB1pr5WWtYPfQWy2oi86kQLPGP
	VOeewAhLGAOxjh5HeR4ksUDdsF3w3im9s3c7YHM1+h29hftiA9APGZHkfQkh3jG4
	BR3n2V2WiEedLQuN8lOrHP8Myrir8+xS+uGg7r7sfiqQBubRt3zGdpF7EUJ7h/xX
	asWppNzKCOiXLhOBuZ0hXcXp+EkzQshdLWGgpr8BOasdntY5gRifMQ4BrueY7eLO
	EGyBqpQ2k1/ALmb2LyIpGGLvHa+GI2Wa3ptA0NVmUMT1ICvX7NJR79MU3O/pbe6N
	blIY6Xe6GWbZH7KaJS+I/yLOFOLBOnepWjP5gCA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:wpGPQkjkwI7soapDZYrbgKqDShVzN5CFtdBcBn2Z3TA=:aS1QEZGgyb7jJheEBXkDIETnoKNsMG+87rVSkx0UejA=;
X-ME-Sender: <xms:Nq0Na_RCWqSaK_3p7Zo2Yl2DXI-lDbf6kq5b_R_yQ-F46zMsHbFYKw>
    <xme:Nq0Na7mNFD9DFMw7djMTu7nF34iaYZMY1vJhQr6PYZG25vjQZsgMLAm9rW3caAOsi
    5OuAajfBSDmD8CDgvwWAz1MKcGM9JC7CekShxmiTJuJmoP2QQtgOE8>
X-ME-Proxy-Cause: dmFkZTET4SyU3WEOV9ntnemm11OoIcccWlv0bCZiRz8oy5cO3yVyecEtwhtC54xlSy0Uxx
    q/JV6qbPAwUA7Q+WEAw0f2nOEmRqSO6AGwo9NaI97QsHV/xxYN9sGsj2vSgiiksUmqx+YR
    0mJFan0sUeA63hbHsXOuburD9G8Kif4MhATCj0BLdGBEd1PzbrOVCIbVxMes/6UWHo8RTh
    d7+8xcN3YcV+Z4rh7yLdRzbSrhSHrKG4JtQyFU9x4hapzG0qhyTZxDO5S/5wWnGWXOOUbJ
    1oEPTczBs05F5Pnzy2LbP4Tq6sK6EX1i36QFeq10Tc9uTNNlJB8dm7ps3U9Bcimo+VFMi2
    MApSjtgkRsArqrw3hphJN93HJPiAth+8ZZdWUfs/IlHR36fTj1JkzwpQsjKDHp0NZweYur
    50b3anb/78d3sWijZz9BNj9i+CivZ/DsnwNFi7y0PdGFhV+xXnsWEKnkPJzJ3pubntah6r
    ehOi+kkq/HbBZ0dnl/GwXPGRBGVon4LSPctNJJyElWXapgrfy02J+/E9AtR3dWv1oX9vyl
    UhF3AWbkv/Jgi7VM7k+80m0/pItpya3VWIY0ngN640/gcI+JECF3qXYjqOWBpX8LQ/huOD
    cKa1dkzLwOV0k9Eh4b9B5RsaMCLeQ/PnDGzJa8usempcpg/KA35S+LO8NJEA
X-ME-Proxy: <xmx:OK0Na6x6TjPgfAhOkoVI8wi-IMJ6sQCggFEyTPcnRRSXneqkI3QAyQ>
    <xmx:OK0Na5XEpcnpvvYPwckjgIQurVp8XRRFhup8n7rRGQj-WEKwBsEnRA>
    <xmx:OK0Na29prJVUkYfXGHt84qbsDawfIgBi100GU4UsN8Du7ocpR13wAQ>
    <xmx:OK0Na8sVee6eAAA_D3njK8hpqYRriphasXz7VsvqQxZFnjNuKoOKhg>
    <xmx:Oa0Nawk_cf-4yNO5ZG5B9zvENR4eJE40ULUdk44l6XIf5ah42eXwyLGy>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id CAE21F8009C; Mon, 30 Nov 2026 12:07:02 -0500 (EST)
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
X-ThreadId: AVkHP-bsFE0J
Date: Mon, 30 Nov 2026 18:06:42 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Biju Das" <biju.das.au@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, "Biju Das" <biju.das.jz@bp.renesas.com>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Magnus Damm" <magnus.damm@gmail.com>, "Rob Herring" <robh@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>
Message-Id: <1b9a3e11-8633-4014-94d7-abf6b18980ce@app.fastmail.com>
In-Reply-To: <20261129-usb_rzg3l-v10-3-35311c80e9b2@bp.renesas.com>
References: <20261129-usb_rzg3l-v10-0-35311c80e9b2@bp.renesas.com>
 <20261129-usb_rzg3l-v10-3-35311c80e9b2@bp.renesas.com>
Subject: Re: [PATCH v10 3/4] arm64: dts: renesas: r9a08g046: Add USB2.0 function device
 nodes
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Sun, Nov 29, 2026, at 12:02, Biju Das wrote:
> From: Biju Das <biju.das.jz@bp.renesas.com>
>
> Add USB2.0 function device nodes to the RZ/G3L (r9a08g046) SoC DTSI.
>
> Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>

Thanks, will queue in renesas-devel for v7.5.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
