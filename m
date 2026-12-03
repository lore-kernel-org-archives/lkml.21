Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.191.204
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310719;
	b=y1gSAWPUtSjya/El3dDWJtZgOMorLbGVuaBBxeJwIqTcWA0zfl3bnOQST55xSdQ4auJr
	 PIR5Xmzw7IpiWuAIDlWw2I76pXPZJyDzrJRWwvPSkGEdQ0QP1hd2M55WwGAN7udAu6zPb
	 BHzQzQDTrGea6W71gsJOwRZohqDMQYAm2N5zngetAjusM3dPc4bBv+3ze7qJgvX/R4zx3
	 jpTQT1w4YBjfzNGnWR9joES5w/WBuyVTQLsO7lo1oqUxk3rYoj5G7S7JJRLHl9zCrnxyZ
	 Lf5kgTviIsW0wQ1rjXpvbGzo77hfWzIHtn3oWokbOh5AuNjQAi9ybygDI6OiKVfopIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310719;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=6ZZ4ncfz8oFLlZ97fClpttpaM5pDKwaYh+FMFsw/Qz0=;
	b=s/6xHWyPq98HQmFk00jfWD7QSxdyY3p3ZLpsnu9ILlfxWpf/JqvQ41SvXXz8CxsuVYH9
	 +9chx/noGzeU02RWHqnc+MfbV5PyapDmseEXXjMUo7dO9Ll0H5ChtB1zAbD2Aj6PN2Rgu
	 ruUfWm/XwcNIHthlX8dp2PJ7Z2gbhBsctYfO6p1nOL5lHWqFdHH9U3a2vPsQ8RJc78bRh
	 0DaOLpfNbsivRB9gwUOkWc8/nLN7pkHggwtoTmArsN8SLPjUaRdrlp9gHOcKWnXEG+nJD
	 ZnW2M3okYP2ymuUdFMxjQhShso1ezujSwabcXPhz1j70t3s/21FInBJiLlhyRG5/ZLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b="X9cFr/mJ";
	arc=none smtp.remote-ip=66.163.191.204
Received: from sonic312-23.consmr.mail.ne1.yahoo.com (sonic312-23.consmr.mail.ne1.yahoo.com [66.163.191.204])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A15B6606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:11:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A15B6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=X9cFr/mJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796310717; bh=6ZZ4ncfz8oFLlZ97fClpttpaM5pDKwaYh+FMFsw/Qz0=; h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type; b=X9cFr/mJBxly/VQgCvP5Ye03uKZTRTKdthn6QAd5+oFJ7nSpANfX2U48gQBtfZg7sk7Mm3ozjKLAb6m4NiU09jrwFY/vZc1mkCs3d7kWFSuQ12TRd619xcbpwwB763MWePCr9f0HLuYLygAGX/7LFNj7CMc5743FoJR/UnwSOBXG1fkLkzjMlMdvBT8yMJEsFNWU7I6DEnX3sdCtD9GC2sj9NwCIWeb3slKvHO6RLa/VzImD/GPu/Z2bbEoW02LwBSTwaLY8dJIIoCCE8/OgheKTDdEj+Wansz77VaJrF0OGmy8ZnWkX4M+NfLFgMt+xhrprcY82NoJzoybxwIau1w==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796310717; bh=N6WOPqpyAAlpXH+HYG3dB+xvpjto/5JRYIcdzo4TTqd=; h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=qdIjgFmyyr2/MCU5XIf3mXoLGSbGyRXIZrupFru4SgCMl6SFnPQCehWGOR30g8mhvy8lFCKaa3DxlPSgV1fKoXNKORHf6EM9HY597ocuiNfqFSrE6JRD6Kc+K2b2DUvzeZGfkUfCWnMLOyN0D5hfuIvWz5uBFZeVO+GZVLayIXkq4OxnsKDjXditHZp2J5YYB7y/ClLUeoQMccuuREGxSyU+aZyV6cV5PeN9Y3I0HB/1nmzZn/Xu2LnN6NKlEsMQf1oe5fR/yyqU6R3jLgZmT9yEDO4vFUh+gSyyMLpD6j0MKMTDo2fVAxm5hk24wHYsmnqLV1dYJnCNvWKLVK6qhw==
X-YMail-OSG: sflnYLYVM1kGybwuDsEC0ct.cyVD3RvWCSUtppYKjnOGCLRjSNbMfdQa3djwLyM
 TbyJwrdbzDIxpZAgXVeS_3yUwOvRZLzPvifKZMfVkQkWeUqtQepr__bsb86j14sfJ4.jX4w48amo
 Au2gjMA38fTotUxU7bQGoSN53a.JJ0rYIFc.SphtgJCuEWy_lAisppn0WAn6XVGKc6Ja4_YW08.C
 lccg7fBOKrGpt7sMUbgq0e4a.aQ2ucGF4qDtYgQafIfXxLnMeJhLWQbQomQP2sMgqZwPPcGowYLp
 pCKLmGtErXlY3_odfR3K8qihXN.dIZf2AfWfYNuxkpdzhXMGhusDE.kBtjPIiGZoxJH6f39PZipw
 Wmhm86qnltMb09nUx_5c6sV0JDFEDb7I6r9zmg3bZ4ubkpl9ecAteKli7A2Y.HKkkQjlhdP6DQC_
 AzJNfy1_zBiowPlOTPc5e308t0g9zruIezI1q4XeSmEBc_8aciEFGQjWcEbYbxPPvGmoJLLPJDr9
 GVaWvkcWPys1ejdDjPttyGU5uNeZ3IHa.Wi0jGuuz44QFzqOM03iqnBZ1djYZYEKZ6fN82ti8jhd
 TUaEPHN85mpD_TlYDPy5bDD6f.rrTfMhavVtfWJeYgo8pptDic5tc5a0Ig9XIG7TQfrqOUfOTPdj
 ksqceOB7PL_ckSYX8RzpQOxYGi0YAkx336jLTgrZyfiIAQiu9eLtgUfCF81dCeq_T_3iv7RRWSE8
 DVjOBLxTn_8yubCP8LhXIwySG2dqW0CS4.05TWNrMzIY8W1XvQOfdzZTKrmr29Uy7gmYj.0OsMfM
 fXqdbDCze0rJ7y2uHnHW3.dQ0BH3gAK5px4JSetwHetMI3jKJNZH4lUqpo8Yu5RA3.lPIAs0HdGg
 Egd6aecIUNsRBiQ5QJlhYQhni5csApfE9wCqnB6sL_lpgjb7oTFNg5vWWX78xdSzJ6_O9Gv7a1rz
 muf9aB1jBAwBUOO7OntkWpF.w0szGOYdGkIBR0TUkmSjpVbNQ2eaHGl6CepsoYxm1T9xYgGSGT5P
 F0_w27h9Bneqf2DaDoM2m0bjo3aQDljdYpjFUA.CdDKoOqIKew9w9DhdloJYqoSjLwuoZLQwL3Mc
 oEQT2_RiC.gSMZvCfLHuHf.HMFQkuY_MY57Jx2HncBT2ML8uUxN1Pe7FMls1tbox8027pEtNfbmG
 AUtlFfjaemZ_0d8V2hPnlEEdwCTA8uSsZdg6qDi8RMOF8njgWrpxbC4a_S88IAYiSVJDzlVak7gN
 P5aQZj3olvWqDUDPpHyLBcK0IvuvH0Q2cMysyxMWbiATTwK.O6bQK_2ZcD4yMK7_mvmgTWjaZtvo
 lyVvZOoCoiH.LhU7LmMApq2NNxCYkD_ubNp0cP2jdv.avgSos1yEVJE0PP1gr4htlFi5GZiRyMwx
 Fg9YPI8M6nIwOdfGQ0kiZIfzymsGhI57Vlmr0ZAHkjdzywbX7SFKolVIQTkWdg8hdwvw87xSKHlM
 GcPAFUQzCN45sSXouJK8REbRH5z4u05u70GzHi1pC84RiJLdMnmMCWrQkSAAN0T1c1tviY_v3MVC
 Jaq_BR5Unda2VjHN4qbMjBGaEQuBOlHvuEPh9AwPs_JBNQD2Sc6DIc7EOxyeHiCTaRqbTCv1PkPj
 Qma0PQKraQXJeoo2ZvUqr8z7oJWxl.dck8Nfvmt1sT.NYjTRgHqfLAlggL45MjaqFO59wxXsmBhC
 eG1WiOtfK0Adw4EyfVdW9cH271aivOkilvQA74bV2SMi300lCf4PuoGCP2Xphwz6nDcFLvjhAVB5
 in.WOlOzqNEyF.k1uxs3kqaettzWmKDsT4QlZWXkxFCjD1MuUbhlhW.RscuNSI86FkGYkIRSxjXi
 h0kHe6Hwwu46m9OwF9mDnc_JDAXh8Mrn.4xybk4jGcpa7Rc6k3u00cxtOARZw7X811bIYfi4ngsz
 i.RznwIsAuTHzV7JgK4OCTfm8nvrfZcT4Byc_TDezOgYk8whb5kLF7ivS11yvZLqKekMxHERPh5a
 JYmdF0UKrcr4yMCyf9OJu8_WzyxznfNG6aJIyYQiqpC_.NVDxJ_gGDew2YMYKqUrDQ065EMnxNMU
 DierDAzqJapqxzqib8NDfS6hSNBT_lyOQm8JhxnzAjzg2J3apIifbDO84ZkRphWo4gykwQIPXR6I
 VuV1Q97exWFTCAOPB.PuIf36lh7.ucVVGKLv828VUyihN_m.uLrxaSx9ourAlETdbnG4mi91kZCD
 XPwXRXPPH6PGC316fB679v1Xozy.O1B_lg8NAmK.HNi3ZDuvK1o7QXor6yGXwHUD51ZtjA_AChiu
 ._oy_nwwr1YRqOdZmG49hueHeKOrUxDdgrVUddRcTJU9R
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: ebfadc0c-ddbc-4529-89cd-74882c643680
Received: from sonic.gate.mail.ne1.yahoo.com by sonic312.consmr.mail.ne1.yahoo.com with HTTP; Thu, 3 Dec 2026 15:11:57 +0000
Received: by hermes--production-ir2-7c4859dc89-lptdq (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 8d5d8403e32eae448ebf52629514cfa9;
          Thu, 03 Dec 2026 15:11:52 +0000 (UTC)
Message-ID: <c4502673-8701-431d-8ae1-16cb25a163b6@yahoo.com>
Date: Thu, 3 Dec 2026 16:11:49 +0100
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
Subject: Re: [PATCH net-next v19 00/15] net: dsa: realtek: rtl8365mb: add
 support for RTL8367S-VB
To: Linus Walleij <linusw@kernel.org>
Cc: andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org, davem@davemloft.net,
 edumazet@google.com, pabeni@redhat.com, linux@armlinux.org.uk,
 luizluca@gmail.com, maxime.chevallier@bootlin.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, alvin.sipraga@analog.com, gusfmora@gmail.com,
 kuncy7@gmail.com, fabianotassotti@gmail.com, gabonpivovich@gmail.com,
 contact@c127.dev, o.rempel@pengutronix.de
References: <59c7992d-1c83-4bf1-a2f4-c853d4777190.ref@yahoo.com>
 <59c7992d-1c83-4bf1-a2f4-c853d4777190@yahoo.com>
 <CAD++jLmmBNdUKhW+CRLT8t0uEzzHBtn_uOQ2cxmMfgQwPRz=Rg@mail.gmail.com>
Content-Language: pl
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
In-Reply-To: <CAD++jLmmBNdUKhW+CRLT8t0uEzzHBtn_uOQ2cxmMfgQwPRz=Rg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: WebService/1.1.27100 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo


On 12/3/2026 3:24 PM, Linus Walleij wrote:
> Hi Mieczyslaw,
> 
> On Thu, Dec 3, 2026 at 3:09 AM Mieczyslaw Nalewaj <namiltd@yahoo.com> wrote:
> 
>> This series adds support for the RTL8367S-VB (chip ID 0x6642) to the
>> rtl8365mb driver. The chip belongs to a new "family D" that differs from
>> the existing family C in its VLAN and L2 table layouts, speed/RGMII
>> configuration, SerDes (SDS13) and untagged PCP handling.
> Notice you now hit the netdev max patch series length of 15 patches,
> the series began with 8.
> 
> The AI reviews have this effect. Also on me.
> 
> I don't know what can be done about it, maybe (sub)maintainers
> can start merging patches from the front of the series when
> they look correct, but they have many problems with the
> AI patch flow in general now (also me, since I'm also a maintainer.)
> 
> Has it been discussed to make DSA it's own tree (like Wireless)
> so Jakub don't have to take in everything? Or is that a bad idea?
> Or nobody wants the job?
> 
> Yours,
> Linus Walleij
> 

Hi Linus,

Thanks for the heads-up! 

I definitely don't plan on splitting this series any further. At this point, 
I just want to get it across the finish line—I'm honestly exhausted from 
fighting the review bots. That said, I do understand why this happens, as 
their feedback is often valid and catches real issues.

Best regards,

Mieczyslaw
