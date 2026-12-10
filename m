Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.68.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931540;
	b=tkGCClx2zV5d8lPd+jUjfGdg9YA1k7Oa0kcfYYP6tb+3aXrFyjrOw1+X8OaUuaEXOMZ+
	 t48GzJ9c1GGaxr7Qu7YohjuQGSuq0rvhgCQsudVDnX5FbbL59J7CdAD/kduoZxxVjayoU
	 0PpTIVhiZbqk9H3IPxzPRl1u0q9zi45+xjDraUntxMmdX4a1JGoolNymht6vbhFo7M0YL
	 k4o1EjrYdiMCKDDt9dqc7v3BsgMAO2Rte8ZIbsEtgI4YzXHF7O6COUgToc+yCqUOdRc4I
	 co+fZYUqPcMH7spStZmrlxrTLtB8pg4L66dTGKLi2f1D0LeM8KIKp6GdI/ttUjVgzwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931540;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:Content-Type:
	 Content-Transfer-Encoding:Mime-Version:Subject:From:In-Reply-To:Cc:
	 Date:Message-Id:References:To:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Authority-Info-Out:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-JNJ;
	bh=b/jMxX18tyH9JR74aGF5q/QtBDassvegRRGPRqIIBJQ=;
	b=17Ib1zq1YiJ6KZchORcj6oT6Wf3N1p6Yz6C4/9s+htLt45nE9+5NhmP06fGpdcHNc6m3
	 yuwXgANBFiJAfox9qBlAq9SuMsAyB54ZipXo0jgi3x3AUJJNo9v71f4EwIVBDMha7szB2
	 hrvaLmOfNbJ02DdRPb4LWxXLES9Bc4h/PqefsKPrKU/qxxj4pI03myRo1RaUr66zZovq7
	 jX+3WQwZGZZsExzu8X9g1l1sDwMPPyFrgk7LdCZEr5V2icFBuRXXyz70mBeTecogorc32
	 EAy8SReuxbJFdRLkHxDJa74MQ4eBXpe+fWABvzCSfMPGlYBjhMsuR36FjWdgLWKgbbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=damex.org;
	spf=pass smtp.mailfrom=damex.org;
	dkim=pass header.d=damex.org header.i=@damex.org header.a=rsa-sha256 header.s=sig1 header.b=MjaVI541;
	arc=none smtp.remote-ip=57.103.68.157
Received: from outbound.mr.icloud.com (mr-2002d-snip4-4.eps.apple.com [57.103.68.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B77606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08B77606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=damex.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=damex.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=damex.org header.i=@damex.org header.a=rsa-sha256 header.s=sig1 header.b=MjaVI541
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-2a-60-percent-6 (Postfix) with ESMTPS id 3425418011CB;
	Thu, 10 Dec 2026 19:38:58 +0000 (UTC)
X-ICL-RepId: 01a26177-4cea-774b-9c61-2dbb81ef57cb
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=damex.org; s=sig1; t=1796931539; x=1828467539; bh=b/jMxX18tyH9JR74aGF5q/QtBDassvegRRGPRqIIBJQ=; h=Content-Type:Mime-Version:Subject:From:Date:Message-Id:To:x-icloud-hme; b=MjaVI5418qsx1XD4lZBOAoIWPLQvztiJKY9v0v+wlLupOSPW5N/K3rN+OK+NfynpQaKCXpDNc7YZHkw25YBGT06Gcc51YBozT5H+OGXAvx/lSvZc/JHcTMy6Ok8A32M1KdzUTMdqip/ukxqPXe/XHr62tZ0b7Q7lPXop/s5spnmZF4CovqBVR+dmTQVYJJ6FiZXTPsmdRSU2fQvcdx8hGcVvGbs1uMJERd/Mh7rz/qdL3JsOdxKIntBL46C0YMfruBDTTPqOy8AvQFJ9efMivwPukPcvD+yIMTsb4Sl/mqFeXm0UPy/4eIetJYg/CDNPuwyGEa19aHSW47tZaXksKw==
mail-alias-created-date: 1762459955661
Received: from smtpclient.apple (unknown [17.156.200.36])
	by p00-icloudmta-asmtp-us-west-2a-60-percent-6 (Postfix) with ESMTPSA id 9EFCF1801BD6;
	Thu, 10 Dec 2026 19:38:57 +0000 (UTC)
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH net-next v2 2/8] net: pse-pd: Add helpers to convert between mW and uA
From: Roman Kuzmitskii <roman@damex.org>
In-Reply-To: <c13bed0e-4684-4401-a292-f710de933804@bootlin.com>
Cc: netdev-bot+sashiko@kernel.org, o.rempel@pengutronix.de,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, maxime.chevallier@bootlin.com,
 thomas.petazzoni@bootlin.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, Phil.Edworthy@addsecure.com,
 devicetree@vger.kernel.org
Date: Fri, 11 Dec 2026 02:38:44 +0700
Message-Id: <89BDB1B7-5D9D-4948-9B09-E6EEC7370A35@damex.org>
References: <c13bed0e-4684-4401-a292-f710de933804@bootlin.com>
To: Kory Maincent <kory.maincent@bootlin.com>
X-Mailer: iPhone Mail (24B156)
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3OCBTYWx0ZWRfXxfp9glCRfy8b
 Ar7iVUm5LFCQCpaosEZwZCo8wMsLRMIjr7Eqkju8vEapnUhKMt4Zrrzbbr5g1VAnXCtUmX2HHaj
 JgOZr43QR7Q1B5Z8ah7/exmkeAigM+4=
X-Authority-Info-Out: v=2.4 cv=R6KWitRX c=1 sm=1 tr=0 ts=6b1affd2
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=AZoGnDOZhPiq548KR6q9:22 a=S9oidJ0X30WSrBQ5NySO:22
 a=P-IC7800AAAA:8 a=VwQbUJbxAAAA:8 a=8cOWpgTQq1IKlTZRfOkA:9 a=QEXdDO2ut3YA:10
 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-ORIG-GUID: kOYJaNqFKYXohAd-z0Gsg5a_5yTh0nkl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3OCBTYWx0ZWRfX++vVJegHgM69
 ZV+PN1QaANmyq7h7/6FbGLI/N+VjChg9g7ecpzn0QWOWvO3HRpiphywAuFlgLyGtv/dtVoL+RvZ
 4xSPgAqYXchUWOUgjp6s/dQh1tGLIizsLX35BRkvrix4IlXAA+XXh1C+1MI2T39PnxCpChn4rNw
 yYbfB1GAmsB7YdfWEyRX9iPaDLx9Tet+eulfvvWNgekP/o7x/pHUtbzvpDNJykBp8IKFShzDaYy
 eu3dcjyodBXqyNUXwR9puPigjMVAnp/neDahismQriFgcMhASpDp9vs/7ZwH7AaWUbQXHJQ49XD
 T1/9g+SozU68+1Vwdc+IKKRh1lxeF+31WxvogABoWmc06BcCBUpM2+uyP3Ysng=
X-Proofpoint-GUID: kOYJaNqFKYXohAd-z0Gsg5a_5yTh0nkl
X-JNJ: AAAAAAABPrpwL6lRX4BURUBf//8YNORP4qmCW1TKymQv+q6mZyvsfoxrhFrXPTQGy+kuBt
 WsPPWucMr3zLetfw6LbraGVvfK7V+W5f/x5+5rTOCRRIgHrCFQLt6Ck5i+i5P9wXeqKdCB
 7trShomSt7bAkx+JIIF3/0uFaCVsjSSh4Xx7+HG9kPxqzlY/+rFBcSi1qA0q7B7DGGyIr5
 THyO90Q/GDa6x/cB+OuRKyV89NkioZ+0SvU0A0/A0zSIKRR8rZ2D0LWTzrfgAe7hkLpJHJ
 f8OmZQLDthkqeKjAqfyn5iI8IernuPSqYcVHcKIC5SmAtTUeO2dv656KfrHfYWWDhLWHWo
 puH+1MgCTtDo3evmyC8YlTAjVKTOV2ei2gsdwe5E93CdcJJEjYFrQL27Cb/LM1ExvlG1gI
 eCXjOls02zOgdqs3xo9c43qCb7OYvVOErfMG/ny83E5Y6BzCNuD4jQCHCNavVbW+wtnIqA
 hy1nCO8ECETHmjtKoBmu63c4AwBhbZMgHfQN5I4fpvyU/X9qDG431CGFCQZO+XwppV74I8
 zrA0BfIxVK+MM5qLVYLHm/7s+KKt3JldS1+fmZJDKMWeG/GCuyPetboArhAkA27vl9QykD
 rDWLsa1b2zXvqf3htjkbYprM4CADYcoFmf1YSPMzPun8o2zOnMpHwlgJYCSoePRbj+G2Dm
 pAy6tzO7berFiQpSE/R7qjEALLA2fJqOV205fmolwWSjb1BKEN+1/RD3fLCPYyr/pbipf5
 MbuYLck8QwM7Kb8A5wWY23TM8g8INDKZ5GkOqbHN3AomhbeHlXUvk2svuxOcCEvj+6X8bq
 H0j2D+gU3fzIPUnLhzrqotRM/O2SNgu9DuqCMnkwrz5HTF/UXPNUhVKggYb+bHeRFF01E/
 tZhIT/Ge8oGAH3DFne8q5/qjmj4RL3bcEnnkcdVo8o76e4gA6aubNzuLxVMNfTzkrvYWwJ
 0UsIg59OjsCtsIT4Kved9NmqChcteOATeMbqPTEzhsHBOlOUAXDr69cyzrr1NvGMFhVfAc
 fs/i7kjal4nWnXvB25kE4l4/m1X38ZTtkhPHcDk27dITehQn73VSLxAwqDWqg6Zr8qA5lK
 9QHB6yjlz77kdE3t0cfIS3rAadNuYHLGGQsjyDHwu6YU4u+29iJlrgYCDjIXc9ird6A32b
 AdWq7aw8t4PaONX5taklmLK6WSaML1skm31bl2JLsRXTOYoAOrVLfihmiPafDun3GOSgyy
 peD26WdkxA9McKOoI61E+uvKkFJ3Bh0SH/2duA79OZ4nlqEh01XJBj9gTRNQxd5c5W0pIj
 jzXnqiBVK/aDCL4fI6qFutz7XriKYYU0GHVnQ+qzQxjmo12huTidbjS/r/vuPEpSvdPKSI
 k/BKm2I652P5cC4KpN3Zmg+LIF8Co0wzw8gba1qPXUbsxvAmwlgVHq2RXeKsaBT3OCUzs+
 XuYQpA+hmnk2KYaZGHTER0/1gDpfjnpt6rgl+wtgce2u5vgxnCvBxqmcoENVjBWwtslrH6
 w0iinBlBigFYtYZ2LDmzrg==

Lets ignore passive poe

Many devices easily handle +/-20% ir similar spikes. I have devices that han=
dle between 40v and 57v easily.

Those are rate for 48v on box. 802.3af seem to want 44-57v

> On Dec 11, 2026, at 00:12, Kory Maincent <kory.maincent@bootlin.com> wrote=
:
> =EF=BB=BF
>=20
>> On 12/10/26 18:03, Roman Kuzmitskii wrote:
>> Hi,
>> Many devices can function at 44v or lower
>> There are also 24v devices
>=20
> Are you talking about passive PoE devices?
> On these devices there are no standard at all and no negotiation.
> Theses devices are not supported with the current PSE framework.
> Or are you talking about active PD devices with hardware design out of the=
 standard?
> If they are out of the standard how can the PSE controller detect them?
>=20
>>>> On Dec 10, 2026, at 21:14, Kory Maincent <kory.maincent@bootlin.com> wr=
ote:
>>> =EF=BB=BF
>>>> On 12/10/26 02:11, netdev-bot+sashiko@kernel.org wrote:
>>>> Thank you for your contribution! Sashiko AI review found more severe
>>>> issue(s) in other patches of this series. This mail is only an FYI, in c=
ase
>>>> you want to address the nit picks below when you respin.
>>>> Low priority / nit picks for your consideration:
>>>> - [Low] The commit message names helpers that are not in the patch.
>>>> - [Low] Baseline decision: false positive, resolved later in the series=
.
>>>> Pre-existing issues:
>>>> - [Medium] Baseline decision: false (pre-existing, speculative, not
>>>>   introduced by this patch).
>>>> --
>>>> net: pse-pd: Add helpers to convert between mW and uA
>>>> This commit adds two inline helpers to include/linux/pse-pd/pse.h:
>>>> pse_uA_to_mW() and pse_mW_to_uA(). The open-coded mW/uA conversions in
>>>> pse_pi_get_current_limit(), pse_pi_set_current_limit() and
>>>> pse_ethtool_set_pw_limit() now use these helpers.
>>>>> The conversion between power in mW and current in uA for a given
>>>>> voltage in uV is done several times in the PSE core and drivers.
>>>> [Severity: Low]
>>>> This isn't a bug, but this patch only converts pse_core.c.
>>>> The driver sites in si3474_pi_get_actual_pw() and
>>>> tps23881_pi_get_actual_pw() are converted by later patches in this
>>>> series:
>>>>   net: pse-pd: si3474: Use new mW/uA conversion helpers
>>>>   net: pse-pd: tps23881: Use new mW/uA conversion helpers
>>>> By the end of the series no open-coded conversion is left in
>>>> drivers/net/pse-pd/. Would it help to say in the commit message that th=
e
>>>> drivers are converted in follow-up patches?
>>>>> Add pse_to_mW() and pse_to_uA() helpers to avoid duplicating the
>>>>> conversion code.
>>>> [Severity: Low]
>>>> This isn't a bug, but the patch actually adds pse_uA_to_mW() and
>>>> pse_mW_to_uA(), not pse_to_mW() and pse_to_uA(). The commit message see=
ms
>>>> to still use the names from before the v2 "Rename helpers" change. Coul=
d
>>>> it be updated to match?
>>> Yes will fix it.
>>>>> -    tmp_64 =3D pw_limit;
>>>>> -    tmp_64 *=3D 1000000000ull;
>>>>> -    /* uA =3D mW * 1000000000 / uV */
>>>>> -    uA =3D DIV_ROUND_CLOSEST_ULL(tmp_64, uV);
>>>>> +    uA =3D pse_mW_to_uA(pw_limit, ret);
>>>> [Severity: Medium]
>>>> This is a pre-existing issue, and this patch didn't introduce it. Can t=
he
>>>> result of pse_mW_to_uA() overflow the int uA here?
>>>> pw_limit can be as large as MAX_PI_PW (99900 mW). The only voltages
>>>> rejected above are 0 and negative values. If the voltage is non-zero bu=
t
>>>> below about 46.5 mV, pw_limit * 1000000000 / uV doesn't fit in an int,
>>>> and the truncated value can be negative.
>>>> For example, tps23881_pi_get_voltage() reports voltage in steps of
>>>> TPS23881_UV_STEP (3662 uV), so raw readings from 1 to 12 fall in that
>>>> range.
>>> The voltage can't be lower than 44V according to the standard. If it's l=
ower than that it shouldn't be able to function properly.
>>> I will add a check on the voltage read by the pi_get_voltage ops in the c=
ore to prevent such overflow case. I thinks this a theoretical bug.
>>> Regards,
>>> --
>>> K=C3=B6ry Maincent, Bootlin
>>> Embedded Linux and kernel engineering
>>> https://bootlin.com
>=20
> --
> K=C3=B6ry Maincent, Bootlin
> Embedded Linux and kernel engineering
> https://bootlin.com
