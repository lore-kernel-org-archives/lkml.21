Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.72.192.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014093;
	b=xKcnSORXCfDySrcyjQRQtNtmxJRRiFKED9CEVStAGP2gCmFmrjAfgq8rFeEPQ5sVrg/g
	 XKzx29a/qnF5kRMgrKOo1CBAL3Bd7RIX8EiG5y2PPXTrcJkAUkUXSYJGsGWOeUHaTtpWF
	 1FauRYxhbTGv8FhmBh6+4EKiOdsf5RIjNlfhtsTff3HSY7ep/KL3gXVSAHyaync2erTJf
	 nJki0GrwESpllJz3QZLyl8Trh46XT98coRRqKU2/WsCrpQt3wsJIcOU8gYoYpCxK/797V
	 wuQI0V5u/PgVTvmJjrZ9XOz9f/g/in/Vp5xN2/fXAy5Tuz8PzGoXRmg3ArIy85fsbCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014093;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Content-Language:From:To:Cc:Subject:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=s5le+9/cNSlz4uOAHq0Hf80L6oDlNLIAYRBiizzoq+o=;
	b=Om8kfnzus6Dx/YLE5DrU/g6YqiSy+zdlwOQt5L8yp3ydQRo3BMsTD1EOl9vOFPD6FE+B
	 9xe/hQun0GGvfaiNVE8nl8Eqjx514geWTwaba1DvtTTBYaGs22S9na1u+nKaXltVQ83yH
	 yyhExChpNK21x0Oc4V4I/Z9zh/iF1TRZwkU1eFzyPFC5FCMUVQAQFD7OPB6oEkPzH5WsH
	 zT3gmbGWLnZwnrs3aSrj3qxsSMtqgUpF0uFHbhCjod9Vn3ctLif8fxN1me+iB/K+mtgGj
	 uirrA7Lu144eq9SWDCn63z517HY/h+BMRoTIdwVzzzZFvkA1vzNpzQdnsc3thOEk0tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=dr.riessinger@web.de header.a=rsa-sha256 header.s=s29768273 header.b=VZxDOk5W;
	arc=none smtp.remote-ip=217.72.192.78
Received: from mout.web.de (mout.web.de [217.72.192.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24475606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:34:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24475606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=dr.riessinger@web.de header.a=rsa-sha256 header.s=s29768273 header.b=VZxDOk5W
DKIM2-Signature:  i=1; m=1; t=1797014090;
 mf=PERyLlJpZXNzaW5nZXJAd2ViLmRlPg==;
 rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:h0Ojf/6EsoFprn3S9HtdlKVh/ulA
   p2K+JuV1AE+pEq4wgWWzd1SRs0iYzOUPnDjCupMUU25zReI/WCx+l6BSGvBGwajB4TWfCcGzn50
   N6CT1HKqsXLm1q6UuGcFb9srjcVz8LSDeprkUmYFrB6mNPCcb1YAD8PQnqLMnha4uDBXofU8wEb
   nQNQnrRWIXyWguvCZZXt/BiCLuGkigCs4XkDiQsNRRdGGzPyr0xdgdCwul45lvvEk9efrt9kXOm
   Oj38J49nYZauYxEUC8ZpuCXZolrEwRv9+T2STC1KA5tM/zUqAs09ta/Tb5j7FdxPTZbOWqbz4dg
   Ib6Z+zQ0ynkUQQ==;
Message-Instance:  m=1;
 h=sha256:
   YgnugnLv6pqv3E6xJxAmIv7y1m2M/dX5TjKl2bVIbRU=:
   s5le+9/cNSlz4uOAHq0Hf80L6oDlNLIAYRBiizzoq+o=,
  sha512:
   xYQpczZgTbAuwf3SraA2F4+oWKEcxKLH5WR+WTLtHHX07rzRl6E/G9YChC9Qn9hRhVjG49+kXs90fSfLTxXzTQ==:
   oOXTCOdBh9oSccHCofYvvZj2Ka96uEBECNRt6ZNQbF/v1BfmF7Iioe37M2vQuqz/qz/1zZ5Z0WcAMWQITaq2RA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1797014090; x=1797618890; i=dr.riessinger@web.de;
	bh=s5le+9/cNSlz4uOAHq0Hf80L6oDlNLIAYRBiizzoq+o=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:From:To:Cc:
	 Subject:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=VZxDOk5WwUGNKnhPNQHg93oJx3zud/8fdllw1/2ytTSPcRV97COpLjH/AgvyGpYp
	 E8ziqedhsywlrlQ0DDxoKgamWYAOfPzDs7/nw+TsqpKr+4tpGtPBq0Upnta/zvmXV
	 oq7h9XHd7ZIK9Zy2ikAvAhbJLP2G2qQKcjU4t8IOlfif6OlQIVqiV+NUKzYVWomVj
	 TyZyLSnRn2Y0knvTaUPBIEI39PZ7b6Z3WuJmWlYwEL3NJAEvh9LqnSobiFpN8GyDf
	 uY8gydsqZ4S5sMel3nqlgV5E5/FoOMq6VJw8Wcpmh9aPOliI9EunWqbMjwxjGigym
	 OKpMYlQjVlXI6ct7GQ==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MWQyX-1xwhW63izT-00XwMS; Fri, 11
 Dec 2026 19:34:49 +0100
Message-ID: <4fac810b-aff8-4d08-bb27-416efca0d1da@web.de>
Date: Fri, 11 Dec 2026 19:34:48 +0100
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
Content-Language: en-US
From: "Dr. Riessinger" <Dr.Riessinger@web.de>
To: torvalds@linux-foundation.org
Cc: linux-kernel@vger.kernel.org
Subject: Concern regarding hardware support erosion and x86-64 feature levels
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:VhdN/Rfrgk896b7ixDSVQ+nUMJAlizk7K9mlRbUwEdE2fsTu4gu
 a1bny4awFtIJIAEfbmHGluz9gw0UoiaZEl2AwAc3WyHsVJsKVpaw8LXRCLzfN4ranGHte8P
 NPaWecEs8CeKwn47GEPqlGgi9zH7is/LJsDpGTn9j7Lf3uePCWqjpGTg8lna/RaOMLk7hwf
 YuSJ9cRLWElX23ZX/NnIg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:WjMqijJmEf8=;aa+IQ/fEpdENa1i4pyvxLOMt0iu
 cyLcz7/xnGxxkXyEBLopTCtVzyR2/Sb4sgchgqUEvXfSJeneWAsQAbfqkpaUeYK1ch1ziNcRA
 3FuDryAgu2FSEi5nqDx0nqewrbcOhhQ2LtC9qQME6c9vxD29W2qgHBXm6Rv/aFSuzE0eYlAIH
 DrE0GpIO7N0wscJxOdmLnFFTKML182pUYN2aX5MS5sLzG4mkFYjJDkiHRlTJeQxKdX5jv5iky
 30cepzV8LiCiuuPQkzfyaV1+KHAvTWsQk6pceyeP8i9wLmVWolrhn8qoIKEZDd3nhxxmIknp+
 ZCHOIlLRfL7DosEFiB1lpzH0pLx9JDtPpHKEdGOXpKmoVu9m3uXwocq3bdMqrEfTAyTKmdkq8
 Lp7mW6uF/caDIqQRxDzK8MtemX2tvtupXHj1AkDdTLecELJow+qpqsWDJFfGpPGJOur6eCK+m
 FQ2iwIG+6tiDUpOFi21tw+iFOUQB15FafSTqWFzgw+IReuXJ6QPA3YQY7iMhm05co9o1+0Lb3
 nedriNGjSWVG/A5lmzYzIqoOR8XHpeqjRzyeeEmr94I3qKCuc+X/LNmeM4DVIAFtLUHSo/RH1
 a4XkuaGn59M0fwoi7MrA7bKRGr8CgQI8pzcvX8jcRPl6sVPkzZE4ETXNTKDe9Z+upxQpmnyYr
 rX7TljYqhHWU4y+4aUfCdetGErN4gZ16cI8tU1dMgmy326cQB1xO8hhmm/vniIGCwq9VbuvjT
 QvDBBvDd00+x9FeBYE0sqZAgBpJ4T1tzoPiX2I+0acf28anqYfsmB5R2MWfhcVLyEj/9XB4aA
 4JC84yzpZSQa89WLmqVmI3NQHCaF3fVbLzUt+UR39unN/HPHwA53a8g1xewFji0WxiiGAPfoD
 yzjvq0T9Mfpt575jzcivEujQgRrQ3hXqHpuM7CeDbSLDQzrWqi0o+rS7HID2leH9TwRJ89CXL
 j001WKlNJK9YgALpNAxa2bgMe7KvxhG0JXsZ5HtWL/AvEP9uM0AMXMNW24zneuNbtFAEe9khy
 fP8Y1/pspa6Y5JXOTieINI8NlS2MuxUqIghhbyJria1reW6uKIzmJbFpRrNEUQ1SOgeh1BGYV
 nZlmirKPT3iS3CtOTEb9IWOguM15FmHAXpJXiwrySTpijkX9bj94dH+QrWdHQoXJV4oy+FJnI
 Lq5/esooFmNc40UEnId2UYHtTPSd4UrMyRE915+99+F014xZBDdEm2l1B1IfgJ2JuE92yuQdo
 e91C78G/+cdlPVY52njGVput6AcDXaLTX259HcansHjb4PC5rFGCCiEjUejqXCaBFUQj1b8wO
 0tYdwHQUmHebtaCYOcE77gDbp/2s8eDfKwSUOvCtuzfuBd7HjRyko1VgpwBZckIE1IlxTcx3w
 R2DAmUwww8C0cpZiiRDHhf27+8T6PirdLJQkfkV1J02uMTI+A0FZZ7mLN6y84rQ2igq36XInl
 6zuu1s2dLk6OJ9ynkodhcyCgyE7sxHGh/T2ZmnFpla1x/Rye2GsfPEGNEO75LkcI7Cyb7rMht
 nJmtoReDr5+ypQ/WyfDTFQe92W9l2SNUIKV28xKjAEZZ17ftOIQEC79E7LhYJWQABmujyODgm
 qbdArM2hRo9iovxqnsHwGTb4pt9kSOBezieSfJdqFGTbFxpbhNPN7BTH3RNpVBNky0EGxY8mK
 fkTWyrIx9sJJASlQS+Bhr5GuDnnUdFuuwk3tazYxC3yGAQoFBkWW4bI7MbVgJoTJ/pzRtjSrM
 2bSrWIlJVAEjBOAaXnTtPnvjNOoSfzwCPu14yZF4cO9hRg3/nmnd+kqdJIJ59MTeQUB6dHdzs
 NG7D4OO3qPxfoD9/jrUil2AEYdzzDSUq2M88JoE773Yo4WFHIv/a+4jIJup9wDiNy6YoyrziH
 xLYo+P2gam4PaSXpQune+8V85/HtrpdR5VQP1c6x+2SztoMzNK86oABKmFIGddlU9UpY2lhta
 CtuSDT0+U7T8IK8jli0NCsguQ3LUYbqrIfZRoP9Vwl+2F+4gfvh39uENDoW4WbYaYEeWgjOLO
 lyTR0t4mv98jItJ+ZXWubPEPfC4z6NDHY1IoCu82990M0w40Cxn92rangKyObka7cTkpw1lGE
 97eV/qWM2E6n6/pKat/J1glPSVdC9q4+XPP/qYdJRVN+CdfYzYrTNAMwKbwl+ZPTu/UodMhxw
 QVaZP5HsMWmJq/5H4IQg9yxLzrFKv3oW3rEZIOLWOgb1/a4+ZPqKYpcP2vd+/xzPFk1TMGZ9A
 Ntt0fmfjK6SKvHDhPG4LVP1lyDOuoxoTau+0cAdQcNKn/RS4tjaImUxnUxNuziId6xLB2HDkK
 D6awnzlNVqTMXucZuZJs2QwjT9qysxTL0kT2WnfS0TMET8ZxCJOJltxbmHYKK7B1C8mj4jnSO
 t2SobXsyaIhz3jgs9h6tFOXnuWVy3gmb1/16PA5A7gBv6PK9nDT5tzOCz9OoCHlQr1sQBsB2Z
 hAOI2idSfAPdG+gsCrPCFVFJFaOh+aSTGdj3Q85h1xw98LP1LFfuwyWKj7545tfEm3ieMKSBl
 5wXwSjm5u20Kq/dBaYiLGAp+sdyN5OLrIlCR9qEd0KUND/pqA0g11E5JaoPr7m1NZE2hwh4ZL
 QYrQC8U3dFs2oHVa1NJTCUMjq1u95jwB+PEyRIqNXgI/nqRFKZz6YeROnFvJb8U1jx7mo6aLs
 6WxJle1ykZL8aE/TNTc3LwfJTf2mFEw7uACjIaL4GB19kth6hJhEybgZsnP6X3r+DCbEKRGgy
 6FzvqEfGHzMAxu936idiSd+Ujqp1KMwQwff0FNH7kLZsc629LKblV7IzNoo5C6lIK5S0r0hpG
 EzhG1gGEdqTaDN1Syr6B46WxD62j71PZw9LsURhO5X6nVGfWyv9PhvfKlyhEyeYRWjrPTuwWx
 PdJobqYN0BI3WmWPM5l7D/YUFr0QJgjAA1HGXhp7oM2+7rDlfnfekSuy5vWVFYOWhfc5JIffG
 nW9ZB5L3JZx86uBnd3f7zB6RY+b5Sr6yv13RKiTdDwVlB8A8c+Mf/NNbqkfXgiWa6mS1vFoq8
 3s5WYDyd6IBgtmrOiGua7mFUMabCepUtfzVCRLEFoRbIxe+V734/+FUv4erjbToWcAZVrYncO
 M6mUX9gteNvUWOHcCzq3rytRrfenca4CgtJkOkwzzd3I06NLouJ4H/F8qOPPqiUx/0cuvyBpp
 KX8nvln4u4u1Q/DE2UQXNy9wQz4VsSGHF5PM7OinmWQ/QsWuKx0Fcv4phuxW99IYgXfMuVzXC
 vDWrD80zsfe566rAusZ+dKDqkgwgp3ucHBsnlgUm4rPct7oYUKecMwI6sqSdhlHy9wiPHuV0g
 Jk94KHagYulJCiyHJuNHwiXmGQlWZzgbUcsdkbvROa0KpHO1XutpGdjBgwyhPaL1uuIIS1uL/
 vFimUbTF5Aq0GLgdj1VBPuOK1tM6gOlAzVvvcCpV4Fec0a2cush8s743GOzzJhZP2pOOdHjVa
 HxqexX51G/eLoK5rav0HSvajPJZ7uHA1Atrf8cxEI0LIVcoaq7hpeywT6f9zDKegEWinI8xc7
 FcFa/UJwBg5RH0lfnZdDxkTF031DcMWR+ryhaSWnSmtf8st5NGCtsmMHX/1Hd6KrRpX6taTna
 Nzxl6DdRuh8iUx/F5iHj8C6QvxHAdlUsmFldvwhC2RaW3d5HZeCD5oa3Hud3zHYiCO+jeNKH/
 Uagy6O1ZvVbFCkhICzLaxLs0vgKBpEMQ6Pe+2TA+UaF9WOyFcjCxypTCtbDVXIo/8xGQzECSN
 90TC+fDZgE9C3m4HmOXB4TPhUnpLUsH6v22JB8a373/tDm/0fGr8SnuyzBWFv4ny+09hyKsFn
 dwtP3oM176t7u6R6sg/Ni0Abo1z+fK81jFPOKTziB1KOexx76a7z0GJt8eD1+uDLpc5ZmsJC/
 zSltZX4NCwu17xetQ4j22TNr6zXm8ecz/UbnaudOxuMxXh2dod5l47zcmXzyjTCdgOon8up0Y
 roxngV6lK18z5+NRPSdPUKd7y/FuNJu34FTEQckDhu3Z2oJxf3s9fGNpxYbThD2Ga+vr7my0r
 hpXvjAN2Ib+4EvjD/2uUPWUTAjCyVv9b1wr72ULt+/wiQVWHuWzbw2hlVVImG1lA6simrDjwH
 pInzOynI/a8XJiIDz9TCDy9+NsP9ni6wwywYNRYc0HHKvO7ImaxhE/8UuBLA5XLTxYfkzULy6
 RW+6cz6NIK5+05oJdB7DlTqU1txeIm4mtBFZcXaJi6bvnuJbld0fM3/kfNbL7UwIGYBegGRFw
 ch32YH36D6JViAjJ/yID7dAMBGkYmG6XTwcWHw24JqRHdaVaFsD4gAefd/NNTEKyYq2GwV6Hq
 vvpxaC0JNC/d8ur0NgeUquU9DTOOTwOVaHkEz2wvSWgFCnGoFgWPVTQerKw1ubuyRCXUey/WU
 HssPBdDtwjTxJTGyPI/XU4VbapgRYQsS/a9XZePdJrCkO/ZlgMgbDfGpvS+eCANaxYgRmbzCv
 tufJUgACSlv5DRH+o5ADEWOwqYQElpJZuRINPC52OQpoo7V6jOdXLQpX78op2g3qHrkCt2gox
 Hzu5D2KGBE8mP+oZXvRau3lLgKkQ1vMn0/XUT1TggiyvBqaEg85eKQzM9augJwJLV+9sDw/yD
 xFJHeQym+xHJ1bKQnFbTlF2bHhGT+xzSjmTJhgQXYq1+p3ojP96+EgH/fZvVdwp5nOEiv3BjG
 VdbsNi5fXXMsVSkhqgdTV1vnIzEmo6gQrSJUTyDBCQciofth6/rgbR35fSnlGJBH41d0FVv1N
 KCpJEl+n18bLQ2S9VyR9y5WCB7sEVjHl8EQpvTvQt2YNuw5V2ge3n3vAb3+8ychuSKEPNcGXw
 u94yzfXzOmbqHjWWXb2SY55uk2UVC+kGtlamEYWNgBMBZvB4uEDDPwcrpFS/517aacKmWrr2I
 QMrCEeknlz4QePEaep2ZYEWe4g90ushS72mZ0OzTHGxgVHopzlVXCbM+XEmJbtxBcMwQNSQix
 Fjr4svjVNqNz6IQN+hNVBYh8SU6hhoolWE+OLLUPXLtAX50VQUjmUuBnXmjEs1hI+L5uhq/QT
 Xc2Djje/h0Nvcp1B/6yxAZabcR2UadfgnJ4u9M9w9NTAps8kZuVP2WkgYaX/759FvewfRomdj
 /icyCDJHA/e7dQRWhICTNUwPDz05SbG82ynxlJp9F9SYVF/rd2dEX5C9Qq1luM3S+FXgH6nVv
 6MvE6Q7+4ZZbBcmpzvzQiQVoxsbe1v14gV6e2H0iGGrjV5iXxqQ6C/MXxOFjqLng67RjIm+bH
 SFPzNM+cVrg/hPvA4eb4vAsNggtstYvXa7rWnadhXVKolzVqnPAyCITJztC0BmLM2lZ/stM2P
 5jyVu1Vy8UuU+WZjQvbN8BNWFgtFbHMKOOqQTYc5957ETrwgVoLL+SlyKDaZE4Zj4pzMHjYKa
 GW8VhUCu+3smhtEBZCB7aHRnm+YNsHnRDV0oIN9SFVo6U+tTVNq6gipMdj3UTJDaRdCThGNyz
 gnkwzjuO0Mek3G5r4WJ2XVjIaqyWHz6likSVnWM52vcGZnQCGOTxUnAYthjkRpPT08Zai9yep
 JLEGD7PPYCmVgyTsCMuI0UExySi07doz8EcEcOqxg7jyCaDQQCrtGt89zMjohBRhaWN+0MW4I
 yRMhs+rTYIov/o7EwKD0kAtIlpB+PWsh7LyEfWT/RDEdlq26sYMEvwyquOzP0ylUhQNFeH9xp
 Fw2fVdLGYFYNIEKYxX4otUvDriySFhnW/dk+zeXI3vyJ9DeIUgb4nAsnQDC+i3FYyvmYCJ8oW
 miD+Vatm0avT6zS/oi068edMUo1BgeW6xeXSuDJ+jKXCw4XxHDmWioyV/Wug/GmHZgLXZZ1+x
 eQTmeve79wJrCBB1lKq/i3dzIRLpGWXeENY6XLI8DeAf7AU096ZsTbU3YH+kU4utuWrtUa31T
 10yti2hpp4D1FAc3HHg5AzAQ4Og22F+VDGg7r5Hl2gQivOCiRlB+0aSa5z7IHFgk+Rfe6A3H6
 btnXZ7AIMz0KwUgIYcha4hvd9Pdrm8KCBb6HIEpKOdSGME+NScqaUtQRmaQSzu37EjxuyRRwB
 VFxxkT48wzdCFT8i0J/N4ciGA56SKhhO4mGsawoFZ9honjR1Vt4tqXTVXkTtIY9AG7xLDmN7U
 lp4oeK+z9ytIg/wzivVhi4C4fahcIPLB3A5j8JGcnD8CK58KdcJkoL9QHmN2KHThkkohsr0he
 J0rZJHWqeix+5o3uHVjn5VCqTfNK6QIYy2VwxIMgICWXRbrGtteGBoo606C9pH2jBWVDZVhBo
 s53oZ+s9ULAyLlrOiOXOOB637Ali2X5WBukJbpno6byreznVKzlfok1DXYLazbv55bAWJCSDs
 gZQjwPSqFlxF/Z5INkTwz2nkZeRS/GaW+m5Zm2W/e9xzcbq+KLv01uJw8ppGC7xxf8kJWbFWv
 lr7sqXtELkYNXLteGNxZyq4xga2sLiq30rA4GVCVJTOspC/h+khF6hitN2VTvwTu0iaSo26D0
 QOVzciGGSeMBWAengCv6kWhF1XCfStNXoeF6egYsSx4SMfPo0TWb+xVAJc148/Zho1Z9tb2NH
 VZehfDIJ8jXe0t0c8S7qbfXo2MCb0TX+FclxOLFElFBdJXU/3DjVujOSZoXwilcsHHyfyAGYn
 QuHeZDMORwoIhYchqYgl7e23mhwG5gqV3q8ZVBGrxhAdV0F1GYWfTMss+idIY40wDRPluGEIP
 ewS70bDTmwdLYJ/ez2Y2/gHlq1mswrxWuTmEWqSdznuM0Yzt64qjPpcapj/dJ3JLA/fL1gPuT
 v1Log7RvUHKataIx50LpJCQBw7nwLix+uWa3EaXryzqBSh7NxHJ5mD7Cl/GrgBE4GZtRSWXe5
 1d2UUyRXI4dqvB0BnXYFjyKW1Jc8VV+Fp4rOEYfNmSW32ePg25PwIvZtrDdlGf3AONIzODWB5
 VFiE9dt86mw1z+0V3tGrEwZE4wpxv4YlFu/mCrcQFfHb3XvFWNIuK/CvYOiLMCzTHwvVNN/FG
 3m5FdYGilzApD4sVi4erLyMbPP4XSI7c8EgTMMBPdTiZj8rLZIuz4RfAYT5yQ8XRg8BhP2UEa
 sHZR0WfDwl3ZUytHlX5gIrA3Aj9NwEijjW6JmP4EH9ctoJnfZkmaHazBpYMlbQ+lj19qvIHXg
 ==

Subject: Concern regarding hardware support erosion and x86-64 feature=20
levels
Hi Linus,

You once established a simple yet powerful principle: "We do not break=20
userspace." For decades, that promise was the foundation allowing people=
=20
worldwide, from students using secondhand laptops to non-profits running=
=20
older office machines, to trust that Linux would not artificially render=
=20
their hardware unusable.

Today, many long-time Linux users are deeply concerned about a quiet=20
erosion of the very hardware foundation that made Linux great. While you=
=20
rightly rejected x86-64-v2 and v3 in the kernel as a broken concept,=20
corporations and distributions are pushing to enforce these exact=20
barriers higher up the stack. Perfectly functional machines like Core 2=20
systems or older AMD processors are being pushed out of support just to=20
squeeze out single-digit percentage gains for data centers.

At the same time, there is a troubling double standard regarding older=20
hardware. Full-fledged 32-bit machines like a Pentium 4 or Athlon XP=20
with 4 GB of RAM are being sidelined, while vast resources are poured=20
into keeping far weaker 1 GB single-board computers alive. Whether a=20
computer is still fast enough for a given task should be decided by the=20
user sitting in front of the screen, not by a package maintainer out of=20
convenience.

Increasingly, major tech corporations are dictating the direction of the=
=20
ecosystem, leaving volunteer contributors and everyday users behind.=20
Open source does not belong to cloud giants. It belongs to everyone.

Nobody in the open-source world carries a stronger voice, greater reach,=
=20
or higher authority than you. A clear public statement from you,=20
reminding the ecosystem that Linux is not a disposable platform modeled=20
after commercial tech giants, but a reliable tool for any working=20
hardware, would be the grounding signal this community urgently needs.

Please consider using your voice before this creeping shift becomes a=20
permanent breach of trust.
Best regards,

Dr. Thomas Markus Riessinger


