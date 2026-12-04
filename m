Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.245.196.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387500;
	b=LSl5PbbKpGmD83/hpkGbyYe64MLe5u/fD13QRfNUzCrefQReelgIThdBeOZ4NfVrQaEL
	 gTJ5f/f5nZq8PMCOdGDPyv8xYHFeZSEJdBa5qvkrZlfyWSRlmWsM354dy8O8Id4GR8ee7
	 15sbAfnkWaepY+F20mb9BT6GWAIARE331em/qpu7QgM89U6k3C7yWuZEUHILGaom/BEUJ
	 p4skkxa+fhYvKkPDH7biDNGxSxguT+j9r7L84hDBdRstSHceLuMMJpR0Q5yGKq31L2nbe
	 T+LVjTOa06pBmq9PVVzPgzDDWSM/JD3cCTQpofadPb+ozuh7oMTUR2ougFv2pTBIGcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387500;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=R/cTRAsKB6dbgc9vbecR/VazqrcZlGk1YCl5E3F+On4=;
	b=E84Qxs/0ZUYD/0JFlbf4ZfRBvGLSN1sUeFLN5EhV1dzaKJkL1piiqJfW7ZTznRj35Q5z
	 14pv4xnTOxQ8lZwTzAaKU+grxOp9VvYZ/HNRPgV44ihb/xLMxOZGIT6jse2sGDdUpxsOS
	 IojyfgQh9ZILaPYP33vGzfB1y0hnyNw3+Yxeuvzi3Z4grYih6PbYxBptvBXbMhaxlR/39
	 scORKvS3dwOeMvdtCOjJFFOS49RbV/JH1/tV6K0oHTU2XBT81KjPb7aBvAgUVpuX9EsfB
	 8pwDybKLM2HBisAPr1/THm2qVG1griDc9FSM85dpIHU4Dfic++OtWIhAxi4soAhRwhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nod.at;
	spf=fail smtp.mailfrom=nod.at;
	dkim=pass header.d=nod.at header.i=@nod.at header.a=ed25519-sha256 header.s=v1-ed25519-20260901 header.b=WeA4mnsn;
	dkim=pass header.d=nod.at header.i=@nod.at header.a=rsa-sha256 header.s=v1-rsa-20260901 header.b=MtGSRD8M;
	arc=none smtp.remote-ip=188.245.196.96
Received: from calculus.sigma-star.at (calculus.sigma-star.at [188.245.196.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D558E606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 12:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D558E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nod.at
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nod.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=nod.at header.i=@nod.at header.a=ed25519-sha256 header.s=v1-ed25519-20260901 header.b=WeA4mnsn;
	dkim=pass (2048-bit key, unprotected) header.d=nod.at header.i=@nod.at header.a=rsa-sha256 header.s=v1-rsa-20260901 header.b=MtGSRD8M
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20260901; d=nod.at; c=relaxed/relaxed; r=y;
	h=Date:Message-ID:Subject:To:From; t=1796387455; bh=R/cTRAsKB6dbgc9vbecR/Va
	zqrcZlGk1YCl5E3F+On4=; b=WeA4mnsnsV9h08isU3+KKo3RybIe5X/342m7o0OTZzbolTnWyf
	NPQl/AapyqmmroyqFJxz8jG0ZcNR6q5cdxCA==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20260901; d=nod.at; c=relaxed/relaxed; r=y;
	h=Date:Message-ID:Subject:To:From; t=1796387455; bh=R/cTRAsKB6dbgc9vbecR/Va
	zqrcZlGk1YCl5E3F+On4=; b=MtGSRD8MbvzK9kCklpV+64z7v4qn10YDhUtPa6a7DpP4yExaLc
	S2IszTLXFgwon6PEM6Pj4J+Hs3qj7reGWbQRSgXksDGJXuIAZ/DyOz4nYjMQmIRb3xVrHRyTpr+
	cUJzRLSopW+u/A7XCPevCtue+iY020EKCFy7ZlK8RjsiS8mql10yD79ywgvH52LsIPZPQCgZhRG
	sSGcZfCzJnBk37SJ2dZ8KPrBthKhiD9nOzH3xYWMP8hfKmVN05UXnilekleRtYj+Vj8mhilMg9o
	3iR4meQKv7aJ3ubfjA45eTbuYZ6y9ZiHmFqPizVRRwQQVkT4LXYj0E/O4Ct8rkSft9Q==;
From: "Richard Weinberger" <richard@nod.at>
To: "Hungyu Lin" <dennylin0707@gmail.com>
Cc: <chengzhihao1@huawei.com>, <lin.nan@h3c.com>,
 <linux-mtd@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: AW: [PATCH v2] ubifs: account for short copies in ubifs_write_end
Message-ID: <mx8ypjl0.c03c3c6d-5361-43ee-b2b3-4201ff618918@nod.at>
In-Reply-To: <CAGEkeHeazM1+NdjcxVJHJAZ0=2CUyniEyW2=jn1nMgn+Q3J6qw@mail.gmail.com>
References: <20261112135839.6451-1-dennylin0707@gmail.com>
 <CAGEkeHcvJnuSFhsUkKMFMQNsA=Q4-Zq3G6XmDwtca0VcK7zi0Q@mail.gmail.com>
 <CAGEkeHeazM1+NdjcxVJHJAZ0=2CUyniEyW2=jn1nMgn+Q3J6qw@mail.gmail.com>
Date: Fri, 4 Dec 2026 12:30:55 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Am Fri, Dec 4, 2026, 12:12 schrieb Hungyu Lin <dennylin0707@gmail.com>:
> On Thu, Nov 12, 2026 at 5:58 AM Hungyu Lin <dennylin0707@gmail.com> wrote=
:
> > ubifs_write_end() updates i_size and ui_size to pos + len even when
> > fewer bytes were copied. A one-byte write at EOF from an unreadable
> > buffer can fail with EFAULT while extending the file by one byte.
> > Partial writes can also extend the file past the last byte copied.
>=20
> Gentle ping. This has Zhihao's Reviewed-by and still applies to
> next-20261203.
>=20
> Could this be picked up?

It will. I'm just busy with other things.

Thanks,
//richard
