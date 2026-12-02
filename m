Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238115;
	b=mVNmncSNPX5yQSeMN6l+5OAp2Rr4996V24jWDUQOO0C8TODSVC6uqG++szt7AdcUDFX4
	 1gR+AUhdDYIk6FQYEkIjkNTbmbgsnADf8YB91WXjdWyPF2STocnTC4skxr5jtX0siIp04
	 19ol7Mqwnrw+jyqzws9oXC1GAKvQH1IoR/Jtu9tkyICnSev6NVgRnrqGJUsmc1bf5PO2z
	 yyrkdfjl5CjI/O7FhI63m5pT/FEipWLw8L7eyBaf0/nuRKeomtwiO5yeWkKn7uqQWRS2m
	 tqP12yNObz/JpVOZMNHuJQ1Dqynk4Je/22dp5OtHpFZkPhuroAeFEB+zIBwyX2Fe6Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=3/CVzTXrtSgywVumqpOqvFEflvRgmNKU1IlN3kjtUL0=;
	b=oNa04hCp0nvInHHl1VHo46X0jEIR3oN162ym/yzcVjui0Wjqwb3PkK/WFa46kPFUabHX
	 ygVyTQesbW0cNpIpNylQkrRAuLlZqJvHI2/pfnu0DnxjMBFnTxQQHJ5g5onTiM3bJK+yp
	 Irwk3iO0M9WguxdocYiLgBreZUd2nscPdiXilnF778aZjXhkX+m3SodmOMmivyDUq0OvT
	 hD9NUgx8P9zi++JubtKJJBIRWo3xPCbaPACF1Y8K5mZefmsC409SHeWQyrB/OZpuwHNW6
	 9I61jFTdSijiA8dzp2+uwcpZPQ8V1GQzYb64RciRghwlJUpp/M38Ku+OAymKV0+G4CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=YH7fdcEC;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED29D606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 19:01:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED29D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=YH7fdcEC
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb606491faso69277345e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 11:01:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796238113; x=1796842913; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3/CVzTXrtSgywVumqpOqvFEflvRgmNKU1IlN3kjtUL0=;
        b=YH7fdcECs4Q8q18o0KJ6Mc9EIbHXDaN8m1smF0qIRs25ENxVA1m28BHDUQ0psCSiBT
         uqtcIbQkeAp6gwcjCZl5hRMgnnwo1IyXuUQGvv1VVUHAb5slvAhx/YK7To6OdcxYWBM2
         NnuoR7AEF7ARW9kPYy2vp2AvbX+8CLpfOXH0rD1neRjGLw8yKxm/EJLuIR9jnfgFg70l
         CItwYgFr/dR72thBFj3gEcZJE8NbXUvXYt0z5cGbzNiG01bjZwDEkKrrMjCGdrVSSSNr
         RBt7sJ3+uz6/xytuKzAnPotKvc0xbROSwmAcGB6c2DFXvM2EYU2tAln6duoxRaVt/ZCL
         ihGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796238113; x=1796842913;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3/CVzTXrtSgywVumqpOqvFEflvRgmNKU1IlN3kjtUL0=;
        b=n5Zi1RGkZ/QK8uD2s10T/mryZmIVoI3PyMrVXlA254Ep4W33JmW3Hj8w7CyHOUG0Ol
         6yWWELwH7h35N9XcfoPhQX9cRkL5sZjkHqOcrCivJ6lAGx0yLElD0QPe8xRg4D30oIDh
         DZ2ZWI4C7aZovX50spQPL8bHEIzKtJcz66GatXKf2wiyAkNRiBv9Ku5WzO1ubvnwI/51
         QTTztWl+0wqLKcQootwB4ynhftPMVGhGix3rQDZjzV7OTWcSv/lRRN+ms3sff940j6XZ
         cnNUngusJSJvkdYw+UGxqdoPqtvBusmibr845RzgxoSeWUBUM8Em9gzjSkE0pBEhADnE
         jrQA==
X-Forwarded-Encrypted: i=1; AL+hErHKCPadCKArGFa64JtM9aJRGCBjnFRYhv7we0QSfGfThenGW4l0zFKUnHAhkui5jjlnj4Y733XefQMIDMM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+HjWQtm1r3lALpZ6707VkxGy06qtVoS7Ig1s5oL4lrjUD0yByi
	MrJzrhTjYs2Fd3VA9kYgKUOFm8pt7Rd2N7eL9tZojLNvIsxVppyNe+0FFi41izh/4Cg=
X-Gm-Gg: AZFdTZchB0Fdzd2Q3JNDUddYEeoD0C1y5r8JMLZAOU89en55DObFo7Kg/GEKhjcQWD8
	HjJXi214B+dtLAKm/9lFHMItrcyNWp46JPAKYWUCTEIXYyeaIIvBPEqlKpHBPBKZXPa2uYtxwH+
	n6whd+dRi2SUUJ6OcKuKlDzDcdXAvp9qdb1qzhR/ZGdylO/CzXY7HOmsmRim8kSIsUTj186HB73
	nfrORtbnxn8hoKSKzyctpMwGFSLXwuF672Y7qCyyrygsxAoIr7jMdlVOKG0FNPBbgWJ8mxzhBKz
	ZQBju/mVizA2eYStXs2mp71qfhUY2MZaL2wWhVQtHlTdSOPyKxwWP13KjLwdvX+wQhlu44R4XHC
	9oTvYEsDXSQg0MCmqmzWRpPbtlZDWx08v7KJ4Ej/fG6ySgsf+HOubfTjEaV4OLH+yEGNe5pFDOn
	CVTmrcnXt9dihvjeixa44LBbB+PrC/YSCtQClHfV9fqql1SxsVgNpGnpD5DZS/U8HXZkzBiHJNc
	zdAfjtOG9oXOfeWbuZcJezlAKcqseurB3wDFLLDgGCgtoMPvg/cLO+69Koaw5oiITdBEBJnFam2
	QpjLZoo0TSHuamU9raTA4p6FDkSjtfnrif3887k=
X-Received: by 2002:a05:600c:638e:b0:4bb:6c5e:b006 with SMTP id 5b1f17b1804b1-4bb887e265fmr775913025e9.3.1796238113446;
        Wed, 02 Dec 2026 11:01:53 -0800 (PST)
Received: from localhost (109-81-21-11.rct.o2.cz. [109.81.21.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbcf2c9e64sm59801215e9.3.2026.12.02.11.01.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:01:53 -0800 (PST)
Date: Wed, 2 Dec 2026 20:01:51 +0100
From: Michal Hocko <mhocko@suse.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: David Rientjes <rientjes@google.com>, Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 0/10] assorted oom fixes
Message-ID: <axBrH2pLIMsyra5e@tiehlicka>
References: <20261202095450.296675-1-mhocko@kernel.org>
 <ffd9a13b-b171-45ee-9685-11f5acce97a1@kernel.org>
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
In-Reply-To: <ffd9a13b-b171-45ee-9685-11f5acce97a1@kernel.org>

On Wed 02-12-26 14:06:16, David Hildenbrand wrote:
> On 12/2/26 10:53, Michal Hocko wrote:
> > Hi David,
> > these are assorted oom related fixes. There is nothing super critical in
> > there but the patch1 is using a potential UAF for oom_disabled (v1 only
> > feature) situations so I've marked it for stable explicitly.
> > All these are based on Chris Mason's reports so thanks for those!
> 
> Thanks, likely best for all to go through Andrew's tree. Unless this is 7.6
> stuff that you could take through the memcg tree?

I am fine both ways. If we should wait for the next release cycle then
take patch 1 at least. That one doesn't have any dependencies so it can
go through either your or Andrew's tree.
-- 
Michal Hocko
SUSE Labs
