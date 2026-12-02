Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199858;
	b=Kqrig24gAhKgbzuzytc9HgPTlvispYtoWxRk3ryFfrZnm0I1dgvRPW4VHebPZk4B1GCv
	 rCnXq7NPb2/n8FrASK2E1Kjew4J+dplwQIfsFmiajyhOhWK/uyrrCa4zAV6FSmb2ErAkM
	 2dx91qk1QjNXB1AXMpVl4v+hjVX3ezhUGZUVpwTg8EWJGMhIgTeX3Hm5amPJotbWl24SX
	 DWsa3pgbJPwfGAtVnjAXpp211sm/5uenGEuKvie6JD66oNyaAMaQIdfCdJNxJO7HR/0Xj
	 f3zKE/updTkF1J7yE1Xtmzq0kPDzw97UU1LkvnUECadPbW+ucPdz80M4UHzAF5hD0Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199858;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=DNWpOz2i9sy122cWXwlFV5Rux+HQ/JBH4XIf19Ayv1E=;
	b=JrtSl9y/DN0hWen53B9Y3Xud3LzaME/ZYrnS74Qf/Yva4srWDmEBLvRRsAbiO9pAehPm
	 +vf4TTv1Laes7uUB8xvQ040euexE45No3RMqLN/+rOzHvjIwNmw6XycC9nfrKAgvKvrEy
	 itrDJGUl0G9GnxhgQM5a/TAa+HDc2RPTI109zl2K+WvGxFp916U9tjgYu3PGjPE1FarTG
	 iHJBWpGyr0aUD5+an2dcdJ7l3uOzFNP4R1ilnaNpton2QQudCTsW1KTEH6zlTjJefGarF
	 io8VICdE9vUSUm2QD40d9tdq/0qyqJk/gGHXwm04STfPe73pO5qe68A2XC0+cxKKstQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=Aafk9d0k;
	arc=none smtp.remote-ip=109.224.244.123
Received: from mail-244123.protonmail.ch (mail-244123.protonmail.ch [109.224.244.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C7EF606A327
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:24:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C7EF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=Aafk9d0k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796199854; x=1796459054;
	bh=DNWpOz2i9sy122cWXwlFV5Rux+HQ/JBH4XIf19Ayv1E=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Aafk9d0kEvCLdiSkoGGtV3DBARhbDGUHRrJH1A19QRPPlGMDOau7fsSnV0Km6O3HV
	 rSAew+VIjoWyOtIc/49p0T1YeoS3QnwRFNAystJXtccAmNLgw+oTuQMusQFMAuAcHo
	 bt1htRaoRTSRhAVIB0xf0/gMl3O1TK2pYSxCuJ2ahSxrEufy8hDbkcSKseQ8ZU8KOn
	 UOA9D+D17hffCOUwl+vq25JT8wujlEJZnq1xs/FyV7gAKS7v1Aon+KMbNgxuNEbpvM
	 +qrlDmQoKItlMHPIh/zs9w2/N/KruUoC6HhPglHewk4JFaoN97LrCzrBPZ617bvU8i
	 rXQdWsjqAv1qA==
Date: Wed, 02 Dec 2026 08:24:08 +0000
To: Longfang Liu <liulongfang@huawei.com>, Giovanni Cabiddu <giovanni.cabiddu@intel.com>
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>, "David S . Miller" <davem@davemloft.net>, qat-linux@intel.com, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] crypto: qat - fix missing DH public key validation
Message-ID: <20261202082337.391254-1-rc4d5a@protonmail.com>
In-Reply-To: <339b4365-d60d-2c4f-66bf-c6d1fcf4c64f@huawei.com>
References: <20261124141238.1743680-1-rc4d5a@protonmail.com> <awcjJ8/jvscOuCLl@gcabiddu-mobl.ger.corp.intel.com> <339b4365-d60d-2c4f-66bf-c6d1fcf4c64f@huawei.com>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: 28da6d51246a7512a2cf80be348865542b08545d
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

> Yes, I also think it makes sense to make the change centrally in the
> common file, rather than duplicating it in every driver that registers
> the "dh" algorithm.

Thanks Longfang,

Acknowledged. v2 has been superseded by v3
(Message-ID: 20261125231859.1857450-1-rc4d5a@protonmail.com), which
implements Giovanni's suggestion. The range check now lives
in crypto_dh_pubkey_in_range() in crypto/dh_helper.c, and now calls into it=
.

That shared helper is its own separate patch ("crypto: dh - add
shared DH public key range check", Message-ID:
20261125231825.1857253-1-rc4d5a@protonmail.com), which v3 depends on.

Thanks for reviewing!

Ryan

