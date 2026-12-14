Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251750;
	b=DKP7KZsnY405gGHNYckYYaF/2FZDVpuCsZLxjv7H88WmgpJpqMH7Whrif1P2TfL+I531
	 hcjD7jpsaVZ/OEBMa9YiteDQI+SDu1ErLwYG0LOZTZGVJSmLkFLttrRkQxZOH78lCH7n4
	 BDnBOUrVuyPclVwxdyXyXOdrEH4By5aDYkBxKiCInzTTV0zhPTb3VMWtGfTFTQheFBE5m
	 tNhzyP3NV+MaMxkCxjYEu4KJQg1hDq819jMNqMVHs+XQ8UCVHwOluydlPs5MBrYJu/niD
	 vjiIz+L1dGGTcT1YWmiFakMlogMC6u/t4mDjoF3wrOLDG5wFiTXPAHg4SwT9YkNNthQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251750;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=C/x1ZO3i7Kbi+cwgE8aZUPdzz5jOwDL96PB2nliRcoY=;
	b=avvwQwDMoU+b4EWOOWGEduNx3WQGG0zz5eLq9HHu1kcqmL7YpvXEmCA2FaJovt3gkkTn
	 KyE+rhZPU7a7v6HitL+UhKouDUjRlnfWWFYqf0MprDhATq/46jWUmy/zol3IxJWT7/XM2
	 WcpMCoC6E3ORtKRdBBwMrO/PN5ZZFGGjkspLRUGl2tlJamzOoswuhfF+NvkbeilNbKaUJ
	 EdRSjkv/xRex/1MHnesAQprCaooqqKp/ZGJOWbjjjFHvoq6nIXfT9vw8xUlKV7smOLhq4
	 UO9GReyTHnd+p2Lew0BQyy4fgojJn7TfmvHf1YpRA6UDVfi11voIH+NeRXLTUiT+X0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Nb9B9PiH;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="Hm7Gmse/";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3327A606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3327A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Nb9B9PiH;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Hm7Gmse/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797251748;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=C/x1ZO3i7Kbi+cwgE8aZUPdzz5jOwDL96PB2nliRcoY=;
	b=Nb9B9PiHaArcpW5WIbAgfGhe6L0OeEghUTfwCUR8KQK7LcUpJRpqb686FeNWX6uC+4RCns
	iKOeHHO/T/kwjjUPcd5YwGCa/fX393iH/81IKtJAGJ4YxBMMWoF3QLrAQOYX3kSS1cbhWl
	A3Y1kTl7AjcutN8hvjvcAiQk8H1z6X0=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-376-HYjhRErBPmmRAxyzuCmMeg-1; Mon, 14 Dec 2026 12:35:47 +0000
X-MC-Unique: HYjhRErBPmmRAxyzuCmMeg-1
X-Mimecast-MFC-AGG-ID: HYjhRErBPmmRAxyzuCmMeg_1797251746
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-49d70f45b22so2087541f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:35:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797251746; x=1797856546; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C/x1ZO3i7Kbi+cwgE8aZUPdzz5jOwDL96PB2nliRcoY=;
        b=Hm7Gmse/Gx/RAM/CB5uzs9mpszzJUlMfkEa3XeCHW+tEGnmOT5h+IFiiSiPHWppppa
         cUUL8X8JFqN6/Adp2G0JixQpeNLhKcz0zPgeFJ9lJnA27ceP6J+BmmO7Pe0tfQ6JzBaL
         avEl0xybwfZTfpxQOJjjmS2sJ/EJwq/c9XhQOs6gB5Cz2pSiwnt8jYQAlKitYuNfKY4T
         utEHyptDOlLQHRgm9AerHQlBZCmtXxCR83McBjEe26pYSZf/YvygQMB4DyvXW7gkoDoV
         zzcthg8QnSiOmsuMk8WtaZfZqVAUuTT5gi6rktYDJtLytRYg5fTFWg7UVPuav5FBw1hV
         KfGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251746; x=1797856546;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C/x1ZO3i7Kbi+cwgE8aZUPdzz5jOwDL96PB2nliRcoY=;
        b=CKJcvMNk5Mdw7HY8kOdCUiNC537eZL4af4LGTk6HcQWtlPzkaIs30V32Y20XZq/DVU
         84v4tCkhCOcPN8izD93WXoe5NULqozGq/+DOtIyHIKNSKWevcWChis2V3H0qQd+uFvlb
         xV1uAbdwEOSqAqKoh59LZS9cOBcW1Z/q/GaQld/Q69IuOAQiZM1z2smqalm3KGtchYwQ
         k/Io+ew7EpxOzIn4QkQwFYbvbDuIJEtIuEM28saxYc6E2/u4VPFgsUr3j/lKvCG6iWOq
         053heLjeMf8z1iOUMz+GVOcEcOBR7tbKy4uWx4ghzmNY8N/2pVmnBjpXbZCYE44QJQzy
         Kiyw==
X-Forwarded-Encrypted: i=1; AL+hErHcSKf0S5xqzP87+IbP9nqsRY3Nc5pTbTQVEjwr0WB+mopy2D28XbSaX7XEE8N+V1c47scmK9FqBYbYQ1I=@vger.kernel.org
X-Gm-Message-State: APuU4Z+hnPkKej38uVxH+HV1SWPnIXLh2esVZR1b0djoOEk+oVQxmXV+
	qJJh6izbp7DVCyCYe9E2HhOkzY0CpqhqBbqBhdPnMc6DXabU48DdFFsohHhhbTartKBoAzmSptV
	SpjX/IqDXBj50Svm1TXZ1SRd7TWuiIHdOqC9Nv0D6wKWhSEsyW6sC7/g2HatWcKXM0g==
X-Gm-Gg: AZFdTZe5IXoVkiIbjy0AS8h0+n5L0oLfoXMuEW++MNG36cNH0BkJEDQWX4AsxKldhES
	GJp5aYuyVAWHfy7ScwxiHIncDKPTKQXmLYuuNBWtkCLZcXSe7CDxYZ2Vzu2a0ND1KQClrLuIcIj
	NQkU6o8hVr8Lr9GB89I3YLIaA+Dn5KRo9CKdG/8mjMsj7xNTCEJEWwTlDM5Yi47n3lro7u8IOab
	irYHrQGBOw/TreDAhdBhC9lusjBA+DVP+2fxay2rH2ULbgV/VxKCVU6xIuH111DEpQuiNdZ5rYG
	tBAFDr0XC9gOGFzqw+o/nwtykj09KmPNxR+blr0UaihG4zISTCzsq3TufWGA/xYH1QPcGTxhARJ
	rqg9X7gAzJJHrR+IGLUOfCSUL7VCIDHdaI0IwkdGqlA==
X-Received: by 2002:a05:600c:620a:b0:4bc:549a:d50 with SMTP id 5b1f17b1804b1-4bc549a0ec0mr75673825e9.17.1797251745625;
        Mon, 14 Dec 2026 04:35:45 -0800 (PST)
X-Received: by 2002:a05:600c:620a:b0:4bc:549a:d50 with SMTP id 5b1f17b1804b1-4bc549a0ec0mr75673415e9.17.1797251745108;
        Mon, 14 Dec 2026 04:35:45 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a781f4asm255098045e9.6.2026.12.14.04.35.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:35:44 -0800 (PST)
Date: Mon, 14 Dec 2026 07:35:41 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Stjepan Poljak <stjepan.poljak@gmail.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Jiri Pirko <jiri@resnulli.us>, Paolo Abeni <pabeni@redhat.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] virtio: Remove debugfs entries when device_add() fails
Message-ID: <20261214073512-mutt-send-email-mst@kernel.org>
References: <20261130192040.1931044-1-stjepan.poljak@gmail.com>
 <20261214120535.786871-1-stjepan.poljak@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214120535.786871-1-stjepan.poljak@gmail.com>

On Mon, Dec 14, 2026 at 01:05:33PM +0100, Stjepan Poljak wrote:
> On Mon, Nov 30, 2026 at 08:20:27PM +0100, Stjepan Poljak wrote:
> > register_virtio_device() creates the device's debugfs directory before
> > calling device_add(), but the device_add() error path does not remove
> > it.
> 
> Gentle ping on this one. It fixes a use-after-free through stale
> debugfs entries left behind on the device_add() failure path,
> reproduced with KASAN and fail-nth fault injection.
> 
> Happy to respin if anything needs changing.
> 
> Thanks,
> Stjepan

It's been like this for years so I think it can just
wait for the next release.
