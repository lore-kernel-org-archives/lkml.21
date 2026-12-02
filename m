Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230563;
	b=dGXMD1p4D4pvfwZsa667QlNHR1pO3BeuhYl2suk2bMNTd0bKFXKPy9L/f+dI/uxJSCT+
	 eghDXlihZ+cuoKNJ0X9lkUkA+jsMq9AMz3vy9M5teTw8F4nmOfEy5JFbUkN4H04sYYNx6
	 +Ifw/LmTqmGPFC0SS7VrQtFqPv1Zrqat3THf8u9wkIUUlS86Vui8P6R+y9LwyBBkDwiSp
	 WSrmuZF4O0v8th/MZaohw1PJ+Bi0TZsTSsKuQGYMuAoPGR/lrOnWXC8NdquWIyWbllCvr
	 4qFS5eQIa2xwTpTF1Y6TDxftKDOJyuQJzN7P5oMWgD1K8wXyVFWwRjRvS2U+cmfoBug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230563;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=ivMW31+PRNgCGbFgaIFk7kPDg/rckH0CkiowexVupFA=;
	b=q+o0zkfZt2SnCk9enTISBo3qnN3PgVF17oK8oMJecDOtB8+TwuKEro9VmXztWtpps1Mq
	 MWLLZ2mWLdxntUaxAXw0TF7V5TLeNt/p3AM2E2n/nWXSTcqkevhb2wDIgn3d46/sznjB9
	 3/6QXEL8nnrProQqmMbN3etsMs7bE4d8EVlrU/0EKqc4eD6oNVdaFfINx8vR+DCZlw3Z9
	 iZGriBqQAyvKnhMTd4TrhfykCL4nvH/3cLcKU/ayf6Smwb8uSgniSSd5VRy1w+CYy2l3T
	 gk0GjJIOnTyg24ZqkZ2st3e9ebnXm1SdNLjtD0Hegr0SBN1sGRNFq5VfUwhcXLWRdfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm2 header.b=tuLZosYH;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=bllO8Fr0;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7578A606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:56:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7578A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm2 header.b=tuLZosYH;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=bllO8Fr0
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.phl.internal (Postfix) with ESMTP id A80B71400155
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:56:02 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Wed, 02 Dec 2026 11:56:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796230562;
	 x=1796316962; bh=ivMW31+PRNgCGbFgaIFk7kPDg/rckH0CkiowexVupFA=; b=
	tuLZosYH2W1N3Bj/arR5cBNNRF872CnVRtEEHhltBcWbgLjhneBHzQ+AVc5FSduE
	IeBBSAqNlC+hpHLEXSxk6DQ1lv/d0hKO65uiDYyvW4zQoyQL1F6zGcxTETDyrMuv
	uAjznZGOMiKGpeOmQSWxRBOkVEBJNgU7sMa32ja+KHeBW6I3v1KMvOqKGxFemmpE
	0qiJ2scFI01SD9gMmbzPhwVH2AhYGxWiHOb8t/VCiceZqtwat1LX2KUGRs91DYdQ
	k+NSJywDh8l/9jyAKNLOK+6zePVA2omfBtuleCHpHjPu633nOWBiw+vHA772sU9b
	++raqfyZCGb8OfJwe0zKKQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796230562; x=
	1796316962; bh=ivMW31+PRNgCGbFgaIFk7kPDg/rckH0CkiowexVupFA=; b=b
	llO8Fr0kneNhG5RN4h8X7Q3ffBj3y7dshq40iTrpYiCLaUj1FI1k9wsqQ5JXfLdX
	q2wtWmBxrmYWy8YMsHjEWHhuCwHMBf27HIyW746aGtR75ANToamLYIsuCKz/ozuc
	Gos7rWVKKi7oiV3d1SzvbFDKCiRLUQMfg/bWBcV7/KNHV8dhConhHNkxTRW0F5U3
	SqNbPb93tiVUb/N+y4JKrumfjuftZFQH9wkNjP3ogRSbUxIP83cd/+F05h7rO3Wv
	WC7m9smIiIdDhjnKzYVx08PQftNL9JbIDHs/hxo9OZBnlXvx5XqjXSKx2P60YNwu
	xqOAig6TD7Q5kYABChZqQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796230562; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:Q9WmlFeX6i4EpRBKUg2ygRL3GEfPxIWP4+6JWXFIaplvPQQ
	At+oJ5CFDY3BmJ5H6HtQI8JGtUsRixErv/TUPluCeTWwc7FpiZAqQfWUgEGL/XJE
	QHxpcWj46fZekIRVcWmA5ZZ00SFKYPasQGI2uvQZgplYVcC+1+gV+ksFlYamJWtj
	f5y084udklG/xUwtaAj9POb/mNMMLMaUKp8b6IMiXH0KU8avhnngPSQTBe2aPaa/
	V+QJUFWx6XAkoTmOYdfWBU28HUs2QeVYndus6RlAERy6VLFw3cJdo4FsGuE4BeVj
	XcR//R0mKtwLCTpD92nim9W1bzen17r+GU6ZRuA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:z3guga7okKZ4NwlDcdg7XJGzEwAU2vvtTR/d/7UvS7k=:T+oVGCMRqFEUeVyN7jqvRCcvHP0yDjDb37+yvbKpLqo=;
X-ME-Sender: <xms:ok0Qa5yOnR4JZ7Ygwc8_EdZqeY-gbfb89L01zLHFxqJ6NjQhHMVl1Q>
    <xme:ok0QawV3YRfrRXbolgzWjguJuY8yqQixX4FYBmGSUMhTC567XBInKu3C4dDr0ZRMl
    8C4kornEazps4JP6mYC9mrkg9DsnK74dyRsGXqALAPOZTynUeYfefs>
X-ME-Received: <xmr:ok0Qa7BM1J1FowgTFLkpVoXWjKYFYcHbUyySWoOv0_11uigAsCB4FIlZJTb-kDKTjt5jzBAeDelSyxKD3zYLUBLdJLJADJs>
X-ME-Proxy-Cause: dmFkZTEsLrJxNtMV7i3ERQbLI0kpPRtr/M7rYjTHj2rZyLBADixHR+ZiPQ1rTEPk2wqI63
    9ouw/SWSWz8oLLVV50BznXW7obEpWjC9FvzRQZ55MPDN48XKP0sfGCuR8yLIgmpVLzy3Ej
    KWLIWRAw+mTzCmvXcAJ+JK6fPSWQE49H5YjkZEH+zsxL+jQ2Kt4e4/NVg286BjdlFkH9Ay
    Im5S/Bd0TQ2yrw+xi2RoVnZZ2Rjxezig9r/EfeB4Q+eGY9rWq/ImYRqGJDIfR6K6KEzFR0
    +z2xDLOtFEWKCS7JEvfNmx7CY1PucjcV5zPBsD67VbO07PXbFwj5jBknNzpGRmtVFosgpb
    aRnbg7nUXs5H3SlGCD7Y9dPEA7BmVm72AKK7KKAex0pTFN0tSc86aTveGPelfN1OX1vzJd
    U7/4w+1Y4Xxnw+OmlMR0aKrOJmHmrw7oz8D3z4TxH/OThUKBViUe/2juVKJlB6f8U+Kria
    9XHkmtSc9kJpMA8Kq/QNC7Lyu7PDrEPwduXlmPwyIMCVKrdmHZxkn7G/uxV/e16nWlBqfe
    EHMrgY/BQub0AqLTSsI4YonGvri4G1LGmv7RUzy7w1qjzkmSB7n6g5zn2Ngf9Ng39j6l0N
    Rxzb39FYsL8pSR6Hg6yPpFbID6rOZQAaJRnafjxwAYJ4cO84OG6+YPP8JBkA
X-ME-Proxy: <xmx:ok0Qax57mQxMJ0pNkVpZnMq767LyRtFLYuKysdGVHvfvxhExDWHctg>
    <xmx:ok0Qa3ttWEQdt76zi0OEmvwRWBwE7DuEEB5wAU8hFvPDWbRbJ2ADfg>
    <xmx:ok0Qa5zQOMGQifoSxT82iaka6_jP5wdAi3qzKf3iyZhb08-C-bF8Mw>
    <xmx:ok0Qa_b-m4NAN7U8deUR_RW0hA6l82QtzHuniGOEByxreUw_7xxzzg>
    <xmx:ok0Qa_54YPqMU5o8b9iztLDNKqcQ2JxCQXs0jmPVkDKFxNMTt2hUnjMV>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 11:56:01 -0500 (EST)
Date: Wed, 2 Dec 2026 17:55:59 +0100
From: Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>,
	Paul Elder <paul.elder+renesas@ideasonboard.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Magnus Damm <magnus.damm@gmail.com>, Ulf Hansson <ulfh@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Kieran Bingham <kieran.bingham+renesas@ideasonboard.com>,
	linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-pm@vger.kernel.org, linux-media@vger.kernel.org
Subject: Re: [PATCH DNI v4 13/13] media: rcar-fcp: Check device revision at
 probe time
Message-ID: <20261202165559.GJ3157946@ragnatech.se>
References: <20261109-epaul-v7-3-rc1-x5h-vsp-fcp-v4-0-1b2072e8c37e@ideasonboard.com>
 <20261109-epaul-v7-3-rc1-x5h-vsp-fcp-v4-13-1b2072e8c37e@ideasonboard.com>
 <CAMuHMdVh2RiRhBHmuYupK5H81njgaqNCuFWVUiHjTN17+8a+dQ@mail.gmail.com>
 <20261202025919.GD372687@killaraus.ideasonboard.com>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261202025919.GD372687@killaraus.ideasonboard.com>

On 2026-12-02 11:59:19 +0900, Laurent Pinchart wrote:
> CC'ing Niklas.
> 
> On Mon, Nov 09, 2026 at 03:10:41PM +0100, Geert Uytterhoeven wrote:
> > On Mon, 9 Nov 2026 at 14:36, Paul Elder wrote:
> > > From: Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>
> > >
> > > Verify that the device revision register reports a valid value,
> > > otherwise reject the device.
> > >
> > > Signed-off-by: Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>
> > > Signed-off-by: Paul Elder <paul.elder+renesas@ideasonboard.com>
> > 
> > Thanks for the update!
> > 
> > > ---
> > > Changes since v2:
> > 
> > You missed the changes since v3...
> > 
> > > --- a/drivers/media/platform/renesas/rcar-fcp.c
> > > +++ b/drivers/media/platform/renesas/rcar-fcp.c
> > > @@ -14,28 +14,80 @@
> > 
> > >
> > > -#define RCAR_FCP_REG_RST               0x0010
> > > -#define RCAR_FCP_REG_RST_SOFTRST       BIT(0)
> > > -#define RCAR_FCP_REG_STA               0x0018
> > > -#define RCAR_FCP_REG_STA_ACT           BIT(0)
> > > +#define RCAR_FCP_REG_VCR                       0x0000
> > > +#define RCAR_FCP_REG_VCR_CATEGORY              (1 << 8)
> > > +#define RCAR_FCP_REG_VCR_REVISION_H3_ES1       (1 << 0)
> > > +#define RCAR_FCP_REG_VCR_REVISION_M3W          (2 << 0)
> > > +#define RCAR_FCP_REG_VCR_REVISION_V3M          (3 << 0)
> > > +#define RCAR_FCP_REG_VCR_REVISION_H3           (4 << 0)
> > > +#define RCAR_FCP_REG_VCR_REVISION_D3           (5 << 0)
> > > +#define RCAR_FCP_REG_VCR_REVISION_M3N          (6 << 0)
> > > +#define RCAR_FCP_REG_VCR_REVISION_V3H          (7 << 0)
> > > +#define RCAR_FCP_REG_VCR_REVISION_E3           (8 << 0)
> > 
> > For R-Car V3U, the revision number is 9 (according to the documentation,
> > I haven't boot-verified this), which is missing.
> 
> Niklas, do you still have a Falkon board ? Would you be able to read the
> value of the RCAR_FCP_REG_VCR register ?

I added a print,

diff --git a/drivers/media/platform/renesas/rcar-fcp.c b/drivers/media/platform/renesas/rcar-fcp.c
index 93584fdc19cf..132fbc4e0bdf 100644
--- a/drivers/media/platform/renesas/rcar-fcp.c
+++ b/drivers/media/platform/renesas/rcar-fcp.c
@@ -235,6 +235,8 @@ static int rcar_fcp_setup(struct rcar_fcp_device *fcp)
        /* Check the device version register. */
        version = rcar_fcp_read(fcp, RCAR_FCP_REG_VCR);

+       pr_err("version: 0x%08x\n", version);
+
        for (i = 0; i < ARRAY_SIZE(versions); ++i) {
                if (versions[i].version == version)
                        break;

And got this,

[    3.010125] version: 0x00000109
[    3.040161] version: 0x00000109
[    3.057781] version: 0x00000109
[    3.075450] version: 0x00000109
[    3.093067] version: 0x00000109
[    3.110683] version: 0x00000109

So 9 seems to be correct?

> 
> > > +#define RCAR_FCP_REG_VCR_REVISION_V4H          (10 << 0)
> > > +#define RCAR_FCP_REG_VCR_REVISION_V4M          (11 << 0)
> > > +#define RCAR_FCP_REG_VCR_REVISION_X5H_V1       (12 << 0)
> > 
> > "git grep -l renesas,fcp -- arch/arm64/boot/dts/renesas/*dtsi"
> > shows a few more SoCs having FCP blocks.
> > 
> > Interestingly, the documentation for all of the recent RZ parts (G2UL,
> > G2L, V2L, G3L, G3E, V2N, V2H, T2H, N2H) claims they use 9, just like
> > R-Car V3U.
> 
> -- 
> Regards,
> 
> Laurent Pinchart

-- 
Kind Regards,
Niklas Söderlund
