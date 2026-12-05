Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796501642;
	b=0jKyMQUGRkq1sU3EgQSj7Gp5xIWoW1JuL1daYq040/t04wp3HxjbwobClEoKv1XpqDVe
	 zJ4cCguI0NX47aA7woSWy8PJWnvR/2trm/d0UlCnl6XbGp6GROeZ7DJY9tk40xabYr1l3
	 RVFalKMFyM7XzxLKQPyfpuiYdissegbadT7kn3XrP3KnZEjy8gsU+u8GUh4XdeKMHuxMl
	 mdwzLFAp/DvjNmaRXD8h74UN5EtQ1IqYZ2VExuxB4uj9p/840z4OYr+CYvs4sXmgaGBnf
	 8KBARF8zd4l7nSHCkz9X78MQ+xEly1zGt/qtrI44yj5vbRcZeQzWWYb+ZqOq1M7nS4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796501642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ki/cn4X0mSO/XWaWRcXPju/TSvHgk/mJ+YkwFYqD7+c=;
	b=YultlOHPn8ch0Jx/cbtIepI3RRWXxFYFvRT+9j8WrF4O2DKS+93kIm6aRwiJhTJmrcNA
	 4PtkW4MtKgqekhF9ARlCkUUYXUQVvUa/UCwGKGY5gIbAFY0NQUa+w3z96Q3TcIaIvlMRt
	 K/45IGVOb2zpi2Scp73rl1lkhNF3G1N08+K7Mrf8P/dokefnx9v1C8YpXRzS1XzHiRql4
	 wnpI+tRbGPC2aWZZrkV5aO3H2mtd02QN7s8PuiitSSa2wTSOItRX/zphuNMcDHR+lBfYF
	 63PcUa46drM+PMFkjKzMYyDnxngb27XFjqOmOScTP9zRurgQnfzAds7cKKPFjFcSLqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cCMHS4Jl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5384D606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 20:14:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5384D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cCMHS4Jl
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-5365d26ccbdso23631731cf.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 12:14:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796501641; cv=none;
        d=google.com; s=arc-20260327;
        b=JWY4/Zuh27EHZ9FBp2Vws6aFQQccM0nbzTskVNimUD2rSg5PGtoajhAgVyZLb2jYRj
         meeFY3GEkCbncssuyXRnyIC+u9IKw/ab8x9fZdaHKNFRdIEDeyjy/5p62k7wRyPXOPsO
         2ojSh6960/96GN0jcGMl75wRm6F3ULs0CEC4ewixmRS78nLYGRzm+WI4AaJpbeL+qr1b
         a0T8SqqOYLJ423BNebHnllolNO3nt5urbl2acoN4IF1A2NeipSUj+PVyCBEX2q7WPdYe
         XNj5+DEgSQrI+fwrpzOS0PfQQ5W+Xu6mdBe/AiD9T9ZNaAK5SfVHKXmC82yFHDKVyPVy
         g8Cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ki/cn4X0mSO/XWaWRcXPju/TSvHgk/mJ+YkwFYqD7+c=;
        fh=GMHbrf+J4Lub4hSCAdryasMGrj557MUT/u30JnunT+k=;
        b=aXAzYH2OeV6QE5S359o5Abvcu4J3uk6M3fOvaPWx1gFCuAQCmoSeBlR2/1sI1/iWTH
         pdjUC7mnu0SdS/HgRZNQLF3jtGbW1FLwEjYZcQhGLjb6ZsHs+rXxLpIVabWu1S4DxCbJ
         WQ6kD/sPOGkms+t7BzwdfBNx1OT5lOYCu7XvXxutGaf72QncKoiRND+6+wBGZTAL8a0k
         PxF8ERbBv9jnrqK7WR6obG1qEBUuplX81BkksovmrP/SJ7gfuJjrTX9Z/hThYr7d9kwe
         leq0mf6WZ/S9a8lPrScl4mJHr1ypzIdwO/bcGBsiZq/3IrLD2Aby/Mv9FNckj+eodA9L
         MGBA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796501641; x=1797106441; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ki/cn4X0mSO/XWaWRcXPju/TSvHgk/mJ+YkwFYqD7+c=;
        b=cCMHS4Jl1RZzcX4/3W2WAn5G4CTibxz/cltql6z9zCd0adbIYDt38oHs0tvJ3beRvD
         C0V4+oe6n/JsI2pwvthoDi/9m4BwqXIuduWo6Z+os5vuz0WkcTOILQCLOjqxnvlgxTf5
         Pi6l96UU4kKzQ/ta7OxyLjMh7h3ZIt2RXFDdTYih0uFhjA5dbVAY/I8a0copnCV8g2oL
         vu7mAXPH/Kez3P2ahSgMsrsedacLzG9xhtIwIZ8qH0DPvZswcoZaInCxP2j3m0xcfobC
         hfuesuWMf4Hu/hDVeccahRv6ZbDm8NaQoZm0FKHqMS+Kmt3dk9vsfEL4Ibc8ue4zc3QW
         ET/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796501641; x=1797106441;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ki/cn4X0mSO/XWaWRcXPju/TSvHgk/mJ+YkwFYqD7+c=;
        b=F0ol5Z7JurPACPpmyiXHTeWA8QdgMtaIUoifGy/xudDwAbo0bYTSrChd4LHWbkyI/5
         Y97roQg/t6uEWpoZzYby4m+210BfpJNisJEzPOPknGkD4/twU+X/J5kpxJk4GJzgHxV/
         5Wg6EftNcQ1uTnPxShKAfbvQFKXmjP/dY4X2i5cMV53d3IUDqAMLVLRnhtTZASAFiu6S
         a9Zc0aMsHdsjFbP0+0Cynkz8+x0IaiJkwkaIPFHBtTOqex+o+I4z2aYPibzbe/smBHpS
         9AkAcUdhwAw6jXEtydGnn9zFoDpVC7S76P98n0R4dnj6DqBJKnRF/bmmI5S1g9qe/ss7
         eLvQ==
X-Forwarded-Encrypted: i=1; AL+hErE+V7209iIm8rh61Y/rGiDiMuM5AwC+hPZ2j2UyyzG5Afy8Obft/STUXeWr1rRGmopfbRDPyqxpUtFi9AI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8e61NIirUq/j9lyQ1ckG04L7uHL17mACY4l+WmBdqgzdynuq/U
	OOyknELpkYXNJR5dPcFKixXwEE96WCOkLdaUQ9AdpN1CGjY5fcyCAyHr1gp+P1JU++dznCuIwTX
	b3OetlfofUb4fFde8MxMNXPSeD/KqRgE=
X-Gm-Gg: AZFdTZeXwWg4X0o5QE7RrnIavDIGMRgvwOfrIQUa7sou0muymdtVjqxOF19AybTbacn
	qnLkexaNnb0WEQwSVuwfnVKMTpBn9UyvkPqpIQ4SpV+0F64foOT2A8hHVhrJJP9uilT0Ru3/ytc
	AXrHSMP6pfnpzTF5qF5yLItoiG81ETK292HB1RQOyy5rRJ3Ysq9jnD4LCG4ZCCby4fhWarI6NM1
	x495Bpg7IpEnv8vRYMnUCNXXA7dzDxdE3oxOUt/iFUuyEvIEh1ow9/0xHIIZQ+AZ38seaf1b/9r
	4Q5Tdo4c61h3wA8g18X6XFM8yJZIBPqqAjJNCYHcZfUxUrDealamvGdzoQmwCQRNK06hKJvUnWW
	nA0Fl5t4UWUlyq4VfhhJDILnbfGcfOxISBlK1izX6kltFAriuMXww/G+EWJ4COe7KefEfELoesN
	mOuI7zyz+RnHKVtbRZoXRsRbXlSQW7b/GEnA9w+V/V3jTQvWMmQrcfyGRR5z/96fGdH7+pXI0Fy
	G+MpMBBqZ0IMMyzGZKPuoEF+PsongRUw4Ba1fZH60iDk13h6dFnVQ==
X-Received: by 2002:a05:622a:5e1b:b0:55d:33e2:a351 with SMTP id
 d75a77b69052e-55e3895723dmr89799501cf.15.1796501641340; Sat, 05 Dec 2026
 12:14:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204010943.65069-1-efraimvander64@gmail.com>
In-Reply-To: <20261204010943.65069-1-efraimvander64@gmail.com>
From: Daniel Pereira <danielmaraboo@gmail.com>
Date: Sat, 5 Dec 2026 17:13:50 -0300
X-Gm-Features: Aa3M54pZCDx1_xJENsQkrPB1nmjbcv8a4NvNdQ2tT_je2tYDA5Yx5RZB55VBZRs
Message-ID: <CAMAsx6e807GQp1S0rUp2wBVbeKWmAWDqRAeREWRoDKcMboRwUA@mail.gmail.com>
Subject: Re: [PATCH v2] docs: pt_BR: Translate admin-guide/cpu-load.rst
To: efraimvander64@gmail.com
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 04, 2026 at 01:09:42AM +0000, Efraim E. Vander wrote:
> @@ -26,6 +26,7 @@ etc.
>
> README
> devices
> + cpu-load
> features

Wrong section. In the English index cpu-load is under "Core-kernel
subsystems", between cpu-isolation and mm/index. The translation guide
asks for the same position as in the English index.rst.

Please move it to "Subsistemas centrais do kernel": add a toctree there
with cpu-load, before the Todolist.

> @@ -109,7 +110,6 @@ Todolist:
> * cgroup-v2
> * cgroup-v1/index
> * cpu-isolation
> -* cpu-load

This part is fine.

The rest looks good: applies to docs-next, checkpatch and htmldocs are
clean. Please send a v3 with the index fixed.

Thanks,
Daniel
