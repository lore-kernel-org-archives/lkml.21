Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=106.10.244.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798330063;
	b=UBwAUdTNNJ5oXy/yPeiZtiyG+3VRIqgpSZL0OaUdFgaRrE2dVK5hOrR0p+D7uSceWB0v
	 DLMhfh0s4UlG2FmS5gvssu96Upq2ThAJnCOhlQ5OE6cTKBwJ2rgvf9zr43OC6Vix8gFh8
	 ZtfF8o+boJYpdRyVXvMvtSEnvmXFDYiKrbUzYtl2SwIrcCkQ6Rh9el3bI7OmS+I0J00ER
	 r9YPc+mDtOU2mm+xkM67Y8vduroHWUzYdN6VO//6iNyCZQhtaxC24l6oHSv7lvU3m+6V+
	 /FEr7s4eTkH5eUYOd3yR10RvixpDcWu9j3x+i0cTB/PLrMpYnA2QgxdlCtnjYbcBdBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798330063;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RHwHn2pu/w26sznJnsD4qABA7aRCdPoMc51Vkej+6fc=;
	b=Csp7ybgLmqDgnSvgeOaYekJCkwNTNce8Q1ruWiiE7JM+52KNZpyDFHjHMNC2SjmAHdhQ
	 ObD2Nj5P6cXdgmR824qI0BdWZw1xJWKOv04Z8VakrI6NEhwmst2LSKf3a+EsE/F4qrEik
	 Vs6wSF/mKoF1Du5VBJsGpgvGz2HJQdMdrASvQpWi3ZQcDhGZbR1B6UxIT8+PCsDHyzuCr
	 027iKvsKBkXrSfcymWCti1F54H5IDnOKaJFkIp81hpOA2DRFBTaCYAHQHUFSmQzb+fPai
	 MkF4xOnFkEEheVFT0TQ+J5M4IgJP/NUpWAdGISCzD372X5aKs+Tzu1hiKzxhhaHqirA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=(null) smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=TJ8N6miz;
	arc=none smtp.remote-ip=106.10.244.141
Received: from sonic310-21.consmr.mail.sg3.yahoo.com (unknown [106.10.244.141])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E65E606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 00:07:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E65E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=tempfail smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=TJ8N6miz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798330061; bh=RHwHn2pu/w26sznJnsD4qABA7aRCdPoMc51Vkej+6fc=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Subject:Reply-To:Content-Type;
 b=TJ8N6mizApYC+Rl/e3P5wqtrMS0cmxLHd7cqQkj0wXcATmbao7peXlDMv7KMW8P5qqfxFRrH67d
 j/ESwRLjQ9CIjCnj+araDULz0lCH0DTLfmk/bb4bgUqkgaE91X7pE25ZR61mugeH4KlwhArfGdw7V
 UGFEImsKS3ZTRXV2McivTsFVhUznF9SNSJrtIrrAfAs/CzK7puMfHAbEAs9vGt5KWK3dwhFs6dvXl
 wjiwFF4WPN8xl8wnEZE3Wd/Cshp6OwbeU73fUcXCsJckoNvd3lM324cSrQJsG750+Ojp23JfJtdsG
 R/zR0BqwlsYT7OP/Aa5Xn5l2fy9wkpUrenmA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798330061; bh=LBlcvq71XEQ1FuosN2tiGryRsvWaNRZW0f9t1lSIC86=;
 h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=jn/ii63WidiCUwAqBkV9d38bxck
 Q3ecsvVizrBQOgkPOQmRBkOtLcNRBRj8GBeOO78T57ACeRh7LjG+twixt7cQVHAbi6m3SgdCcR71O
 ru+GKnk0FbwNRYqxC8EcNHpN3KjJFZtA8u03BTOW1WeOmx/jc1KFKFdQsiDDkm0BkL7rooPhAQhzv
 wC3Tu1yJuCqxe0CKnaR/jSRABoTzyxF3+CRmFdqINN/yI20sZLmlbtOg14Q8M39UyVdaE0SUSnwH7
 RWO0cG2LvmRD2c9K4DHgYRx02XFiHLbxrb94L8gLdvlnGXVft3piOqf0P0L5DWKE1LwAx3KYweaC/
 w5j70VQ==
X-YMail-OSG: fIpZg7IVM1kbH6onfjNsl7kPCGFm6bScA9ehLKw8CWhizdb5REic7de6VRYhqA1
 P9kRx8hsHUlTxvVNcOcFZp1ymITYqNZebPk4ksNmLYdnO.bwty_aVXK33_VKSDXV1.HSqK5BU3QP
 7GElHrUYCpz0ZYnfXVufjPShG17CQB2yucL2YJ318ZMVuZQb2nm7CXQbQJk0AOGiWyKUrvLjAAmB
 sXJcSM9G1REjK9zSM2JgKK0EXPWOgEsXRNzRD1MJXbEywpEHAJZz5LNmzYdoWjPjvjedAUUsxeu3
 DjNjLpHci0xy.6dfeC9U1Awrrncf_D3nSFLbGnu77O5vBsbGr74fjSXjpeSBsAvOvKeGi3B4OFzn
 BnB0rvOKp_SmD3N9WrOZ4Fk4kVqKVqcUv9_uZSgNVuAJt8r6MhRBDHrGtbPE4nWL.ya.6i0pZgqp
 YjU9WN021l33pPGXE2glgyrMhJTQb.u5TW2FsmG0lSPY6dWAKtbOXU9qVd_5_SdMCPZB.WvAYXPm
 QA4tziT5kkyU1GogrRyJhBKYOhxg0iNqbLhcgPDauyMEy.jJdkG870qGqpsZ9YiYTUgSCyPbQ0Cr
 qCrrnaImS0oLsU8wkB31E0XE6uFP3WfzdK5ER0KcJbtf8K1FsvDzKcFdrIHYqffkblCCAp94_YtP
 LNw8_nXikvMJl9aP5issXnZLJL6RQPV0LzS70TlLVY_tcILbwmAc5GJZU5zyJqAeHgMyJC.RAa.1
 qG7yrURPt1INchwl_MOEqolXXa6d6KvV99uK9dP6_bDertNFYjxLPeGsxgpERTpDBuEeVfB1u9F0
 iaKeVHYg8zY3v1HPPvFD3HoMH3o368Og2vCTO1LUJhi4N2DGDeTDpUj_NWfE2tKMwnjn1U9xCdJk
 aZlTTSD6Z5JVyuD.PpuoeR7Fo0YPo2RWwbYbaFhSqrGRCbbwpuJimNGxHrDS.NxUJUPjqr.QHelL
 2JBDDtoDqQu_43eM4Me47sv1dJdOfnYwNdI2k.mCyej9OFa6bypqsM.0HU7_F13DyIG0y8s_ObMV
 eyP_9Ox2o6ndBc5CBD3BodZuPxCjowk4RqzKJzRCQJD0irHjeHJeXFSPI5ENfbHyYrXW_VwEtzpF
 gUtfkyCI2sO.ODhoFk9Hbig5zIZFmm_D96CIFAjo0s6sRvMUWCnKO262osbSNcQnhvd_x1BHCgPb
 hiIyN0cS3C0VYMDoOttkBMlgO2.lba4WuEl.O5BvBYAiG3.YBJ0GFJwxxvwCwfm26a8VeoJPembg
 zx73PFTdLxSMLfglwiRkeCAjWJkO2u3JWF.jkHHoCfUrNxnl5cSLc6j9L1SveycDJeMQsdktBuFL
 veE8KGCiRHdMKVZvdu.xpYowkRWimxHEEDck.3AzxBA6ebB18XzQ3EgpQPkEU_ntV2s6EDo8QX45
 oDucLiV6hCbmkA52teiqcdUQZbEoNdub6ta3nj.xNXaycV9oRcbtJKfBJ0mTyorDN2wyK7yJIK_H
 yzH0ldAnUVSnUpY8QxZR66WyXN4SRCICJlvBcRWvri6CNVq71bKjHZp7iQX2FFwTXWEhFR_wIHkH
 X53lwG.WSW210qsrLz6mDnCBND4AupMMyZ48I2H4Xbk4mKjiF0I_WZwMwTjCkAQE1Fg7jKQdEulX
 KV3cvFMvQkcCIZnWpP3RpPbiGLhYETH.i5ZaKHTWDRvzrZgo6qvsejSufkAzmqgx.QVQUcHUrY43
 gpQK1C9E6.7dvCycI3gKBV.eMoIxoBEBv1bxpAWlLuEniX3H3tYcprI5EEungnH4i8b8M9xp1w1Z
 txVdHYSDJkXiaCA0oZfQ42uoHwKKWEhEsOGFediJnaHCfkz4WSpl8fQ6SUPxqbD4eTNq0WRILttl
 xFO7Ml.vsm9EhcW5ZdXeBd_RDreaXWRbR9dujaq.yl1EfOmqxTJRqjQ88THI6sPz6cb4LYPFMmOJ
 M7aFWvctmMGnG7HoS08LV5UC5Mh8uC1dmprYxaOajikHq1rmRiD9yADAdV5kzkhFHZcMp0OT87q0
 PFdUs.WcF7RmOz26SisKIMR7WDBw7wKG1vIGfZUaqtzlHma0ReanF8BCousPhmMOn8aY3qDPB4ru
 0Nhv1AGlG0k0yiZ8ejz0iQnVr8dNB8TfYhrx78_YtO2E80xetFxQwj_2VtBW73tL.kaART08Ug0D
 7TKEkxCCU1VCaWP2bLciyJy1v2lqkJ8.RzRi4vrb.Osx.iR6XsB0L4oztP4.J_zIhz7bMTRb0l3.
 qGFAqokIsfWVxcBKU8OdVvtugtsSnqufrH9b7iwmISnDLofJ_8w32
X-Sonic-MF: <venkat.yadlapati@yahoo.com>
X-Sonic-ID: dd3c1415-e165-426e-8bb8-8f7f1dc73160
Received: from sonic.gate.mail.ne1.yahoo.com by sonic310.consmr.mail.sg3.yahoo.com with HTTP; Sun, 27 Dec 2026 00:07:41 +0000
Received: by hermes--production-sg3-5ff9d6888d-hldtj (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID dc88870699425505fe5f5ef7d1f9194a;
          Sun, 27 Dec 2026 00:07:39 +0000 (UTC)
From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
To: Nizat Mikayilli <nacht@dxdmail.cc>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] media: i2c: Add SK Hynix Hi-1337 image sensor driver
Date: Sun, 27 Dec 2026 05:37:27 +0530
Message-ID: <20261227000729.241364-1-venkat.yadlapati@yahoo.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226-hi1337-v1-0-0304832682ab@dxdmail.cc>
References: <20261226-hi1337-v1-0-0304832682ab@dxdmail.cc>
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

Hi Nizat,

On Sat, Dec 26, 2026 at 11:39:19AM +0100, Nizat Mikayilli wrote:
> If you prefer one driver for the Hi-1336 and the Hi-1337, please tell
> me.

I compared the two drivers: the control registers and stream start are
the same, and the rest could be per-chip data. One driver for both looks
reasonable to me, and I can test the Hi-1336 part.

Sakari, would you prefer one driver or two? I'll hold my Hi-1336 v2 until
that's clear.

Best regards,
Venkat
