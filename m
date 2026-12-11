Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.85.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988318;
	b=Vk5YIRh6VSg1r3U4t596NlU2g8mqgUX+UL37dS5HmnL5JElIYI7cWtyymjO0CqwHF2Em
	 1MNi1WUQw6VmLQfn0uzK9wrOFNrugDfEFbocW3yA0mX9fcmbnFviNymvcR32WQjmfsoJ+
	 R7i9Og3R/upMYOYNPILnoNsUGMLWz27symcEm8NyuiDt5DvLHTfmXyKSMToJDBuSxvQ6G
	 xGmE5A0kN3es8eb2N4JQoQHoYF08K4b+h3UXj963lvqJIAra1+NMNF10JQpfO87HCJy9G
	 XWTF8YR+TTgI7JPIDU9OO+Xgb5yi+oVvcQrWArqSyisW9keMb6V0v2Q0bCXm1iVPLBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988318;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Info-Out:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-JNJ;
	bh=wrrw1gtIWmp4tTKIrfxtZHogLuE9GZffjyh/rUYxgAs=;
	b=EhG277mFtD/hwqD65sQMdh6Wz0MAve22zSdaFhNQBSXf6I+RLihqA8l1OPdXfeNr6nmO
	 tIxmnL2SuUyUxo7tSAwuYmOxMlljglyZzM5S+TxpP89kc9j4WSgc7RrTuv/CLyoSAxgix
	 gqqnZFlCb4g9aLnNEsOQ9R5joK7lo5l4hWlZPWRrENkunJzz0yAMId+Lou2r8wjm5FgpR
	 PWxahUZWMv+Z1FCsMp4kJOxh2n87m6S5e5t8tMtNYUgrPt6vfluR15TnlroVeXDaIe7Wy
	 UO3377JyHN7d2fZbtXMu/MPYkyk3/1owRr8Ahhdj1H/tn3KfzzRk5br3Etjg62jPQvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mennemann.net;
	spf=pass smtp.mailfrom=mennemann.net;
	dkim=pass header.d=mennemann.net header.i=@mennemann.net header.a=rsa-sha256 header.s=sig1 header.b=UzIAZCF5;
	arc=none smtp.remote-ip=57.103.85.221
Received: from outbound.qs.icloud.com (qs-2006i-snip4-11.eps.apple.com [57.103.85.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6030606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:25:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6030606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mennemann.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mennemann.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mennemann.net header.i=@mennemann.net header.a=rsa-sha256 header.s=sig1 header.b=UzIAZCF5
Received: from outbound.qs.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-2d-60-percent-1 (Postfix) with ESMTPS id AF1EE30003BC;
	Fri, 11 Dec 2026 11:25:15 +0000 (UTC)
X-ICL-RepId: 01a264d9-a7fb-799c-a681-a815f4c4e57f
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mennemann.net; s=sig1; t=1796988316; x=1828524316; bh=wrrw1gtIWmp4tTKIrfxtZHogLuE9GZffjyh/rUYxgAs=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=UzIAZCF5qIXfl/xYqQIH4keJzq11mnCgQUe4q7WBwh/w9JQh9ESOw5MQ4BmWjNWvqTQLWdBBI3cQEDLAYY3DeOEOCIx+R89IhjW16VHx+/9eQXPVZasrCKQIQUn3t7mkP4lwbqlHn89r9dXuRWEFWUck+e9Qbw/rPwEMB3OUe6zUULTX9F3KbPjOA29uhgt9VwFBwEWmQkWT7vrZ8PwFB39vZA5qyVDFaQu0ZfkjbUoB4QNCRN/qEbvRs+HkNEQrxhCcTpX5glgy5M2RMqmSKFdMrg0ucEA30Z93Wai6bo60arGXpy/nmTDvRPvhcqMHS9ETHm9fd+WKT1okeqf3uA==
mail-alias-created-date: 1719251376433
Received: from archlinux (unknown [17.57.155.37])
	by p00-icloudmta-asmtp-us-east-2d-60-percent-1 (Postfix) with ESMTPSA id EFAEE30003AC;
	Fri, 11 Dec 2026 11:25:13 +0000 (UTC)
From: Marcin Mennemann <marcin@mennemann.net>
To: brauner@kernel.org
Cc: almaz.alexandrovich@paragon-software.com,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	senjin@hatchling.org
Subject: Re: [PATCH] fs/ntfs3: fix SEEK_DATA/SEEK_HOLE for WOF compressed and dedup files
Date: Fri, 11 Dec 2026 12:25:09 +0100
Message-ID: <20261211112509.49816-1-marcin@mennemann.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210-neuformulierung-feigling-poliklinisch-84bad55effd5@brauner>
References: <20261210-neuformulierung-feigling-poliklinisch-84bad55effd5@brauner>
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
X-Authority-Info-Out: v=2.4 cv=fqVJ914f c=1 sm=1 tr=0 ts=6b1bdd9b
 cx=c_apl:c_pps:t_out a=bsP7O+dXZ5uKcj+dsLqiMw==:117
 a=bsP7O+dXZ5uKcj+dsLqiMw==:17 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=HxOO8S7qDNDRVQTpMkN7:22 a=y_sQRuLYfanAyLy2Fkar:22 a=VwQbUJbxAAAA:8
 a=Y3k0dO8rAAAA:8 a=629pEIdcYCih8jBp2n4A:9 a=Vsd_HAn_fMcgZoXZC4y2:22
X-Proofpoint-GUID: aHtsBUm4FDtZkL7LwkhItBrS_fRJmGaI
X-Proofpoint-ORIG-GUID: aHtsBUm4FDtZkL7LwkhItBrS_fRJmGaI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NSBTYWx0ZWRfX2Qwv/1m08Qoe
 h8JBgY1T5yL3M/0DZ3EoicFgT0h9BWraXCaYpOpkwzj1CDnSLNvlnb0TEv904IdSrrCnPNjqKbe
 v5tOpQvWx18bYW1s1RMWP42kwZuKsFo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NSBTYWx0ZWRfX+/eH293g92D4
 cmw2/S8C7DtSGLyqBXdO2WslvAUAdBQabiAzQONSaxeu8dO4+DAYZE9gQTm2cIdR+2booN02SvA
 fhLjpLuYDL+Dvo9v2gwU/8PnSwOB6jIAdr1KOv+U+TpAWyaHJNnVRo1VT3fiKl3W+o2rkymORE6
 a1DYUOArPiqhWecKT9dlm1UordsT7FT4Xws6ha0u032YXQStuRWnSvqGMgqWQukvWrtpUe2N23d
 f5jCiXVStubq3M8x82dqQgEN3KTwQFnZzYTENSzNU/HqJ7BQjsUb/p0CXNfV6X3Zy97gMujFLcq
 V3DulG/AmNux+z/+IorUuDvmXyj90Txe2BrgCGaGF8SPCXoXJEBwxu6/xeKhbE=
X-JNJ: AAAAAAABFiLQxfrQIB6k3EPIqvQkqPj+lT23oySFhn2j4W1NZ0vd7GLWxJFU6fr8Y0UiU6
 R6OkX5OuQwB6xyuKQAcdU9IfDvbqj7CE4luDtxQiSpUsLXE06quHA88HiAiSLgjZwkvsDY
 sjD02EDh/zVy0p5dZWuM74+87TkVH0fvHcXN9aZy5a4DI4VHm2VyE1dWnJWQNi2NJ6nZKf
 kAmjQ0mMmvuGp+7jVW2wGJznLd17AMXjM7YkQ4fPIYdYtqKDjLusSV2rELvDPZ+XlR8752
 sDgXmACOgQL+QSPVD7WZBKjG0vTkjmRPQs7i2PPQ6UFaP/W5rFkYLg4H/9Bxt9wdkzxINN
 EPbLOlXSxn5awREay602iK9mfXF0xgxdCeBO7Jv+IUabl0/tMkapQETDOLlb7qSGh/e6yx
 f3PIvt06wPCDCoeFgj4sfdztx7SMuDYsfadnv8qRNfHyEnIYKjFdDca2W4eHNPv3t5NyQL
 y/Evyop0I7yMx/Bc3gTJQykcabA5hJAuwEoB2Ne7H9KXNhfKfAqpjmK05umK2d1oevvzjW
 GPEagBFqm12RklJAJTxjd0bqsuW7qAS0BhTmUjGBmqRKU6OZX2noHyo1eoq0vevn5jciqZ
 1u5iHC57bpK0TrSVyvFvNya5tdyqoBKNOhRywT5pVkUa+e+whzhKtKDK+kUnYONHLIcJGd
 scuKaUb1hTWaTa1NnDYtElysOs9xKTaO48D3eNSnuEid47gBH60Jk0HTuc0yIxhp+sPGCS
 ol9NZG3juPtmlSH8g2rfHK1IxwBxr4XHxPWIH6WwubPU31ZZzv1xYj4TK4tS3mI1N0KJw9
 GXcW1SnDDRUKirh2LR3D52+SKlXvvpLqNIRxXWAPrg+XN9s1FKmjuXr4pvMbwJBmv7F31m
 EjRSCgg0O4fp8M2KfaM3pCCCEVD8kfRfACnxH/9gGp9zcskmjt7xBI7u54q/VnfFIY5Edm
 O2mE1B9sFJ7wesDqWXah5fjGrjcjuaORUAAyz/886BdlaMW8E5nx5SqN76nGntV+EcOjtC
 SQL9EAhmKIXUZzBwfeUA+IYIY8Kk8ko0uQMyWpn3lG6arvWjA+lmrb+TsabdxU2qVYOdSk
 4QSiXTvNHT4kR+9ofWYJfl0hPTIf1Ysm+6pfKuCaMow/j65/MFI7gweSa1rmg57DSvzh4r
 OQcpypwFkl0IFWvaNPEJLVG/ni5RJJ77FHptMHSCQ1THgf1MlqmaefPpyq0GpeLj5iSY6q
 YxILgU9XZLBDYjMot2AYBdF1znhMfvTT3FwMx5Qmz7afVuFrUGVx5TRKihR/kBcmGTAJWW
 heuUxsoilp

Thanks! Senjin also tested the patch on 7.3.7 and gave a Tested-by here:
https://lore.kernel.org/ntfs3/6b1495ef8bfbc9860c571d92@mailersend.net/

Marcin
