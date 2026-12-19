Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797673909;
	b=Cc/8KD0e6IHURea4esMTZLz7f7Pck8SORndAOAq8BYvm39BBcJ+iSt/S/PRkeP3B5G9M
	 g8yq7L5rf5Vc7G+UwpfMzdPqtqGKIbdFFyPBdelPgYoITUfaSOHa6+xdMOd5JnQl9M9HX
	 LSOhnIGMoQbSEqW7xfkzt49sHYHxYrb8HIcg+Xk8E5tR37tP1cok5HhAKlQxgELUjNQIm
	 hQvk+rEzpUYr9TuGnVGMrUcyvwx0okjx8oZmEtvWG4buFhKh18pjA3C1ymd6/yLPh52W5
	 WTYPH7A/+SZAWSxbs3wAfZXrT8z50eMAlpX36mUccDxr26C/l2SgltEiWWg93FIA7jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797673909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=MSHHPJmiSx8pM58fQGgLSKFSSFmolL8sEZOFNaFpMwU=;
	b=pMZAFSlEImHuHo1ntcFni4EB/gnHHQXwSNtmeh3m2XlkjIk4TUQp4HeyhRvx8qOO4rGn
	 YTm9NS/YKQtaZ4P7ytULn2/2/WVj69oSW/RGyjl1yIGvEsJlLVP5OvWusyE0quTg5HWKi
	 PtFscNe3sckUxwnEgLjhNfmmGsoJrtm4zN3l7+GANOHc7rr41EG8wXAvF5UJPwwgl3paS
	 Qf0Pp8zsRdOOKAvhV9VuE6cvDQqAu4jQbpHlPm+UGSz0Q/znz2lbuM/OV/LSYkM6FBoow
	 ecs/BsvxUt/72wd6bUE0Fd1JUFybKClP2dl3v5kTf4kSbSkA4hDza6UJXw/0V+EzIdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=WG0aUb4B;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19B26606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 09:51:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19B26606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=WG0aUb4B
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso2198309f8f.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 01:51:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797673907; x=1798278707; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MSHHPJmiSx8pM58fQGgLSKFSSFmolL8sEZOFNaFpMwU=;
        b=WG0aUb4BiIq5j1oxBCNEXqv/Yubug1NWwwXaBIq/5IhgPMJXpysBP0cDZs9t6UUbOf
         Oc+Sc6SPdDzeYb228IriIu/eDkq0Y8bTRpQT7BprZHiTLelO3ijavGUZvQmXdZSifyXn
         KKHyxkWS/DA+DQLaGW5aoPAeR8OEAVxBEDaoYinC3ZEWeTrxeiwEkoqxz2TYiZjsm+6u
         I1DOFngzBSN4bRHCCLE/yoYJQRGUlnf0brXxa94m/AZfFwUftTRvysk8ydUpCjtMcSJr
         KtCc1V0BIInmiqoRXTkBaKCrJzeWicyhLlB5QIk18CApA+6oOiwlrm/lQf2kqA9J8hOk
         226Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797673907; x=1798278707;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MSHHPJmiSx8pM58fQGgLSKFSSFmolL8sEZOFNaFpMwU=;
        b=iC3zOlVI+hNl2TqUl42GRJI2mTUc1DSJzUyZbPUJyVGrgxKFLLt4ndX2X6KBXdq7/A
         SjkgHPRpFOpPuqYRBWh9X+qOT/fvm8fucbjabzzO98o47hHNiWM+aS6/fogf04gCcnsz
         ukTpq7EYwhovA3WuJJ913jvf9mMQMOdwgG8V4GPxZL/ADphE0kFm84+ROqCIgLtGY1SG
         qL66h75SntH3tGiiasN3c/nrHMmntCHmkbGKLc3sWT8JnRGaWYxyPvZ4aLi+0PsNFuPA
         yYDMfIAbxy0VMjxED+D2Bz7RrA9HgDBKEsA4+Hz4x+YhMPTXWC6qK0ivs9B87WJdq/l2
         1rrQ==
X-Forwarded-Encrypted: i=1; AL+hErHz06wO3E1PXe4QWblr8xXYw2jzhJ9kkoAj8Nrcm1toIAc5HUkeLAg2TtDj5jHJIW9r8/dFqSAxbuiM0J0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZz8H7lr+wwllX6MfB111M8eOysY5mPPCiuo3A+Ky8KICmFCtN
	ziRdoQu7AukufoVJ1CwXA4rL87IFqd+xMuUxNh5UhyaxyFP0vcGD3f2BxhrQxdUehJw=
X-Gm-Gg: AZFdTZdTV/lk+5ndAvyB57t+onpySmc3Q5yiFhtUrtAuKlVFwVrOiyTTvWFm1lwQmBF
	OFSTjcaka83hQIR85ED6eoxZ3pURt9uxQmNwwEFGGXR670a090cEU9ATOQS8OAhTs7g5r6COrRC
	kIeU0Jkfzh1SvRvMdlneGi/ilhzRN8QW9FOXF1HFZ68VEl/cYQb4ckSuu/iRgszlLCTPg82ox0X
	vICic0Y5JS7yPPLxEVN0o1lAuiyWvro6+DfSxqJBMJs5Brx/sJoo2Np2bJRaHYlrBumiV5AVnEA
	LDNPo29klK26DfnR0IcL4xLZAg5FT6E7o9JfwngWRedKcsQIa43cOCuy60vlP41EqmUHFvIzRID
	hZ5TYqXI+hpm8qP5FDOkMLG/DP0a42z2aLWzaE6LByLujAUcDLrC/pMvKe6TTtUdbqKpwCRoqI/
	Vera/9eAbeB/WAxvK5RzyRD9YmjERa76RIloTmIiQpSQ4Zj3n+umOg7pJdEhilfwuiIUvSingtg
	YKIWQ2iQ/8abRrSBb/mNdl2JXNtFH71FI7k6szAt4ug9MPEL+v4lB2imNl4Qh7dwcZTes1nUgxI
	PwwWl7WKGvMbIXCL4jaaeK7LNlnCHLXcPxWjCgKfVQwKF9tFPWQG0RmnuUHjfRuan0mSab28iux
	1nDXgmHSm8bDO9eGxj2rYZYK4t2PrpjNGBA==
X-Received: by 2002:a05:600c:8b47:b0:4bc:245f:67ab with SMTP id 5b1f17b1804b1-4bdb28e34admr16732625e9.35.1797673907473;
        Sat, 19 Dec 2026 01:51:47 -0800 (PST)
Received: from [192.168.1.5] ([112.22.250.236])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4fd6c3sm8492295ad.29.2026.12.19.01.51.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 01:51:46 -0800 (PST)
Message-ID: <1ab44d91-2b83-4236-9a51-00ae1a95167a@clyso.com>
Date: Sat, 19 Dec 2026 10:51:42 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 00/51] ceph: fix a split deadlock and the handling of
 corrupt snap messages
To: Max Kellermann <max.kellermann@ionos.com>, idryomov@gmail.com,
 amarkuze@redhat.com, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Max,

I tested v5 on top of ceph-client testing (52117d176e39) with KASAN
and lockdep enabled.  The test cluster was a vstart cluster with 3
active MDS ranks and 2 standbys, and I used test-only hooks to inject
delays and corrupt MDS input.  The series applies cleanly and builds
with W=1 without new warnings.  All tests I ran on v4 pass on v5.

For each new fix in patches 6, 7, 14-17, 36 and 37, I reproduced the
bug on the base kernel and confirmed that v5 fixes it.  The bugs
covered are: an inode taken over by an async create, the I_NEW
deadlock, leaked and reserved inodes, a negative inode count, the
replay of aborted requests, a lost async unlink error and a wrapped
delegated inode range.

Two patches need a change; details are in the replies to them:

- 7/51: the new WARN_ON_ONCE() can be triggered by an MDS.
- 18/51: an unsafe reply that races with the session teardown leaves
   its request registered forever, and umount then hangs until
   mount_timeout.

I could not exercise the CEPH_MOUNT_SHUTDOWN paths of 21/51 and 42/51.

Thanks,
Xiubo
