Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.186.205
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270078;
	b=e6tQKIQgDykaV8tIHZzQ5xamOFceeGN5gc8K91MekJwRQdVcuxRas6JTfXbE81bIuYEY
	 HHOCZrrczW+3GMnMXmdkVBRZ9QWIefb84YxrBENBB7VQsFQGSE3c/8bdBzhOZS9x/9FLw
	 32SB9C/dt+lZF1x3ilqIlgmyU4ZHqXTGhEUBkqL/q7v9p3Pxag294gTXGQX3qAFOpVSvb
	 XpmHhEbg8ec35Z2KvDvbzX54D260ipvZ8OQSXPo74r6Zu5hGAqn62X7e7NeJzYbej4NP/
	 6zHKlu6RXPMm7NL5Ap2tmZ6OKKv78YRVniCa9Cf5nlFX2DqbfYiag6KJl+h9OdwD+RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270078;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=9Ol6qQFMtIMiGlrKkq9eFTzJNLsTMjqrfVBx6sDHZv8=;
	b=yFIDX7fkgkK/tlMbfGf/vFSZANdmA7HxbWAmhXn25qnwjlkwpZ+fudsThnnn8ChwP/46
	 xoiwHPGUmjtOskKxDh7TOj1MQTzrzQ6HyQn3sSX9DOGRrjp2wh2Mo8DZcIbxb4RjuEM3s
	 ytuWgnX3/j8nrsZEMCpKDsEDOPJbaCJ0/hW3eVlz4Tto06uKcAcUbosKY+gNkSENYXAj4
	 I4T3Z1ctRUSCYFUAXIku3C32uDwzG6Ba9gV0gyrzDb4aAlK6zQXEAuI39RuRaDpP973G2
	 Eth4U5AK3yBV759OK8gN0E6ZKT4huVFnRqSEUjTYCCDS8T9jgR7Bu/20thgOAzzd2BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=mzG1qirz;
	arc=none smtp.remote-ip=66.163.186.205
Received: from sonic310-24.consmr.mail.ne1.yahoo.com (sonic310-24.consmr.mail.ne1.yahoo.com [66.163.186.205])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73EAB606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:41:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73EAB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=mzG1qirz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797270072; bh=9Ol6qQFMtIMiGlrKkq9eFTzJNLsTMjqrfVBx6sDHZv8=;
 h=Date:Subject:To:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=mzG1qirztYtry71kbMVDMJh5V/cmi/L+lnrTGb1GNYNGbA7X3njqyAkI1uA47AgHdbne1ohRfgR
 jfHc6sEp3taICfm7Z9VIJ7p5njE5vbpGtVUrsxeYwFv/yltIhy0m+KPpl84G5QX+Q6EolZsUpyJwS
 w+/0dLb0NmNnZXMcuvMOgouJVD5q4AnOFPy233nO3AZSY2GuziBknDwNhMV/NUpyeJ5+70DchpdPD
 0wrQyW/3GYhTlRvsT+283/qNeu8hvcJuaSSq9SEC6MccrEQMz/wouamjj72OlXR9gAio7d//hVH/Y
 C+4TRF9oolRwreAS5m98gSP8Es0KfPmyT4dg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797270072; bh=xKy5wRDZweSHLGQ2kKW5mU80vfWrFf3YnC6+KkYrcbH=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=A/b+avlhmQIaoqVQNmimK+elUiD
 ryO56q/oiDWaSo/JyGZR1gGVhUTsYnKfZ8PzuU2TOZpPMcp1Lmwe6ebO/UmKzcN//1V9dMMrTWMd0
 A1pHc1SkJwpoyoXJ3oOKFf9cDb2tybW9v/xF+AMmRDYXzD2+QwWNtbZvWqRJihbpXM5mOHwKJzoe2
 bRGNLchsJbPgzkJGihGaRUvqB69OjoGzSCZeErjYYSvWai6esViFHGvh+bv/fiYsvPI8npXI17g8o
 MyScwuR/IUOjAgGIqUl6d//22Ed+7NNTTDLFOE4BUQVJntET7nTliJ8aSCxKT3Ik3V8kh02jFD+Zq
 za1a6nQ==
X-YMail-OSG: lQwX2vIVM1m0mqYTNsV0jnwvnhAmoSOxBObQI.ANxa3bFPRtZ8WxaZ.Ny06rs5c
 3gVomy7eMMTWWoAHgbHxJzk_F13DXJUNexAHf7QaJaM2XJneGi.y.CvFwnwik4wl.zboqeIy1o9_
 Apizu5x2LFBDRtPn7T2XHdqdHM2tEnXLXMVyBn59DC5dI3G7Ya_ZKmBxoU3be9yoA.91NqOJPfTP
 U9JGucWGRCASopmruR9ZkbKxkKE0dA2qIl3nuSPpdPhTztUjnr6HbsMZFpOc9JTM.zTQK1qGKteL
 4.xnC2KEkdqailubzupe4CLKy_oK_j4l9hI0MTCJdDKCvkN02VKC_JJWGC6IXhEfZbIY4ON7e7iH
 ozV7GXRXGmbpwm101X8_GPTfMfs.G.PbwpDZ5PRQSKl2.wjUYLN4sswASl.yVj6YeDcwUAp_EZUP
 ANsgvxkKisw0QBdesaTyOfQHtPSLQrlnKt.WsP6F5CksMxXd._F5gjIvKtPRuaGhMhKkx2LQROs3
 bScyaxG5d.4JmBUNcm.YrWjpySQTOp.FGjprF71elZ2go7WY5gOQUlanp7pJ3hlSRWhoiKDgv1HF
 fffO6cikbiafQrHy3Gy8dK5chXjTKuaPFqVhrUlmZUoLAtEtODBA3BTTtoJSHwwVVlVmBfZcqy_z
 Tyc4zEiR0egCTkZVHISD9_7G7wp52lFW8whJqP2IMBjtaqnXlGq2XpxWdezudYFxxkRCORykVgyo
 2AZlaUWPag8CcbyNuiOopGoTGNMhOqPJxVho2pvvzoL1wTYoBt0wt76owOLvLl3EDiqR.WNUm8T2
 OyF.zNw7.T_EGe3kSkunC304Ka1m1bluZ5fnocC30YVL2fy3IE1sMdyru0jcIxb1tHkDaEFgjKvB
 mGvGy3E34Ekv.mP9ZCWkFlozBzzuHbIjPWJvHBySyMEBmPu8iuXdPd08WvpsAv4btg1sN3fHpqwW
 CacLjrYfen9wXcxLu4DqF7mE8QhNc8xu1cxJCMqwXA9Sc4TQn735YExhZ242piib4TyOagnNT9Qv
 ef1z8as3jnaUXJc2HnV84JjG6b9VS7crn5HmbMDicSaacy6hbcyB9VkbSx9AUkSInc.Nxduk3V6J
 dS5KqlW.ZN.0gYK_sj4faENeg3bccoTkW.oDLdwTQ28K6hbxkkRdUWYRA4z1javWZaXr889a9cdC
 R5zyCHZT3ZJYJAiCu2foUdMpnub0BYpKbrA24BhuP..pn2FGpVu70sKaWjvQbxLiRhedhiDbtV6c
 ab8vKw2FAnE1BZGMY2joVejqi2sOs5MFUK0KB8i.J7k5brZylVP_2eUiM6ReKWkwhqLKPs30w7TQ
 m1jlZysTS4yv4E4CuHSlNibocl9amy0_iAwsPbbceFp9v1R2Hh_VRk6YblqMBiKyTX7F.TuPY0Xx
 R3prLr2b0TdYR1VwUqbIbcQvZQtltyemlyIaeEN2Q_ja_L.SjaBrjeGtclF1hu1aYgji7yXJeDVO
 9jRYc_zHssMm596t2rIVviS1EfeVTpAGCso5EeKReU3.IVUZmsonxKCeZFrI4RXhOR5zwL5lUz5N
 0dDfld0HObxNknLZM7ce.JM7sRba5ofe.HPCwDqCgpSrYpA7JNu2j7k0Q60cOT4_lDGqgoaFHRDu
 UBde9gjeDZO_WHa9Jfjh2nGhmIKxEEdXQ2lMkUHmiDcWjVVPAXwEHCbgI3XUc8Hz0XrJxV0RFAK4
 4NpUzjo.1tk1_iHMLRVziMT6XDQxzpFF9xLAAbqiuYf1ltdraTXuqVY6IbflSD8WA.xHIUD79K0k
 0Gh1NQiQfeS1aaqj5hCTVOV9DgamPB.6bftZojJT9lYy0.vBf_StawfKFJTOl5yH9jHrW4iaW6PL
 NEJmz0FIlgvK8SM1wadBp5DQXydPbIUvSeZ3I6DFcsS4SudREoMVxTZlrehgm99h0rIjXObqYOW_
 uevE2QiUaZI6oIFPKj0odRmmmwc1AGrYs1lJd5cCDF5vckWnder1dVNcgS3fL39.t3NEhL6gGTao
 fBy9.j_Nk5RsyKQTyVQiW1zqaOf8a8sHkGdexAFqBI5xZwsPdWgZd.muPDoyfpLTwlXLKxgC12no
 w5X3NJKy1aLOYiCTVv2GllskwEPH_rRznbB7E0GGV5mUT7uP0peyY7vsMyxSM4_JOyMSqas4M3Xy
 PMnbqih08PamPre8nvKWjlYo4SWnW8cJZccYsWWJ.EhB1WgqTHs1iQ27fBBr4OLO_ewYJODIoQaz
 Bl1aJGbioCpD.tqmgXuub44nR92kCoZV_YZcHkg9HTyMdtk_v7xj3he_1PY1Po4412eDJ6eCVwDg
 GEAC7IE0Upj_ZVUW4_9FtgesGekKJZy4CddCLdHarE18ybS8-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 075fa838-3277-41c6-a3cc-be13e8068643
Received: from sonic.gate.mail.ne1.yahoo.com by sonic310.consmr.mail.ne1.yahoo.com with HTTP; Mon, 14 Dec 2026 17:41:12 +0000
Received: by hermes--production-ir2-7c4859dc89-fxzr8 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 7bab8a6f3108fbcaf2ef691e5adfb88f;
          Mon, 14 Dec 2026 17:41:10 +0000 (UTC)
Message-ID: <b285c934-3b34-413d-8c54-6ffe7eed895f@yahoo.com>
Date: Mon, 14 Dec 2026 18:41:07 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v25 00/15] net: dsa: realtek: rtl8365mb: add
 support for RTL8367S-VB
To: Paolo Abeni <pabeni@redhat.com>, linusw@kernel.org, andrew@lunn.ch,
 olteanv@gmail.com, kuba@kernel.org, davem@davemloft.net,
 edumazet@google.com, linux@armlinux.org.uk, luizluca@gmail.com,
 maxime.chevallier@bootlin.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, alvin.sipraga@analog.com, gusfmora@gmail.com,
 kuncy7@gmail.com, fabianotassotti@gmail.com, gabonpivovich@gmail.com,
 contact@c127.dev, o.rempel@pengutronix.de
References: <9d1c4cee-d768-44a5-8a5e-bdd666391f53.ref@yahoo.com>
 <9d1c4cee-d768-44a5-8a5e-bdd666391f53@yahoo.com>
 <b2e1c364-c5a5-4bc5-aa2f-21b223b5d9fa@redhat.com>
Content-Language: pl
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
In-Reply-To: <b2e1c364-c5a5-4bc5-aa2f-21b223b5d9fa@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo


On 12/14/2026 12:46 PM, Paolo Abeni wrote:
> On 12/13/26 17:21, Mieczyslaw Nalewaj wrote:
>> This series adds support for the RTL8367S-VB (chip ID 0x6642) to the
>> rtl8365mb driver. The chip belongs to a new "family D" that differs from
>> the existing family C in its VLAN and L2 table layouts, speed/RGMII
>> configuration, SerDes (SDS13) and untagged PCP handling.

[...]

>> ---
>> v25:
>>    - Resend with a fixed cover letter subject line prefix (PATCH instead
>>      of [PATCH) so automated review and CI bots (Patchwork/Sashiko) properly
>>      pick up the series. No code changes since v24.
> Sadly you reposted this large series well within the 24h grace period, with
> no maintainer nor reviewer asking for it.
> 
> This grossly violates the netdev policies:
> 
> https://elixir.bootlin.com/linux/v7.4-rc4/source/Documentation/process/maintainer-netdev.rst#L15
> 
> Additionally this series is threaded to some lore-unknown message. That in
> turn has a good chance of breaking the nipa tools.
> 
> I'm setting this series to 'changes requested'. Do not repost before upcoming
> merge window completes.
> 
> Paolo
> 
> 

Understood. Sorry for reposting within the 24-hour grace period and for
the malformed threading. I will wait until the upcoming merge window has
completed before sending a new revision.
