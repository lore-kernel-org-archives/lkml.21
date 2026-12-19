Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.2.82.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797721799;
	b=SnWLfDKJ7Af7c/JbWFO9cGPjm0Vis/coLfEff4bD4ugRCutG3eDBJ4qMsvlqEYeGCDch
	 dDKxAxRYw20l6e7tw8QfdcLDyszOYm2FKSgmSgm29baCGp5tVuigPKVcWcD6xH/tPQuux
	 oJ+BG4eKVTTtcxGhoNYW4yjAJngNWlDxeW2RmIoK6YZ0p8AqAN2VATJ3kkUOsNDBWslpt
	 w88PbXUcjQKUFac+G5xfdIm2soKjL1i21wqlyRytjcLQhZb0GL8mI2IXGv08RefQ2hvuE
	 +fhT0gcHGzo+6jgqgodWG1UqqNKXzQYYUfabuVdbd9KpZaJsbs6bnJoXn7lJ6qe3y2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797721799;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ovov4jcsjctdr3ubNXaulyZTkxcA2bT2tFjoRGN+DFc=;
	b=geiGPsdKNEQ00q4gwwINXDaIvhvxSJOQKRyiqtmx6eL42KmvGCUMB+1itje7t7CdqsJw
	 6uBtmOiHIyneN37otATLKZ7/7PYKHfynLeOPvouJuLe1EPZ3lCUbkOdGEpQkbyOMVbk/j
	 seJeGcGdaakDQo8Y2Z+dqTe89SDHZiAuojfCaB3DB/KCLD67Qt17ikbPpg/U2bkl7Xd/R
	 1v0AtaSrJoGoFsNH/WdWNQ/GffiKqafjp7I+JjxCa7dfNc8ugW3M2rj5gb/hXWqmtgSX7
	 XfRwhy9SVbFncJwZ3d//WWtIKBXWeE2b/8171fkfAGPvbutxBLob4a/u0q5aHgEPWQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.pl;
	spf=pass smtp.mailfrom=yahoo.pl;
	dkim=pass header.d=yahoo.pl header.i=@yahoo.pl header.a=rsa-sha256 header.s=s2048 header.b=rvKa7n5r;
	arc=none smtp.remote-ip=34.2.82.16
Received: from sonic.asd.mail.yahoo.com (sonic-euwe1-0017.asd.mail.yahoo.com [34.2.82.16])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F09F2606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 23:09:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F09F2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yahoo.pl header.i=@yahoo.pl header.a=rsa-sha256 header.s=s2048 header.b=rvKa7n5r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.pl; s=s2048;
 t=1797721797; bh=Ovov4jcsjctdr3ubNXaulyZTkxcA2bT2tFjoRGN+DFc=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Subject:Reply-To:Content-Type;
 b=rvKa7n5rrItpUL/7JFs0dSHibGuDg16jilMcTlDY/f0pQcJCBbTuIK9tBKaUedPVmHd23p4XYL4
 0szh0Pv1s+4pfq0EdKambjK8+sy+N1e10XkU6tsvTwZUFqzI2/DWOjcDNZVu0ePJ+3ZLKnr3eh8pC
 INUaTYKFY++Az2gQ6SrYCVq4quQ82A9l+hp9zCMG0WEoL9RLQsb9Na0OlLF0XUcetfOSHOqYbMSa5
 tnlfkkuZZm3VK5SLndkJ8TLqDwhexJq5Kl3lCqDMjbCyUYRtXU2vo2T6X1i8k6/LEvIx9otFemVbR
 qwzqqPGIFYvwtPdJ5X0jfKSIqjzQEllEJOCg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797721797; bh=hdcwKtYYw/jDTf29Zclxn/hKVlvS8fkb2cgD33FHBsZ=;
 h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=CpSVf7Pj86I6a3us1s7OOfcGHVH
 hz0TZL4YrykUkPT2gurgRaFuSMN93rdvzxb4/KRr/wMNezNf1vekj7yI1Rcy4AmIvPig0YJCfPvKO
 voPMUGkuJI/CfXA5n0QReHv+MsmH6eK06h2MjyDdwFc6T+4sk8MAGbxNWJNmFkmgQkQPy8uMUUsZm
 ZegYsL1SUs5JA/Dq1smIQEwU7sKBkjbqxO28RZVcKREIOnZmyrp+qR+PEIpo7GxoTxjxp1+z4UWpb
 BGB9BtZhZCJWoWzBON1UE0gsslssqezUdvR3wfu1gL6V/u+9ZnL3NuJ/V1OYNNPQEXn8zsJcRCmGK
 gKWpWlg==
X-YMail-OSG: BWnSuFwVM1l2RpD4yfI_V8965__ZFH4F.Av.VsdOscobU7Y6Ms84.2_Z_Euneea
 ViQigrwCY8_4sWhKCWg6nhuOgCcIbxA3Hhs9bAYb87oijbWtfJJYbGEXwP7aKZr1uAfeS8JUyvsf
 fQY6270QnvexYqeltedXFmzOlgIv8yBfJSKSoIjwTDJtJvi4q8qvMpF6J_DYI8yz1j6UN_UO9hvf
 obekn6sEX_ONXQ9Y1CgkwArNgDmTYKxt2SlvJjuBgUfpI2yMxshpGOkGy1howSrWDbnufhbJ612U
 JlMwhLn8HkvNKK5WdG37sk4w4AZ.6aTsHP1WyGfscu..oR6VH1TBZjENbBQlYD23UNHy.jMLr1fu
 TIul5WBX8YwsHNNPVxIbFyKub_qzwGRQxCWVfciXZSa6V7W8dkWKVO6B4c9khglv46OcgUlwLWaF
 jRfnKQiGfnk7FAOjkDQaNH7tex_xOGY.TipXOJsAh4GEUfxNwCoXUWHwZ39HCNOIKGcFrfa2jMzj
 ieESNDvAoL6OBTEzafYioSkJklMhwmjZOsy3v3ZuPWa.rXX.eGnEHs.nfIX.lF18WZ5FDXcN2c24
 ijuHT2dE0jFuIhRADFkTX5ONqxfV_DWiscyx_b0Tq7dQQsCKYmFmMUfIr1.BZQm.Bno2ik2.1uS3
 7GPC5IbNprkMPXe6_MCMeGBSFtVHd3yOA5waFqfUCUDsW8xeNsIHR59TN4Qxh0wBRQftqh.1UIPh
 PDB89ORrMr1bClz5fH24qecKUOZowV5l7438nxIsXYio.tN_RBNYwmelHn3ZtuB7i2Ro2.rrtAmt
 3tkhePKrX7UE.qN85k5k8WX0HlDxIruliBBXMMfXiVqE0sNjBOoR_JJIM6Fg_y_Cg_lt_mZxmuEl
 oUZoLdV6jtX1uzZietMr0y95zLj5pFUMoyuQZ1K7zsRCfvbuAVGMy8HPdk9PwaGnSUCQzTQ845KG
 KVool1z0sb6ZCrzcalmrPgkHLc8IxoyXm_HSQBFiqEluNpPulw_OhxuSwa4bre9CXRJE_hdkFCYN
 IVT2V5muACkqU66MF7dAaqt9nq7HXk_qQ71lEB1pQq7gloWJhAgSeBlBEP_hLwtFgmzaBfG0qUEm
 NCSEOpSTwLpj07rs5SPlA6eg2oD65rIlV6j7mhcpAcNurIzvoivK87dzCRcUK3WnGdDkztEjuI_N
 8IncNrUTPRx1WIDeqhXj86H5UIo9vv4tjhK9a3rGxKJOQUiu1T0cM5a0XY5KzweohEFast9PoTGz
 XiT46OVYh_aK1NECcfrobOBn4Q10cEkbdxvRFN_vbZOVnbxu.HAtNHY4ieTdCw4Qq8ygDWOIUSIS
 tBmhv8ZBw9xnh_0VI_73FVrHsGo2wsuv38KtPiuk1CTfQ4VVFFhUo8MRov.ETMEFFaDzF3W56pOJ
 HSb8pEkMyobyvI5qjdTclj0tc3g3Ujjl6v0mPvKZTeShnrZ33UHdrQTMmBlZz7pJGcvzV03uMT9k
 63knCYnQY8NPoJ1Y8uN3.9d7F5ityNsXEddIa92W3OOCHXq2aRIFjD4T9FTlT8YHMnkeIbTtIVkZ
 L_pVjaLBGDj34FQyHTwVhW1EEuC4yTuWjFgosp6gx30eXwtMfokQdpD4VCOHivTG6HsxBKbAH83U
 9hGWXv7BKq17Ki4TTO38N31oQyjEzpC4sCu3B7EqRcoxDCO5Ke416zUiVoeumZjEuq6ADDAxcqu2
 CvKglrKkl5K69d46CxVcUK5NoAsanzC1Y3g7o2rO2WZNqz0LJf4LYL4qTslCpDXUtrezWebajkPH
 9s5XTem5cLvoxoOkXPEztxGfxG2HgjtjsyYdRSuJ3OZppFdHp8Vo8vwXBybRKtHBgWVZDaD.6kX2
 1xjAV6HZzmKV55aeBebnKBAA_3wgeSQovmoPLI1t9UBlnldOv1QACCjIxSFIzPYji5ZyHceAtN0U
 44XbZkO2Oo1eJqC9_cyF6EikyEZcwTJHyHVktcFv0NcD20TZ82Z6WyciYelfZPtr6gV_OQcpryl1
 8RknPkbsNpPKtRW8cJiUR
X-Sonic-MF: <tomasz.unger@yahoo.pl>
X-Sonic-ID: b980b002-97d5-4ac4-ab16-42cada558a10
Received: from sonic.gate.mail.ne1.yahoo.com by mail-asdoutdeli-p-cin-euwe1-prod-sonicconsumer-svc-105 with HTTP; Sat, 19 Dec 2026 23:09:57 +0000
Received: from dip109.lsn.ir2.yahoo.com ([87.248.99.118])
          by hello (SMTP) with SMTP ID 933fd49440e12c88c22408b76dff2636;
          Sat, 19 Dec 2026 23:09:51 +0000 (UTC)
From: Tomasz Unger <tomasz.unger@yahoo.pl>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Stefan Wahren <wahrenst@gmx.net>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Umang Jain <uajain@igalia.com>,
	Jai Luthra <jai.luthra@ideasonboard.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] platform/raspberrypi: vchiq: Stop kthreads on vchiq_platform_init() failure
Date: Sun, 20 Dec 2026 00:09:48 +0100
Message-ID: <20261219230948.41655-1-tomasz.unger@yahoo.pl>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261114-vchiq-probe-kthread-leak-v2-1-72735334a731@yahoo.pl>
References: <20261114-vchiq-probe-kthread-leak-v2-1-72735334a731@yahoo.pl>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Florian, Stefan,

Gentle ping on this one. It fixes a use-after-free when
vchiq_platform_init() fails during probe.

v2 uses a forward declaration instead of moving the functions, as
Stefan suggested on v1. It still applies cleanly to the current
stblinux drivers/next.

Florian, could you pick it up if it looks good to you? I am happy to
send a new version if anything needs changing.

Thanks,
Tomasz
