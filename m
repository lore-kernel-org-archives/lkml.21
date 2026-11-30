Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.184.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796066865;
	b=K9kaW8BTY7ZQnMGylx5HLZF/K+9YoDfatLyfYNOx0JpY813sJJjmJDiC29hVxokIhgc3
	 43wKppNXKcdqlPomJKfAVkWq/aPE3vVK2Phng3L1LigvnnRK6KH3CmHz2LI2e8hB6v9Aj
	 xaJj0F4j6ddO8P6LphP/a3y2zqVER8ZTfCkZhlAljh4UqXkFLoeQd+z+cJretVIEOSvgD
	 Q5fd5LDlNvFsPhzpXKD4dEzIbSPzJ8lbCJkuZRkcoY0ihM1Ji+b2tOi79M2ja45ogZgtk
	 Lfd109vjfAFtEXy1WHmmqN1u8rUQDjUWmtYd6SELuD25umbiYWDZZxvfl9ilYlgKcDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796066865;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=pdXm0rBOqJS5BmWIaGMTqbdl/BRNL78HKw/iDM3JufM=;
	b=ynIqKkyTOM2nqSa18sK90f2EA35yCsDVH2Mf+5uCAy2fplCZ5GY3Dd3/9fBJa0E1Jl37
	 qy0Ww4tcJhEcUySOZ9U2zTvtqKMwMt6BcDztN5Pdp+LAjzlk+2XXQiI5hY/s1dotqpaLK
	 RsXbSJbnoDOfDqGb9IfO7CL8HI16CO6iqIqHGwN8bRNj7LPLem0UrEiPREibU77KT8KXA
	 bWrrVISjVifYw2Xmz3AtZg9yXMbbj3D6oArLXB7e5LBr6VbduVWO4YK1/Jt75g8f56T23
	 Xk93m0nrTKIJGh72JEHsstY+pcGFjC+GFP+sJ+wP541rtXP7ecwbZ9e7HT0ur7Z/N7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=hYnisYGd;
	arc=none smtp.remote-ip=66.163.184.201
Received: from sonic301-32.consmr.mail.ne1.yahoo.com (sonic301-32.consmr.mail.ne1.yahoo.com [66.163.184.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8EBD606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:27:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8EBD606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=hYnisYGd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796066864; bh=pdXm0rBOqJS5BmWIaGMTqbdl/BRNL78HKw/iDM3JufM=; h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type; b=hYnisYGd7OvkhhKB2NGFBBuFzrQLjtsRozbE5eRSM0JUeVzOILWWDuKXrftWS71voT/mXmqyJbyc9Y0jVg7Hh7bflWNorAL2rCOWf+KcadO3z/MDt24+aMcmHFcTRfoe//5J1khygnsejXnmGDzeUBtGu3UNj8OmfmrjLHNS6iC9DJ0nRnw9egoCirsCgE9BwECsDxx21kpsUYZzw4wJbZM+uFIaWneMWv00jbAAywaT+YtrzBCEm0jDVBKPqH0hjpkCG/uMg4H7/VByAxsuMUrs2O40AJ5v9ZJBpO0yGN4nEQOa2bbnBZHYuS0J+KGSq9nCa4fEIEUQlwRRdHVatA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796066864; bh=Bbj8Uza5g/xB6lUMHq0eL5mbdk4n3yiXxO4yJYdxsnA=; h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=SMnOO891EUg+oppyRd6UjWi91G8Yn8kOdm5glxkLR7NT3fiWmHFCbuS13sNaSQiUzZ8zVdRzus8DukdDkLuqgGzquZ25Pd0VAvZVSPau2h8Qkxi3V+hUud+KgVRUTY8jdh3EpUppHsnpaSWLW1z8sjJ7vPv07PcL6IaU7B5ZL766GEb8LAQ0pJLKyFD5zUh1BcFC8WdxcRhSUmtZTFO4gKCRCrfgCz5ZYIHWutXCSdaOgpsgsCehikSK101n2qHkArGc8QgWNxmoEKmHQq7Hixr6ZIeU41U/gk9D6HYjUF/XmCVgI79oQx1PAknVNHw4IV5XOYBiDY7C3RZAYjBrkw==
X-YMail-OSG: Qb8x2DoVM1kj20FFvw1sUSFBAkvult._kdS4bSMiCFe69R5LLJTBmv0zvjehtCs
 LYccG8hxMbgKagVVq52LN62Hn8znBe7rN06m_2TF9fVN97dC6y.sgbTRCXcStwSavrBJ2GWvIPsj
 nAWgQRbTsxMVWCPrfnjZupjjrbSRj.vA25130G3SREXRafYMu3RJ6WYZMz9EWAsBjdGYCtFO3I6P
 plHbTKO93uoGsM5_Xo5Zd4vSGXiXF.vchB.kT_Wx4HS.VMnFAaFUN8wQ6qJTlWFF6EkTDbm567rN
 QBrH6b5QoVwVfdJ6_PvHe.e21ItxmmE4Jlq3iIXsQWAWehCP9alusHu.ABXHoMGC0hmiCfUXjFOi
 XkSzX5EtwnKj2srveyBjxKEBih5VJGa3qifW6uxPXpw_vz.4yzEAIr9Px9.hWT7LEM17VRKi6vjp
 cOlmHrEHC.2N4M8uuTWcFKeQFdpDBM3vLc6NoUG1nDd_ECvygKNOUsMuOgWu27dCXwrgQw00qPHD
 JznAjnyhoAcIpyRJEWKz7lhKoWLs6MfNHBAOQ72t8ARswxe9m_SU7QYVOl6SnQPonvro.53Bivm5
 _NL_3Ads92Ea44quyoX6fCQ7a.O32MoBssiLheAys8Pe6W8BHhzGGF03UTqwdAI.J09BMApu0cij
 5u1ZOVUtPJeLGlWVjGBCFduFNRsAcNd.SN4cKzRraEWvQcDBIWrpnL4zA_9PHjxLvpD0gItvJPIU
 j1uccsp.yJySp.rvWrsq_90kRd5WzmmcJWV7nbkHs2qlfPXQqNnnnSc0q_KT9L_qBgCash2ObuPl
 GDwLmLty_v05FaoDH4tbH9c3nxgsANxp2dn6p582gWSsyVSy3ZfQppc2aiMLoakzmZttUJeEhpEj
 VkeCPHK8QXU75ILocO3WHlQr1W9Btc1efY8xgY9Hs9z2o7nfzL8diYYWpL4HHTAR3AR5XfBxjfni
 4ENs4FdBBxh1WGgAV8kGkuo0fRxgQUJptY2emWy97ube3JS7EPuO5M_a6g2mNOzcDRn48spZJFsd
 PPm0SWwECXBA3vSWmVJzFqszkJKqWq9495iBSLmXspw9FrVZLaYMihIkIu5JcI1SrWcUPvDed99M
 QLHfItPsfUkjMvOxAN0FxfAnvCSj7PkJlZ_ygNGPpG_KtgDGA3ktiM3ehO7A1jsVyWPXllQc4k59
 NxUQaon9tqEx1QK4jZCtKyoEXDMya7xjuB3Yhl2tNCY_nAQL5XuyqI6BKnstEWELWieouf5M6MEN
 IdNPbQtikeN6SshWf6kQxZRBSL7RH6XTHj9kOW78EWyHPRUuJVX1NTyi4Yn5XTLPxnnVGNxbXE3m
 XXJJRRRGsm5yyQj.wv8yb8YtSskYCUfUbOEttGu5WijESaWieNalBxPYjd_6X35q3iFOXYNfFTOv
 DKS0DmunegVQ6cJrJ8Zdd.zfB5um_XZ8MjZg1ev_VeASVJ0t2RujPHAYs5yHVXs73dmhuPXxXaei
 XxYTxNmpd98A1yqEzeFLp0c6cDqjnR.zZkeFu_4DAh62Y01AU9chwoYplGo4lcInRWKfH.9w8waA
 uq2dqAY3uuAOZHL4Tpgkm83PmWzcrnFbDEq9sW5quaPfUdFV_mPCI_lRxmWfQy.hMyYEKdQloZ13
 FQnWIF7fYdrkFgAOXr11ynHXXUmNfEd9XE3QNJr266dN6zNHPh48MgnBKf7RnL4d6A6fa9C.g9FX
 Wi998_TjW9m.iNwoVDC_5LnrttotGgnFn_.x1nsMrnLdJydX5tnb2k7bboDV_pgr.VIXJ2xCqiUB
 tEKQOTP8xgIPfE.th1tJG3EcfEuIZ8pXSpQtugqyocl0RNY77NdCvoTkVL1i7VMxtIz7FAX1fZDS
 1EHQR.RM3ZRUH2Enxys4m9y5rkVZAD6b16i55i9ZRX8nfZ6hMecuCRNynkVcngLiLwg2RLb6pUCF
 i5zJ76H8CCnKlTcAyCpc3bmYgc0HrN4ErxYMnU3Xf5sYZ.hZQ9BZA6jxLP1euEi471gF5Oth4bDp
 PNx0_ky.BARGX1lI4df_XHisgGw237eDFOO8_Nd.yw90b5ND3PGUzOqeNECdUxkyDFejwmkqo3b1
 5PTe7sSnjgX5SnFTrlUCaZlWAL5CZ0NbG_LbDhWzbpg2Lp1gJyk6tI1.ro5gcVgz0unAWPmlWqQJ
 r7FDq2rcfZ_CzFDPiyHOVMhmvxVfcOiVaSz4S0ZKBvAUcv8BkQRrpi01VPtGRzjb6Hk_vi4Hlvb1
 0RLuVsQWPZ6odR5b6cOWb_AhtJfbjwUva4TtFTpuMw_xnXdI0p84WVShl1ezQ29GzROHupucI3fD
 SRiXzxLUnCcXL1Lc-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 8357edb2-6266-415f-beae-55979aa85547
Received: from sonic.gate.mail.ne1.yahoo.com by sonic301.consmr.mail.ne1.yahoo.com with HTTP; Mon, 30 Nov 2026 19:27:44 +0000
Received: by hermes--production-ir2-7c4859dc89-9kgzz (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 88c491ee7f31db24257b4636c4d770cd;
          Mon, 30 Nov 2026 19:27:39 +0000 (UTC)
Message-ID: <5214cbd9-2b8c-40b5-a591-25cfa984d623@yahoo.com>
Date: Mon, 30 Nov 2026 20:27:35 +0100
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
Subject: Re: [PATCH net-next v16 10/15] net: dsa: realtek: rtl8365mb: add
 family D SDS13 PCS support
To: netdev-bot+sashiko@kernel.org
Cc: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <d095cf30-6a85-476c-bc7c-febadbda27a2@yahoo.com>
 <179605156649.3146.10383763580449481811@kernel.org>
Content-Language: pl
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
In-Reply-To: <179605156649.3146.10383763580449481811@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27100 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

> [Severity: Medium]
> 
> On family D, MAC_SYM_PAUSE and MAC_ASYM_PAUSE are still set in
> mac_capabilities for the SerDes port. Will pause actually take effect on
> that port?
[...]
> Should MAC_SYM_PAUSE | MAC_ASYM_PAUSE also be cleared on family D until
> flow control on this port has been checked?

In the vendor RTL8367D port API (_dal_rtl8367d_setAsicPortForceLinkExt()),
flow control for SGMII/HSGMII external interfaces is controlled solely
through the MAC force register (TXPAUSE/RXPAUSE in MAC5_FORCE_SELECT),
with no separate SerDes-level pause bits (unlike family C, and unlike the
fiber-only FIB_CFG04 bits). Since the implementation matches the vendor
programming model, keeping the pause capabilities advertised with the
explicit note about hardware testing seems appropriate.
