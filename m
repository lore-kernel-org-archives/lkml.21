Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523727;
	b=WfTzYycm/dTADPKCyEF+3bmvEmqL4rqb5LOXhTDfueIQORea6FhHfQPd8c498yeisy3Z
	 YfVUq2ovmNOZBsxH8dOvZq/dH5ni1JPcEwucR6PJXCWbQ9AEUS4v3z/6pxYXTGIu9RUoD
	 IcgUYtRcIzDPzQjOEysvDeepUDkOScClR0VGN3CKxe8dm8F7Tul169adY2+BFpiMK86tV
	 fVaQnA1YfNm3QLq2E+iDx4tmriqndVQCFLKWv4sdXePJ0k1tkxa8RKjUmxZOpQXfMsiKr
	 q1hVL5t+VvjKr5ZQRC/O6vtJUptLEnDOEjdn2UyFNWvMyax4hMBQGhh2pI/jHIalIAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=wP26ia9jMSD2cc5QSoEsKrmWVPjSO1270Unnp1jF9L4=;
	b=ObhbHEuOL32H8xNfyR41ZVCcmKWyhPZ1BViOKOc7xaeLd+uaVXL1FS15HINDKLkyiy8y
	 fzh833voZ20kf+npYxWifrfcZuG9nGFqTi4am47B9MOxshh9N+dgfR1BWfo0jxIQnCRwO
	 i3XTB+/KGK3QBr7HxVas21kEpnMrhlTNcoj8TViPkolI5UYBPVHVoYLriAu3ghhjIfLQc
	 ZASvkfG1klGrFii8qZNuo0dHfL+rpeRhaKHNPEfbnJhHPWKVdwbR76fjyEqFja5/KrKEa
	 YN3glU560xTnjOILBV3SD67JQAW0Tw2Ai5H8Y07J5GrWe7J7z4PI14s1v7guJwCV+JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=FkvpSsjv;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40F54606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:08:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40F54606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=FkvpSsjv
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so6051305e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:08:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797523725; x=1798128525; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wP26ia9jMSD2cc5QSoEsKrmWVPjSO1270Unnp1jF9L4=;
        b=FkvpSsjvUC5S5R4mUZpEvKXHPwjpwMzlqpB9DLe5bL56ztc10rQa5mXperxjDy7PHY
         79oym39A4oL3AKYy+qoYljLWGPoXaOT+NAwfLhvBCj83nE1GY+1/u7Ip3rZO2LOG0+DU
         a1zWCj/d9KquXbMzrxmQXB1k3SeiR2EDJSBVZPbA/HBZqpfYfLmlfzdhD03m+wefoDhv
         cYyRO4NBPrvTeIDUuZ3Amw3NMzY+sqhHEOpTCtRD0z08f1SKjtnnWaX3/6sGPoWgSvcs
         LP4KIHtf/qGijqmm5Qcn9iAjCd6zl12IHYFb2PPgDgebadzyCiEOb4Pb1qN4zf+8eOQS
         Mu+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797523725; x=1798128525;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wP26ia9jMSD2cc5QSoEsKrmWVPjSO1270Unnp1jF9L4=;
        b=CnV0ktBrobQRnsOZpYulQ/U4q2Z4C1eIDctdWky1jUgxJsvAqxusRESJbsSKWAZhs3
         QGoBzPJG/6i4tbWYvDlVNBb0MnclGL7BmSHhWjz+YG9zVF8itm+4w1ezyiKLVpKL0YzF
         28sE2MdgRDkB05tQH97CKqi4Gpx/TnjVHXDG2tli35GKAM5c0grkjja/OWsSDw2MB0rL
         TGrp04k273lc86NdNnCWHs7D7smYKlQCcsRWg5UdOy27eDcXHdvHDLGY0B1ykNRmRwMy
         Ui0ldTYbppxdb5Xc+HV6aabsYE9RgBOPdktfHztzYefo0y8ALBKGekU4OyPiK2n00vA6
         LypQ==
X-Forwarded-Encrypted: i=1; AL+hErFAcQYWN54SM7BcTkPlbKrfwq9bymcSBPEFhOaoD8addHTr8kEcKqU4Nby2G4mny6vbFKVy+jzPV6xcuNE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFd6PIYeJDfa50u397UUcqKkq8a2xUgKeMNJ5ea53ttZ6RTuMWX
	TYNW770t+TEkWl3d8xVojMkz1uKps6x9vboIZp8paEDHR3vt9fd/kT2V973TpXZ+br4Og53pBbX
	tucc1MmA=
X-Gm-Gg: AZFdTZc9G5YMyJXtpWbvSNAHfzuwPXYwayUEjFvJQbIyOHG2LNZ6+vIJUuPkRWa/JSE
	Hz+Czlrs5ZX/+eWXh8oZsuSARbdXrJrZguUj2YLHldbUbijFBwW5Z/wptF1xAHOdXnBbeWMI925
	ZxXQsQ1JS+nOtPhsGjPmY9pu31lProRDsgyIrQ3ZcGNJPWUkwujavvWQcSOfJH5LETFnu5IF30s
	fuXYQtDDT3W9jgyo6G3nqQp9kyYC5MheKfmf+BTI6jZYr/ziIq7oxhHO4dJ9bIOtipMZh8gY6HE
	ilWJHc5nGg51YapubldNMih9feBzo7f3nXF5l9g0H0PNK0g45gBRXWY0O9doMwGpAmurM8wQDZl
	OC2sxncyeelixyJ6EytjsUrFv7cAsHPCKvS6vnmOgjFSky79rQz35CCLY6AhIo8fSP70ovhivtI
	7HTAkE/ISkEYhkmkme3cn4OvqVB8fru1ysKKA3FuFxlGuG51aGBQjR3/Ua4NEhBXY8jw2bDKGZr
	ogLunDcRmuGEl3g3G588UufGRHy8dEGTEVv/vFIU8Xb+nivTrvBwUxRXNUbQ6a2McMfPGKRIDyr
	xQLnJcInvsQ5UoBY/sHnpqus3LqwMZwyfU3k7wj9Z7yvhusD799q9nCrhtR6/YSG
X-Received: by 2002:a05:600c:4ece:b0:4bd:84dc:6b53 with SMTP id 5b1f17b1804b1-4bd9e0bbacamr41488625e9.10.1797523725552;
        Thu, 17 Dec 2026 08:08:45 -0800 (PST)
Received: from localhost (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93499b26sm56264055e9.4.2026.12.17.08.08.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:08:44 -0800 (PST)
Date: Thu, 17 Dec 2026 17:08:43 +0100
From: Michal Hocko <mhocko@suse.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: David Rientjes <rientjes@google.com>, Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 0/10] assorted oom fixes
Message-ID: <ayQJC8e90vQToYhx@tiehlicka>
References: <20261202095450.296675-1-mhocko@kernel.org>
 <ffd9a13b-b171-45ee-9685-11f5acce97a1@kernel.org>
 <axBrH2pLIMsyra5e@tiehlicka>
 <ax_yxH0tAFwO0UTh@tiehlicka>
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
In-Reply-To: <ax_yxH0tAFwO0UTh@tiehlicka>

On Mon 14-12-26 14:44:38, Michal Hocko wrote:
> On Wed 02-12-26 20:01:53, Michal Hocko wrote:
> > On Wed 02-12-26 14:06:16, David Hildenbrand wrote:
> > > On 12/2/26 10:53, Michal Hocko wrote:
> > > > Hi David,
> > > > these are assorted oom related fixes. There is nothing super critical in
> > > > there but the patch1 is using a potential UAF for oom_disabled (v1 only
> > > > feature) situations so I've marked it for stable explicitly.
> > > > All these are based on Chris Mason's reports so thanks for those!
> > > 
> > > Thanks, likely best for all to go through Andrew's tree. Unless this is 7.6
> > > stuff that you could take through the memcg tree?
> > 
> > I am fine both ways. If we should wait for the next release cycle then
> > take patch 1 at least. That one doesn't have any dependencies so it can
> > go through either your or Andrew's tree.
> 
> I believe the series has stabilized after some back and forth. I will
> sit on this some more and as nothing is really urgent I will route this
> in through oom branch in the memcg tree and will send PR to David later
> on.

pushed to memcg.git oom/for-7.5
-- 
Michal Hocko
SUSE Labs
