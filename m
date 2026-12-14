Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797272308;
	b=jploy64nln0NUT3psxTa++zedcIhcQ47Pm/h03pw7IpctADO6PYlQa7p+dGqHfjsmR/+
	 fd9XE8RlTNwJfwlf1iwQykFqSrFjvY9SWhr3DbmkJIV0Z0fn9CuEn1AqoMXbMrPVGWF3I
	 4aCtj3jwAqN8oCOuwcUoIT4w1ESoIPojkYufXuEVK69QzVYOuinupiaa1rGmAwk0Ryo/M
	 cYKu2tYNaS+rCP8JEmE+waYzOCe/Egj0TPFOKFvhx9Z5lmRYjiyPGWGqH5fwo6Y9CRrNp
	 GTCAweqZqV2sZe1iEct/YcmuPATZF7AtsMkYbr866QIWQFe37GerACFWGpVpO9rC/GQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NRTQZSdQMiLv84qB85COD0/p6qwBWlwCSL+Lb4Ke2X0=;
	b=xDMKKsivSyydz4qhIMmx/NQY61TfHrQ8is/uYeSG7fuiptpTXe1VhTOuGYz8ESDcBWaS
	 q4bLwtQlCkvt5ktt7+t0OJrwVeDGbwekRx/U+9GgK9MNKL9JENHKL4V/OZyvAldtN90Ap
	 k97KGoJVV+wrpTGEdoFIR9ss51iAc3euGtNyiGqQxmaXF/iC20rQYovXcs1uytSC699mS
	 BiPwPc+JrA36fJmemzJTDBmCkDHyJHl9DEuXDTIU9nQH+dheTsdaWQreKRjuU0/XNJw1M
	 b8oNSpZB+fMLOfRVLPYDGhzS7IW/ERayzfBtyctTzBJJvVMJRn1ihidVMSuU+k/3MtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=I8YZabhi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6C39606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:18:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6C39606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=I8YZabhi
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55c7445cf85so10521cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:18:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797272307; cv=none;
        d=google.com; s=arc-20260327;
        b=IXCBKG/3FgVeaHSV08esfJGA/be9W4T9ZsFRdeZlTxLo8OfxF5RGWvZwQ3ZfGOQ75o
         U9zu20HvKvkUR8eUyQTD7fdQ4LZU+f3UodcuYr6ampJpd9LY83rhcpJABw8ZLnrWGdrO
         XRxnlTD+hs/+xuzgJYInVifqQdU9eBEUvo3jBhYp5jZB6I821QuC/+Aytgs3tvxZhNHh
         i0hwzxSqRDXj006YSTvtWOn3n7JvcPiorSlVUnZh7QggLA1TcU6Z9LhxwzBs/7CpEyVH
         ekzRiFUeXnCqiB5HRQKlQPgQ0d3E4FlZ+IP6DhCHGpGtChbSWMeNloOzplq2V7pueBQG
         KDeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NRTQZSdQMiLv84qB85COD0/p6qwBWlwCSL+Lb4Ke2X0=;
        fh=6Lf0af0QtzO6GyRWJKzW3jfKrDCjk3J+VTV9dsm+kMY=;
        b=qxavJWnKzfuaPreCx4drx6z+RY5wdZGzKMmMTpDTYmLKp4VXXrW9XliD6Ocx41uloX
         eL3AzYVgb3fQTqPyGs/zk3FI1Tj6cPVvnyS2i4fc2LsTa2AgiVmDLz2nTQn+nqrw7hxj
         JfeR7sDEYWzjGxTPODzuA/a/loPWD/R5k06Dl/jCmoXsHRu6qjFc6XFI4wGbahHGRxWF
         H9qKe0kOC2eC7C1yqXVuIqPvUqBsaHtK6bm8f+sgcX9uPk0Xw/QxvU7ckPwraTshOI2H
         o4CgDBpu3s1kwVfKP6hxmKXe3WcDMGWkggJD4n88VIH53J7d5FOtyhjA6uuWsbwYw3S+
         46Bw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272307; x=1797877107; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NRTQZSdQMiLv84qB85COD0/p6qwBWlwCSL+Lb4Ke2X0=;
        b=I8YZabhiTAu4ZL93CTpox+/p7SoWhjbi7WXVSHYOCS1dqldlrDcp9ucDae3uXk+vP6
         7oiPRJIGHmCiG+8NBaX9OkPjf9bMdh3RL3lq/JeDV1X4IYv3tUnbSpSt4uuaVwSI9XIX
         z0kbgkP9gcf3TjJpGFWXPoWlF4yPy4/gS6SzwZmOBX1vVZv7wiVokIaGKEAxQ6q184A0
         6tFXS1dlIXTz7MBt/ZOBMsp0Z46wREqrPhwu+HfdxeeC4Wks1gGPo7rCevdwVMMEWt5A
         XO1HYyF+4xG/2+U2kdEhAGhC4W/E72sND03RKRgztvE1P8L/mbkO7deAS+OvHkHdvocH
         ct6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272307; x=1797877107;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NRTQZSdQMiLv84qB85COD0/p6qwBWlwCSL+Lb4Ke2X0=;
        b=xpQO15f3r2xuhDUMCAxAZApsAB1ycBZJbqppmyoUKibRm5OZpButGtSrum0JfDp6O2
         FWdz3O0A+N4EiYR17xXpqW5eFmnmFlp5EGZEgIdFPSkWaXj9dDDXicvVBvVAF41v8EQU
         959jE+7qFN8BdDI0lnmxo6x+WmxpfGaam/F6zkhxTnN66ZO8P7jtNTd3ITB8EtlDBo5b
         YBPfrK8bquts2PnvWaLV4KojsURbsHqIfTqnC3uU7E9CNiOLNJFWsTsdPOfDe60GVIXE
         NKpwLDvS+iWCfPMiMvtbiBKMpVR05wTjbHD9kO6eFHb/dxAPzsjLj6FMO5vQqHp27WcI
         Sg+A==
X-Forwarded-Encrypted: i=1; AL+hErE+XGB8IkQIx5lI/MRQVy/Q8MI9+pN+Cm1MxPFeziYxO8JQDkGSrSkNwOd0p/s7Ad5FZ6KddHDXimuaxLk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+OsYRloTy+RhjV1aBNwzgQW02vY+nsSm1G+pJoFMfC+VeJS3wz
	mSU2RJ/jKYzoBFKm6uw4PqU+jyOxIJGYOXRHp6pNL1CxilGSpZsh3YPnsm70vUirRX9Q1TlVikm
	lXwaEO2ViINDPAlK6jXTENYHLMV9RgXw7ybATWwRx
X-Gm-Gg: AZFdTZedT41pY2BsGMcI+NpvYc4UgpT1Hdr9mLj2LSxp+ODj1kMWOf2B36Up/niCXt7
	Yi6pVDph1BvL7edhXAvTe07UDX7/WMdncQTfQYVAVm+NhQwGl7ub+qVdrpW2Za7r5xpcf7mAJKO
	g4Ibly3yOybY5TSUlx/ofK/giJ4WQCYWleYYYW47aY4N4iM0Ak1KfiNDbTf0Jml9XSj9ocdBQ9b
	NOgZZAyvx9qd0KIeWP/twaXHEO2/o75u93C8WopvKA1Q2x6hxVYjz+9zeWJgTHMAllIwphQOVZU
	ZPFKcB1PVSdkF5SB7Q8nEeW6yCMpSJQoZbYz0GF8MubfnqJAnEVQ7E63K2SPNZbtBD3LJiw58LE
	Eltv3nJGq+bgIOY2ohyaV8yDyZ9jz/j7OoQfv7sel++wXR1cAXNT1JuI/1+HJpUXYDNqmwv2nQc
	VudjIz2SS4FbZHo30yXjU/UgOlDkNQFNNm+OLHRDrvSjr4gKw=
X-Received: by 2002:a05:622a:2516:b0:534:313:9b4e with SMTP id
 d75a77b69052e-5602f37f410mr121191cf.5.1797272306312; Mon, 14 Dec 2026
 10:18:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130012354.1894611-1-souravpanda@google.com>
 <20261130012354.1894611-4-souravpanda@google.com> <n46owf63uad6fg6bk5c7c4vgshp53lef4axpffr2u25zzq34rw@ktwndrysdldi>
 <CANruzcTZZhrkmczVD_gEG89odJ7ahBBOZEr_nsd+R+2vyvPJLA@mail.gmail.com> <20261214-punkrock-befruchten-wahlgang-bd0d71b822a2@brauner>
In-Reply-To: <20261214-punkrock-befruchten-wahlgang-bd0d71b822a2@brauner>
From: Sourav Panda <souravpanda@google.com>
Date: Mon, 14 Dec 2026 10:18:15 -0800
X-Gm-Features: Aa3M54qU0SJax-iiARVMTNrJ95TjJzyWW9RUB9VjDdMaG4o3iqsgPsjUC90ay74
Message-ID: <CANruzcRKnGVyHQ+A_hKrvOSstpTALKveT0Z+-_R7=pLREQAyTA@mail.gmail.com>
Subject: Re: [RFC PATCH 3/5] vfs: allow fallocate() on character devices
 implementing ->fallocate()
To: Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, djbw@kernel.org, vishal.l.verma@intel.com, 
	dave.jiang@intel.com, alison.schofield@intel.com, 
	pankaj.gupta.linux@gmail.com, mst@redhat.com, jasowangio@gmail.com, 
	eperezma@redhat.com, viro@zeniv.linux.org.uk, iweiny@kernel.org, 
	xuanzhuo@linux.alibaba.com, shuah@kernel.org, david@kernel.org, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 3:38=E2=80=AFAM Christian Brauner <brauner@kernel.o=
rg> wrote:
>
> On Mon, Nov 30, 2026 at 10:08:28AM -0800, Sourav Panda wrote:
> > I was trying to keep the errno unchanged for existing character
> > devices, but being consistent with block devices makes more sense.
>
> I'd keep what you had. I'd rather not change the error for all other
> character devices. EOPNOTSUPP might cause userspace to "emulate it" and
> that makes no sense for e.g., a tty.

Gotcha! I just posted v1 yesterday; it diverges from your comment
here, so I will fix that in v2.

https://lore.kernel.org/linux-mm/20261214030448.2826328-6-souravpanda@googl=
e.com/
