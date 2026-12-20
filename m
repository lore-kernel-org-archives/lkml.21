Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797810514;
	b=wpDzo11lF7vT6z8M3sHod5fqA9mGefBowEHNary79HGSIdt1OPL/DJHy0ORwRWTH6Y+c
	 OaEbDHcqHzmvvhPodA+FEwfTI5JIqUavEJSxM0IQJBqVUDfdUi6Y01rAI3QY4jP5U0KTD
	 KNnACXLgNVvaXZeNJYljgVim7lSL5AUYcpEaVIHVk8nOGFIEfLiGn5CDFYBM0qUdWgGsv
	 ODMsSVL1Xei4P0MzWuPki0c6k118wr8OnFM4pCCkUgP489axULiFUuUDwlxzmayUWE+L9
	 DHceESTHLGoJYZV0IrM94eWW1zg4U38rqr9c+Hw4nztnq9B8KVO4uU1KNkb9ipt73Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797810514;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=qdoivqX0cNXuB41vSf5jYzE8weQX4uqGKOwQjQtn6qg=;
	b=mCvt0mCiUKar0lTYhKR0AOpsXwkzAFIhTeBXdF0+ct8mrC7/qEMuNEh1k8DibTwpSDrl
	 6CrzYjNye78+oTXm8ZciCRHLsn+MEmxfZyzrE6dQEpg3IoPPDl4slTL3znhYIoASnyez0
	 Iyx7RADAxDjVQumQGxATWKCDpLdMXf+gehd48S1uGOHt1ME4K516GjW9hjqAVziHfbmLI
	 TVdncJ4SVH01j12eJ4bxG+VN7zoU8Cucnf2PftG26CvP7yGE6RefajUoz2bYhTIMBoM3a
	 C5VswyLA46D+b3653UKsYi9pZAG4lBchMq+fCiPOvCHvu5XGLzTUn17PEFMdrgWYdQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xgsNH3Uw;
	arc=none smtp.remote-ip=74.125.229.134
Received: from mail-dl2-f6.google.com (mail-dl2-f6.google.com [74.125.229.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44367606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:48:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44367606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xgsNH3Uw
Received: by mail-dl2-f6.google.com with SMTP id a92af1059eb24-1b5ed0cb6c7so1912032c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 15:48:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797810513; x=1798415313; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qdoivqX0cNXuB41vSf5jYzE8weQX4uqGKOwQjQtn6qg=;
        b=xgsNH3Uwl2D9GbEAadG7t05GUkI7/SsihrmS88QVL8LHDwqKxtECFSmg1jKWpBV69t
         QN/lQ8kJx9Dmf6N+FOpyFNGWYEJYR/2aOIPmcbEhC86gQrazrJbSBVDpDjBUe6PZnGwQ
         ypKYISKtWMjBAAAOu5ZQlikuKlwOg9fcfgTVPD8QVI8KRoE+nNzsbTLhZe6Nf0wTiA7a
         o4o5nHq4QoKX4xi405e5Qn8kUSlo4b7FQAPjuLyAFodiz3ygck+Bhaq2APCKCt1HPJro
         Va+T/7EZASGsltkvIDiiYrzU6H1Qyik7eX/bIWbo4G9vxh7Z8rngRU8tP29TXR4oolAk
         SatA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797810513; x=1798415313;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qdoivqX0cNXuB41vSf5jYzE8weQX4uqGKOwQjQtn6qg=;
        b=GaQqRtv/db4XYJHkbmlGXzhTtydDoBNz8bHlEuoTymiwSFo6ObGnHTNDngt61nucw1
         TbfsI+ZuX+OrFUZUZIbS1n9aBfGFk6uwgP7qeFactfDStgGMgSqZsBhyxDotie/zTXEC
         mPm8MmIDaH0CTqS2aL+Vjcmt4pIOa9IBwVlJaRYK8aZgJxfFpRnNfRQ1sXjzUewt5wFf
         acGhsU6W82E9+miNksOat7Kyj/2ZEydr2nIfRPZ4upX+XJr81U3iq2moclbw1RDxLXJo
         ST2gffLGfbTU1uASQrLpYKQ993TSZssGLvZmhGyOIoGbXUjcehfyU4zYxjSzDV3liwQy
         zfQg==
X-Forwarded-Encrypted: i=1; AL+hErEyI5B/dOCKWDZwrueyngwshIHNQuFse6sE7ahI8lQl10HIa/LjTWKssuIML/rmw7Dg6ckVZv7NWwSusYs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNFs7hA7/7eMo3a1gF+6KUXbR/QREQhB1IV8+f5wTw2F08qzKF
	Nxp2SNmsV/g2O3F58Y+qFgS+YEKk3OyU+70N8mAIjRT+REbtAg6+DOCs
X-Gm-Gg: AZFdTZcs/RiyFYWqcwbcpkEUiilEQuY+0V3Yo85vJwflQDFE0XHKkv53KyvbgNUM5qI
	buuEz+UmXq7n/OIy0OorctZVUIFOKbo5Ry4+mqgJBDyeAIojffTzaMcYPEIcQtQ45Y6N/IQf6iV
	/JUb67UrfvI/nZx/oXynPapxgjg8btdiEXgowj606OVmi6CnaOlmQV2EwOcI2hF2ifgG1mqAU/C
	votc/BOdAha9vXkW3+4OM/sWHhEuqxxVzGP0Jt7PgwPVi+BTJObN0jl/xOnAjCr10+cjIJrHOq1
	dHlPVkrMt59XnFH9BGAauOIxTmxtYg88nhjaVdWw0CRQqWiNmf9wHNIV3cUnE8v6rjb+QMpXFBv
	epV7IoNMNgnsPERXtYDVy7eJWZrZ+yr3/Nr5p6KFj1OEa9VY+pdVFf7DsboJbfigHy7XnGwWUdc
	ahNUOaggrBroWYwqBn6gBlbDQF6iKVsC1v4Pw2kCteUmMi9XH/oQUVY9qtNjUfmgqsIwGJ+edz+
	2GPeM3T0ddCF2QPyK0sZHHvUH5qdBfdMDz5frBtxNXv6yC4Rzk9EF5lfQALEY3k/D4WsmQ+bQrW
	LflWKpNxAblTvKjUz/K8jaxCtdFpCj2HKoeUiiiSwki2g1zX63HIo7g8fU0c4zSgl4MnKEabeTd
	KW837e5dxh1JT5WCAnUZIS7jwurLiuII66b2s4iPmA9m0DhVngTRwnQpdDMrw2quiEwsxiYJYzX
	6zhjT6Wzd9
X-Received: by 2002:a05:701a:694a:20b0:1bb:8e57:ef0d with SMTP id a92af1059eb24-1c14dd4bd04mr5691280c88.8.1797810513135;
        Sun, 20 Dec 2026 15:48:33 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm21118593c88.8.2026.12.20.15.48.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:48:32 -0800 (PST)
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2] mm/mglru: clear the idle flag on folio accesses
From: Aveline Noir <jm5905938@gmail.com>
Date: Mon, 21 Dec 2026 10:47:13 +1100
Message-Id: <179781043307.43889.4209524417477288864.b4-reply@b4>
To: Ridong Chen <ridong.chen@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, Barry Song <baohua@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Baoquan He <baoquan.he@linux.dev>, Brian Geffon <bgeffon@google.com>, 
 damon@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, 
 Kairui Song <kasong@tencent.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Lian Wang <lianux.mm@gmail.com>, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, Michal Hocko <mhocko@kernel.org>, 
 Michal Hocko <mhocko@suse.com>, 
 Oleksandr Natalenko <oleksandr@natalenko.name>, 
 Qi Zheng <qi.zheng@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Kairui Song <ryncsn@gmail.com>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, Shakeel Butt <shakeel.butt@linux.dev>, 
 SJ Park <sj@kernel.org>, Steven Barrett <steven@liquorix.net>, 
 Suleiman Souhlal <suleiman@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yu Zhao <yuzhao@google.com>
In-Reply-To: <2816793f-104f-4366-9fab-7cdc82941781@linux.dev>
References: <20261219-mm-mglru-clear-idle-v2-1-a582530ed932@gmail.com>
 <2816793f-104f-4366-9fab-7cdc82941781@linux.dev>
X-Mailer: b4 0.16.0

Hi Ridong,

On Sun, 20 Dec 2026 18:29:11 +0800 Ridong Chen wrote:

> Nit: ac35a4902374 only covers the folio_mark_accessed() part. The
> look-around and the page table walker were added later by
> 018ee47f1489 ("mm: multi-gen LRU: exploit locality in rmap") and
> bd74fdaea146 ("mm: multi-gen LRU: support page table walks"). Maybe
> add Fixes tags for them as well?

Will do :)

Thanks,
Aveline Noir
