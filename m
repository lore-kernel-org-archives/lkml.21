Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283354;
	b=BEy9ICP9f5+QCInrZnD3nBxeFwiSFhyI9SEmEm3/XwrSDwY6HrQJ9mPrU9ynzkpMXZqT
	 oTdv82pWoy7awhNKXCtjdsCB5f46dXxWMCzSI2/w/0fkuvC6gxeF7HWKFfJauCcQTyLNQ
	 wlwBmQfBNglLrtGb6s454dyXIajhGri9OiX4aj7sffBaa6gsvMMH2AjpZNaiwaOnbft8s
	 LoR1sHYRYc6f3GMLxRDJJKTM7Yvk/d7wAn+00Ach2onFEI9psnNF8YUDBzkaN5bxPB4+F
	 oD/MEGWDNe9e1/dEE/WRtykLUt4fqrlGStBIdbrJhKWdgisCFLzhC8CER6DvyOWz8Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283354;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=goI+pNG2eUmK+C7bGBAoL0itRU3M0wxvmBjlxR5ZMQs=;
	b=DOiFoMqQ6FE2txrjUxfnzu2fD4oEy1tzdsmgFniCWbjvuV1iVp7s4hmaFg7ZEIeNzh7s
	 +9EK0UIaFkJpKqhTzxNOHCFXVT2cR+z9HZk1MrGwG9ZYJdPGw+TzgFEHIpP2z0XVgQrEo
	 1dRRCUSG6tQy4GEpreHVg9OzOP19hjOjMDTGFev9CtN0WMQ1Esp4H7gHW2VC8PfEsdlps
	 dZQyaE4HEYy3LBM8UPYLKeThei2rZCCbRQQnu91P7eMXQUNu8gUYSSdlTAXEwoAZAr0cx
	 WbsheqAdA1rLqsTpxj0RsJ/l8c1aPw+ax0xkwqMcaI/RsehuWIIsUr8qPCWvrHDFx2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squebb.ca;
	spf=pass smtp.mailfrom=squebb.ca;
	dkim=pass header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm2 header.b="Peqx/Noa";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Mes4gVbC;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B78C8606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:22:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B78C8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=squebb.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squebb.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm2 header.b=Peqx/Noa;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Mes4gVbC
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfout.phl.internal (Postfix) with ESMTP id 0BE69EC02BA
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:22:33 -0500 (EST)
Received: from stl-imap-02 ([10.204.2.93])
  by stl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 16:22:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squebb.ca; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1797283351;
	 x=1797369751; bh=goI+pNG2eUmK+C7bGBAoL0itRU3M0wxvmBjlxR5ZMQs=; b=
	Peqx/NoawDgj8SuU3cikhECH8uTj+REkHIqN4hfga84jAmCAAFRhmgz+ymhHaZUT
	EY98Y/fQuE6Jst+EPkP/OUz2B/anX2jHMKzqUwRzGfrG2xAOWgKrjfkL/r6F1Xxk
	rke14JIuUfnHNaPGdv3cNedvtd7qUdT/INZKce1dbvlYARXUH4Tf13ACrL9J3NQV
	0whEfPnteQT3HOgxESvBCRjXC52OwKVjAQnMNm2fwbXoCTZZ5Sjsy0/GLjjyCwx9
	ier82fbagrwqcIUowiNLEnjHhgHhB5ALf+q9hASxIxut4b80FSddNA1/P7E27SRM
	pmvAVoDvA5cC/tkr1oEi9A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797283351; x=
	1797369751; bh=goI+pNG2eUmK+C7bGBAoL0itRU3M0wxvmBjlxR5ZMQs=; b=M
	es4gVbCAucp1oXNtxoqsc/ZTPgbeVEtzWBqnmr+0qjPafS4YKG85HZOitJHHCpHv
	vNYuG9stNL28eoyd85w+u/xHELXr20a8EIJ/ln5mI4jBSXM7UQhOpgUhfdKld2vt
	kZvsOcnWA/yqyDVduiWAGGu26tRQzM6WcfvcaDWvIhK0yOJEgZ+gYKaPRKUdcabq
	rjPLyetPrADuFerT41iW012L4+g9PO7rzMtLsi5hmiWXU2CQpLPLr+NXAMhd5JEI
	QmP5HF6J2kwtm94I9EJLdA5qwwJLhy1iRDh75dMH+yepfXyI1dfNlScBykVVt+kz
	0aq/G403lx/86xpzE+Xhw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=squebb.ca a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797283351; d=squebb.ca;
	mf=PG1wZWFyc29uLWxlbm92b0BzcXVlYmIuY2E+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:le6xG5RU5uzDoyWFiGiqW5h6IDiPLJZpXwvG0Buq3IXANet
	IT3K1Y0mKgrqXeNxTpZ2ob4kQoEdoFHToeF8ebIrPH9SZSFnciGX7lzjefi299P/
	OmztmJyDVqfM00u6QSvIqJv0caI76YSnwIitykMGw2oKBgXxpMfIggN1oi7wpn3V
	CwXtbWwOZrhywB3GHGW8LtDhZ4dRKZsVF75ddX5FcJcEcnS4Kx5scKu3CTunG9kI
	NLqUAUCDwxgjeJGc3LZGVB00LhU94TxheSnWUr7m2ZxElzQppI98OxIoE17nD6gy
	NlFyL3wSZF1m5wKa33ugHPbkL/gfjJQinZ0tL9A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:a0qn4fZYUsdi5vlANBi6IcBAug3XH3GFCUTXSdoWkGw=:rn/ZAsXl/sZePIxEKfMFIGApj/180z01PVUypA09oEA=;
X-ME-Sender: <xms:Fl4ga-X73oyK5w3VIKzdkWLdQugKfhNGLvC3NXgF0HufnzzXbwj0Tg>
    <xme:Fl4ga1bS6_kzEuYbiJB_9AgXejG3Q-lx9PxMi_7dikVVkmd9_85Hx6luIN6hqDyp6
    fDO58NE16vF6XpKqGxl9xdAl7_Bkd6XxoMhOUIPtJq-KCBWvVpPzyXZ>
X-ME-Proxy-Cause: dmFkZTFypDO4SVadx4ofB4XMltgH+Lq8QK9K841AupwsrHpCNxyakwqgAHTlin6xKaPJM4
    MNLi1sSIgwVsCHMJCm46KMtOiEz7/swyQtnOBYkeVNRYyuP32dn7SSVfw7vQLNYxxrt8w8
    ucDUS0yWty4c3FRUJgiRtnFiD5tNVcB3dZAOfOWahqoj5lMK5orXxwcIjdJ7RZJJHy05nN
    4S0e+Q0YHPaxbM76bkc5b/ETVFoc2eNiPTSD+nqQzgZ5COEQiM/lasTQcwjFpM+4FPClIZ
    Zi4wNxbB+EvLZcTTuZHr7KRElxLofWb+VjdYZRAsljsqvRipj0O8CBeX5+KU6yxRlWigdb
    gkuAUZExJ4gYP+H6PB459s7ZeflNR6VtZD+7p9BC8H5i+fI3qBOdeRrx0GVi+ei5kfxyxe
    TTfjDPNN9DeUFB3By3padAeiVY9i5hhvwJ0/f3izkydCtwdmhoGpjpKTI8ctlJRhWf3Vud
    6oytrd06um8zo0Sl/ho6/I6ufrLQ6mc1HjShiaHtixP2OayaIu+xEtroX93Bb7RVEUsjmd
    fy4rlP9unKookSoPF5ZGQeji8jsJfW4RVwCvcCTrXmSi3cZyWrG4wGD+bbVfUsDBBvN6Oj
    pdLkIFAxRGTRqhdePnM3GepFH8EAAAZcpOXhULRHd1NIoOLmy1Hm5l3Xbb4g
X-ME-Proxy: <xmx:Fl4ga-wnRiiINDy9I0A-lt-v2nZkVryJLU2tGSV5E6ht_DDk0ZzaJw>
    <xmx:Fl4ga5ciGHPzSiFs0qsAdH2Br9kgy7f7Gx6lHCURWuZZhgloky3M9A>
    <xmx:Fl4gazDPv0IBXi-CEyDz9dKzqbLYt061wklqkUu9I-EMUep7diqXFQ>
    <xmx:Fl4ga96QYShXtraPgViWRQmb2IpXucd9D_Zw_cHMPZDktr4a5oDLiA>
    <xmx:F14ga7NlaEy-7P1sc7-FKRPZZC9e02pky0X2FgUUdCm5dJcSVUK_bH4b>
Feedback-ID: ibe194615:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 1A4FF2C00085; Mon, 14 Dec 2026 16:22:30 -0500 (EST)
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
X-ThreadId: A-7xjXMFJpGk
Date: Mon, 14 Dec 2026 16:22:09 -0500
From: "Mark Pearson" <mpearson-lenovo@squebb.ca>
To: "Dmitry Torokhov" <dmitry.torokhov@gmail.com>
Cc: "Henrique de Moraes Holschuh" <hmh@hmh.eng.br>,
 "Derek J . Clark" <derekjohn.clark@gmail.com>, "Rong Zhang" <i@rong.moe>,
 "Hans de Goede" <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 ibm-acpi-devel@lists.sourceforge.net,
 "platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>,
 linux-kernel@vger.kernel.org, "kernel test robot" <lkp@intel.com>
Message-Id: <d7fc84dc-8754-41a8-8445-c19ea819a884@app.fastmail.com>
In-Reply-To: <ayBckqAoeL3pySJS@google.com>
References: 
 <20261213-thinkpad-acpi-hotkey-poll-fix-v1-1-e64530cc6555@gmail.com>
 <46277884-9dae-4a36-9b02-caaf3501a9ab@app.fastmail.com>
 <ayBckqAoeL3pySJS@google.com>
Subject: Re: [PATCH] platform/x86: thinkpad_acpi: guard hotkey open/close under
 HOTKEY_POLL
Content-Type: text/plain
Content-Transfer-Encoding: 7bit


On Mon, Dec 14, 2026, at 4:19 PM, Dmitry Torokhov wrote:
> Hi Mark,
>
> On Mon, Dec 14, 2026 at 03:20:00PM -0500, Mark Pearson wrote:
>> 
>> On Sun, Dec 13, 2026, at 8:09 PM, Dmitry Torokhov wrote:
>> > 
>> > -	tpacpi_inputdev->open = &hotkey_inputdev_open;
>> > -	tpacpi_inputdev->close = &hotkey_inputdev_close;
>> > +	tpacpi_inputdev->open = hotkey_inputdev_open;
>> > +	tpacpi_inputdev->close = hotkey_inputdev_close;
>> 
>> Minor - but shouldn't this change be mentioned in the changelog. I think
>> its an extra fix/correction isn't it?
>
> No, this is a required change for this patch: you can't have &NULL
> expression which you'd have if the config is off.
>
AH - Makes sense. All good :)

Mark
