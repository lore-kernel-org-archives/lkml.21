Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.72.192.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894476;
	b=ePrcG4NVsXNU3Oy31CuuRL9xhIn1RRbv/89sQwUfOjw3KokLsKgeRT3iZmmFaxs2nCo6
	 u3ue9fOAVS9o/cWSPpfbz9pBKsPEeHnlDkrC4EZ9KNP7fcg6qAuU6WxmHVIcqC5e18JAH
	 Igw+wk2ot+l8Pv1qHXfbzJo7kRp/PBnaHjARX2pQIhXSJUQz+3ED6PkO4o1m8YVUMvRmz
	 QAYy60OpaRAzYM9bpFMtnEKD1Pqpb83b+lif+oYR8cNzVb8dw8gbOIG7e8IWKwvFfaM/Y
	 f3dQgtExXj4IfYHU5anc5ERU8MzYzhcXALdpa5WCOfibs+/yXyzCclVh5B5EU67Om0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894476;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=wJs2jCFWFrFxGq/oURxzsfw2gn3U0VGOUF8dk8kRr2Q=;
	b=s/+e8erWOu51ChV5UcJo1KX7+52HgOaSfE8xq7/PmgPQUio5L6za6SWUpAE6NodlJX9P
	 l0t/KbBk7yBzc342NbUOZ/HfLkJVyawX4+mxFg4L+A8dud1AvDCt15enRvE3W9IMkAFwv
	 p+EIPbqc0btOn964olpyKzyrLgvlNwUUKgiS/WAWHstNhFHYG1O5gSVQFbuTmJ0oftB0c
	 2gLygEehj9bJv+//HXgY3K2Rcsc6NMZb5B068R95jpUEAOv8W+JpE25zLKo5CN60rIdtl
	 RhZmZPtJEbl1R9PfASN8x6Q98T5q6t/a0swIpVOotUEluoagR8wFu3CPOerwnHE1Dqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=qf1+hAwN;
	arc=none smtp.remote-ip=217.72.192.78
Received: from mout.web.de (mout.web.de [217.72.192.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BF44606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:21:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BF44606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=qf1+hAwN
DKIM2-Signature:  i=1; m=1; t=1796894474;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:fGgNl7pvdF2ZeDkmqk1keQ2KOcH5
   n/v2ZxYTGkqftTVnep+osWJiSnaMwqSL+IWm+4S/ITZjdA/PoK06PX4TEKuAOWw6zukSTeZCNa3
   /4ov2BF4uwsBymD8Dcy2kape6xwv2Yqn+QgJL1N+WX4buxwarDnNkoSUkruofKQR1v0GgA6Ib32
   qsxnUuBdmHZMX5R128qfu9+ucrfdvT+exgxQpu5CRDmAVcgVtejIVHB0NPTBZ4uinpnVPk69ssL
   OaO/MTS79DKy8hVYjqDUW2jABniDrmOn8HVcCx8D1qmw6zIEYDMmZT/d8FaCLMKzQsVrXPwt7FW
   OpvOXi8m6SRDlA==;
Message-Instance:  m=1;
 h=sha256:
   V9Xmuf346+5QdHiHSwoCyFcPTOpIz41ekrArHWMGej4=:
   bcsm/6op0DkTdVq4QITSsfuuRbOqlI6w8HIt8/Xn13c=,
  sha512:
   wih/IX3MnqaGaIaU3cu8u44FmA5joda9wFFST44S3/s3+OPb/XOYnrIgMXaJryF8km1kzmdhqr20OWwDLq/m1g==:
   JHApb7YuFQsEzKmwaxR+8hprkA0oHVlqxa+wlNT9PFTQedhS6JT/+PMHgogIWk1cJGSvDsJKeKvsHWmyZhgJaQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796894423; x=1797499223; i=markus.elfring@web.de;
	bh=wJs2jCFWFrFxGq/oURxzsfw2gn3U0VGOUF8dk8kRr2Q=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=qf1+hAwN9qKXjkqbnSyFCeSRDqXdJmZ2l2KqqOjeI+DVOdlc3uO5QVfp8ojCybHS
	 cF3l8vOEiPQA1A8+MIxCX11VBDJ3+ajv4pW8yGHz9zV8lFCMGPIpm626QrbzsPGUO
	 qUCTTILYGX5oayRFN2JfnGrnFPhs+UBDays/w02Gu/6QFvom1G6v7Uv8wLmDgB8c7
	 zOS4gqKDZyVyC0o8cXcOev5qiGPiT9zO9q2IfzUFvma2Czdj7rZbViK6SYhH6fGdd
	 ucxCABjf0YWSg9TbF6NW2CAEFlS2/BDGKKvTyR4JjHx0ttIqVYm5jTqzoJ0J+DuIy
	 dT/lLz8s3pWycZlSkA==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1N6sFx-1yVRXM0jgV-00uum1; Thu, 10
 Dec 2026 10:20:23 +0100
Message-ID: <795c41c6-03a1-4cf8-9de7-4caffe07ea33@web.de>
Date: Thu, 10 Dec 2026 10:20:20 +0100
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
To: Shan-Chun Hung <shanchun1218@gmail.com>, dmaengine@vger.kernel.org,
 devicetree@vger.kernel.org, linux-hardening@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, Conor Dooley <conor+dt@kernel.org>,
 Frank Li <Frank.Li@kernel.org>, "Gustavo A. R. Silva"
 <gustavoars@kernel.org>, Jacky Huang <ychuang3@nuvoton.com>,
 Kees Cook <kees@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Rob Herring <robh@kernel.org>, Vinod Koul <vkoul@kernel.org>
Cc: Shan-Chun Hung <schung@nuvoton.com>, LKML <linux-kernel@vger.kernel.org>
References: <20261210000342.1841100-3-shanchun1218@gmail.com>
Subject: Re: [PATCH v4 2/2] dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261210000342.1841100-3-shanchun1218@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:0BrN4fws292LESqotc/OIR2hySWkqImK+58cVJsE2xkZl5rTkst
 QoBYUKYUp67DZ2valjw2+pPO8MuONNcC6EaiU0H1NHMme7K8HtiURmBSq/lK4Lgjh0sFNJz
 iPcYYRm5I3p7AaYgKLQfOO6Kl7hPRXVnT2+MOVEeCM7EkbLjFWCVOQLIG1PHP1C6fK9ADlg
 ZroCcQxeFZDUmFqz2+9pw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:PgThJUk8pfA=;GQ771eSCqSo5JMQbmWAP1bnSUzi
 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

=E2=80=A6
> +++ b/drivers/dma/ma35d1-pdma.c
> @@ -0,0 +1,685 @@
=E2=80=A6
> +/* PDMA registers */
> +#define PDMA_DSCT_CTL		0x000
> +#define PDMA_DSCT_SA		0x004
> +#define PDMA_DSCT_DA		0x008
> +#define PDMA_DSCT_NEXT		0x00c
=E2=80=A6

Would any enumerations become helpful for such constant values?

Regards,
Markus
