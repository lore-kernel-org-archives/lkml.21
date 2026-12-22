Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975161;
	b=o+PV3040hVAYvCg83X96QUuJi9inveNpLqOfuImKoHYvqiPM3qbrxxboM/8QRqBDu62P
	 hiIeyUYOru2Mp2d1SPuCfcVPzWvKkUTM5TJ/xWbRQqzGQA9aOMcXfNOmXcD/UdLOU/WAl
	 4MTW+antAW2SjOqlWT7D52BrINTNCe6sNr++K9xNGQT6Y8wdJcaOGm2hK8px32HkGrWBZ
	 mFv8mri+K9co4DmV29qhe650eHQcE5Nc0/BkK669kom0o3aKHHHi/EDCHZEgFkBDEtzRk
	 MuiwA901WszEBuE4HYU7G9AM9702KPWsRyQzvsVnQlQ/PjLDRCy8HEQ8M/fHau2nj8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975161;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=R2DBDvwmm8P8DL9hcVDw286Gwm0fWj9okRdAWstNbaQ=;
	b=OfcxK9o/7E4EItpjF5Tc4uBr6SWh9TL8sp8XBMjcJEP1im7ddqbcPxxGwTb0qE8mJ4Kr
	 qfspSK5gjSZtwDGt+iljG3MaB3IQXYOYqEwokcQ8+wAgprvknu+YeRe1BqO/JTn9coYCX
	 u6rtQE2mavN+Lz+CYQc+dVsIhD9gg2E+04Y3N97suWzpG8TzPaB9UjxJavZoXtb7ehge/
	 cp9lz/eLnlB1VPhZYG7KI5hNJa4X9DMr4DgwJYNXh18O02WZ4B8c6ahRG+3AdVH0hCtd4
	 J41AUk/zIpLddhI6WoxZ0DnqeDMWpe6fO2OlR6QqYvu1gbEouie/lmj1+N2HhVJfuFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=jq7iqJfm;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=K22cZbTJ;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1352606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:32:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1352606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=jq7iqJfm;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=K22cZbTJ
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.stl.internal (Postfix) with ESMTP id B36FC1D00051
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:32:39 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Tue, 22 Dec 2026 16:32:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797975150;
	 x=1798061550; bh=R2DBDvwmm8P8DL9hcVDw286Gwm0fWj9okRdAWstNbaQ=; b=
	jq7iqJfmgg73PWEK51UaELuZSdxL9TRWDkWoEMhvBdd1UOqeyubqffms+Bg4U6mJ
	w+xkfmPMsjC5fUTaUOqQ1v87wWRJYZUTmsXPLU0c7yMVKuyncOrdOFDG7XTKOkSB
	PEHqvdjN3U9rVRJut4jvniD9ubCJBVgjRoTp7TTLHHCd0AJdwUoZGmxQsYBT0eoh
	uR66H3i9yZmCj8U3mMN4OH3VzLLTRGXt0mwd0lm4/hV1IGaRxp0t3VoMH9hfvWLn
	fPMUNu3pEe/szXGVAw9dX/S9+6FMJMXpzR8rPncVvF+/4uA9cWf2CC48y0jxYW0z
	ni6vHkZqkziQwKsPyNrxbg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797975150; x=
	1798061550; bh=R2DBDvwmm8P8DL9hcVDw286Gwm0fWj9okRdAWstNbaQ=; b=K
	22cZbTJPswJjPjqpUIS4U6pLhMpWPo6ic42BZwW3tuKbGx75NOjMvIz0Fne6dd6P
	q7bQPe72MwjCm/BNITmXE7lvkmaxUoBUe9cVl5hlYGZqAyHKLOUGUG5l/yjhIKpz
	wMtL3/Z+cq3CfD8IFn9jwgEB1Ad1eIvWqnfgYecJ0O1iHfm9iPa6IZt2aR4dgcCi
	5FsndLVHw3/4oBWovxwdR1rm9jeOKdC6I71DnZ9LQj/UCjYGkFBV3GIFy5v5xUlc
	5PrsJu2WhFfJ5y38KT8Pn7q8+B23IKFrll0Hu4XiCd6Kp0us4pG3NBdUWv/XVubZ
	D6U7/Fnc985nJBN4bZ0gw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797975150; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:K+++gv3/BgSZ6kcDGf9kf0wv/gjlQ8hdtHGEQT9IaOQlpct
	vUxE0yd7b/0Do8n0EqHNCgzWyxaCCVOMSyemzXUZNqdoFXzT8hKyhSZhWmm1Q/6E
	M8VgUTPD4kU4ClkgBAKV2OyF7fDf8fYgPsodwcETGqwaXPKHP2gFhztkW291UQqi
	KJg8lqVkSaGzQeQR3DKVFc4h1plrzTz0vqvDN533Z0CvyyKK0qFiBs0fwsi8xVIt
	aSa1Zbi/4roYZbwiodM4r2NYB3fUylFHdQi/+UFlFHyIjTSBVUv+0csIR1RTRelr
	K5cS6g6sBeh2v3bsTWzf83TKrVZzGpePck8txHg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:g6V7AhBWVGS0gYkWtEk9fmyCTi6jDU9vfsJvJ35rg/Y=:kP1Eewd/C4mV4jYy3+bImTfHhE9eJZed9pHFT8VOLME=;
X-ME-Sender: <xms:Zuwqa6K1w1KRF9BIeWSune9sA4OE0hbhdjbGOwPTFOpVPbaLUFNzpw>
    <xme:Zuwqa8-1attSxA1DJGX9gvpqhVBPO62wzbSpISpB1E7jp1tHngjL7n6zC9oA196lp
    lZymu3h3LP-N6AipiGwYgY-XueJ9m-ng0S3bqv2JH7twAHvWjQ0bCw>
X-ME-Proxy-Cause: dmFkZTG2SYKkNUEmuXHJbWiFxpUsXDvTdrBU93741nN2YeoHZgqB9WQ3X9w1riYD+H1Ih5
    MRGQYy/k6wrtbY1+SO0xFNPFyB/jgMtlRB4kAwcPBZtXK9HLJHIWXHtfVDuCQXSUz7QpA4
    cBtLsJNxK9XkCh5QWD4/FXjRCdwfgdvItSaYeNitrnMmuKgAJ9qvMPQLaNpW+rD47w/USk
    881kA5ldND2JbV0kTMwm7zkdopLXXELXGsKHxUN6ldelUK5hUhffNSU28P5mPqbrRj3lzC
    mDGcQi3FRpsAqtbzSGaVh0wX/wQjsxEGp3WMIVA0mdrMgGURmM6+rflosVYZ7xyFmlxUg5
    8YgeHcP/XN69OzDQPwba52tjWAwTLmnYBBWeVPTZwny0CDhfTCDUy+hBrkx9U3Tqmvpv1H
    FGsKAs9q9U5UocuWvL90NnTY02bMesFkwgJTDJgnOTEXDMF9jWHqH/JJlvGd5Y++crvsqZ
    TZL4PbAo/VcyU6HoiPW3T8LJFCZF2rkZhnuNxVcqbpT5CBhNZFkP/L/QJxhhJO1VSS1g6q
    qNNS2lj7Ay/4X9QArQTrBpqAN1OPw2dUJHxXmek0lBXBDaP/JfElpULetsFvpFWwCSu8yg
    BouMBfhbpqC21KpDiT8kjRfqQCh9gW45shecCtfRV/MovK1Vp5j6YjRHjbCw
X-ME-Proxy: <xmx:aOwqazNARBPXEBkJMGuU-hL0ZPCKH9OPPBAqwm_y7viEnrNyjFjtqA>
    <xmx:aewqaziHdKKlcMqTtwGDwJRC1H8Gp_pjRBjiT5OHPB8VodFu-i6eoA>
    <xmx:aewqa71qCylSoPLcAbAYY6qBpimJAp8idXIpbcwx8tDsldSUvnzZQw>
    <xmx:aewqa4l-hOerAvF0J6SXWeMAmPpS4yTHSG1PK0KrU7GFJL8lwDlW6A>
    <xmx:buwqa308V93Er08vM4FmI8Ce0JaTJm0ltsIZZN6S3--fb62owJA3AnIg>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 180DF32A009C; Tue, 22 Dec 2026 16:32:22 -0500 (EST)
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
X-ThreadId: AH7sH3nyAnZF
Date: Tue, 22 Dec 2026 22:32:01 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Christophe Leroy" <chleroy@kernel.org>,
 =?UTF-8?Q?Trung_L=C3=AA?= <8@tle.id.au>
Cc: "Madhavan Srinivasan" <maddy@linux.ibm.com>,
 "Michael Ellerman" <mpe@ellerman.id.au>,
 "Nicholas Piggin" <npiggin@gmail.com>, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 "Shrikanth Hegde" <sshegde@linux.ibm.com>,
 "Segher Boessenkool" <segher@kernel.crashing.org>,
 "Julian Vetter" <julian@outer-limits.org>,
 "Madalin Bucur" <madalin.bucur@nxp.com>,
 "Sean Anderson" <sean.anderson@linux.dev>,
 "Andrew Donnellan" <andrew+kernel@donnellan.id.au>
Message-Id: <f32dbfd8-f1f2-4f79-96c8-c68cb56f3420@app.fastmail.com>
In-Reply-To: <47c28667-09f9-457e-83cc-9ab53d863e4f@kernel.org>
References: <aeec8edc-bff3-4d0c-8b9b-0e7b49852cf6@app.fastmail.com>
 <20261222142045.21101-1-8@tle.id.au>
 <47c28667-09f9-457e-83cc-9ab53d863e4f@kernel.org>
Subject: Re: [PATCH 1/2] powerpc/io: Use machine word accesses in the I/O block
 operations
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026, at 20:44, Christophe Leroy (CS GROUP) wrote:
> Le 22/12/2026 =C3=A0 15:20, Trung L=C3=AA a =C3=A9crit=C2=A0:
>> On Tue, Dec 22, 2026, Arnd Bergmann wrote:
>>
>>> Not sure about the reasoning here: EEH is only used on memcpy_fromio=
()
>>> but not the two write-only functions,
>>=20
>> You're right, that sentence is wrong as written. Only memcpy_fromio()
>> goes through eeh_memcpy_fromio(), which looks at the last four bytes
>> read for all-ones. That check could wrap a generic copy as well, so E=
EH
>> is not a reason. I'll fix the message.
>>=20
>>> and I'm don't see why powerpc would need an ieieo() here when the
>>> other architectures do not need any serialization.
>>=20
>> Patch 2 removes the eieio between the reads for that reason. What this
>> series keeps is the mb() at each end of the block, and I kept it
>> because I could not convince myself that it can go, not because I know
>> that it is needed.
>
> According to kernel documentation, memcpy_fromio() are guarantied to=20
> copy data in order, see=20
> https://www.kernel.org/doc/html/latest/driver-api/device-io.html
>
> So, unless we can make sure that this function is only used with guard=
ed=20
> memory, the eieio is needed to ensure ordering, no ?

The same document also mentions that with ioremap_wc() "The CPU may
eorder operations as long as the result is consistent from the program=E2=
=80=99s
point of view.", which I think is the intention here and it is how
things work on Arm today:

- using ioremap() and memcpy_{from,to}io(), you get guarded (powerpc)
  or device (arm) memory and the accesses are strictly ordered
  internally and no write-combining or prefetching.
- using ioremap_wc(), you get a non-guarded (powerpc) or normal
  uncached (arm) mapping, and you get the write-combining you
  asked for.

This may need some more clarification in that document though.

     Arnd
