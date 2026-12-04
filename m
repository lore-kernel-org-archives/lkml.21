Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.184.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796421837;
	b=Uw4LCP2+rUVRBfH/53qgBWpg1P5yz4WVwNhPE1y5fX2btSIRCs+kylPV4OG1L/ch1AIJ
	 LZDegkGLHJqAnhVaW4Q5VfCU8oAPF4RJpy/zUhuI+o9eyvecl8qwDJ18McgRaxeaHkIEP
	 pVKP4XV6LpBDjFjtcb23Rrbvt6Iq7FRT9BlZXIpzBnJtegplOUbmZLBt0B5PHNXh3ZN/X
	 HsUvibqe6ft7alOdrTbsjI4aoqGX4B60CaTwNQP4bW9qYkGFKoNHfbmHkNHd+gNtMVMaN
	 NZx/CdRZypkK4NNKnWbh+q5pEdt8XOiQOEuetATrCiXm3ExHwjHrt7PqX/fulysRkhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421837;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=HO43C3iEXRa6J85xNlHDELJDyLp/RMlGT8/nfr+lOp0=;
	b=sNU6fEt8dQ3Tqok718moC47ulmXAb7EynOsslxenNupDVLqceJtxSl0v3OPFuRXZSJT7
	 c4eBEyJ2tHf87fl92rasZvmu3gJOvmAR5KVtVzAsTdooPlwAz7f6yYU4F7FJQZ4D5oMns
	 tb8N9wmWhTnVQRNshNoEHX0nXIJGbsPvXeVdSF+beb/bxr0RUUL36Q1uVonyGh5WNbXo5
	 +u/V/OAXw3tsTkqRjurkwcxzNS8xke+aeYzfw5N6opxtBOnL8icWa3woXkx9Io1X09p9d
	 71dZRhnr22bH39VKhQxQKBZ3M/nkRcMTycVJtCLbJZZIKqFugXMPVGK9IZVRO+9zVVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=iyNMSR9e;
	arc=none smtp.remote-ip=66.163.184.147
Received: from sonic309-21.consmr.mail.ne1.yahoo.com (sonic309-21.consmr.mail.ne1.yahoo.com [66.163.184.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F6D8606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 22:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F6D8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=iyNMSR9e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796421835; bh=HO43C3iEXRa6J85xNlHDELJDyLp/RMlGT8/nfr+lOp0=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=iyNMSR9e6qK9Q4icAqGvc+37Uzl/0cN6DznyO4J46OsrhdYKWka7j6ymj1hI3RSKh/fwcK2PAcy
 gN6SYSbPkpRZLGS10uWCQlcPqKYpo2/PEnxr5fPoKrJ3Fb/oMDWrz/QP5k11XFi3dFHgWkV5RWuiG
 6KI4oUl1ryS3GfQdtciTGbcH1LMCQuKV412Nzf1JDMT1aLIvVuyrEdbXlWDkM/0Cs5hdzY6AfyfPH
 S6xFObPaBGYD0MlYcQ8lHB2KyuAEJt99aS2QYBsa/wJoxEiiYSTM8iQTjWJZAKdbIxw/LNVQPhg4D
 AABrT33XgzFUH7R574sICgPuXkPedvm6iyUQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796421835; bh=biPeKG+3AQmqavUnnpAetXeUIaJ5fIxzG9sfyv00+nR=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=ui7yozdtZY6JZy0q+CI8sGnruc7
 5fwJkCFw+K+RON+3BmM2ZL8mfO475AOKNtKRkwEWM9avWCzzu2KF9JdztjOwGNyQt7/uo82Cvvbm7
 e+rSeYxGubI3UkkRRBeOsW6oDinRHFFpYwiGdZLvKvo75tJLawUTu66bjfNxoB4qowLB8Z+g6EORF
 txufBThiUvMxKXszpBUF1IlGOPVdeuh37OB68fKix2izwuBmFD8oJH6+coeQAkBxNphG9hb8U4Yg+
 vjxZmlylhcTywJn6LKhncx4D/WRYP5wntiwWeWfrgnY/jt6aENr4SuXqPJmnF/5or+n0KaMLhnDjf
 f2ghEBQ==
X-YMail-OSG: 0J7Eg0UVM1mfRmmJikz5mqMl_ZEl3xvkZA8ExPlvpeAC2a0DTKy2EbHj4X68rI8
 0mbBrRSMpmPLp2ZmhjKVjH.k.jWYMSvW6IhSNBirL0ybLV8bBVLLxyb5fgNA5kWpjkEvdjYAmabV
 lqgYUUwMw8Zf2UlfXD1PYjilFjJzHzZYylIZdqE62lIyR1zNeXaTp9VSFrc46BGi1lz0JefHwCFy
 CtauJv76B_RsSo1rlZ6Sc0fd2mh8_GBOXrok2431PZaihR39SIeEg9oPOqxnP.IXPo604UiX0g9T
 Wr03s9Uw7u19mGMz0Dnvjef8KT9QRHyTBMhRw3eAB4uVPk5Y8FVsliMmtLUfh9zk1WTQgKp1fOq6
 JVJQ.K_c3b5MV4jJBAHIhLpBNVURmmWLFXxiDLflxLpkkUbDQ1iIN1Q2ki3wc30jEXlHiDqTemAa
 KKNb84BYt7eLJ7dHPqeXnjyF_OWD7D2BxjxoivYlgxKc2UUOCpyx8Rxz3Pj2w3nIss5tjsLY3BuU
 ji72ywstuO_VoPb.MvLNWr1HJGBUQ4Dx8dxPRUqGDVtf8PLMqq4xVMF9ZmcPvKkJfuLikKFGYkMs
 eW4vwFuiHGI0WHfmoeyBO_VckOPO8v3W9AVBWSWom2HeZX4ciV6ZrkUF8y85dbR70k0ytUO4I.IK
 OPIbSvF88waMdcgxD.AYEoS.C9nquRuHMEAbece9VDF1qBgj4133GyAI0iJO7ojCKcg73kAwQAtD
 ZSbwZVhS8.Fu.e5pPh4cz_V60_UEvK1XI1GNAwaUOZUND.RaEacd0IWAnYPkGoD6xokOMzFaXSZ_
 RMXEHbt0j6LJBsn_9Iy.W9NxlEiQYOaIaviNj_0ps5PdsbhGLVXIuS7rn8t8e3bZ.6LTxMfU36Kf
 01Rl6b_ezg9rWD_H1malmRZirBKpCbafO5byjRYKQWqUwjWz1feeknszFz7G9OZ41l2cBCnNrp0L
 xLOu455RA8icd81ZRoNc1p3FHIK7hxbxmIPzzMi7K867HHYFP6bzysBRuHt6QLcZ.eZa_9E0.jeW
 UTBEpzMLoSIcshjVNNYi81ZAiKos81NTEkDXgZS1FoGOw97OmCKl06HM9J3ZNg6tUOSzCI6q1Ycy
 qrB2kfCMdV3nK8IDLhygxwqdW_m_T7.U6AcEvhPE.PmyyydE0vzg7canvVJKitBGl4_WiFBZStZ9
 kwdq1dIMadpYJqzbjVOBOxSfUp_FAcFvjk7Vuly63fdg4G1GC2BjoZKHDSeaqEh2u8TSrXFbLt0p
 Y.Bil.PgA0ZbEmBQeFS5DcrAADxBIA8TBbQ_8zxKkDknXDQSmXiAI7mWTaT6uGe0H7Ww8k14ArjK
 JdQUKfm.Aq1Lig5ugid9Xj1r6On1U2ec1reGr.tUcXKgIsIqIKOXJ3Qkfm4m.ObtSH3auLv9X85a
 bMW58fNTJWrB3vCMnJmXiuH_30SNj4IcajdowMyoSXn0NSo4VJfxFvOUNaYhHlJ3thzPYNxz.Cwu
 .6r9YhE759dlddJKtuJcShdH.NHVjIHte2i0dDXqD7ebQvwfNatr1ko_LspIHStl951rCmJ9H9B0
 KlgzsSXGwrsqxk.dPWVKRSBMx_aw1VQzFQZ.REAa06IKOopbm6o3LWj3FvxwV4grbMSc_R.nZkjy
 3KjoxNrZUyYHwizw15Pj5.LWZFgbVg7SxHctku6B5yHNgas7ByYP95KkPEZ9oQS1wZfLUxsRunx0
 BoRunN5S9Yil6THBQLQiATnPgeGXqaoTA0PsDcf3aYpPk_ybLqEhs9NMys.pQgCWCgqNWEmA0hrB
 C5vaD2WLWxFn9zlWqiPHbnICzH7cjLOVnnnY2MCtbVYi4O2YuukCMJ_8mdrv36Lf9BNvtTj2FDjI
 vVUYaSLbYjSeMQWmClj2d0NTxi18xsjOVY0lCMaKMAHr1LdS1.Z.lVAp88lNK5_5d8L3KqlszORR
 gq.ONflybkKMIfNlwtJ1BeEFqM3myI4MOESa2vAuCdL85dwePxfRxTpMW9Ygc_2m3eJDwVylQSM8
 Y.3KI_UyJ5EwNyHUicAvaR75Y4q9NkQhJdVNF3yJFiPxCM7BZwEh3sVusQ9_cGJL1axwQkj6Mcy8
 ANQY7blZ0g0Ek4j6Er1.Qs__z25o6BPqAJ9B5VKVRk3dXtronDQ8VCzQHsECUNwgqlMuYmKwz5L5
 x_sT_EvSoZjCLzG8eUxhIcFgX6oYYR6yC6lU0uU3kuYIQ7evTZPe2tlgyDcAmzsX1mHwrpraTRUe
 stXRc2dWxHgMFzaWLuNhzz8O74nO.HR5okiC1SStQIiOuceW8rfE96BH1AwGV8sXQwaO_85pynHp
 _VwlIaFlRHQfir1.PVns02jj.c7hsASL3B8YjYg--
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: f6119fd6-9029-442e-a57c-281245ccf576
Received: from sonic.gate.mail.ne1.yahoo.com by sonic309.consmr.mail.ne1.yahoo.com with HTTP; Fri, 4 Dec 2026 22:03:55 +0000
Received: by hermes--production-ir2-7c4859dc89-v5pln (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID d52994bbb30b91ab2b228e216a35d7c6;
          Fri, 04 Dec 2026 22:03:50 +0000 (UTC)
Message-ID: <5335c564-4a58-4e9f-94e4-c564558d9524@yahoo.com>
Date: Fri, 4 Dec 2026 23:03:47 +0100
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
Subject: [PATCH net-next v20 01/15] dt-bindings: net: dsa: realtek: add
 RTL8367S-VB
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <9efcb80a-517c-4413-8261-4f9380e0eb83@yahoo.com>
Content-Language: pl
In-Reply-To: <9efcb80a-517c-4413-8261-4f9380e0eb83@yahoo.com>
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27159 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

The RTL8367S-VB (chip ID 0x6642) is supported by the rtl8365mb driver
with the changes that follow in this series. It is identified by its
chip ID register, so it does not need a compatible string of its own.
List it under realtek,rtl8365mb.

Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
Reviewed-by: Luiz Angelo Daros de Luca <luizluca@gmail.com>
---
 Documentation/devicetree/bindings/net/dsa/realtek.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/net/dsa/realtek.yaml b/Documentation/devicetree/bindings/net/dsa/realtek.yaml
index 473facd..ca775f6 100644
--- a/Documentation/devicetree/bindings/net/dsa/realtek.yaml
+++ b/Documentation/devicetree/bindings/net/dsa/realtek.yaml
@@ -43,7 +43,7 @@ properties:
       realtek,rtl8365mb:
         Use with models RTL8363NB, RTL8363NB-VB, RTL8363SC, RTL8363SC-VB,
         RTL8364NB, RTL8364NB-VB, RTL8365MB, RTL8366SC, RTL8367RB-VB, RTL8367S,
-        RTL8367SB, RTL8370MB, RTL8310SR
+        RTL8367S-VB, RTL8367SB, RTL8370MB, RTL8310SR
       realtek,rtl8366rb:
         Use with models RTL8366RB, RTL8366S
 
--
2.53.0

