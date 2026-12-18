Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592320;
	b=qU49j5kilqbLSj+ENk3zzgiTHXfP8OBAttLfBDAWhVy/+LVCFJMo6dz1JutHfM59qpab
	 5ENC5iTslQk9dP7pIPtH68G+pk1hpd6bRlRPWN/LX/4e3l867YLL0Z7YXhnweD+cHCRmH
	 PoYD6KOQ2vr3ttw+LIkU4CZUqsO2ya8fVi6O4WoqyzVnrN0+4HFTY+SRmP8YM7u3CeglD
	 G322oJyvHENbXeZ8pFP+xim4b3QBkbh4Y/5UaENjiUz67O6FA18Ylg2RDSYfJG9rmoiiH
	 5i18lJ6KAq1FNuvQ5cvL3Q4wAjH9dtWr2YdMbvPmQaADSRPgGptiYG84JhJDVSg7RDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=i13S1q2GGBdFHNaJeRJ15nhphTmib9bTM5Ry4v3sMKo=;
	b=Tdiz4pW6j+80cxT/4rQo0lQV8Y64EfuG+WonamE3XUnzaD5azAXGs4IyHgaGJrT8qnBg
	 zosebbuaHm410ksenGE4Zffu+7G9A4q7C3qh5jFyfnadkYesNb2bnKkGNjz82C32qsShP
	 anMSigKN8AwpRZMvT8oVFFBWdzJ21TPy/8X8oMkmD3MlCY55l7wK2oHyJNyOyjdd8RQ0M
	 i6rrVkYNlJxfSBvFChdsbVUigsm6JKGBoLk6/v9PQVceCvWxyYchcRGvcjWqRJlFosnM7
	 p7Q+H+h3NbV4LMlTFeZgAJ5PbSs/J6CU/yLu4UzAEIm/BA6neNiQ4SXmkIapbaLqDgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ebhl5yuU;
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63111606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:12:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63111606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ebhl5yuU
Received: by mail-pj2-f9.google.com with SMTP id d9443c01a7336-2f5333128f7so5941985ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:12:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797592320; x=1798197120; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i13S1q2GGBdFHNaJeRJ15nhphTmib9bTM5Ry4v3sMKo=;
        b=ebhl5yuULsLooEe2D7v603aw/CeWUhediZUi3WIQ48I+2onby+OZoYI/CNY8BX5IaL
         wd6RBdiY2yS2eh/+4Xee2qWClRwdsmJfrR8t1U7KVkMGeEAPCISXmBs4cRaDj94+ryL6
         GtxqD8K0UqKcM5LzobVaOm6Oj6Y7Htbg6263T5qQcBDxe0OzkyCF5wTwLT2PxuL24r85
         f9iVwsm8bDo4hRqF+y+XRJDujDbLQI9t/30dDqRCZXAh8KxsATopSdsNvbS6s116Evv+
         h3us8HS9pdefIB5adPxd1ASYYvw6D2o/f63ts+pWL+89LQ3nFnw5y+/IVDgH7ALaQeCL
         S/fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592320; x=1798197120;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i13S1q2GGBdFHNaJeRJ15nhphTmib9bTM5Ry4v3sMKo=;
        b=upg2RwinkW5GdPYDce1L/+Z5/QlN67mFoHfqjKdeCDUDVn1gIxxN7CiPmTcHlCTOZw
         d/U9vQ3B5SkMav07aICpTd+G1QpXsKZ3vOVyO4CifLJqjWPu4KckgkBlfSpDvwyV9xAG
         Q4b5V1sF3cGedTwf6MQw99pNExdsd5p49B3l6o/azKnW5ro63ju0+s1VXk9PfX0uOSkK
         twqpxVzOjoNditM7Zw4FWjq8h/5PaYwfFKtvPd7GmhyuQjFgBkk0o6q1fYOZKPzipo4N
         wcTRXjZU1fAAydkwKTuK/m4WotZ/tKLjyFBYPgmOGl+I7fALt9vok9wRNqg2UVX8fh5Y
         fxdA==
X-Forwarded-Encrypted: i=1; AL+hErFI7igmwdHi1b5v+dgCGeK/Vyz20DojYga4ZFeKyP2iZd47WWKGC1ClqQLvszyL1JaaguYe9RtCRLzdXZg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsaXrZFwHm1vuSE6UOXeMiKvMiL7lIRHd2zH7GkdjG+SDPUSDu
	ZTVKZ30TwLtnOHfgJg1LW0ayvIBuR4xWcY1dUgQDxVBCq7H6f+GzIMfW
X-Gm-Gg: AZFdTZeQrJb3gI38UKJmTAisDKqtAzIR6iWkFextJDbhgT8eK+60PjYE3tZd+DkjrF1
	6zthUUfOqJd2h1K3OAovJaY403HmHL4vsR7YOK1UmSugemK71hr3jDUCBu/jxsx1KWGFNx3cvSn
	bCXxL/RLf8YQd/goyR9zQsmoLFFRnjsMchF0Cl9fOmKZTKg3grKFRh0B0I1gpjVyeYf99TujLUp
	HtUWSSXof+jt9vUXwxL84Dbp/0axfBaETjCWVbPQO27QglJ0Apw/RA/On6yhIAJJr9t2El8MCHT
	urEBHx31ATl5mQuPBhqQIQ33XwuRq1zOkWYhi8FOrBlL0IEYnamSYjfdolfohk/F5BdMnXStNXZ
	1Rr3E7h51mCTvDTwPeDjtRf5MkM7N/LmWPyukY3QT0MVAqJtxLbTbKYhqUd+SlPMPa+WwNXtrMd
	3SZwtG41G9tICQub+qUH/7IzmHdAKDOib3ncWn4Q8Sn26TFrAcRu8PhNR7pzOfE0+YvTuxqv0rO
	hLwK/KP71esAaGhRPktF2QS4soJgY5gX5BHFHNP+QKbmVvPAn38oWHTnrE7yk5+45TLv2Zku8t7
	WmawpR5KREBRXc2aki187Gg3h3xJ3/7vh46NbmS4CtBv3/yLQbBJJLaOJiOUHAFDLexya/V6yfR
	yLXyheTMfoGnJKARXOh+OwaldRUE37rPa06nj3w9fX2wGBdiJKOj/I0c9nAoKhcp6rd92GY2gHZ
	KjUCjifUGDti14fF6M
X-Received: by 2002:a17:903:1a86:b0:2f1:73d2:801 with SMTP id d9443c01a7336-2f548fef55emr46317435ad.29.1797592319585;
        Fri, 18 Dec 2026 03:11:59 -0800 (PST)
Received: from [192.168.50.20] (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9d8a8sm93782295ad.51.2026.12.18.03.11.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:11:59 -0800 (PST)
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
Subject: Re: [PATCH v3 2/2] mm/mglru: cap priority in
 lruvec_is_reclaimable()
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 18 Dec 2026 22:09:22 +1100
Message-Id: <179759216201.453210.8816161408135261612.b4-reply@b4>
To: Xiang Liu <liuxiang.277@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, Barry Song <baohua@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Baoquan He <baoquan.he@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, 
 Kairui Song <kasong@tencent.com>, wang lian <lianux.mm@gmail.com>, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Sashiko <sashiko-bot@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yu Zhao <yuzhao@google.com>, Bo Zhang <zhangbo56@xiaomi.com>
In-Reply-To: <20261216084713.3037720-3-liuxiang.277@bytedance.com>
References: <20261216084713.3037720-1-liuxiang.277@bytedance.com>
 <20261216084713.3037720-3-liuxiang.277@bytedance.com>
X-Mailer: b4 0.16.0

Hi Xiang,

On Wed, 16 Dec 2026 16:47:13 +0800 Xiang Liu wrote:

> Fixes: 7348cc91821b ("mm: multi-gen LRU: remove aging fairness safeguard")

v2 2/3 had Fixes: 30d77b7eef01 before it was squashed into this
patch. Should it be kept here too?

Otherwise LGTM.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
