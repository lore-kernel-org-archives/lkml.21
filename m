Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908738;
	b=24YvGOq+Ogv62RfJ9Ar9u2vBAtC55Rw0U2DkixZ/ralU2Na5WofA4YEkARLvmsUt8UIQ
	 CgqT/HsDSFI4Z4ZdAyu8kix9VfVk1p09uNoqZJw3BPPV7s3FS3FnSPfmr5q0TbPfmyb5Y
	 5yFn6yI0fV5iYIjqeWLsjOd6A6oT30VeQZEgbdyfSlDlNXqLzWBm1r/bQQRM+il1YNJLh
	 OAh2O53zyZx53o6j6UCzJA9mRU2tSyKlAD+8gVJo7Hucjd7DRqREwHh5YfvZEXAWL3nTC
	 Bdq7zosbNk2/c5GivwVqIYUaSm4zPciUclJvDV8Risz2HuQSujAPY5HXkPrZHEBIsqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=DXDuQv0NvPQISD03LpEZCd3CCSV00Ab9GPZNEWoz79U=;
	b=U34uQlW8H1cple3VcQLCmq7DQHW1BVn2GR94Yeb/45WfPNAX8gAGf1GZ/iiyrTHf6UYr
	 oz8R7TAG7QuOu1+Ok/c+4idz5zmdHB4itXq8SCTFIhbJNkyfshyngejkzASwYTgn77sUG
	 XSaP/ypu8IhXk4j+XA3EZKZkkGORhBeNLfyinfwyGuu64lHXCoSBS0gOpPK3OQ2TzQt/d
	 7rs9UH/ZZ9ywMjd38rpCpuza0hr87TQwyiU29+wRj5lLRL/zeZJnuFMeTGFXlY9k9TKqj
	 QTo44tMgqZ+DovNqzSyMH+GFkmqzpmWtIHQgUR9E/HtHDNBr+sZeF/uuH77yZMjtNvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rIgJoytN;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC5BA606A6A5
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC5BA606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rIgJoytN
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-6d68de53053so1592240eaf.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:18:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908737; x=1797513537; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DXDuQv0NvPQISD03LpEZCd3CCSV00Ab9GPZNEWoz79U=;
        b=rIgJoytNP2+qt7TMhyxnXmv/SaE7OLaD7h3JtLyuRp0jzrSLBhTMT8cclQJRhlmHGK
         yNT/YH8eXGwwafxb5iWXXzKJTPqciQlqRqw5DdgnBrgVjbF5ehDzO5OIHKdT7jybMoOd
         NIBXxFcIU/CKmKPckqrqpRBUbjind+4W9DFqYMwLxKcECYGTicjzj4sc3YIn1taKHnJs
         v/rm6DXCaWBXkuPax5B4JJp6UOUYFcsB4b1EFVijixe5XHItC2IOhz8i9KFJt8ePVBFW
         pwKlgh1z7n9C03uvIUU7muwPy8Lvg9i/I3b6e924gANmEHn1kYuVQP2li7dz/Hrt75vN
         Or6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908737; x=1797513537;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DXDuQv0NvPQISD03LpEZCd3CCSV00Ab9GPZNEWoz79U=;
        b=O/ndbzJfI1GZjZG+KuL7oyggAJ4xGjk0peozlDovK988aZiUSKFT5ld+2HXS4Ksksl
         QKhKhqwEyw9LllcD1QuUkMx0xCvGhjyEfQ/vEDT5leTmUm+r48eJZOOcczUxQQOoBbYa
         /wdLKtaBgcHvqTDDkJARUxmA8OfbsfQS+7+xVQnLdWU4H0dRB/VT0kUL00JxhqKxTji+
         8Yyq9aMxUtr/MbB7EO3/1I+URuyQ3WFzowqECJ3FcZ3Ptnls3N4yZ4VnhdYdyhialG8c
         Plq9Mc3b7hBZZeoe8hJnFfnCXOZV8uFOYJK2o9df1ehWPcLKru5/k6QB1nuoTV6HWyfC
         39Zg==
X-Forwarded-Encrypted: i=1; AL+hErEnjiBeNIJmqYy4E0dSfSRuVLs679f3my+WZkevkiGlptgWiq5HXrUc9fHlbKLJETuNCe/qCn49pilLxNM=@vger.kernel.org
X-Gm-Message-State: APuU4Z83WZfdckqe3+ai/UXkjb5rJSXVwCE+GK1eHiOljdNjXUrQRu0k
	qf5aUTXneShZh3BJpa0yv6WQ9+KQbCwU39Qvvz5HfzC4AN6ASw3Tdx2P
X-Gm-Gg: AZFdTZd9l0N4SsKyJ75gQiMjxF5W1o/SK+afdQ3LrJEnKRgx9+eJ40/TofsnMMjXnKP
	qcrvQ2uQ2Pxti3Q3UnZv7GOM8zMBbQ4OVDVW/g2d+rA2Qwue4sVaNNe6qhlpMoywDTBD5Nu8S7I
	298dujsPCmxl2nVlzDdOM38jSxylQXaEcjl18VR4lO6A3ClqQOu4ofsfPjl5GAbERrlGF6mPTnj
	oby8l7wZg0dxFhQpZHaQUUci8uMGHOPIlDjkclk1beOy7bRaXAAZnoR6t7ES1DBNwWfwMo7cBzr
	ENmEyDhTegTB1/Nbv2yrubQPkRmIOSAl6Y4+QmdlsDUXrgUZj+xqFkj4E5z5Oln6eP3gtSD/lwc
	RaAP7lSo+8IZpH/tQnZz5bQqbOE92ZQ5HeTSDt8rkUOTTlLy6r3GZ8QqNVSHE25WNW8acb3XI0W
	FrtnEtBZv1mBHGiysVduqclcrQtZXLiP1VGcKV8uc2BLOOEW9dErmp+a8OJAMhpF2Fic26dMSIH
	rWY3oPAWtpEPOugk7k+poVyvSTPtLWbZVFRXUA9goD+3bWLWfKJTDxj4i3wR9DuQjfLSGP5SyXm
	UVyBv7zeDUydP26m+w/jIKRA4Sr6I+BB8WH1yeXI2mo9FZLWZyUlgWZW87sz
X-Received: by 2002:a05:6820:2219:b0:71a:f5b7:e0c6 with SMTP id 006d021491bc7-71c29c20861mr4970601eaf.51.1796908736695;
        Thu, 10 Dec 2026 05:18:56 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:66::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d936e8fsm5245827a34.5.2026.12.10.05.18.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:18:56 -0800 (PST)
Date: Thu, 10 Dec 2026 05:18:55 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Krush Chavan <krushchavan@outlook.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Shuah Khan <shuah@kernel.org>, Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
	Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, linux-kselftest@vger.kernel.org, 
	kernel-team@meta.com
Subject: Re: [PATCH] mm/selftests: add a test for mempolicy
Message-ID: <20261210131821.3155944-13-joshua.hahnjy@gmail.com>
References: <20261210130042.3674640-1-joshua.hahnjy@gmail.com>
 <d9d380d2-459c-42e9-b0fe-7183f9674a3c@kernel.org>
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
In-Reply-To: <d9d380d2-459c-42e9-b0fe-7183f9674a3c@kernel.org>

On Thu, Dec 10, 2026 at 02:11:30PM +0100, David Hildenbrand (Arm) wrote:
> On 12/10/26 14:00, Joshua Hahn wrote:
> > Krush Chavan recently reported that the mm selftests barely cover
> > mm/mempolicy.c. 
> 
> Yes, I like that.

: -)

> I'll wait for detailed review (and will review myself), but this is stuff for 7.6.

Great, thanks! Sorry, I'll be more clear that things are intended for
7.6. Have a great day David!!
Joshua
