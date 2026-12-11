Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024229;
	b=AfWcfWivVdZG2TRWQsOLnpNN2N32v5u0tJRpleuhUF9uL6r5mHFNZnCwhYyAem3Sq5LZ
	 Pjj0vakm9oBBwGQcaN1SJnoZ5qMpchFu12BCijw17u51NnyQVAr79uY8MzvYMLPxfSn7I
	 iVU7UtfSEH1AFMjb2DwFK8Re/242xkxASslOPpJw5e+PR0duALtoDBAIlPwUXIugfaKBR
	 r5SDfobPA9abzIoOHDwe/IK8ij6u00p+1zZhwomcp2mH3KrJJ7ndysxl3p2Py04UQPmdy
	 iBHG1kGQcn5kUeExT2uXPVWjCB4TE2rZAr8SDGk5VcChwxUfQ7LhN6N8agOfeJl49MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024229;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=Kbj2zIP07XxjW0LrVXv0YuiZ/IuBcU6mxBJPoUDZ9Bk=;
	b=nMhTch/BTRkijNHf8Y8MxlpDhDSjJykdYaS+QcwJJhWqgt9aIVxJ7j81DwfTBUJ8ymlv
	 h/GDdjCmL0BxXx8qdPNNxc60giC7jPslDH0ghrEnqM7RM7YfWnQuLya5XJ8lNYUVbg3d8
	 E5nWmCZqYd2Y7CAReLUXRf4KNe35XnPPr2Kal2j2nlfAVGgaGf50sfVsp9rn4o/HN9oQD
	 6Zdro2yG+l8p17N4Gp50f6JFrF4HqDsqv/rqww3PirFFhOhOrNxHmC3u2pUKsrN84J+xJ
	 tOehDcpdw55JBfb2Qw7QkKz0n8556l50p72PSzkAcClIbOIOZSdbUpKlmwBUwCpBLNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b="UEKBGN3/";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ttOhu10Z;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BD6C606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 21:23:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BD6C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=UEKBGN3/;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ttOhu10Z
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.phl.internal (Postfix) with ESMTP id 975FBEC0193
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:23:47 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Fri, 11 Dec 2026 16:23:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797024216;
	 x=1797110616; bh=Kbj2zIP07XxjW0LrVXv0YuiZ/IuBcU6mxBJPoUDZ9Bk=; b=
	UEKBGN3/EGQJMKN+ioVwEpTtm7eptqT7y5j1MYBk8A2T7ewXxaeFIId5a+Mp3O3W
	w9DVsewkVq4v3CtiTC1j/kQILXXNBlVoBY7V6eCF5a7ovgPq8JsLS2JbndIAtvNE
	Th2lfWxNQsBAO3SUddCS/9MUsY3XSMgR5G66Kn24nT77TQQETqf6pXHIAaN6mILA
	HX3NhFJDVh626V3jMdGR+BZhmfFEpxCdrPAvSMzGiC/f5Vn7veu9TdBVIJ9cSm8S
	LqKofiFBlKdppYHDHBrD/lycUgX8xgTFRBlvgVRccFNE6dj5b8l5ki4XnmfXOhOY
	tzBur8KLCD4+o8rPNIoqOw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797024216; x=
	1797110616; bh=Kbj2zIP07XxjW0LrVXv0YuiZ/IuBcU6mxBJPoUDZ9Bk=; b=t
	tOhu10Z6qTrFJ/viG4j/arJjR3IVONaXF3Ts0uRSLBegoTGepI8XksEiY+w2qXhY
	xltetykRDyrLZszi1DbNSr72QeetZAJXx3l8HBhdP4DIc2NnZg6Zfh1W3XfmYOwc
	vurzHmAxM2sOO4PrY3wJ1po37qX1fu2dINMBXg8gxxy/DvozxDF/9pFjsr+D4S6b
	o4uQEQJfM5lqDfAFbbjUDk2NQpQC9ifc49iIT7AuLud061tbpa1e+FRv+3tiPmed
	PKjb9dwHBbLYkgvhfwgzVgmFO9zVvQ7fB0GuTPNNfRCGz58XprlDwEHy7tf9gEIZ
	6tML1cihQUH65FIPVEEWA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797024216; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:fstkEdhQYL64QXTryR+j479ORosPA/8pr6X4wvLFUmncgtR
	ZB7CjYX5AXsFJs0Gv3z2ZlKQ70iAbH0c6XksM4ybTobWCzAFEHXDrihAmOleVjEG
	MKAUjmjGEUBdcVftuGTIizV3/kDXCngI9RaeYG1DSYJUoPxcARYDAdcbOo+Zk6KG
	PS/pHYD35+dBL9WDzv7Ar1pyq+GYbDrr+3fIMBElCaiT/qNFv5dVqmRc3vNTeDR6
	6XpS7xN8t4uGTTgzhkd0rq4nRC1xqqMdiIYi/6meLgTY8BY7BkR3UE3ieLDYJh2u
	wHtWfw5f8S5BhmsL3EWwZ9CNSYsSMiStiyD35mg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:fwtbhqBKr9oCYZdoPHBsITDkajBmmrSJ08mJujg2ekk=:3q2TQL2DmhElU6uveOVlxkhX5GMX+Jmd0LE06N/FXCM=;
X-ME-Sender: <xms:0Gkca2ONBmMsW60oRMyf7HPRhwKvgzktz5a5uKhXH9I1fV5qg2augg>
    <xme:0Gkca_z4oxnKgZKQdMxrd1KyE5Obw-aeESOg3vAkM1CO8wOq6EjVC0FgkfvuX4k2U
    vmXuE_6oVXzYA7rdgivFBhuxTVGbeiEX8K5fB-vOHVuk7pDeYvo-bvY>
X-ME-Proxy-Cause: dmFkZTFpKC4JpV6FLy+Hbsv8/AWluMMTVemb5X1jWrmzHzEuJJZgjbLDpGvgzgU+AUh2cx
    QrHuYqKKzJ3Fo9gc5+jjYd/56PkBTIZTBtnFjov9ppbvEKFclsUrEbsBQkXSt7Bx9/MJwl
    PjMYENIGJNZyxCwkxPYFp8jlL4pQUfiiIutlZ9p4GpbkxL3zR+uS5bLCjTVE2PpT9EeQth
    +BzRjaCZpZOYGXxrwCnT/ojTSHrWLxd0qdbH/Ma81ytqsQLbJj8YXo99McXkzsZeCfHuyV
    porjB7GepAdK3zcz04Ozh8EsvUl66S/cjSmNKV3xKPGf6vQwtiKr+xft0Fc6wblmbVzoXc
    rBpwalbfCObptrjlKlZzOazIKBJI6Mf7nwEQuaHiBC+bd7mubdgJLcKk2zZopjNZyHer3n
    o4a90R/Y3y2npWFJOZd5M65cpzn6wDc3p0YuArh049QsFalzItF7LDHnkPLKysALaoaOtK
    rPU0P6HHqspSDDIAzheSq8tVIb8yaI+Y9CqKpoeTFyferKbMBDt51xEdv2+Y/Kpp+GPiL2
    xSGOTgv1d6XOz83FZ1GgkVZwn30OvERorgaRkbcA5bBGOTUH9ZIaTA7+p0fvyXNghyV5Q3
    f/U5OtICoYlcvrP+AFq8AMQBeKKEzz3tFAvdP+4afJUWLwrEnVDfZINojM+Q
X-ME-Proxy: <xmx:1Gkca5fH_eRxUlY-vrwLe7wDtDS1MY2reb_JNG23N-Bx5h6D-tc1mw>
    <xmx:1GkcawSbAszjjwWZHfKuoIXU2eZ9lJrAN1jXCPO61WCfkMPyrNGG4A>
    <xmx:1Gkca7n1fZju9zoGTcxg3_g1ukBf1zKp2KHUSdkkDjOym39P5afCmg>
    <xmx:1Gkca-tU1C1VhrBSmeSnuSC2L5ybicPs6QEyinKPOEYnCWjeQwSWpA>
    <xmx:2Gkca7hsycw0tBeKG7BsXc1LMuGqKZOIRM9ilpGkNOApI7X1aRvUOfYn>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id B9DAC32A009C; Fri, 11 Dec 2026 16:23:28 -0500 (EST)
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
X-ThreadId: Ad96sRbd30VJ
Date: Fri, 11 Dec 2026 22:22:28 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Catalin Marinas" <catalin.marinas@arm.com>,
 "Arnd Bergmann" <arnd@kernel.org>
Cc: "Mark Rutland" <mark.rutland@arm.com>, "Will Deacon" <will@kernel.org>,
 apais@microsoft.com, "Christian Borntraeger" <borntraeger@linux.ibm.com>,
 "Fuad Tabba" <fuad.tabba@linux.dev>, hargar@linux.microsoft.com,
 "Joey Gouly" <joey.gouly@arm.com>, "Marc Zyngier" <maz@kernel.org>,
 "Navneet Singh" <navneetsingh@microsoft.com>,
 "Oliver Upton" <oupton@kernel.org>, rlmenge@gmail.com,
 "Siddharth Chintamaneni" <sidchintamaneni@gmail.com>,
 "Steffen Eiden" <seiden@linux.ibm.com>,
 "Suzuki K Poulose" <suzuki.poulose@arm.com>,
 "Sven Schnelle" <svens@linux.ibm.com>,
 "Yicong Yang" <yangyicong@hisilicon.com>,
 "Zenghui Yu" <yuzenghui@huawei.com>, "Zhou Wang" <wangzhou1@hisilicon.com>,
 kvmarm@lists.linux.dev, kvm@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Message-Id: <f2aab82f-c328-4488-98d5-0407e7aa0501@app.fastmail.com>
In-Reply-To: <axxESxfh0eDz8dJZ@arm.com>
References: <20261210145406.2786343-1-arnd@kernel.org>
 <20261210145406.2786343-3-arnd@kernel.org> <axxESxfh0eDz8dJZ@arm.com>
Subject: Re: [PATCH v4 2/4] arm64: dynamically enable st64bv0 for SVA
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Fri, Dec 11, 2026, at 19:43, Catalin Marinas wrote:
> On Thu, Dec 10, 2026 at 03:54:04PM +0100, Arnd Bergmann wrote:
>> +void do_el0_other(struct pt_regs *regs, unsigned long esr)
>> +{
>> +	switch (ESR_ELx_ISS(esr)) {
>> +	case ESR_ELx_ISS_OTHER_ST64BV0:
>> +		if (!system_supports_ls64_accdata())
>> +			break;
>> +
>> +		if (try_enable_st64bv0())
>> +			return;
>> +
>> +		arm64_notify_die("st64bv0 without a valid PASID",
>> +				 regs, SIGBUS, BUS_OBJERR, regs->pc, 0);
>> +		return;
>> +
>> +	case ESR_ELx_ISS_OTHER_ST64BV:
>> +	case ESR_ELx_ISS_OTHER_LDST64B:
>> +	default:
>> +		break;
>> +	}
>> +
>> +	/* Treat all other "other" trapping instructions as illegal opcode */
>> +	force_signal_inject(SIGILL, ILL_ILLOPC, regs->pc, 0);
>
> I think we should pass the ESR as the last argument here. Before this
> series, an EL0 ST64BV trap went through bad_el0_sync(), so the SIGILL
> frame included an esr_context record. Passing zero here drops that
> record.

Ok, got it now. I was mainly worried about being consistent between
CPUs with and without FEAT_LS64_ACCDATA that would present a different
EC and ISS/ISS2 value here, but you are right that we already report the
EC=0x0A format on CPUs with FEAT_LS64_ACCDATA, and passing down
the entire ESR means that the result is the same regardless of
CONFIG_ARM64_LS64_ACCDATA on a given CPU.

     Arnd
