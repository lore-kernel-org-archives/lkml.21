Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112232;
	b=GWBi/JHtdlT7m7sHuK6KH/3UaZxcNWWKUdXyGcI7ffbdaW1oRfzG0fsKXDYKJcZrR4jO
	 ypSR2VupmnSyAVgMsJuHbp0yW4kmqW/mk2OArErS321ZNG+2FlmMqsZdAJNEEUsp0xj+E
	 IJEFUc+65KLADbtMetsawmEA5Gyv+V/IRzWUomKb1AkToJ1DBBFiiDkWLKiblrk9KBCIg
	 vdHm3npkTio/AnvTHJqd5h8Va+euD1liE8pRWwOP6Ov9BuE7ndh4bnZNoxMvQpLwnioYz
	 n47GXUFc8YHendDImQrGVW5kQOdhbwbApYn1HRwA97AmlY3j8mxNRafuMcC/GB9/+6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112232;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=Twkxbqk9ppVKReu0L3B5443WNzlhE6cxmESev5Lqyl8=;
	b=q8/5wF5RORJz1+51veZ6PvZqqcXIBRpjuCeHfrwvgDrTjMWPOyOvViBbIR9HkZfyukwj
	 Ht9zSTdN38HG324bnJogwr+BmwqQ1k7YyelFqTA8gDiG/Ie3JNWU4iOXUBjVihgg774TL
	 6eyKf/Fit34o9rz4nLB791K988XGJAvtnacR1XwGj9Gk2vDwz/WSs7s3h8WrR9BXnNpuU
	 qp8dBU+Q6g0rR1yO4KVbM/g+K+zBpSfThgggKKNAZCAkoSCtOa1gI9RLCaj19gJB55S2b
	 Pkyi9TAiwTNsHN5uBrZE3OdoV+ma1yrtP21H1aBBIvHoKL5VVXRVEeqAe3qhEyUX2Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=ncAL3h6d;
	arc=none smtp.remote-ip=212.227.15.3
Received: from mout.web.de (mout.web.de [212.227.15.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F5C7606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:37:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F5C7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=ncAL3h6d
DKIM2-Signature:  i=1; m=1; t=1798112229;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:YGwvLvBbq+3gB829YDcHsJgIwhKo
   wBuYULI6MFgB3QylpNZ6hDPRyi2HvJOjgNvIdU8I4oADxU5bxNF19ynL1U35lCrLuYA969f2GjA
   PHvzxCWkYmJPTGmM0kXlEqLDRsjnCFwZnjK85LJzUDBeZiLthka/WoiYdc/h4RowIUg3D7pPEar
   9NajkDX8wEUM4NAiaj+970Nc6ul+q3O3z2MkAx5QvvtMd6Jw1YHHjUOc7TTsC5t7qbps/YLOdqv
   OCO+QvFKlTOUI406ByodtX7gxEruwljcvnCAUpYImqa6z+rfw7G9RLNxy7DQw43DbaLkhuSNj7p
   ENPuvSkz6CGoKA==;
Message-Instance:  m=1;
 h=sha256:
   xOH9itZn86WAy5mQTaFs0O6d/jbGlxLv1lgvEQxdRzY=:
   IFvdj+qsZhMKcV055fiBWhKIrwsXW7PheJ57m68uPO8=,
  sha512:
   t5oUfxsxPmQGojz4QVVV5gTZuh63iiHqAETibWj3X4ue5U7x76eI/aZCaP3JEW6wFnC3tUKUI+m06M/fpTQXaA==:
   8Znb4+38JNwT0mD/ZU5xjWeDYXXmjmeCJrudkkOqU9WkLoB34Z14wM1QRd/7MSLQMzVx+gTXSfGWboAQFGi/oQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798112202; x=1798717002; i=markus.elfring@web.de;
	bh=Twkxbqk9ppVKReu0L3B5443WNzlhE6cxmESev5Lqyl8=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=ncAL3h6duz56LI/OXWT5hll3w1E8jSwXhqccXuBIxKfldphkwdqyC9V1cgmkMjE3
	 63i3rI//PqGTry1MZEkut16wx740MGfE93lF/98hF/ITSJfa2i0vroU3mc6y+B/pG
	 2I9188tfnK8Ij8RI9AAIaWkgY+k3JZM3ZpmHrZ0pKg6u+EiJobW0vC3TMp1sm0Xcy
	 vJJfqMnIakEzci6vNp2uQ/QBoc4o786gLZgruEg/dB+w8kE4qV15dT2tVpZ4yN6T3
	 uRjohZEXSKYnMqyIAL+EN25JrTg2ty5zJ/AGvBzo64XdDvHR4J3ixEknpbwPyUeMS
	 G2Lf9E/y/SzSIbRJBA==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb006
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1N01di-1ybZ8e1lbi-00xFI8; Thu, 24
 Dec 2026 12:36:42 +0100
Message-ID: <b42dfef7-fb55-4c9e-b59c-3037b7ec90de@web.de>
Date: Thu, 24 Dec 2026 12:36:39 +0100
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
To: Guixin Liu <kanie@linux.alibaba.com>, linux-nvme@lists.infradead.org,
 Christoph Hellwig <hch@lst.de>, Daniel Wagner <dwagner@suse.de>,
 Hannes Reinecke <hare@suse.de>, Jens Axboe <axboe@kernel.dk>,
 Keith Busch <kbusch@kernel.org>, Nilay Shroff <nilay@linux.ibm.com>,
 Sagi Grimberg <sagi@grimberg.me>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org
References: <20261224094732.2312887-3-kanie@linux.alibaba.com>
Subject: Re: [PATCH 2/2] nvme: handle sanitize asynchronous events
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261224094732.2312887-3-kanie@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:nruxTfILNi6kSp7ULtAsKJaolBbF8HRCz3yaOM4w4hN9fZa76nB
 /2+kxI/RwVYx3dqQpLae8EIGTDbC6cokCY4kCTscwD5dhvms5N70irvAyr840cOc3DQYroZ
 GhJWFeB+sunzn94wSsYNvDBLJjqNo4+qps/YAxtlKI2XO8wyUeBeEQ1fmDv6Ntc+d6nlx7H
 FL+DjzB854TW//Q2iVnbQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:Si0zw2ZdiUA=;H9ip9g0ULQeh36fl9mdI3INv5qZ
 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

=E2=80=A6
> +++ b/drivers/nvme/host/core.c
=E2=80=A6
> +static void nvme_sanitize_work(struct work_struct *work)
> +{
=E2=80=A6
> +	bool live;
> +
> +	spin_lock_irqsave(&ctrl->lock, flags);
=E2=80=A6
> +	live =3D nvme_ctrl_state(ctrl) =3D=3D NVME_CTRL_LIVE;
> +	spin_unlock_irqrestore(&ctrl->lock, flags);
=E2=80=A6

Under which circumstances would you become interested to apply a macro cal=
l
like =E2=80=9Cscoped_guard(spinlock_irqsave, &ctrl->lock)=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4/source/include/linux/spinlock.h#L642=
-L645

Regards,
Markus
