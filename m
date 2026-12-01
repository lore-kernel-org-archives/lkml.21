Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796168239;
	b=PrZ0IyJg8QPurn2dcMLP5un8TrffeKTPuKM9U0hW48dTeJayWnOTkZm43dNlXaNHdJGS
	 AwL0A9GLNyCrM+xoIAoKA7XksuwG5RlULcNmoQVGFdxmYYOCBK2+rR5ZsqqBbQcihDoMg
	 KxPkFOzV+8MArk5oX5JMROkXxfIQJUIcQvpJ5BgVBswGlOtczn8/d898u1Vx/KCjrKv36
	 /MAm0ubKiWOle5INAOGG2NbuLMXGyi8JtqmMKeqP16ncafY/f2yQdKXMLTxr0SOJREYVl
	 HQZShYZkY9Tfi4dgsvS6vG+X/LnQsShuWb1+e7WqSPy27DaIT6LSaSyJx5UVcMUHTPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796168239;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=lXXOarBVrpPbe/fO55Kbk9o2ulATJKJ7kYoSN5KqPyo=;
	b=T4nP1/iQ2i7rMjMjhyaLK+U8RJVAEZ/Y+Trt7TLLWG0A3kIzobi31KYUNvcWFpOK4C6m
	 bTnMz2yNABksdYexpA1hsXGYknpyWHTwQzD5ThbUx7Kuh1qzGkv5W0Yv6t9CNF4cwsqPB
	 lQpZqazlUatMnfr3SciZTRHONq3d6vW9L+AcTQURsJwmZKPOFyy+9wlQpXO37vLiBsAiB
	 TV3vS//If7sTR0EHrwklN7AF4xSFLOZ6l/mGb9c9fRZdkNmWAq85VFmdxDCu9K8QMiVAy
	 /Hm8v/BMxP1OnqHdnM23Id2FHnaS4EQh+JXUI2Lf9UEZ80uqfSBdlwU5sADDMSgU6DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.im;
	spf=pass smtp.mailfrom=fastmail.im;
	dkim=pass header.d=fastmail.im header.i=@fastmail.im header.a=rsa-sha256 header.s=fm3 header.b=xLqV3nau;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b="Yv1kq/7i";
	arc=none smtp.remote-ip=202.12.124.151
Received: from fout-b8-smtp.messagingengine.com (fout-b8-smtp.messagingengine.com [202.12.124.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DA55606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:37:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DA55606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.im header.i=@fastmail.im header.a=rsa-sha256 header.s=fm3 header.b=xLqV3nau;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=Yv1kq/7i
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfout.stl.internal (Postfix) with ESMTP id 6D5671D005B9
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 18:37:17 -0500 (EST)
Received: from ams-imap-19 ([10.64.2.39])
  by ams-compute-01.internal (MEProxy); Tue, 01 Dec 2026 18:37:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.im; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796168229;
	 x=1796254629; bh=lXXOarBVrpPbe/fO55Kbk9o2ulATJKJ7kYoSN5KqPyo=; b=
	xLqV3nau7aHv2bE92MK5aOB96CUcW0zSLyvhdjKJMH1NUr/r9zJu9bfsyBI9tAPc
	C0lr4eiuNpv2a4RtKAsTXwtzpGLYO5cWYzVU9b06JEnH0F6vHoT7xMTJEykPM+bn
	XlNQFmzKG34v9pvJwXcNhApTHEWEzlDrIcqoEFEJNLji91cOTcdsKVMHDEfU3sDE
	TzUgamkMLB6D3vK6XBP8ESPNOAPsjADG6bYS38F6qnBF+nodjxXGXCPgdIM4sRt8
	x5P0T5adXPTS2vlTyfKmab8urIVH569K04kb1hzgneJeL9SsI1YMGYTr7WIzCDNN
	WlNf1UTAX3o8h3uE8iFb5w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796168229; x=
	1796254629; bh=lXXOarBVrpPbe/fO55Kbk9o2ulATJKJ7kYoSN5KqPyo=; b=Y
	v1kq/7izp1ErVoShzIhfkbY+OeMVirlvqnoe0amPBul55Gjf4tG2YuVa9PMIxf2E
	uSho8QazuKfaTuorHs59+SrjyWc4EgslZSN9w6S4Pyf5YTYrhbpGP7qEH3VJYMfB
	nZ80L5RF5r+ipwVIAyp3pxQTRFIySxCcDzbcpN6LZ7icA/khedqCBfA7h38aNe+J
	EPFPpFk81wcb1ZXQXdFN9pbxyqacxU8/DggVGiMy1PuoNOOIevshR1gpBkX8cXNP
	egCi7w3cMMwtRvRRhz1oP6fUqYcEf4/BhG2TPkZnBMYfAdZtdvfgIb2uyQsGdC87
	Knwc9mxX+AgNCLoOSxRHw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796168229; d=fastmail.im;
	mf=PGFsaWNlLmtlcm5lbEBmYXN0bWFpbC5pbT4=;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:GWpnx6khBjFS2M496fSAFwHO7IhyMBk3x7TIrscmPoZoIEA
	X/ZR7H9xwJl9p5DKj3sSOS0S5aCvKgJOpqYuhq6neWEDsX0U1uH4CPQNVJzZdk+3
	Lzfd1qI/WzuoPWsT0fsCc54P/84/DotfBWl21+W4//nEhqj04iHSYy++CGCtNz6J
	dndmoH5fXrDuJfTpeA2fdxy//bVbcACm+1LiIlnBaiCKMiO2bYzRmUhHSrHMxX9/
	6SNL9j4XqsPw1xzUkP7wVH54TgmIKvfIoRLvGVOjeGm5wADDLfe4tjsszrbXz1b+
	G8Xq01fbotFZWx33IPi5avgI4BaXv911/FJAEhw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:cDU1sbTOm08buOaaLwQc9yljf2HZpGi2bLbNtSpA6Wg=:FSVWtS3koQ92d8z+r9/SZZz5GgVwxDWbSzfV1v3ks3c=;
X-ME-Sender: <xms:IFoPa3da6KLe-51Kpzi9yJ0cBJWozXV6PHA8cXqomJ8HA9oj7JSuxw>
    <xme:IFoPa4BCeJH8hKJoNF8QTDz0NM-cqCMYg1V2QOxVDh8NVNxyadJAxLKIgJN6TCn6N
    PAZu_l5P5JOvzj31E8Vi3R9-KG-UhOHxEL1hD7XYa52F6PFZltK92xZ>
X-ME-Proxy-Cause: dmFkZTFdaShpPr0x9wCMnTmtHPdz4EVs9h7PXm4b1fjsaB9gxDkG1TGNYOgeqjXZYMnAgl
    Sunw/P1924EEGZOKDZI5Pggk5pN26aSMCY1YqRPvOSXHExpwngb4frLp8OE3cgqI9yH1Lv
    RAB3H7sr2XQoXVawaSQswfBZGz/7MRpVwgwOzCQYnXuRgX64UXVsFaciohvQ+30L07UzhL
    FOLOch5V8eGTfjZYBxvQJKdAONQ3UHgPp/1npvO+iCtW4P2A/OJHUFLrTJDzgGsiS0OPJm
    2bAG+YaBza4+93BZs3HE1+vVlxlKqcbSPsdyQkZZpA46ZKSSXieRHT974U0qCNZfyHGlQJ
    mOBIqzSxnh+YBmlpNKq1Ux1GfQIMAMGSucKNPxz7BZKahJTVZHdBfKleWK6XmMwdOrXbnb
    0+3/F9Edfuse0smF91KrXgrPpjAGdGxsaV2v1BBnMRuZP92kjUcizoVKuyblc1LhS5wUR4
    dc1wIw4UvahMy7w3tNdvFjFeyQLq261yB6qCLMKroM89PnJBTZMn2/tiSHUWrxQadiKV7Q
    YkBmixS1xjP+vAwWiff1yn7CoZcC2oAGnhOeBk9Cr/Qtc7yLtGcrjR8f6tCR4LLFU7AebA
    0DHaVhZP/LUPBb8lNEjqZLUU1eL+kZdLJKRcJfwxFcPq04Vr/irSwSkycoRg
X-ME-Proxy: <xmx:IloPa2M6VGPKXQLfiFUKw-5nuDgnlWezJfpvwibvWewWUP-gPgiahQ>
    <xmx:IloPa7dtAwpLMQeehzcQlQdqJBg04Wvad_foo0nFdqDznJh7Nrll-Q>
    <xmx:IloPa7Qrpsdg0e-pN1LluMJgRBN0gcl4oD1zb8QTTXeULm487J-7IA>
    <xmx:IloPa5efnrwaVLZRrjJfUjon7Z8WYAR7L0Tju3lcoqORQWiq4jg3Yg>
    <xmx:JVoPa6e5bRVxbT56oMM7kBVdNeTdjAONnJwWXQbNIa2TTA9CDe5dw0-k>
Feedback-ID: i559e4809:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id EE03C2F8005A; Tue,  1 Dec 2026 18:37:03 -0500 (EST)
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
Date: Wed, 02 Dec 2026 01:35:29 +0200
From: "Alice Mikityanska" <alice.kernel@fastmail.im>
To: "Lyude Paul" <lyude.paul@maintainer.cc>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Cc: nouveau@lists.freedesktop.org, "Eugen Hristev" <ehristev@kernel.org>,
 =?UTF-8?Q?St=C3=A9phane_Grosjean?= <s.grosjean@peak-system.fr>,
 "Jakub Kicinski" <kuba@kernel.org>,
 "Andrew Morton" <akpm@linux-foundation.org>,
 "Jeff Johnson" <jeff.johnson@oss.qualcomm.com>,
 "Chuck Lever" <cel@kernel.org>, "Michael Grzeschik" <mgr@kernel.org>,
 "Alexander Sverdlin" <alex@sverdlin.org>
Message-Id: <c22e193e-6a93-4e17-a67d-c20c8ea2d5da@app.fastmail.com>
In-Reply-To: <20261201215148.535215-2-lyude.paul@maintainer.cc>
References: <20261201215148.535215-1-lyude.paul@maintainer.cc>
 <20261201215148.535215-2-lyude.paul@maintainer.cc>
Subject: Re: [PATCH 2/2] .mailmap: Add aliases for my many identities over the ages
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Tue, Dec 1, 2026, at 23:51, Lyude Paul wrote:
> Somehow in over a decade of working on the kernel, I never noticed there
> was such thing as a .mailmap file! Since this got pointed out to me after
> updating my name in the MAINTAINERS file, let's update .mailmap with all of
> the aliases/deadnames I've used over the ages.
>
> Signed-off-by: Lyude Paul <lyude.paul@maintainer.cc>
> ---
>  .mailmap | 6 ++++++
>  1 file changed, 6 insertions(+)
>
> diff --git a/.mailmap b/.mailmap
> index 32fd712cc8997..8a100814f598f 100644
> --- a/.mailmap
> +++ b/.mailmap
> @@ -591,6 +591,12 @@ Lucas De Marchi <demarchi@kernel.org> 
> <lucas.demarchi@intel.com>
>  Lukasz Luba <lukasz.luba@arm.com> <l.luba@partner.samsung.com>
>  Luo Jie <jie.luo@oss.qualcomm.com> <luoj@codeaurora.org>
>  Luo Jie <jie.luo@oss.qualcomm.com> <quic_luoj@quicinc.com>
> +Lyude Paul <lyude.paul@maintainer.cc> Lyude <cpaul@redhat.com>
> +Lyude Paul <lyude.paul@maintainer.cc> <lyude@redhat.com>
> +Lyude Paul <lyude.paul@maintainer.cc> Lyude <lyude@redhat.com>
> +Lyude Paul <lyude.paul@maintainer.cc> Lyude Paul <thatslyude@gmail.com>
> +Lyude Paul <lyude.paul@maintainer.cc> Stephen Chandler Paul 
> <cpaul@redhat.com>
> +Lyude Paul <lyude.paul@maintainer.cc> Stephen Chandler Paul 
> <thatslyude@gmail.com>

It's a useful feature indeed! I don't think you need to list all your
old names here, though: it should work correctly if you just list the
old emails. This way you'll also be able to drop duplicate emails, and
it will be 3 lines.

P.S. That's some really cool domain name you got.

>  Maciej W. Rozycki <macro@mips.com> <macro@imgtec.com>
>  Maciej W. Rozycki <macro@orcam.me.uk> <macro@linux-mips.org>
>  Maharaja Kennadyrajan <quic_mkenna@quicinc.com> <mkenna@codeaurora.org>
> -- 
> 2.56.1
