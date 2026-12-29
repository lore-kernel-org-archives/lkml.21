Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798569976;
	b=OZOffwRECeU9x6Y5OoyOQEMvdz1/pkguGGkIIzormidaD1LgpMQLYsusDmb3Z2pM592k
	 jlEh/gktbXmRUvDym77pFTmcT7QK/qyZUFKugb3wj9MRHHIZNntBRpBB+HhS8pun5MtIZ
	 TOp7VLxHzKrnaFuXiKp6uRpdZmYzYIy7P4OrZU2XGWdmT9X1NvhjEv2HUCtxIubIyfDnq
	 +LXJRWiQTE39EmtZn3X0wMQUofug85I3QqrSxukXYCrFH5He9X0MCA6Z6iCKFEBvfqhxl
	 1htmpXVbL69o/fLr1q3vq9d2KkFBE6MxUSNaG8wkaG2rcLq3d6e71g7fzmrIjFDh6Zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798569976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=H67vAE0oamXe2N7dHG6/vHxVFcJfNwDKglFc4dnhqbQ=;
	b=oIkt0So71rUr6c0rGK3nmeg92FYClvbV3ZxSB9Pzz8xPPtBfSh26kHnvDW77l8crEQ9u
	 Hvc9J/MEudwwiUZiZneFnDJNvBxzh7gXulJOkZ+esjAwWaVlergjFwJna6+5tZ/M40HpG
	 El4Djio1xKFwXyd601Lpjs+HUsCMNwJyFDu1aGYYDGExtED+FYFlUBUgTciuf5mXXkYsP
	 fvs04LVo5o1/WKKWjv+6rBGNyHRUvEWt/PfvcFCYqlPkQUPvuU4BsXURdwz6XddZics8S
	 MOcuXJrjTdin3EzapmUnC9Uv+KNaDcfdcCuhZMM/2vVPtBTM0PX2Vi16dG8ZIeiX+Qg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iz2SfHDU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17D67606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 18:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17D67606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iz2SfHDU
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38aa42d64daso10929918eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 10:46:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798569975; cv=none;
        d=google.com; s=arc-20260327;
        b=Xmo11a4Z/1TaeDpjt/kmM9ryr6tybM1T+GoAIf8KerbBHXRN79+5naQTSUQvU9kNKJ
         rNF/7hjXOZY6pSE1JqaWqUe09o6yOT17cQowO58NWinkfxlh6spDT/TI0dTQML9BTuM5
         a+6nILQXlcdLb2qYlz0h6Ko9ROTKSSRNhiM9qJGMrIB4e3BXOafrOEEKjLBjYFsi64yj
         g/MzVprHiNe3zo0lDrKey+2F816W8PFLcRI2/0M7ptT9u0c7GvxEen528LUza5qyk4b2
         LcXawzF/yY6JBf9TFZQquN0LKjApRJBPAVWaGjq+tMxurht09KKf4BJIwO4eX1cxtg9x
         4Sbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=H67vAE0oamXe2N7dHG6/vHxVFcJfNwDKglFc4dnhqbQ=;
        fh=DzsJ8UhpQfMX4/NlYEhQ7B5JcPUkjYA/XdoDSn+vNHI=;
        b=MMrPVwCMQxGjzFzO+1DczLJjTMVVEq2ihyW/wuTt91D7HR8dsmowm9n34XP1vpq6C5
         ZhtkbLsF2Bvjm1HCa2ysdhx70VlIgOV8b4GB3a7QMlxiQboho4ECNEndHHTXX2W3szFh
         OPxLKJ/xKYiL1z418kzuwFfWKO5EZlXj6vAYOCfirkiqPlthCi5JIQNQG80P9QuQAD0X
         wSCl2sPmwSJEzeEARwPQgTO3QXBDt+pa2ZhkI2OR/Ygtm6vs2y8NQcKgGW0eBE4jyb1x
         49a18AM19Cwx40aAJr9V2/hE5aQIXWsatDzaMyX5inyqs5CglYYdy1h3ifdmAapE/3sE
         U80g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569975; x=1799174775; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H67vAE0oamXe2N7dHG6/vHxVFcJfNwDKglFc4dnhqbQ=;
        b=iz2SfHDUd6XIZHPAqkS3FCIwja5WhcC5J4DpRmcZrUB6Hhr8wG0ox+7eL0MNL5hjTq
         /PspGJxVusui12pvMRX6u7LpCihc58UXbzXkkyQLI321TeG4hU1K0utQT44S5WrTLTBw
         eNZb0biR8gmiFIEYJaSJtmFGzhecFwyjogQVrkUa+KDTJIvAfdDDNCoC+UhITV5Ei2xy
         PUkdV9czgQGLYFkwT6N5Iub83A9bDNeXis0Y4RW/zVw/+imMva+ZVuzcx8pXFQ+cre4H
         WbOaaqefNx3MhQjeIM4UgEbCcP5pZzU84aWDkLvL28/Kqo7fx/Ho0VFTMx5oSNVrE9WL
         6ZSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569975; x=1799174775;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=H67vAE0oamXe2N7dHG6/vHxVFcJfNwDKglFc4dnhqbQ=;
        b=muwvYfflIqNlG4tHsoGfP+tc0ggK3GBU9UmqPk3k4vE4TLlv8cLLMBiYqFdDJKf3Vx
         LfO7GBJRb4L0Z6C8+OiNzONsORh36/Zy4gSMs9AjtSqteBdNlUMiUmKWsUEtCtYEYooJ
         ve9P+Q0KZyPmAvvAI5V2nanR4Hx5atM9KvvVVD8l+QoV/+4zc1LqTEp7UfjLKq9AqX4D
         TJs+kf/5nyhCqAnbS1YmPp0txo/nFFo9sxbYk3/RqoRUMmcCTWQ7J4Y5xDpcsfjJ0izI
         fxl2LVDVLugerU19hMZdmd4tFmNAykw1wLSa97l/ybMTzHdFpR9Wfjg3XbAXmL9pSG0b
         o+eQ==
X-Forwarded-Encrypted: i=1; AL+hErGqzPIKzl5QkC82eV/c1Z+TgBJTJHXi3uGMGDP2qbthaL3wjlEK9kNV8npPbjepim73xKoDQhWrWcpZpgo=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4EiGng1rZBwDiN0ytcvx0Et7IeMtIzOvr3LofzScvHV8oSuF+
	vbVcMTsDsXrhHoRu9WCN/nMafEOtHHI9JHFeo9i6Uy8TZCUBMmDxraLCqJEh+DJvQiOsivPudIB
	n86CkpHdJe+GwGHJkwjU8oZ7+sQIUyPM=
X-Gm-Gg: AZFdTZeOtz3jzqIuX0aYOLvMf6AHZr4P9bNSzgH6mXF+Ufc2TXEhvy6/dfyIBqYdYxI
	BJq2auSFNaaH9NNWvTYNuOV2pBWPuomi8Nch6Nz0XOp/ldDk5mAtx9iV5hRblwnbsZO1sTAQtwb
	Z79H0wWNtzWiC/InxNp1i7H1lTcAOU392kV5EAF9evBTQbL54n7bWo/encoHoQgs+WGOFw1sKHC
	mV6jiO1B51ukI2t84IL2tUv+676CqcvnmRCnyjDfh/H+dRKRLmsymgd6assEs5zwCwkKM0U8YoA
	rDmFeVQgmr4RcakoFXvKfpBvDwCADRyUGYBxIXcCTVEbblrCWQAxbASzLXtwoeVwMFXqTKvxc9n
	CVw/PhVqOmHDapmnXoILFS/SpjsD98QjgEXTLvWR4q8cMbn4W/z+DutT5Of727ij4A6xZR6dQkq
	qRd/M=
X-Received: by 2002:a05:7300:d507:b0:386:a8a1:9855 with SMTP id
 5a478bee46e88-38b1487aeb9mr35407823eec.1.1798569975128; Tue, 29 Dec 2026
 10:46:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222040714.1229230-2-oss.patchbox@gmail.com> <edf0dff8-0f61-4109-9e3f-a30fc44a045c@linux.microsoft.com>
In-Reply-To: <edf0dff8-0f61-4109-9e3f-a30fc44a045c@linux.microsoft.com>
From: Yuho Choi <oss.patchbox@gmail.com>
Date: Tue, 29 Dec 2026 13:46:03 -0500
X-Gm-Features: Aa3M54q5l4b5gbRGKDbv3MEEV3Bi3bVOs8HLalEYtLy5dx1sph04_Gj4Y_EW_RM
Message-ID: <CAGG=RgB1+n6yE_To2Y_5ttWqAxwJPkAMgnr4dFQ3349tOxpJew@mail.gmail.com>
Subject: Re: [PATCH] scsi: storvsc: Destroy the error workqueue after closing
 the channel
To: Naman Jain <namjain@linux.microsoft.com>
Cc: "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
	Dexuan Cui <decui@microsoft.com>, Michael Kelley <mhklinux@outlook.com>, linux-scsi@vger.kernel.org, 
	linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 29 Dec 2026 at 01:30, Naman Jain <namjain@linux.microsoft.com> wrote:
>
> Similar logic exists in probe as well, please check and extend support
> in this patch.

Thank you for the review. I will check it and apply the change in v2.

Thanks,
Yuho
