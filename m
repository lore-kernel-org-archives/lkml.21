Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.189.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796169078;
	b=yHwq4iIzdG9OeA7X89QWB6GRWHA/HrJ1cS6n4nNCuGoam8Xzt69hOiZ1KeaQlVaPhEfw
	 iNYOk+S4ocksUX5hlgoG8eXtwPIeLB1em+m4NfMgcfWfog4C9Z9iFJb+hLi8P7datS4Ba
	 rFTCyqtvVNnRxMbMwSs4HS2IXhjEbilncR8MtG1bKJ2IXfngg4Xdzy7nTDaclpQQ7ONpQ
	 C/5tmjSRV2qhGWQk6mzgMZMw6Cdeee7F2bVnnvYbjenVdyWXeFh9W9Vo21J/JqiJ3M7am
	 yonixgSJVRGhKPsC42mO59rim0ztzL5HcOfE8UkADAakghWbRL6ML3ULtuLoE2oiW5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796169078;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=HO43C3iEXRa6J85xNlHDELJDyLp/RMlGT8/nfr+lOp0=;
	b=l4cWj++Ht/HKbv/XZp4Q0Xix7LBnjw28cGKyswA85vU8Af2VRF2MKklvkta0hVC5gZIF
	 5K9K32kXEaxv4YTsvm4Ulwa3dy4oZlH1jk0PoDOPWGcey5N2jg0yWvN3wnMLYakTv3ILy
	 PARetlwjF564EMtw6rGhJbrnhdvtgXAfoAOHvnm6jQT9tOIm6EtSKqEw6M1arQLGs7b5R
	 JozNiZc6OVrvkN7AylmQ9Sg1G46q38F1wS2GCKw4Qlu86MnCrL/5VW9ArLjGitT8BuAIe
	 ogEvtvk8egaSHi7r308PcyYyMDE3C4VWBvAfBj0sAq2p5gZfkLtAlujYFipcm39fhbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=s251G72h;
	arc=none smtp.remote-ip=66.163.189.147
Received: from sonic314-21.consmr.mail.ne1.yahoo.com (sonic314-21.consmr.mail.ne1.yahoo.com [66.163.189.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D2EF606A327
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:51:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D2EF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=s251G72h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796169059; bh=HO43C3iEXRa6J85xNlHDELJDyLp/RMlGT8/nfr+lOp0=; h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type; b=s251G72hYkodfXVBlmR3dZ6eDfCs/MXyIUer1j+mqlE/+9TEgBuP7VyAB2AihzfnyXFZle1TAMm2fgUfQmR+rFfb/FmyzLqbd9PraxcOqQF9eTKvp0/mq7QHwNdMJkYL1rY7X1n7R+ypubjgLmFfCJ/2HDc1CMQxqxHIfn6HKRTsMe+VVVDQ+k1HqmXSUSWed/mrCVsy2v15FtRtC/XDEDkbf9d3A8cRMjEgZGgsZLCempLZiaUiVnQnci/z28KCN3uKj2mJzSFsimteYHP5W1fXuBUQWjkZFfmwlQaCQJlFfpkKHCrdAaQOd4hSUQ8y3T67DG6Tqrj3lYTw3+uOVw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796169059; bh=Zt0Maw2F+PgdWB5I7r4JscYY5nKRZvOxKUTnhr3wSVM=; h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=fo2M3ZAwwLgiT5rBAnltlkK1oGceSyDGNW6kk5NwvcWhTJcoQNf6xcPysO3WqW/53y/FB66esN3ppUBc8MQTNoDy99wGNe4lf6kTlzRGR11UKVs5r0lam09v+fY8PomP3NxiIR2YiYtv0sYsciG+ZIa399lyUFSVZcheareCCDnb37xN0rwb6mV8dX957DZJtqHM8dXFkgzinHM0ZexK62ZaotGjNZsuOm/u1SgBxCKIozDNIdpBpFMlbEVHQQh9NjPnaEXn3o2Lp5WXyIyQ4FIeYad7josMB+5ZDpamTnqnIQwBs1LoPYQblvhWTcN7/qvheB7rfk8NXHSlgZeHSA==
X-YMail-OSG: zHumPhkVM1m6YD86HpUblT5EbHOAYWU7PFQr9g6lHBUgacDpHG3m90OjZ5wJN8C
 IzYEyspP5kLK4Ikf3gONOF0tTMmKwTU6Ust7m8m1SZ6CJ.26Vw5tIO.bgrPhkEQnWp78Zl81x5lg
 lebMX60RHFg.a66QIkoPeu6nSj3ecEz2Dh.zG3Vs8ouGXDpO5Bfklf_OJb9n8cZzgY63XSHKL0EK
 8FPGnrgggBTf1ZjWdGmQ.ZsP6w8AbxeJG72wfo0DuKmEUlsU1Zrf3.iRszWmx7JKOvODrrqIdY0s
 7ZbD3kXWkmqxHQgpaBVwkQtxkdpvyJ.ux1oiwnUWxQL.LNYiBMDQPdDy.u4VBs0moxC8Z7AjDZ6N
 icD_Vrhu3ZcEfomuQoBjBJKW3T5gYGrf5sPkA6Rs8k6EJlVAthnr1d7gtBlH7wmsrqY5EEMM_tR3
 UAct8_8ER1zziy4DHiuCHvsC7.FAun4dDX6nVYYjIlGb3TR0dJvEseGXTnKZ7dojFak5pqyy7Zd_
 Mu2v1bli1OnqItfK2LZLcs689qJP9E_wUDR3m6pzcZZgi757mXoDYSnpEeq.9eJCEVJBWChFwBgX
 3xK3ALZRr8F0tgTE93qPs2wkgL4.IM6ikZyOHojqEmNGvCOdkdpXrWU0jtSXEUQyP32ra5e61.Bk
 4TbSZv.WKtZzm.0dKgmuVmaMtdAVbn8.fMmsDiyDdOKwnema5lrEjaKzUyckq5PX0_U4.uN0j9cr
 TDQsUEdZeo.YSk6a4BuNpqHLpdHWLRICjj57gdzyv4VyzWjsHi9Jnv_WjNWFCCb94Pv3AERhWdaC
 RnO51E4wbTPUUM1mDyVuPu0R7clW6jpJ5VQb38wvQHdpiNfvC68MOEap97RSmMxxBpvoUnU6MO4m
 G4MgYXjGonKDN6QrqRqovS_h4aEgbh1dGf44iwKgb_wep20B2uvxrceTkDHtQ3Xruf_U.jjXcDUl
 25k_7waDm.dfCCvhLY4fRB.C8FA4nPrkJ.riKb8yCGKhieT.FfYFlNwNgFPbfsmCbh9s28bwl6E2
 Hi8Nm0eD2_kscrQTzMYrtVCpHYd70dc3gKL0pws02nSAjm1c4HcXgVYf9Jn.MMVo_K4cGO02M15U
 9Verifg7XgQiNhXThkq1RJMQeHtDlPO3DNmZ74qh3MhAtGohn1g18htG8a3JxJkXIJik0BwHf7Tt
 vOJZwpt8onbj3VE43xsMvFVVKllakg2xtpBxAlmt9NJFj.E3j8v0KqVpo3BVBp5Od45XgwEwmpuy
 6IfB.2yonrdE4z60tiAOy5rABIbtdd.biMlf_nXWekQDL0gsMyaUiOOuL61kl6UPEpdlP08yHx2x
 f1tvn2cc3RS8TKRQ4LL31k0rvMJv4gHut4cCYqaggj3HCPEwk__3.Tmle0M0TdW8sSJiGrxu69Gn
 hsP7xq55OFxcHVwQweGUnbMRU1xJNJSDWzT04VByBoIGtzLKygn3FQkIsQLycIBacSF13X9de0Q4
 nkZoF6zMJBO7__iLHi405mTr26XXWAXAxMAPWyRSFnkPi2C07_SE_pjQsfH0qih86ijHy4BaMj5w
 TKmOwQhA8b8wtTgk46X3fSCItwl.E7Orw8ldl5W7FH4eLB0tx1v9Z0pHMct6mCC5rs755inMPuB5
 9XE8B08FWeMYvdrH3RMu7fcinlUBAr8CZQ3ldOiaUECJwCh6Z6mw4erZfe5TFPMgaSMuaoOJXet4
 918hSQEew52L8YAGpPEtI_n_xltswasaUhw5IJt90zUqIMyKh6uQIMo8i2yZe.ud6LIibG6stN9V
 INk96SDfZxLxJimFLHN6Ib4HIorngEgSU8kr_eC6aD3ftjX5ckcymtbYnLMmClw9iQzJOd2rtnSe
 NPaq8ZwpmOzDrWG.OfzCT1G29yi92QsvobDcTixILHDsF6vrhFeOK9zmYwDLdsBf3A2eQxUCgzb4
 9pkAvDkMx2ebCY6JGIPtGh8VEfBIt_TO.iT5rIqMbH0i6M.e8f5xy0hyri2ncl.DJpVh24_FG8Gb
 o6ch4oGpTJDprggLxfKSaJPtP_ryg3UQU2T54KgnYvml2Rfic._tEFCZGjRAI2L0_OFZ.GqJjzsP
 TZwKBS0lDMbSmHWhpwy9juyq_HodbIh6yze5d3mhW9_Cs8p7m17mRfHj1U_RshOXSq0PCiK0HD4i
 XwAXLG1HUnizMPN7UeKTqKFiJsL70MZAXJZxgZ7jzx4WO5xv1vGIyTxU0FG5TKOV0.NEsAS1aGrQ
 PwuWjWXNNXMVAwOE0C1flX_54z9HRNXSCLc1ikUQ5FeCWsakCHP1NdxXYgfa3fy8T6fvWTB9VSny
 _iKPc7v8uE8zUSspIhAxNLHjQtOKg.8_fdXVi4sA-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: cfbdd4c1-56d6-4331-b4b1-4a024fc775a8
Received: from sonic.gate.mail.ne1.yahoo.com by sonic314.consmr.mail.ne1.yahoo.com with HTTP; Tue, 1 Dec 2026 23:50:59 +0000
Received: by hermes--production-ir2-7c4859dc89-8w8b5 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID ba7191a6b730f2b38f5e0f0cf5c10cc6;
          Tue, 01 Dec 2026 23:50:55 +0000 (UTC)
Message-ID: <09b16793-2ed4-4ca6-8b67-077e08720595@yahoo.com>
Date: Wed, 2 Dec 2026 00:50:51 +0100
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
Subject: [PATCH net-next v18 01/15] dt-bindings: net: dsa: realtek: add
 RTL8367S-VB
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <1383a67b-15e4-4c76-8bbf-65d3cbfa1fc1@yahoo.com>
Content-Language: pl
In-Reply-To: <1383a67b-15e4-4c76-8bbf-65d3cbfa1fc1@yahoo.com>
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27100 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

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

