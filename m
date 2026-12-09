Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817747;
	b=ILX0PXviZRTThK4OOn96o+cME17li8SKuksFhHya7j8OopoSzd6OqmSANjsy6ZiuncoC
	 uPXzIXy1RQHod5kaQ2jjb25luAkl8u2DbIbrZjqoolB2up0VzLWpcduveugro0Mycm9y3
	 6WFR+wYuwAN94TchYZEeOB7hNvzwuIBQcqIlmZUDerLXXDgHlgSUyI89G3BV6DrfXNyLB
	 xAqiW4ydGagP2m8HqbkoND73spzB8ezBIbj1FEntTnhCkuslZA73Er1RW5DukTZ0L9IWg
	 9/xRzKxJGlger1o7eUb/KZCgo3f6Orf0SH5O+z3R2944e6c/C6nnKh5AOVV9RfIcFWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817747;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=yu759H5903Y/VPdElpjg4LBodS9DI87n6fcBvEJahfw=;
	b=LzFJMT/eoKRY6cp9Bi1r2BspxSYX9IunvNOpQSCb4UGdSArcNI6d/aZTsHCjC7C4Zgwf
	 7Ib8MBr4A/W94MbtYfYAGPrCa4+tCFy3BMKbhdTd2EW+BC0FWCuLvIOgoffy9X8EEQ15A
	 2dSWO2xm8zyz8mWdLtGAyR1EY7CCsuZyv8G7QqvfUOV0JriTw+oqa7kPJBghGJDfu3DSZ
	 1Sa3J9+njSgJtxDM3qbudYUsesllBUzmVlockrf+hX9D1FMx6IZp7JdNlnFoNfAm61V2k
	 EFRczpULgqUOOAL/lUoC7EFNP90JWZeGq8xPG75i22GFs9oexU68cLnzjtD2HqHX0rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flygoat.com;
	spf=pass smtp.mailfrom=flygoat.com;
	dkim=pass header.d=flygoat.com header.i=@flygoat.com header.a=rsa-sha256 header.s=fm2 header.b=LJuDdiwS;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bv2iZ6kp;
	arc=none smtp.remote-ip=103.168.172.153
Received: from fhigh-a2-smtp.messagingengine.com (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B25AE606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:02:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B25AE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=flygoat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flygoat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flygoat.com header.i=@flygoat.com header.a=rsa-sha256 header.s=fm2 header.b=LJuDdiwS;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bv2iZ6kp
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfhigh.phl.internal (Postfix) with ESMTP id B17E2140018A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:02:25 -0500 (EST)
Received: from ams-imap-19 ([10.64.2.39])
  by ams-compute-02.internal (MEProxy); Wed, 09 Dec 2026 07:02:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flygoat.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796817742;
	 x=1796904142; bh=yu759H5903Y/VPdElpjg4LBodS9DI87n6fcBvEJahfw=; b=
	LJuDdiwSHFero5zcF75MaUFtXnmKNfkbXpK389moUVaCMUi3xwjJhJQd1SSnPvuZ
	uYNuLHv+bPzHAKgcLX3u9gVb2AJXs1o8Xu/0slcu57J7dLecZIPi47nXExMua8yC
	h8Yy6avj8N2G84w2i52z/4SQ6ILYDV3EHinHwq/wBofEcIELvTYyFdUnm2It6cm/
	mfIYQy22K8dueCIA7tlwew+yOL5jrNdYhdfcN8ZkdLvH16cZX8Nk31QO8pPfcB+6
	92IsBRurFsUOjCtJsEwe1wgNjA0uXDeT/9iNgI6RDnRPAdirmHZ0wWwLO2hficfV
	TlWZ08e00Q8X5JjTW3bimA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796817742; x=
	1796904142; bh=yu759H5903Y/VPdElpjg4LBodS9DI87n6fcBvEJahfw=; b=b
	v2iZ6kp4gLNv4JcohGForZogxmO3mQtftJG92huqkpf3qDoB9ovwnnC9hazlPJRM
	ehANCkg3saSM5eEAJlBuhZ3b8NBrJUOH3EnPgdlwpjUCCjGS65QE5C1GPZMbnMKh
	ouLaf1mLEbLfj0kKl7lEXSSsDarK50S202qg9ONL+5wjoaW/wso/nG3WkyPykHv6
	Z3SpNutaHoyFb8U15tbazDLHUAWunFMiztpA/pVMmFEDgmdtksaCtnH3i7IV8JP8
	CdOWmkrlpn8Y/ta/nvLSX+oWnV5hUuhG8hyqFWq5Jhz1g24lPyqxODX16tE1JNoQ
	U6dYmZ+unc7vc7M2VJmJA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flygoat.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796817742; d=flygoat.com;
	mf=PGppYXh1bi55YW5nQGZseWdvYXQuY29tPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:syin7vbHYYL2I9pThtdJca4WlnPn6muVNzLdCzO6Sx3ZD5H
	KNxjKbL0JNOZNwP4jVG5JxLyK1YCBZ6D4l291jTVkHl31hDWXXt12ifDSDi3DjVN
	BG2RkMHY2eTZvaGRBVWsqVVIp2yFM3a8lf5Tm/bFXPfIFOyogvG7XVA10cfNdPVo
	K5iiauDk4HVoadpNfO24b5yR28FKut9v5RDdbEa4/MIYhPBav0h5Dr5jFc78eoFE
	Qv2YlvCKIpqJ53SOfeNeGeVzGAVaIwXD0i5TfmZMp48L5sfpjYHDcI6aXZY3G30A
	knoHMWrHEXc2h4bHhMnqSkiwYObhIVLEU3QpWkQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:1fFsDpEAHQUy1xo1KoxCXzvSWCtFbQDbnWjX++efejo=:2YxHYFLX3DnGELOovLEDI98ZRzgNYmPsMykVmERCY0s=;
X-ME-Sender: <xms:SUMZazLxAZfNSx2XqQhn99tRVjf6WhJrMh81G5dCptel0IX8xV0m5A>
    <xme:SUMZax9yLZzC8QpN_Kslo0wMg-4VeH2gh0zykEUDDrydRSWCI96rAZthMDaOLWUq_
    bs7ASJjNQ6kI55czWbgUrNHtJHG3T7_mKlIZP_2k0W48g-Zh_GfAQ>
X-ME-Proxy-Cause: dmFkZTEYUrPd20Y0+a1yBgs+zeF/bXp8bcRp3pvqf4EAwj+v5CEodLx8ZSwR/QIGEN1C2e
    UgoZp4zR9jGbJWwYP2PiwMoIcIr+A1Z1OKdDRyp7kGMppm5WoCpUbJDCbIrcuckTwKHTbd
    ZhHr1aHEsghp3baESp13Vj3es2FE9+4OeOvlqSJHwuKhlcYYBuCKLcEg5dcQ/xwSxBvCzC
    chfZMTBc3n4io+a5OesezUSJnn9CuqrQdpyaiX/YFixnh8hhGhYN7okaYhXbZq39Cx79ZV
    6YZSf/clhTXds2NezKRl0ekkgnV5EOxuMj/b+2SscpoTeDKfklp6zStPmy9jX6CiCbDbkF
    3LGL07LDxjcugGfAHXNUDiIMeYK757Sfw2coxWmT58pUodf9qi+ymXQmtBk04WN6qR/Kfo
    899n4zfX3s1wlDGbPDdbfSXaFgbf1B6gR3IGLiB61rDrIXQIx5eTIWDIqepLQJ4KDN8hdb
    VD5Dh8+29eN10wEwPTmqP5rzpIVDgXZEeUGVAHAFwy/3ZDIkpxd/6cllPCKQT6mSdBNize
    9gBJbkH82/eld981DDspr4wf0zSHElzWaGgIOrdgWsuaQdKHus9G9L3/kIGV1hNypKHN67
    vlgedh61IIrOh3i0dNc0AVh7bLV0QETgM1amjl7DxTezeITHjqyzLri9QrMg
X-ME-Proxy: <xmx:S0MZa0uk1TCdiEC2whFFKkGVhSi4Vg3r9V9EAMkkrQT38O2QwWouew>
    <xmx:S0MZa9UomzLpKSts1PCeOgUxEaPbivYmzBsxRPFPasqpsvMtkTyKUA>
    <xmx:S0MZa8zb5hysTp1G_F1NpIhNlZgfE7FSQUT0JnT7lzMHQPReBKD-cA>
    <xmx:S0MZa8FIBv07HmuEo2OcYiKW3fGTgV_hIhxDCsycq7r8SNtRtxZevw>
    <xmx:TkMZa0lZqeNFDQQzv0cMao5AB0RzD1eBSUxvtii6dsgxCA3ERE4Nvt1O>
Feedback-ID: ifd894703:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 4C74D2F8005C; Wed,  9 Dec 2026 07:02:17 -0500 (EST)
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
X-ThreadId: A4YJHw2J8JRF
Date: Wed, 09 Dec 2026 12:01:57 +0000
From: "Jiaxun Yang" <jiaxun.yang@flygoat.com>
To: "Rong Zhang" <rongrong@oss.cipunited.com>,
 "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>,
 "David Daney" <ddaney@caviumnetworks.com>
Cc: "Yao Zi" <me@ziyao.cc>, "Icenowy Zheng" <uwu@icenowy.me>,
 "Rong Zhang" <i@rong.moe>,
 "linux-mips@vger.kernel.org" <linux-mips@vger.kernel.org>,
 linux-kernel@vger.kernel.org,
 "stable@vger.kernel.org" <stable@vger.kernel.org>,
 "Mike Yang" <reimu@sudomaker.com>
Message-Id: <80e8bce8-4cb1-484c-89f4-a28ccc6d3e88@app.fastmail.com>
In-Reply-To: <20261119-mips-kprobes-bp-v1-0-eff03ea13503@oss.cipunited.com>
References: <20261119-mips-kprobes-bp-v1-0-eff03ea13503@oss.cipunited.com>
Subject: Re: [PATCH 0/2] MIPS: kprobes fixes
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Thu, 19 Nov 2026, at 10:38 AM, Rong Zhang wrote:
> arch_prepare_kprobe() writes the copied instruction and a single-step
> completion breakpoint into an out-of-line instruction slot, but does not
> synchronize the instruction cache for it. Due to arch_arm_kprobe() only
> flushing the probed instruction by calling flush_insn_slot(), the
> executable slot may remain unflushed when the kprobe is hit. This
> becomes critical when get_insn_slot() reuses a just-freed slot.
>
> Fix it by calling flush_icache_range() to really finish the preparation.
>
> Additionally, the breakpoint exception handler executes STI, which
> enables interrupts even when the breakpoint is located in an
> interrupt-disabled critical section. Such situations usually correlate
> with kprobes, where breakpoints are used to trap into the handlers and
> single-step the original instruction.
>
> Fix it by building the breakpoint handler with KMODE to enter kernel
> mode with interrupts left as they are.
>
> Fixes: c1bf207d6ee1 ("MIPS: kprobe: Add support.")
> Co-developed-by: Mike Yang <reimu@sudomaker.com>
> Signed-off-by: Mike Yang <reimu@sudomaker.com>
> Signed-off-by: Rong Zhang <rongrong@oss.cipunited.com>

Reviewed-by: Jiaxun Yang <jiaxun.yang@flygoat.com>

Maybe worth stable backport :-)

Thanks

> ---
> Rong Zhang (2):
>       MIPS: kprobes: Flush out-of-line instruction slots before use
>       MIPS: Keep interrupts as they are in breakpoint handler
>
>  arch/mips/kernel/genex.S   | 6 +++++-
>  arch/mips/kernel/kprobes.c | 9 +++++++++
>  2 files changed, 14 insertions(+), 1 deletion(-)
> ---
> base-commit: 20eef29b7c8465ac98d7dd6d6f2ac07a8d8056ca
> change-id: c0497927-mips-kprobes-bp-eb8d4af0a685
>
> Thanks,
> Rong

-- 
- Jiaxun
