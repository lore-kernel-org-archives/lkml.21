Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798128566;
	b=flvZiXhW9cw8INHECJ1dahd3BU6Ft9nV6Iwd6jt073Efbr1uyuvHXNHaZDoiBAzLS2Nz
	 Wcyfq2JSPChfVtLO5Qq+fQ8o/UJ22JQPqhVXn+IOHivskPDHm6d+PLpDKRmkyzGhs6EQu
	 tbLBVLHVfhQ/gJXkhi/X7r61HCWt1HXjTyf4ATvGqzyeim8jZsNee/XMNitw7u1wHjCJw
	 GmrdaaC6lnEc2FP44/F71tuFJ2M5fazPww/I7vIciMMreLEIwxfPJo/mjhaJ1/cH5Gd15
	 UB3/e2dPelBDENKEHoyklhuSljSTxZSOToHyyO2s9ufPtHY86nU2AASuwUHKwlzDsag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798128566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=fQrUX/9EAS9TiTjPGrPmXLsWvpqnndIsg0LYFfTT9Y0=;
	b=NzSfaoPfm8gUNGT2YXg5frxSEh2UPCrgSkq/r34KoYxg+ipwDhO/3n6c+JbtDy1vCYxW
	 7eE5S7E3NcWAnb9ywy/kJsefxD4nO+VUeAZqQndDPiSdeLmEAzkfv6o2QmDY3mUwe2XUL
	 A2Oh7yYbAPv/f41EEG4UWP9hDAi4ttklGKFlz2SCurY84rf3vnmhwmVsoy9QwLyXegM4Q
	 erpKcDiC6/Pa4iQ0a/Zr/fZBc1MvHEB3AZcIlZvGVD1R75X/8K/cGD326bIhDYNYdtbxJ
	 UUZ2454nYvJU5F/V/RGoZZ4UfW7P6tkXfqbXuJAzay5sz8goiLpVmTRTfcSTG3EBjeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rKZqqu4K;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A0B7606A320
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 16:09:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A0B7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rKZqqu4K
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38adbe81e8dso3738590eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:09:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798128565; x=1798733365; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fQrUX/9EAS9TiTjPGrPmXLsWvpqnndIsg0LYFfTT9Y0=;
        b=rKZqqu4KKU+ZjBI+PXWJ0Q67Soo0gGR648Sb2MWOBMYx1qChesv7elSyLaJY8roiNi
         4dlvvRWIKSESa8JvEwl+51zNCQFeIsQjGojz3y1O6xW4AlDj8jvEM/xVlt/U8mrlGLMB
         xA2GBzKyCb2Lr35lUJoVINODpF2GzmrCxR91lYN4h8JzxLNqTxqit7ZqsK9Mtr/LVRaP
         qGlQ3j7nDRlUBHB1izhGknOzGZmlo4NJ4wAag7EsAYwpQs54HwCxBFXfRzoJltUveGgM
         Jfmu08rz6eKKm8+LXt8iuAUHa/q5iRFULgob4QZqWi69Kf3fvC7Jus5GbCBCqHFV/1EM
         Do5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128565; x=1798733365;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fQrUX/9EAS9TiTjPGrPmXLsWvpqnndIsg0LYFfTT9Y0=;
        b=Hiv1qAYJ0thYv02isBThMnEbZ0s90LOLKL2UFQp1WpfZ/Vjd3QWiVS+Az8u5+DfQU0
         pHJ1W0LMHNHNq3nNHa0i0b1zsrkmk4GHCJqY4v7J+jB8lUf28W3E3k/oM9PWe3pFEbW6
         lRGOpoCINeoDZEOae6P1bDHdbOXOWV+cvDguWJ2/7GgUPbu9dvixQhN0W+17jAiuzN3j
         HGTx10FrmeJEZCgjJyw7J5VlAvN7X3tZkzQsSmI+xRXmLA+9pVwOlW6XMuJ0tHzktzbC
         mDSTCRg8+f+YytKLhAACV/5F0x/qtX8y1WttoEfWPC2qNew/KKlc7/BmFV2/QDLJ1tIN
         qlnQ==
X-Forwarded-Encrypted: i=1; AL+hErEFQ0XJlp7qn3dxfklKHYLWNON+xd6VRw2flluMgvzKBXoVkbE36/3O+N3OoEi5zAXIlB/ESv5d087I+24=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdBIk/spY1IDIvPDWlgYan/yO4FEDWJUqNmqEgBxIbLQn1/zDm
	av6wug7Okf8b3Z1uDdkAcG2bpE1V6KP6L2QmG3TuYKKs7nQnYHcjCZrT
X-Gm-Gg: AZFdTZfbr2eSqsWZg9TDpGKAh/XCulG6cIgAbdr6tjICptCmxpT5wuhF8G7FGhAsm5q
	uAoKRYTnEnadRZZF/DSAPWqu6MiWOYIhlaKAt9ufli9v06Y0l7DTiOQz6+TANIXAUwdg6inRjTm
	PLy1fchPjlJhag6DTEAXaxthW0siK2VrqLN13gvJRiVdlPN4w43seMcgsgfaQ8wWXOw+1yCVsmX
	DIwnr/UMRbQYEChS8HoVK6kGUdgZkldARVGdKBJeQz2qXlIprPBoaNkF5NkOjJ+w9G3exXlBecZ
	OwgeUpjbH0Qm0sgmO5ALZzyMJiqtkPpkBnlSNmXZs3wt45l32eTYaKFdp9FHDlYompMGMKECvXG
	M1zYDiExpXuJzSz1tu+0TXFLHoAtIHOgMc4AYAjkUgHf7ZsBMUE0p/PYVRLE/87K9LmmUQpYN1Z
	HGnc5P4bogvu6mHIwP/7cHPyh9JMrJv3KMWE3PgKk8zRkhznIhULm8FL4uG4hxKNzhVeG7/s0OX
	eymexfN/cBoPQT8zrwAk7WZC8OMcJUrhFZeBaNmsqjTDTsx5rZ/kNdRhTUHlPlRMFK+ytb+NpOn
	4XUDCA8y5SUDXP3yOb92OPvgo+JDYF54iggpgwq93rJ5ZsCqNIuN5ZxZwxpWLLgpBPPhL7PxCvb
	OcurJMsD1r9BIEB0Iplmpx/S/MWNwVWN4zwe/j5z+lDqNwOuKed+WkS+Xs0736lqO4tZxeZHhUw
	==
X-Received: by 2002:a05:7300:6c84:b0:38d:5c0:9b0c with SMTP id 5a478bee46e88-38d05c09ba3mr10324239eec.16.1798128565359;
        Thu, 24 Dec 2026 08:09:25 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm20159110eec.29.2026.12.24.08.09.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:09:25 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: "D. Wythe" <alibuda@linux.alibaba.com>,
 Dust Li <dust.li@linux.alibaba.com>, Sidraya Jayagond <sidraya@linux.ibm.com>,
 Mahanta Jambigi <mjambigi@linux.ibm.com>, Tony Lu <tonylu@linux.alibaba.com>,
 Wen Gu <guwen@linux.alibaba.com>, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] net/smc: update link references in smc_cdc_msg_validate()
Date: Fri, 25 Dec 2026 00:09:21 +0800
Message-ID: <179812856196.1911.14692375808151689857@gmail.com>
In-Reply-To: <40aba824-b56a-44a8-a7ae-fe230e3853b3@lunn.ch>
References: <20261223170145.74857-1-zhuruofan.zrf@alibaba-inc.com>
 <179804542085.3287.8006338285816503365@kernel.org>
 <179804598243.14107.13184745656134319779@mail.gmail.com>
 <40aba824-b56a-44a8-a7ae-fe230e3853b3@lunn.ch>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Andrew,

Fair point -- it is unlikely to be triggered in normal everyday usage.
In our test we injected the failover_validation CDC artificially to
reproduce it deterministically, so outside of a narrow multi-link
failover race or a misbehaving peer it shouldn't happen easily.

Best regards,
Ruofan
