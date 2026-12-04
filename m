Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.189.82
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380131;
	b=fhp4TUjWW48KjFy2bQUml5XftuXSmxlP6U7vTou4xeXcQNgoEX8JPE4TQiLC6/Pb6wi+
	 1z6p8cGjprba/C0FSh2kklVjeG0W6B0dQFpQcVPqMBW9/FF88s2rgyxwpMoJ0L5RDpk0k
	 l8q6sYnrcOIPrO613SUlMoOA+sYnxGDlzbeprwjHT6pd4au8QFqZJ6/F87RnZq4BzhUUL
	 V9qftK+CE4NsFVL/OA7V9VV5XFgUgtQuiUNRtIsGnVwHdRPJfANrcUaDxybd3oVRjqdgD
	 zGYUGJ8Rs4OopwZNChEayG2s388mOb6TFZNnS/Tskoe82v6KDZjLu9Lu5LrW+YxNdfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380131;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=dH3I9dObFBtTM6ZW7O6GAoJJ/nj2xIzah5fVyUsGnXQ=;
	b=u8ussshG7Cz2me7fEWQ8jwMjA4Wgyx3YJz8ZunW9MpWO94gEKsrJ2P8oCXSc6swh/zxS
	 OjOJeuCGgqi9xOCOEyOC1SIBq6nvmux6iNuyafAXAock+nVjMK4C2MD8g/S9rKSkit3fG
	 oXNqy3sfEF5yG749hY5G7cmXsIAj8RuR8pMuTuPYP71lMN8S9bjP8iK+945a+jlQMReSj
	 ItVMgO69x2ffqTFEAYmsWhlJ/KSkZ7gQwhzKSQ4FELTUYMMCEXvjdYzT1s7pY8srdWkq9
	 4vwYAfy8abFeuPiLBpF2CXVzMCvBA7mgfOP2df/BFGYOZwxk3DL3k9uLw3duBTtZOUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=a0bvQcjA;
	arc=none smtp.remote-ip=66.163.189.82
Received: from sonic306-20.consmr.mail.ne1.yahoo.com (sonic306-20.consmr.mail.ne1.yahoo.com [66.163.189.82])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D70E6606A32F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:28:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D70E6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=a0bvQcjA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796380130; bh=dH3I9dObFBtTM6ZW7O6GAoJJ/nj2xIzah5fVyUsGnXQ=; h=Date:Subject:From:To:References:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type; b=a0bvQcjAxCUc72VBgpBmjDpoUsuCIkRES84FWfIoz841XeNpTC2hntMnNVqTCI9ugFGEpuOrOGI7l0GpZ+66tcJydZO7gYn/mvdV9vEPVnTo6FKTrrA/CoxIKYvswseR6PTaR0KR7SDMd+tBAd54cskiD1IlgTvncOtMYVdYx3s/J/LthoFbWbWY2ZY576DxrDurqFPzyMNuN1go1mp8kRS4GbEdVGTHXL9+LZq4zzF2JpC5krFQ6C79MyQWP89c5nYIU8C41zWhFPV8LaecmiqKTyNkFi9G7w/QoP/0XAXtMiUKkE7oRjKQw9CkyMeop0H1R8CucXJ7tGxpgfo3mg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796380130; bh=ujWnI0fznjQFH2cFbC4fA6kRGrTiwz2/ptEiTXUcbAX=; h=X-Sonic-MF:Date:Subject:From:To:From:Subject; b=tcSxwtppTsxSFmAjLQufPdqoND1xMlzc5qblEqj6xKsVMITr+D7L66/gX8abmt86+V2XJojLJYqSZbO+hwbGNa8b3HzddHX6ER3FYMSq/e8fEtNO0OmjK+PR+70QiwlUttU0ZKK6BYZBAtmhBIXHb2B7y1ktPfmsE1bCkvY704h/Wir5xAguwmRraOsI4oSvCxwlcnFzb6XkLdMIn3JvYA0alrzvt+LYz9WvGUr2Kmondufk38C8gw1TAJDb2sSXp8kvBeAIMHlPGv+yl8JEws9kC+0kVHSi+ltjvghtEFtTL+rErfj/WFp/zFEKOVkT6LdykDl6uNUfySkNZlZnUA==
X-YMail-OSG: 1U1ybJwVM1k6N0AwORe46dZumk0wGgzTn7Qk43fOeqf8tBZ8.3RfYPe4KK3ejUp
 dC2ilp_5tPd.fSh.VH.dh56NN_XOpN2RfTWN7zr8ibMG8K0TTcVqW4zPhjbcoXHNqZZsrhKpOjaG
 TlPRIlFwfUgMedxmS1ovgldsiBgGYpGbfF86za1YKakaackykYVuFWleMML1hvvZwJYpW6Mo1Vpc
 jfZc_Skf2moSp3e8BTBoKWPojZxvT0snN6HUMTDBVNsXr8B.4PBpFEzDKq1dOAftvtVk0Ykni2Ea
 tyRkPTC53FidUJB.Hl1PfNfo8JuE3gh2bxGdjrm3w8gpox2fhZV0b2L4lnNeUtvHATfy_DZLq.tm
 GZd6Q.hlQHgXp2MIQKgEPwFk64ZDLso9FhTDDekCcmVh9ryx3z1xGW7UfbsGtnUGXpSP1_5u70mX
 bqSCr6.DRT33cJ6CrfP7MEb7Si3HgNJ5N52iiL44Dqs5WTFg.FaRoSFQcXNnf4GHS.Yn7qwK3uD.
 atSs.BIbtuciVgUuZLyAiPky.A0ZyUZjRk_4288R2ECnzTz5R6YRJ5uj.Ud1ZSMv.dzO56zxWzJG
 lGwAe6xC2BIzP4QiOX8DhTx69B1dLwpgycGvvfx0B86QolNexyp9AHRlgwtmXmwvC1SNkwCbOZLe
 hbjoQyybJ6nzzuD0KWe5zoNnOixFEgQh.w_q4gjf1qqc2Et5rbgo5He31yOLED80IIQKYpC7HVNg
 5321jeeql1EDCVPgWtKBAAKsNJHsz8ORiMfnCoXz_zKOB6jSz3VAulIMayQyaKILkzaqLd95TOSD
 SFJJgmgcNow1tr.azBHVfFMY3LApnFLmddwwFdEaCnoxOcAARMJTwFOCYKEngph7CV2w6JjbpGGQ
 uxIfwYNml2hDWlLeMTjOiPU4vltIfoGACda5fqjCg4UO4AbT91tDx4y.Qh97w7.odUpCqLFfPkGJ
 MxaK9WNdm3mCsrf2M4H4Cy6I961P_QhEHalmWiBTgkfFETfKKj4HRnltwC2ageIQQ6UAWMY1bUlQ
 hd.ZH_JXk1EkjKpXLkORXXBAFfFsp1LkWrvWkGDUBnw8ps8.uxCb5q1CxLJKQjFCIdb6TnmWdXx7
 WM2tofnfaXZpBQ_vlODJmqJop3MzMtIAvwBM_xj1aRRkcxYAzZR4VIiRKGidWXk9m6DfHRDPUMGW
 wKfSQOEsYnqCqRFj40j__siEg.wIqOvJZbCLftPREIwT6FY9R6jKtfdqAMms_QtJYCTQf9QxjHNI
 bKJsFPYpabgF4i2evQnTbroq5L2W5zvndaQddcQTtct6kdqBNOO1ceMy5Fo69_Mx6D_eDJWhQ.kl
 Z04IzxTVaUeJDCNQPRUHlOD2.1Aoa.spuGr4Ql7luHu1EL0aRCcYUkZDGeM1hEzQvh5uOj54Z76I
 RvnQUmO_cfzd3w2IfqehRIs7oQ_uC5DgvjvtIsxbhYdRpZgppYdTBooC141dkqpOdmkUspG3VxsW
 A_RWksvWnFGlXPo.94uX6iIhIQ32HIpb1izoCfH7MKcIM2lQ.EBpjRw6jpuHSzeUuB5MFUaFpOCN
 Br5yUdZ.yp3f5Fzrlwm.KRHSsMvHRJIi0fzXVDdwmoI5YYYRFzAMnuqTSKN5qv1LpNxFxtCs8E6k
 eRxTShLbgFOur7ZW_.6Pp9YC7yFncJDAfbCpWLvLECpXVqsK5QmaViDLRxM3zSG_u1XQYv9kcWWj
 WOQFZWCPGkS.Eu.3JYjXoLFdzPVUMDnzhSX1GVnTZ8.qLSuxSCzEvW.X3ccwGxxnisP7tLcjh_Zk
 w8g.3lzvPmjA0j0mSskIb6Ud2u_AYmPRCNXwFJXaZMO_wC3e6r7DBZ1q6dydcZLY6e5z6XJBzZnA
 uZ4NFHzHeAvsDSETc2AJXExS9_iKjduW.3hdvuD.6KH.zZms6q9e..sfImhjU1NOwN59l6qaxAqg
 GsoMB6q8.MkfwoJ3obn6ebvrqxwJqfugtC1GKqmMXDKiIEjyo8eWzVk4PwGAPLaVVbPOpBjH3YBr
 2uC4m8N4g5ZDKdhSFE43yx9y1MtWPvahv8nIl5XAEjQvqz6SL2OY3iQdrGqg9POC2gt5VW04iVo4
 ex.l4TSMG4UFZXQbCEoD6Se2ZPpn0P4FCkgdEsV_.qL50n50r3lGVXX9e1AInPkFb75rhDDtDHR8
 wLKEKXCh4t9MFS0fBhsE_Beb6wDI.DS.cWpw2eQsD8HqjvDU_RR60xluE_nbR_JtB9uTQTCTcSzw
 HZdFayKlahly2bCilddrJ63hcxIXCk990.3vH8nDsDNtSByhxsNR43q9ns4SSFUoGuEjtFz7LiiL
 061Hr9N3b4Q--
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: ce7519e0-4cee-4168-91ce-471ca18adbd0
Received: from sonic.gate.mail.ne1.yahoo.com by sonic306.consmr.mail.ne1.yahoo.com with HTTP; Fri, 4 Dec 2026 10:28:50 +0000
Received: by hermes--production-bf1-8768df57c-8l4gh (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID e1e697750856bf933d2e68d25aa8cad5;
          Fri, 04 Dec 2026 10:28:46 +0000 (UTC)
Message-ID: <56eb65ca-56f5-431e-ae72-ccfe1cd4b6f3@yahoo.com>
Date: Fri, 4 Dec 2026 11:28:42 +0100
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
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <59c7992d-1c83-4bf1-a2f4-c853d4777190.ref@yahoo.com>
 <59c7992d-1c83-4bf1-a2f4-c853d4777190@yahoo.com>
Content-Language: pl
In-Reply-To: <59c7992d-1c83-4bf1-a2f4-c853d4777190@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27159 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

On 12/3/2026 3:09 AM, Mieczyslaw Nalewaj wrote:
> This series adds support for the RTL8367S-VB (chip ID 0x6642) to the
> rtl8365mb driver. The chip belongs to a new "family D" that differs from
> the existing family C in its VLAN and L2 table layouts, speed/RGMII
> configuration, SerDes (SDS13) and untagged PCP handling.

Regarding the automated (Sashiko) review of v19:

14 of the 15 patches were reported without regressions. All earlier Sashiko
findings were addressed in v19, as listed in the changelog.

The only remaining finding (Medium, reported against 10/15 and 15/15) asks
whether the EXT0 field (bits 3:0) of DIGITAL_INTERFACE_SELECT (0x1305) should
be programmed explicitly for the SerDes on port 6 on family D, since neither
pcs_config() nor an init jam table writes it.

No change is needed. I checked the vendor RTL8367D port API: in
dal_rtl8367d_port_extMode_set() the SerDes path for MAC6 does not touch
DIGITAL_INTERFACE_SELECT at all. It sets MAC6_SEL_SDS0, loads the SGMII/HSGMII
tuning table through the SDS indirect window, sets the FIBER_CFG_2 RX disable
field, and programs PA12PC_EN, PA33PC_EN and the mode field in SDS_MISC. The
EXT0 field (SELECT_GMII_0) is defined in the vendor register header but is not
used anywhere in the vendor code; every write to 0x1305 there is to
SELECT_GMII_1 (EXT1, RGMII on port 7). So on this family the SerDes mode is
selected by SDS_MISC alone, and the driver matches the vendor sequence by not
writing EXT0. This is also consistent with the hardware tests, where the link
came up on all tested boards.

The "was not verified" wording in the 10/15 comment and in this cover letter
predates this check and can be read as superseded by the above.
 
