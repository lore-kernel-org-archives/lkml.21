Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796297828;
	b=AeSAhXSWxBSuJfY5lvu2maiuoxctLHS1RNcUquIsTChgr5ba7sDxGhwGV/dUF15ESrgj
	 +zWU8sSncw1p1oENQdCh9CsbtXUU1218+9ytyKvX5qEbCei7ZJMOPoz97qvoAhIvlzyzB
	 QPXPLD1VT3FhZedggrnmyytBwg8r9d3pZ5AWhko3RUeHu7tujQ2e0ekP6cAaOQJ29sJa7
	 6CnySxFI8vt9Mxy3X/HORMS8au31WhP/NQJuATrNN7xjDva2MS6s1dNeVP3xXwtOHuWmk
	 ZJVUIaJyt6g8LDmhOYj5b3EETAXdy/py0zgAy59MNHKvl4Fyu/ZI3GgKll3Rb9WoPkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297828;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Vcru66dAnMUKqGG2HBM0gACJesoR6cYeChTkF25uA08=;
	b=zoDHFsJ7EOvgD00QI6u0u57AZwxYwScKntBS1JhSsMKXO3NPJ0hqLaYKu9MfYKynE5H0
	 vFCq+vAV6hO+sxdRU4iOLGnNDn/cmf5Xircp7JILtEZfpuvCbI0x+lukgzz3CODCaRowa
	 5FQWN9zWw+5kXxWqI/bx0N2pBoGzuHPYyM4Z8/uRdcGczwhatQFgeLy+P6ArykhBHrUPp
	 UzOhmM7H2CqP0U007Xm2SCdL/bdxWGGXj9f4AZTFBJL4KG8xNeRnWp5ZEx7unqSSh76XR
	 V8Piqjyp4he874opaEADNBjrEsJZQ+mW1qHwuTOZwIW1E8RWMcSHZH3BFCQeUgqyRqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RTh08kdd;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SZHW0gMF;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15295606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 11:37:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15295606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RTh08kdd;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SZHW0gMF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796297827;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Vcru66dAnMUKqGG2HBM0gACJesoR6cYeChTkF25uA08=;
	b=RTh08kddMvRlvhX31hsUvy4WlwNxGzwZR8s6u71+KDJU2uY0dk8ONdVXoFIJEj5U9oOwnM
	7ScP9T/Q2Yr6RfrfCBOvebFcZ4QMafZz2lYvFEuIvOFVd/hJJuD9eBXQKhOD7mLKuGxVeJ
	COQgVj1yNGO2wOiHksiflmBjdEnvfFA=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-511-crMI_uILNue9Mens8bEoSg-1; Thu, 3 Dec 2026 11:37:05 +0000
X-MC-Unique: crMI_uILNue9Mens8bEoSg-1
X-Mimecast-MFC-AGG-ID: crMI_uILNue9Mens8bEoSg_1796297824
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bb6bbc025aso110003875e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 03:37:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796297824; x=1796902624; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Vcru66dAnMUKqGG2HBM0gACJesoR6cYeChTkF25uA08=;
        b=SZHW0gMFSgw7TrjR/jbUALryKGNFuLcH1gafVqChzsRoS032GTr6qaTzlLkbhSQQDZ
         5Ed7m1lYWd6EzrMo2kQcoA2od3+45vhsA2OeyfYjl6wFknv6w1OLbMhRvjuI4xrmNfSD
         wrkl/U7/JZvH4jbO3h6BQ9Yq8ueHNR+rb42BLOAFiORf0ckUdJweY//rFbNYxjBa0Mtd
         aggt5oCz21RrraUxz4Vu1s7qFk0CjW9jMfN0ndjb7v8dgx5CFKr/xefbR5xFcVOXflCc
         K5yypjwxcEj3A4ACqceMPBK4AgzZEbyWHQQVEzVAvVNmsHq7OUbAmgZ6FIxXZ0vvfc1j
         OQ7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796297824; x=1796902624;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vcru66dAnMUKqGG2HBM0gACJesoR6cYeChTkF25uA08=;
        b=YsiUxMTGbd5Yhf93pdYwF//QTzNnPItmEr5FunvNleatUqIWCJnPVJppI5PQ4BBpgk
         6lth4AC4Q5XAtEv8m738R4beHnX2Um0qanWPbwzIZAbh5acdRdOf21bSJGOq/pIYXv/a
         LOkIV2n6vDspYZ+25GRIFcu0vD2tzNuMCfv/BnFmeq0/qPWGzrkOha/ygymRajbuYSmr
         N0sN/lN6N2N8oIZIrPANJ1fSV1o19o1zAGcqw6HTugSB3KnLI8Os1BgJxyyEvPM8YvcF
         aZa1PJ6LdvBQbNX27m072nNrAmrMSRRFT+rnUcPiexu6NdkxRiqHrK7YTBnk/oc5Qkzi
         +UNQ==
X-Forwarded-Encrypted: i=1; AL+hErEmGPDoDunmn9Se9cb+bRWOf05nvlElPTmh6NsbpHmB+aV7QqralRFQjJAAI0YQ6+r3Gr6jbwOW7cuDs+o=@vger.kernel.org
X-Gm-Message-State: APuU4Z+V6cwF4Xxe+Mpbi2KSmo14NBEWd8L7/GRKVuyyCGzvHJGWAkkd
	+WMbsswnFL+ruvG3xX4oE3q1QWR6V7CkqxjCBPkNSmfgqBDa60BOD/Sbn3TzCyibKaZFnkCtMeB
	j2x+AERy7OlqzuyKS5uyfnxhOTl+g2rBsOAGQyo0OGBJnMaK9fNcgHYXt/cPbjkZQ7Q==
X-Gm-Gg: AZFdTZeGk7YHsu5Vkjvjcplf+s1Kzt2SaesrEizOjnUWrxOkLUifiEo9eKxE0bH2mHK
	xojSBAeMy48kbQo6FACbThzfZok6LBGWxEVHA53WHNd3YxyPuglF20m5oK14Dlp2rOnU9SQNxto
	lhqZhG1iaSNStw6dUJ07aqcfw5QOriYSD1zRkk4Il4LzxGhF2XjhnE/df2tGJ5gE7/+0pb2ilPw
	qEQMHuiFgr1vXrYpVZ5Lo0+YTudKFnY5ekEwYVBuwK5+UO2xi5kMoFw5ggJcLKUOTasjEynkPK3
	o9xrXn9SMIGN19Cf7S9gV9W9FTbqz745/sEGSCol6PNgnpZPRNhviu9u64wu4HacLByD7gFnP6A
	yRr8I2T3Yp2qUXEuk+6AKbNFIqBxJjqR8GvlvMDQZzQ==
X-Received: by 2002:adf:ee47:0:b0:4aa:5396:a792 with SMTP id ffacd0b85a97d-4abb514608bmr65859514f8f.23.1796297824055;
        Thu, 03 Dec 2026 03:37:04 -0800 (PST)
X-Received: by 2002:adf:ee47:0:b0:4aa:5396:a792 with SMTP id ffacd0b85a97d-4abb514608bmr65859464f8f.23.1796297823555;
        Thu, 03 Dec 2026 03:37:03 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:153a:4c00:6468:7acf:febf:a046])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b33a596f9csm49534321f8f.12.2026.12.03.03.37.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:37:02 -0800 (PST)
Date: Thu, 3 Dec 2026 06:37:00 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Dongli Zhang <dongli.zhang@oracle.com>
Cc: fadouse@pm.me, Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Linfeng Sun <linfeng.sun.dev@gmail.com>,
	Fang Xieyan <fangxy@xiaopeng.com>, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] vhost: mask the in-order used-ring log cursor
Message-ID: <20261203063642-mutt-send-email-mst@kernel.org>
References: <20261122-b4-06-vhost-in-order-log-oob-v1-35efdba8fbab-v1-1-fc1253d60351@pm.me>
 <20261203035348-mutt-send-email-mst@kernel.org>
 <7b0f7feb-75d0-4041-9660-3b53b6c177ec@oracle.com>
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
In-Reply-To: <7b0f7feb-75d0-4041-9660-3b53b6c177ec@oracle.com>

On Thu, Dec 03, 2026 at 12:59:58AM -0800, Dongli Zhang wrote:
> > vhost: reject used ring batches larger than the ring
> > 
> > 
> > is in stable now, and seems to be the most comprehensive way to address
> > this class of issues.
> > 
> You meant mainline tree instead of stable?
> 
> Thank you very much!
> 
> Dongli Zhang

No, I mean stable.

-- 
MST
