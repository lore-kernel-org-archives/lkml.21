Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817618;
	b=YbXNOCsZM0u8UIQvxXnEG35FhK4Euj4tJUv7y1No9EZCnsHE3BUaGxcwIx6nC5rUPXwS
	 yR71yihZMQ3GxDY7ONoEjhyYt5maNPiHTV3bOS6kUCUBmRM8QU4DGSeYxbLQUeHYUONSw
	 caS8x5jRgOCi8Ogu24jRo1moBlOS047sv4aeIWdY5Ra2aMT55y+2ZeI7qU6lKu3lC9RVk
	 3iGHJD65sJVTHYlDR14SeMJ5yJR26rz5Z6ACSKFJHelqHHfrQNPUWfDZe+4H27KWP8aL9
	 HIveRx0xWnWsnyvAgWNqOIqEE4NWetY0gqNKD+SBcPIx5D4VPHIHhRhXc5YxeN9RMwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817618;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=wRPoyOOJ/9UykuqhQHwy+Zq8nDHsk+OeCtCoVFnT7mI=;
	b=dmLu/Yrh/dIQFasyoLM9ZQ4jS/pCQ8rnsC1jWVNv4drc2AkOPlN4e2QVHbAngQh/wSsn
	 sM8LdS0oy7X1ett+LmjhEZOBgVJOarYwygsG6dEDezcJq0lGiUt6qUN4Z4QyTKcuzrVcq
	 Q069hp8sT7BIX99dAnZHf0l9HHqLFQTlcOI6pySEUiOroX+kZg1wOm1uvqwKACxNXTRi9
	 /pmz/xW2yHgFUejp7VWuULVb/psJTPj4r+MwuszDTITxCLsJFPOImyq/eXJnimV8TzNdV
	 rhVwsGtE9PgWxpVwIAhsoYXjKOc1khfV9ICgUCULr83RNx1wAwZtK21xRtV4oRDjB+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flygoat.com;
	spf=pass smtp.mailfrom=flygoat.com;
	dkim=pass header.d=flygoat.com header.i=@flygoat.com header.a=rsa-sha256 header.s=fm2 header.b=KGtAHGHH;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="J/TGOoEW";
	arc=none smtp.remote-ip=103.168.172.153
Received: from fhigh-a2-smtp.messagingengine.com (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2963F606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:00:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2963F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=flygoat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flygoat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flygoat.com header.i=@flygoat.com header.a=rsa-sha256 header.s=fm2 header.b=KGtAHGHH;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=J/TGOoEW
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 3356F1400191
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:00:17 -0500 (EST)
Received: from ams-imap-19 ([10.64.2.39])
  by ams-compute-02.internal (MEProxy); Wed, 09 Dec 2026 07:00:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flygoat.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796817612;
	 x=1796904012; bh=wRPoyOOJ/9UykuqhQHwy+Zq8nDHsk+OeCtCoVFnT7mI=; b=
	KGtAHGHHJn5mpZvKKbJbC8PqSAit/REl7+aMkquJMLwpe13fxpUtUp9HlEs/HPUI
	OjxznTmm73NKUPDohgNEpH3rG8MdRAmoPocj/37S6VuiWe39rigOi38zxILcdCKn
	uv1WjdU89jVmPnb0apCk44bu3KwU+2gPrlxVkNGpJgaZZ9kDiIF9+ocq8UinNmk1
	c7z+dRr5tY2eBk/ajxGfnRM6W/8OFFjVuxYARpRm+6EROnidjatz7bFqqoCHfSMV
	n3nwJR+WCNSJS4KPPi38udd5h+rza2iN0FDJGgUEe3OvLJn6Cd6CKnUm0tzT2FcH
	YjELTbDKw6zWXkAHNkiUDQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796817612; x=
	1796904012; bh=wRPoyOOJ/9UykuqhQHwy+Zq8nDHsk+OeCtCoVFnT7mI=; b=J
	/TGOoEW9YOPR1kbueybPiKAw3BvO2XdFBd5la8cxQCvpNlcx6n/YNb92yPvYzDP/
	junicONpRptYY+xBbisT3DLH2zH0LV6PXYDlmsZKs4pDSXfgslIN0ntD/013UD5U
	+HV5qqZfl2OiRyHLiuOlHVJPGqaRzYq5J6iv+cwmT8Vclws4kwGlQFrGfemI9YzJ
	oXpSfUaZcg5PsifhSIDoG2QmNbm3QF4nItzM/q14/tsy3kfq/dMMIpqA7f07BM1d
	KZ1bPqWAkscpFN6DWBHt7NOwzudFhwCtStxQTE3kDp1RmtDZWUgBt3GJqdU43pTH
	QLsiI38FzfCeMSYFsylWg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flygoat.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796817612; d=flygoat.com;
	mf=PGppYXh1bi55YW5nQGZseWdvYXQuY29tPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:NVTzFxvW3BAMAxa5oqTfaXdq4WdyZSMN+CjrTRX7RWsw6yV
	7x1sWiapCjDywXqwqPqR2C+kqRVT71abkcoNZpbx0fX44QohHzGqeXh0OEOdgPZP
	HWEdf5nRImF1PUy+XLAod1+0zeUrXNJpHIrQiPsoW/FKwDzj96K9PxrHAqGxQS9y
	7iReWbsJo6beysSEnJ+0Bl29RfVuCMYEMdx8aMxOMYBsyN9KGv1PfdvvyM6TqOkp
	E+00vRogumqJ2plYbZ/HaJzTpQfYN3E5hDuCtFVai0bgMRgOLp8icdTkJWp+dqrw
	t3j11Pb7hlaqpxr2WsgrMyHKlyaFwFAB5YcU+pw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:rAXqIgjNqs4J9PX3Nfm8dINEH/aAzpXFK6UkF6jPZP8=:YKS0apQs1ioPoWX5AwKwqFHraDhjZo78fM7QQustaD4=;
X-ME-Sender: <xms:xEIZa3y-4-E2O1PFeq9PatKwCuGPhLcW_0FPTpULj5-SA8YFVywDjQ>
    <xme:xEIZa6FW-shj3-FPf0ZWqUDb_Gg6xvcfh4cATAtujqL9ty0kgCd2sPykoeJnInUec
    pSWoBPbuxbSXpFpWzHsFw_tyEgSyGHCS6ZHAhVPrwMPByamD2RULH4>
X-ME-Proxy-Cause: dmFkZTFGV4OpKTJZi2MO5Z0nMpBvr8ghnQZObORmBchYY3ndN5ULCqDz0ZCs72e86TyFDf
    XNSwzv/2K27YoJQbNGvt30lW4sdKbHNM8mFgAdXVzOeyi39jEDcAQd2CGYKC0TPbbamVr/
    l1UnS9B5aedaUdx5up1P7b8CqNqtCkNig+4liJpsSOtruer5CIL8GwLnW2eU9yLgg58YWH
    IaPDENQivytqL1BTjIfmY4lwz/URaEcYPfYHXXtVYlO3RYrL4pa0fwIfRFj0WFMJUz8k8n
    IED/rG37StbYdmYNaLFnEVH78Rzdcd1q4/RngXCmF0R64Rjr91zDLX/iBFpUjg1xxRdPYh
    RNiMSUeCv6QnOXPMnOyS0TGyo9UBCLOxrHF8lU5Wujmt/2X17lP7VeTuG/BLUfQ1JqCnQT
    3gG5MUZoUpWn1E9igANMXaqTusB8TKQOb2lBB8+z+y1wL2fZeRx1Tz8uVAG/TSOrVUGKa3
    74+h0JvQKZZgIkeVnyiAlb3ligFOyWNyfDp7e2tIdM3Sr6CEFyfwsfvPzF+YuGF3W8BvDw
    0SqHuofqRbL6LOdNmfTkekLJS3jQ/OlDhv02ZqgdMktqCqOQg3bdNaFtBP0Tmipd57QQz6
    dR8RtMto1+8yQz+KNr2dG2rxR7PJcvxHSGfYJSsd2eeUjBhfkXTrpNAgDCcw
X-ME-Proxy: <xmx:x0IZa7AkfUjEikqtOzAbeJcfazQuJBQN2_8BKfJs2Ulo9tx-qnKfAg>
    <xmx:x0IZa4Be7CO3cRyw-muPXnFd0MMRYVFWmHHANQgeO8rjfm-szVid8A>
    <xmx:x0IZa0lHdV8HfbJmSOLpdatRqYcUKSZ-GXyjrkanBhVS5A_V8FGNNQ>
    <xmx:x0IZawg88RW6Iea7XM1Thz9EgU6nEImj8JL0fs2k0qe8HRSZ1p-OUg>
    <xmx:zEIZa6ZNbZOWYLxz4bxqetwvbE6UpDb5DKUUdt8--pj39lXAFiXxD05J>
Feedback-ID: ifd894703:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id E39412F8005B; Wed,  9 Dec 2026 07:00:04 -0500 (EST)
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
X-ThreadId: ANfkCD-Gl_b7
Date: Wed, 09 Dec 2026 11:59:44 +0000
From: "Jiaxun Yang" <jiaxun.yang@flygoat.com>
To: "Rong Zhang" <rongrong@oss.cipunited.com>,
 "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>,
 "Markos Chandras" <markos.chandras@imgtec.com>,
 "paulburton@kernel.org" <paulburton@kernel.org>,
 "John Crispin" <john@phrozen.org>,
 "Leonid Yegoshin" <Leonid.Yegoshin@imgtec.com>,
 "James Hogan" <jhogan@kernel.org>
Cc: "Rong Zhang" <i@rong.moe>, "Yao Zi" <me@ziyao.cc>,
 "Icenowy Zheng" <uwu@icenowy.me>,
 "linux-mips@vger.kernel.org" <linux-mips@vger.kernel.org>,
 linux-kernel@vger.kernel.org
Message-Id: <5abd848e-fab4-44db-b526-6585a56b2295@app.fastmail.com>
In-Reply-To: 
 <20261110-mips-ntlb-only-vtlb-v1-1-41a40980f072@oss.cipunited.com>
References: 
 <20261110-mips-ntlb-only-vtlb-v1-1-41a40980f072@oss.cipunited.com>
Subject: Re: [PATCH] MIPS: tlb-r4k: Only apply 'ntlb' option to VTLB
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Tue, 10 Nov 2026, at 3:36 AM, Rong Zhang wrote:
> FTLB entries cannot be wired and thus are inapplicable to the 'ntlb'
> option.
>
> Print a notice message when FTLB is enabled, and ignore any ntlb value
> larger than the size of VTLB.
>
> Fixes: 75b5b5e0a262 ("MIPS: Add support for FTLBs")
> Signed-off-by: Rong Zhang <rongrong@oss.cipunited.com>

Reviewed-by: Jiaxun Yang <jiaxun.yang@flygoat.com>

> ---
>  arch/mips/mm/tlb-r4k.c | 13 +++++++++++--
>  1 file changed, 11 insertions(+), 2 deletions(-)
>
> diff --git a/arch/mips/mm/tlb-r4k.c b/arch/mips/mm/tlb-r4k.c
> index 78bafa317fa6..288fcfb8990a 100644
> --- a/arch/mips/mm/tlb-r4k.c
> +++ b/arch/mips/mm/tlb-r4k.c
> @@ -839,8 +839,17 @@ void tlb_init(void)
>  	r4k_tlb_configure();
> 
>  	if (ntlb) {
> -		if (ntlb > 1 && ntlb <= current_cpu_data.tlbsize) {
> -			int wired = current_cpu_data.tlbsize - ntlb;
> +		int tlbsize = current_cpu_data.tlbsize;
> +
> +		/* Disabling FTLB will suppress the message. */
> +		if (current_cpu_data.tlbsizeftlbways && current_cpu_data.tlbsizeftlbsets) {
> +			pr_notice("FTLB is enabled. The 'ntlb' option will only apply to VTLB\n");
> +			pr_notice("Consult 'noftlb' to disable FTLB when desired\n");
> +			tlbsize = current_cpu_data.tlbsizevtlb;
> +		}
> +
> +		if (ntlb > 1 && ntlb <= tlbsize) {
> +			int wired = tlbsize - ntlb;
>  			write_c0_wired(wired);
>  			write_c0_index(wired-1);
>  			printk("Restricting TLB to %d entries\n", ntlb);
>
> ---
> base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
> change-id: f0ec6aac-mips-ntlb-only-vtlb-e1d248e397f7
>
> Thanks,
> Rong

-- 
- Jiaxun
