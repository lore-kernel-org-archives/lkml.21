Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391693;
	b=LqGxMsyCa3rkB7DJe3SOLgfWnbXwm3/hDcycBmH872UasO4IPA6NwBPJS2Z75foN43+X
	 ROtW/nKXXgegZwvTtqgGBxMFyrvpnfP9jmWK1PiBMHCHyPMh9APtUYcU8av5Huyc6VAMs
	 bg21+5IgK0dltXk3fNvb5tHfdLOPyIKm0T2R4O8epwizR98FWmPTdDkDPtCeFc+gh6Ti9
	 wqf0uD5/pMdLop4tmQWhuMtn/ImQtfLG5wZavGoB1icbPbUgNtMAXlKz9FvQTqOD+cXPq
	 3al+/QBTjW+X5Uh9ynXlRfCj4M4nFhNyPmqJgEAC5SV90tOr6vSzd9yW6yvzzjXFeLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=FBb56JSYCXfbnI03jo25W7dcYheaF7xJ5i/KmtxNL58=;
	b=f9eOoha19t5gZGSHVAQsq2F0j9nfy56tNZBtDOKYa7NwUFrMz/o2tPHJID2AnRDbYzBM
	 SDJg/NvYnCG56DW2VwNVuU6j3qOuWzd/9+c7RGUjCeXAurLPeYp0AqWIcGRQszK0NAMYm
	 Q7MnJTGVC4w7efhptkCJXzqA4N5TmkqkiFeMI57QIWx1Es6lVQHqp4GWI5N7m9KpWuzqE
	 GXDS7RIlVvXvyibSiVZj3saV0d8pUtlEYaI0JkZZlWRp1QdfL7ehpgUhAedz0cgrCzRYx
	 ZJb37PIwQRWtAm7rrS8nDGd/65SMI6FHBaFkkSZ/VjZ6sK/eZPjLvgaeP+lvepJ3jSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VU5uaro1;
	arc=none smtp.remote-ip=209.85.160.198
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 285E9606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:28:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 285E9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VU5uaro1
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5363b06bcb2so24286321cf.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:28:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797391692; x=1797996492; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FBb56JSYCXfbnI03jo25W7dcYheaF7xJ5i/KmtxNL58=;
        b=VU5uaro1Cpc8ROsEzx2tdPxvCxyrZLoVQEfDqsF9hcCZxK8MO3Q+Z12chKLpfD9Jdc
         Hk6ozESqYnbsyFI8wmUQZvridVUyed/1i6pQQV8cq8MRX8aGD5hbxRRk1lm1RThZv1G7
         YGW8wixw6LiE319BGspgqYgnxmmLAuNH16KyjVOzSYPE4Qx3WsbRDSeCpBfmRythMSFw
         yIHZWoGJOueW1jpOE6jny6nleT/+C9uGbk+iev6sZqvUXk7XLFRdNjOzJ6Zum9gxNh6F
         yWmx8o+XgNLllID9dVzzANyYZH4l7aBKOwbKD7UFbT+84zBLsacyy49DOxO8D2u9BASf
         4ufw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391692; x=1797996492;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FBb56JSYCXfbnI03jo25W7dcYheaF7xJ5i/KmtxNL58=;
        b=qRuqOZAj/w8IbCLqXZiIt689q/DNoY5p4P4BCLMlCoi8FjCVC+nWzFObLCkrzmzgX+
         g7WwOfAoGvonZEJRGb9Ljl+0g5MHchqGD40ljpRCKTINlxGXdClER+OM9iOACsB0jiLX
         BcQST5KZdcXkgKv87naj5JosIPXtj+Qsooi9vw0UvHx7TYsokMKPfCB9HPBBeOINd3Kz
         i363ZTwuZDWfKYIoI6sy+2oerPQoFu5GutOQ91dstBrTcV8fbFABhi0e8wIlRO7xUNY1
         HnQpaUQHVny+MyQP9zhdbRO3cxK9ZZpCj98rWMTN04vhsvm3RYscI15Kr9g7GShOFHAS
         R6nw==
X-Forwarded-Encrypted: i=1; AL+hErFYO77OnIqjCDcMTymwbjT9Vf13IPh+6kYdyY7OVFyVuEzCVTJ02wBirouoMiOqiZka18Qm2TAfxJT2qg0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnLtTo7ZYre6WRNqA8lXxMxA8hnwlxDapr640Ozow+eASda+4E
	DW5sF9vJIawYrCpdIOlTPBIF9t63rerJgiX7g/IdrSPESqKKiKdIgOCJYKwUh6SX4usnA5TqPvC
	QONUTd+BrPA==
X-Received: from qtboe3-n2.prod.google.com ([2002:a05:622a:6f03:20b0:560:21f6:f168])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:e41a:b0:55d:3350:d262
 with SMTP id d75a77b69052e-5603de09b8bmr21938721cf.52.1797391691976; Tue, 15
 Dec 2026 19:28:11 -0800 (PST)
Date: Tue, 15 Dec 2026 22:28:11 -0500
In-Reply-To: <20261210151734.429482-1-liguangshuo@mail.sdu.edu.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210151734.429482-1-liguangshuo@mail.sdu.edu.cn>
Message-ID: <willemb.1410cd35bcf8@google.com>
Subject: Re: [PATCH net] net: octeontx2-af: Fix potential NULL access during
 reporter cleanup
From: Willem de Bruijn <willemb@google.com>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>, sgoutham@marvell.com
Cc: rkannoth@marvell.com, gakula@marvell.com, sbhatta@marvell.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, jerinj@marvell.com, 
	george.cherian@marvell.com, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Guangshuo Li wrote:
> Reporter setup can fail before allocating either reporter container.
> The shared error path still destroys both containers and dereferences
> their RAS reporter pointers.
> 
> Check each container before accessing its reporter fields.
> 
> Fixes: f1168d1e207c ("octeontx2-af: Add devlink health reporters for NPA")
> Fixes: 5ed66306eab6 ("octeontx2-af: Add devlink health reporters for NIX")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

Both NULL checks are already fixed in net-next by commit 6c31585fe795
("octeontx2-af: Fix partial NPA health reporter cleanup"), which also
handles the partial NPA reporter leaks, so this patch is not needed.
