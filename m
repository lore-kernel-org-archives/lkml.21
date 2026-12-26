Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798320591;
	b=YMPctnxf5zVXk2hAC6UQ0L3mvkNSBliW6fbpJO/j3PhSXlrTuIx6WU8Hp+3M611t6c7j
	 JVZeAzcKBfjDVZkfL5nSBKAifyXdihXJtjtdF09kjZhBLetP6sCNY+4SqNAWVKptOq26W
	 z8wdC9GfZwP0guD6HXqlcIyo8Y7qH020CfqAq81QYRUFZEMosAOEe0Lt7jcAs8VVzsaIJ
	 vmSROmYZzClyZcZYEuUSSCXMo+9HOIEypyq1YXxc5DVt81QitONOqwM38cXwvllYGMN5L
	 O8RIYhj/Mc+gtVn5sAoYtxMn9wOU1JiATkw2Ven44drPFLRjJnLGx/ch6JK8sDmrrDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798320591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AGQpC+E8PYXbJhipBah/sY9ABheEt/mK2WsWFmhsSX0=;
	b=up4lt8JyLYeQV5p8yGNy0OZs58obCbrsgmg8BnaOR52bbeK45T3Z4Za4aVgJlySJmjHZ
	 UsIqNWT33cAHb2djn2BS4RIFxb6uCDRhrIeujO55DUUJzOimEDbsY0bFaTmIsvNihRcA4
	 YD4t+clfymP2f9skP06QwbIM3NazmXXCZEgIgpAROY2KzKfkqRcj2uQZbvmz3rYyi1JyE
	 TR0uyDO2NaXVNb4pjEDmCf2SEbK7O7O2CREszJm658zUZp/SyyMVIVDS0OogL6+1xS1lm
	 MyG6w5qz56NafRzTQQOZQ5EY++5vvi6wkIQQWT6tS4ce8Lu7TCP+cKXfPsLra5Ct6MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NKBtLWIL;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7898606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 21:29:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7898606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NKBtLWIL
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38ab327ff1bso2798932eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 13:29:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798320590; x=1798925390; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AGQpC+E8PYXbJhipBah/sY9ABheEt/mK2WsWFmhsSX0=;
        b=NKBtLWILXeDp1BNFM1vrORoOBhxF/cXygD2Umno6gdg9+bkIOR5EcuuA0ovMwHWpdl
         /2fFxT+WEOcWQsz7LIbzYO1mw8fCLwSmp1tTUw4UydqjyX4U6lRzwT9cUxsFCgzp54D4
         e+K3i0ODmHni9PWQc1QvVMSSW5cUueew0zfH0/eazhmEq/+gDkMRkGAufdbs4dLWtdPv
         LZvUZPa01D1vG+CDHqcmsaL06yF2ga62yEnXIz+Nqap5Rk2yy8ZRVVQ9xcQ/IDT9fkm9
         U7FwqP6ZezOAssLsbbsHA4MtbNEdyUMLxmfpEJUj4iU/TcUame7cLypdISRsvFCmJ2YT
         xYaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798320590; x=1798925390;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AGQpC+E8PYXbJhipBah/sY9ABheEt/mK2WsWFmhsSX0=;
        b=geCOPWV/OjpSJ72zBNxXvfL9r0sLxGcDT0eBk8DygW2/0YfzEbs7ePw8o8BrnRY+N2
         yq3Ws15+OD2y41g3GsnJSoKYjiVOe8m5Dn/j24sgORN9IFDQ3KB5oDKGfjUvmPvcD8s6
         rt0iTOVP4srAJ9pgZi1yaNeu1oHNv7g+gXeSWTEdn7A9h3tgXAvfB6oLd8d5/yPBuDyi
         iqPILoWVmdqqEKLFAZ6EYcvObSFZFoT/7NmXEZUy+9pwSzhMLHRCeiJ+eU5SruUF0oS3
         XXI5a+F62+IUbZWfly4fxclhyWzeM2NbgB/IH871ua3ZuzPEzGm6R767MXlC+2ZW735L
         jBWg==
X-Forwarded-Encrypted: i=1; AL+hErFwiCdFHivrY6Nrribu1aRrs7ehsUMewobOZd66L2oZuUggwD4rp8tiTZF5ZPcKYlfnKc8sW0wV71luQD4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE618nuHpfDcM9Ot/KzZEm0bU+hpb2m2DKKSwsJrPGwmhLKUudO
	LqlHi3lMZNJlCF4Tt92ZG8tk+sTqwxEfs8jeIdSR0HbslvrPj4ax6ulC
X-Gm-Gg: AZFdTZfKha5pfUY8yaMFyAYX/bKxX+iU/pDrToTfQc9F2QIbyoXJtSCsuuiAaXYUWf6
	C7lSK2nOENw2+J1adQOk86vGAXhBAGfH+0cqhDOQeFbNuPmQSuf9RIGxMWAHJ8Dy+bdf2pt0CA7
	hiYVQPHXrsWke6rrLPHLN+3czVrZTfRsvyoN2Z/89vw5b23+Mwcy2u9NGM6za5t/r0F0zfmG1b0
	v4LaXrjiadv6dSAoaFQofzF9fomAhxQKjtUvG9GQhVDQosZAfxHm08/Q56NrEYc7xphgvVnVLqb
	UTcbSYuw71dV9fOKhkXuTb23kWZ/AtBM0q1TridtoZBq36U5cQeMEBfh6HU+oo9CwRqh8WjTR4/
	LOOC4z0wFLvFiAo60753Uzz1ZRy7q0u+HqYhels6uTG+uT+Nk84lAHq070Iu9dahzGnKNrkFec5
	4NW42ZFdp68CNQeof5Q6opIm0TaIbUNWJY89mpkU/Q/umXtZlrr7QUwsSx/sfiPsbl5AjA/9uz4
	+frN4roCwSoRYjMtTVDZMfUBRS+/TA9F3KColH/HszPyAahd0rs9m4XYsC93+GfqwTB9SHWZpKk
	tJvT8eZi9y4aRxBGEYPX7zuJOU0yHSz2Y950hwp2jICF7ZV6bg2vwGoj8FvLRl33Q2SrphLwG4E
	3V4T1gE47Z4lWC1gAsnpvPCdHOrNg+F5rJgih9IFYoFs3jhehQsKr3QCM+VECtyN2/4oF6ywMHV
	WOLe2NimFHE0j3AuNG6Fg0g0o=
X-Received: by 2002:a05:693c:2202:20b0:38a:b07b:555 with SMTP id 5a478bee46e88-38ad4a4976bmr17966343eec.4.1798320589814;
        Sat, 26 Dec 2026 13:29:49 -0800 (PST)
Received: from localhost.localdomain (c-107-3-155-154.hsd1.ca.comcast.net. [107.3.155.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm28440307eec.20.2026.12.26.13.29.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 13:29:49 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Leon Romanovsky <leon@kernel.org>
Cc: Bernard Metzler <bernard.metzler@linux.dev>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH rdma-next 1/2] RDMA/siw: Skip zero-length SGEs in transmit work requests
Date: Sat, 26 Dec 2026 13:29:46 -0800
Message-Id: <20261226212946.80462-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261223112720.GE119829@unreal>
References: <20261222044323.48920-1-evanfengff@gmail.com> <20261223112720.GE119829@unreal>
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

On Wed, Dec 23, 2026 at 01:27:20PM +0200, Leon Romanovsky wrote:
> On Mon, Dec 21, 2026 at 08:43:22PM -0800, Yifan Feng wrote:
> > siw_check_sgl_tx() leaves a zero-length SGE without a memory
> > reference, but siw_tx_hdt() still walks it and dereferences the
> > NULL pointer.
>
> IMHO, these zero-length SGEs should not be in the SGL in the first place.
> Why do we need them?

siw does not need them. They come from the application, and with this
patch they are removed before the transmit code walks the list.

For a user QP the kernel cannot keep them out earlier. The send queue
is mapped into the process (vmalloc_user() in siw_create_qp()), the
process writes the SQEs there itself, and siw_post_send() takes no
work request for such a QP. siw_check_sgl_tx() is the first place
where the kernel reads the SGEs, and that is where the patch drops
them.

I dropped them instead of failing the request because siw already
skips an empty SGE in siw_proc_send() and in siw_copy_inline_sgl(),
and mlx5_ib_post_send() skips them as well.

I can add this to the commit message in a v2 if that helps.

Thanks,
Yifan
