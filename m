Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796362967;
	b=10V+4CYcg3kwO8g4pDNaIz3NBd/PEhq3SKMcH8VmXlNkQi6+RfrC7WIv+kNKCDfuofc1
	 iuMOV0CyGhhziiNZUdANVzdvsWEf7Y4aVaMFydGw+NILSKxPf+PIzrSs9+ndQw/l/+EoW
	 S+NWd8Q9JzzqaUeyrBgeANhD2zy6pwwc1Jf6Qt84Jgx/EIDHGN/h3UA6lDzJSlSOgsth+
	 kvEheDIc2BPLKakpIArKCX7oG7BmSt1zMjwEf23HjIM5/EhaU9xIAiZwSjP8kV2ACSGvm
	 NrjA7QSjtXbM3s8QvATFBPeoQBW5xVQXQEou0Q9knA/46CcU+Dt2yvSjFkn6r6615xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796362967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=dbkfbcRLtN8elQQWaRNH/HFlrn1XlZWVjivQLQYG8KI=;
	b=Kr18qV5Rw8QyHXrABu3drp0DkJ2PgbDx3SqSWPKcxCl2mLHhSGX9hdKrZJrRWthdvi+1
	 pyZ+banbW8vvQokBaH2dqRVweC8xWxavWJlb/4LrwoszTZuUe4Tqujo5KIiwmQui3JQTE
	 aKc2eHQMZLBjD0wyVXnntj9gg45h62DKNu9v6IG8nVWkWW5zYFomWiMHTj4/UPLFmn0A8
	 FvHSBaDsR21eCMDXE3ulVkaR4Go7sHmMCP/Qtw0jliGtd+u1KzPC95NwxyfPFWpgelAli
	 2QVV+cyKdaRA6H2/5t3+skRn1BVElAKsZ0mE1W35AxRUM+ZtHk6gvbQttJNZ062FZlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bBncqc5i;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F130606A333
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 05:42:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F130606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bBncqc5i
Received: by mail-pj2-f4.google.com with SMTP id d9443c01a7336-2f066a193bbso3503755ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 21:42:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796362966; x=1796967766; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dbkfbcRLtN8elQQWaRNH/HFlrn1XlZWVjivQLQYG8KI=;
        b=bBncqc5ieNCjP2+Bj08fRyy/L4WxZZWlq5G+mI6WxdwDkYfmy1O7NazFLtV4tpxLTn
         wirMEsRrBOkmbbqPAK3acYhZlFPYnxMoBfX3Pr+t287kM1etxRi3to1CbYAOD5hS+pbR
         QVcZ611L1RN3HG5VOENjwBnMHJtfjmm040xAuMnEOox9mswtw+xu/1Lw3AZKjrVRt9J9
         jxIgc0oec/jECxyFTRnjTeoSC+hKuHsUF9MpyWwsSa9u+KM2eGk8mmDxMrq38SEYajII
         BN1fZr8izJJg2WrjO4gCvFuzbNI73/Qwli98uAWoa9JNk07WungjsuS3kq7uH5UCW1fW
         IYbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796362966; x=1796967766;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dbkfbcRLtN8elQQWaRNH/HFlrn1XlZWVjivQLQYG8KI=;
        b=MAMts5dicSr1OGQpLNzd9YMU2GIRO8RDG1lx0iALZqIHT6BQO+pbhcPD0hjHvheGJB
         +8EXGITrQlPO5TBMeYZRXyavWJ4pI21NM1EX0ktuj6neKmyDGEGXjt61NFttsyLR3IIU
         4O7zMp9Y69SA4+pkpwozi4ImpR+QeT79B6ub614b1a9BpZJ/V6/n2MzA2Brl517uof88
         hfjtU8dBKF8bjNSXlNiNDftBr62MRSXiUxDXvov+vzPH3jAGhTUsWFh5F7xiqrUe/4mD
         KGHsNx/TS8m+5p+YAM8mPZAg8pboBiKEcq4AN9O/5nWdKHBoh92pWVl4oS/H3bQnuawa
         0pWQ==
X-Forwarded-Encrypted: i=1; AL+hErELzTF42cBAcA81VX8q7i7/THa9H5+x9UwpfkgRgcsw7K/UyTWnQzry7hCk8Qo3k7fuvn9dCu12CqVUDN4=@vger.kernel.org
X-Gm-Message-State: APuU4Z89NfQ+5DTeyxoWZvsdoK+EGT7lQzxTIKPYClHhIJ6SQaNJi21U
	qhggXE7pb+ZC0xWfb0/KmVl6vq/1WEwC8nG1vw881abVqUFyCZE1O1/h
X-Gm-Gg: AZFdTZceBw71LOFbhX2MhbMQjyadZH4Xnu+5vcCPB3b3sic8+TCTgbLXxbff1JMvvGn
	VflEH4p/Kv5iF/pzClIJmW3NUEaNhjB4UqtKHg86zaUaXjO7EHY6sHMxxCvSrZ4KN9frrEoS5rg
	gn4ViREbf2eAvc1Ffds0JyCI9f+YMKOqbk7Bb+viegOL/4eOKzixRUOR1nQu81Ps6h/mpJdHuIU
	RXPqEkfNwqMFM43w/kHXZ/4NytML0NMUbSRciMpARNN1rrLKC3gLdFwqi/MAa8VB5vHRpFaRQuX
	p0ioy9nZdWcpnFPCvvXac5gOeWqMCJW5lRUsocpjfRhnurRfGFFq06+kWRKXsiaHo/g+uCnlAf2
	b7Zc7/bAar4+2ybWgbBLa5+2IWXflQhcggQRx73Pr97G3N7bl4e7lHBR/BSNewlUjyKN56j9ozg
	GRZWlkCzH2ZZHvPHg77wfOZrRNuArTZOxbJKIM6MBRQoL8lDcxgFOM/nHl8fWqKiWAWiCzh6CEg
	ANBhVZnDs0n8Ek5xAYLfGromV2vkBBvhI5W+UFsV/zU7bfPXr75L40AoeejXFAxnKPuna7OYFRh
	ABiSul3Ksj8Z4Dr0nmFpNDpaB8/iAi9mGxe656OdZZUITCyHmTK8y7qbEBHppZ6wpMdpJ8fAWFW
	HmnyVe8kPKwdE/sO8EkhzTHqng9K/ezzM9Wuvl3VRPBY47tA7sHv4gb4QLHqZ9eluvxGJmccvmZ
	kLp5YkdRU=
X-Received: by 2002:a17:903:b0d:b0:2ef:e9df:2422 with SMTP id d9443c01a7336-2f1ba135b13mr7959365ad.16.1796362966210;
        Thu, 03 Dec 2026 21:42:46 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fac23sm5103865ad.18.2026.12.03.21.42.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:42:45 -0800 (PST)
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
Subject: Re: [PATCH 1/3] kunit: fix filter attribute list parsing with a
 trailing comma
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 04 Dec 2026 16:27:45 +1100
Message-Id: <179636206550.104445.10131957748933240133.b4-reply@b4>
To: Miao Tianzhong <3514767322@qq.com>
Cc: brendan.higgins@linux.dev, david@davidgow.net, 
 kunit-dev@googlegroups.com, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, raemoar63@gmail.com, 
 stable@vger.kernel.org
In-Reply-To: <tencent_5C7E208CED5F5B5205B8CBB14C4DD113F805@qq.com>
References: <cover.1796351229.git.3514767322@qq.com>
 <tencent_5C7E208CED5F5B5205B8CBB14C4DD113F805@qq.com>
X-Mailer: b4 0.16.0

Hi Tianzhong,

On Fri, 04 Dec 2026 10:57:20 +0800 Miao Tianzhong wrote:

> kunit.filter_attr= takes a comma separated list of attribute filters.

The parameter is kunit.filter=, same in the cover letter.

> Cc: stable@vger.kernel.org

Applying the same filter twice gives the same result, so this probably
doesn't need stable.

> +		else
> +			input = NULL;

kunit_filter_suites() keeps parsing after an error, so kunit.filter=speed,=
now passes NULL to kunit_next_attr_filter() and panics. It returned -EINVAL
before. Maybe stop that loop on the first error?

Thanks,
Aveline Noir
