Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144923;
	b=j9tEgo0U9XuPxwlYKDYLa9hXwbFhmDucIrjKuRJg9r6OzKn+GzsCCem6KYG8B8gXVHRp
	 BmQcdaFdzs9QkW2zvPA+c53btaudqEfSoc1Wfkb+oc3XndP8wXuAdMxp3pwRoCqxCy0Yk
	 P8tL/4P/loEnWeFyPhKyvGipxiMCa0hoAMDsIBtDbZpUeh89+tbhhKlJ+roGamMH/pBT/
	 G9Y6QMC0GTQL41BalYLIeQ9HJEBQEmVkunRf/PjvTq30ZYcn2cjU9Wfp17D0c1jD1pDmj
	 cZeGdSr6EczKnnwB+UetQ4d7gCF0x+7y4xJgaI+0sDXI7+rFxJjwViD7wCDbsRqT2gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=vbSUmbWMenn17Z9Ryio7pznJtciW5/RODvym5cq56yk=;
	b=kyOQopP6P5BeSozuDvSj1I66Ldb7jh53Xyewib5ZsyDuJ8l7Pnql/tJUmgxpvHGlyy8R
	 kPSgja09uoRmc3QUbzWlC1fqvdHDodIsQ1YeGmzFLv8SqT0zfV1jOrCkhYwpxPNgE6OPs
	 KjRWmE30KakjQACjyHI6mCPQCe/ZzR4pk32Imtjt8OSu085W+uYAbROMT7okOU5vknxen
	 0MbysVAW6ER9VbQO9/2GYjdFkpGM05LjSMrVtSQyH33ymvpEv/PkinU+dYov3AU7iSjSI
	 fTrPO11G19Ij6hX80fx1TLyC+eNHOi70R752iSJoetTUd5P9j+FhB0VrtmqH4ZsGz4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nSJfsrIz;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D02FE606A33D
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 17:08:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D02FE606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nSJfsrIz
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b0ae87069dso4956618a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:08:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796144922; x=1796749722; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vbSUmbWMenn17Z9Ryio7pznJtciW5/RODvym5cq56yk=;
        b=nSJfsrIzL0dUqJqEqHABq0yuAdAjEY78JftPtjDQB6qrEQwJ9r9+bSgPJNYwRX7k/u
         GSGQJo7DzW8zocFyxqz5953SqrbuzEC8MglC/1ekMe0z7uMxSmFqn3k8y7pojFjcaM7p
         ogyAVpxZUyio/3IGLbY6JX/YsxEjk35HTZpBvMvvHBb0K9N8E9EKjYlVCbTeB5R2cV8v
         ZEzAynldxA59p4pYz2WnpwE+dj5Cuu4rSOMCJDZZ+mg/N5JVb9rh+0c6kHcS1OKZzxoT
         aWfFls7tcUkO9nljwCmk0V2JaP0y4JLI1bn8cPDHZzaa6RGF18eih/XR3YCLwdYiOsYV
         EKeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144922; x=1796749722;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vbSUmbWMenn17Z9Ryio7pznJtciW5/RODvym5cq56yk=;
        b=mTSmP3KXx4HmYD0N6Wp4+5CA8XKF/F9wJ+dMu0ZCmC6X8Y7DprrXMTzaaKpO2qXf2A
         yjgrLX9YnmqcZUjlArpIDYayrkEk8xcn8WxH1wGiLvIzQmYlpk7UNg2z3dLykMI4bOeg
         IZ9yaCVCkAMOzn/jCI64RABYkJmki+FzZTtaiTIwxJTISOR/oZKe8UydtwUK1H6IOzHn
         lZP9rRNHjr5u/p6Tx8AYBoSdn1L/GvDJggModr3xLhFBSkIovNY58ivjfiPooLU5Qmrd
         BuoaBg6BOkQDVnUHEzpAM6Xfx7VoUhIIbJIyOtBGjKkPGv6sRLqcqAkqNRh6nH6bpUcy
         vIdw==
X-Forwarded-Encrypted: i=1; AL+hErFepWs18HdXeFelFEp94CLVh8plw1OZF5+HK/lZO3sRCjQNF87DWt7623LRkhqCjFMKKbhRLK4ul10S4VQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8O//bLb0hjNKeo1US6KWiBtcOdp+3IXAQGFyJwzzUh2WsS4InT
	rAmzgyxR1N08FvBuqygBdmUc1fD5nXwIB73hSuzWqcQsqH7h3wz1un8=
X-Gm-Gg: AZFdTZdIwFYjMGfpEQEbvI2Ujy03kizFeQt7OELN7V7Hr0XB+1ohlBJ3CHUQOpHLH+6
	aIrvRU67nqIlYhcTclA6vkdElGTsWJQMdws7Sida7zedW7JlFdlAc0zeY7kUGcCLtrYK4UbTQPN
	v3lHVE5ZELA+IkeyLZiB58tgCfyAJNFqeFgXcrfeTU59uFZr7KKBcF4Kp7AWEt34lIdDT8nmuZL
	NmNhAqlt7zs9DaKhAkWPeXxVJnImkebtzjTmrbPHx8WxkqzG77m2Dlde75WqK+otyTkDHcizIIv
	EQ/5Idb6dPEFsKjQGEqrIH8EhFAQSRkR747Ru/mDsFSojvEe3iKx5s3QXvrmzhB8VbrchTbuGvA
	ALeMV6W1f2oIXLVzEXEN74bfbGNCDVfHW0BPr68w1wl8OP3dMvUCZALA7DajgxCMho382Ny80y7
	iH8zCSJvTi6cmCTx5qe2+HCb1ZIEuUgpNADUpZAHp9M91JNWATbn5/374XI5t5XrFB0fR1/sD1Z
	LZqrU0XQ4ctwjoUEt5mC4TkkuufYPzSg6MwWtKtWqq/vXLTk3549gsHikbCz2i2gJ7e0p9VqC2Q
	qXcQUqG9b04vD4zSMdfJGbUIZwCNluLBLInBU/KZ0TvWK8UM80+nUh+pIsk0
X-Received: by 2002:a17:90b:2407:b0:3b5:728d:2d30 with SMTP id 98e67ed59e1d1-3b5728d2f81mr7177799a91.40.1796144921868;
        Tue, 01 Dec 2026 09:08:41 -0800 (PST)
Received: from smtpclient.apple ([2406:3003:2002:639c:cdc7:5dd9:6daf:e8c9])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde797af60dsm18619969a12.29.2026.12.01.09.08.38
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 09:08:41 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.600.51.1.1\))
Subject: Re: [PATCH] interconnect: imx: Hold a device reference for main NoC
 QoS
From: Yige Jiang <yigejiang86@gmail.com>
In-Reply-To: <aw71FFXhTWEVqUm0@SMW015318>
Date: Wed, 2 Dec 2026 01:08:27 +0800
Cc: Georgi Djakov <djakov@kernel.org>,
 Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>,
 linux-pm@vger.kernel.org,
 imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <AD91653C-3173-422A-A77B-6A9A0D4FEBE1@gmail.com>
References: <20261201183829.474c6efd48b8.imx-icc@gmail.com>
 <aw71FFXhTWEVqUm0@SMW015318>
To: Frank Li <Frank.li@oss.nxp.com>
X-Mailer: Apple Mail (2.3864.600.51.1.1)

Will send v2, thanks for pointing this out.

Yige

> On Dec 2, 2026, at 12:25=E2=80=AFAM, Frank Li <Frank.li@oss.nxp.com> =
wrote:
>=20
> On Tue, Dec 01, 2026 at 07:22:42PM +0800, Yige Jiang wrote:
>> [You don't often get email from yigejiang86@gmail.com. Learn why this =
is important at https://aka.ms/LearnAboutSenderIdentification ]
>>=20
>> imx_icc_node_destroy() drops the device reference held in qos_dev. =
For
>> nodes found by of_find_device_by_node(), the lookup supplies that
>> reference. For the main NoC node, imx_icc_node_init_qos() stores the
>> provider device without taking a reference. Removing the provider =
then
>> drops a reference belonging to another owner.
>>=20
>> Take a reference to the provider device when assigning it to qos_dev =
so
>> that both paths own the reference released at teardown.
>=20
> Move this after ---, needn't log into commit message.
>=20
> Frank
>=20
>>=20
>> Tool use: Codex helped prepare the commit message and check the diff
>> against the interconnect tree.
>>=20
>> Fixes: f0d8048525d7 ("interconnect: Add imx core driver")
>> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
>> ---
>> drivers/interconnect/imx/imx.c | 2 +-
>> 1 file changed, 1 insertion(+), 1 deletion(-)
>>=20
>> diff --git a/drivers/interconnect/imx/imx.c =
b/drivers/interconnect/imx/imx.c
>> index 9511f80cf041..f930a947a622 100644
>> --- a/drivers/interconnect/imx/imx.c
>> +++ b/drivers/interconnect/imx/imx.c
>> @@ -124,7 +124,7 @@ static int imx_icc_node_init_qos(struct =
icc_provider *provider,
>>        struct platform_device *pdev;
>>=20
>>        if (adj->main_noc) {
>> -               node_data->qos_dev =3D dev;
>> +               node_data->qos_dev =3D get_device(dev);
>>                dev_dbg(dev, "icc node %s[%d] is main noc itself\n",
>>                        node->name, node->id);
>>        } else {
>>=20

