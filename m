Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796262057;
	b=zTd/tX8dJv0OfLFAfAHPscF8JsBnkv6l5sf7aOpIYaBr1Rq1RPEJHQXQuxV5OGE8eQWc
	 IKeT6V3Ic1fv70vjjBIJPqcC/0Ka3WcZP60fZ0wUeZtuCgInNTsOFLCNqzZKII5Owdpeg
	 aR1TLkblX66zs7GxSt1W2YKzw9mRVIC1nNY2JDDOzlw16qvFTcBx5e6tYriIae35/HWeR
	 HCY8ZTD7CasTOyR4n4OThBcZFO+xtUub1NoyZ9zzkR9HFRHD0VRjdjvWSia3fpLDnFyBr
	 bn+PiwyFxLJu7vBwP7MI6N08k/tQylp2EFkjRjBl2qp/bmY8n0/mnz/xVjkOZZWe7VA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796262057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=h4+iPZtIXXZCNUyFh2r+pRI8mthJn+JPBk2mhunvXI0=;
	b=VCFOqo1WyOo8vvaFpArQxIb0gAm2Nrtrlz3nHVE72hKDOb0kOsbGJQStl+zB5V4bNldQ
	 1fRinQCjn32TfvWO/p57aEBoKuXwt5Z/yl2aNRQfetp8J77qysmfYihFKx2Jyu2nkuRqB
	 iNAa8gi3Od9+QLMZfClkrrymR6WSpeoS5HzM36fC90P11pDI8h+cz/xfQqs3wbkFTZqdR
	 RFFaUBFBKzeXBo3ewSY8VUkym11aPB8E02iQQMfo9J9fzq26bTYjFRxs/yJSg8JfGMrm0
	 kGBA8CmFz+yvndjbimCkgmZzyxN8bepDqmQWSIPYG7TcAm2Rt7vSazLoHOsWKeUjy5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=REwJdNLp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C9F606A33D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 01:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5C9F606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=REwJdNLp
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1ae7fc5681dso1227c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 17:40:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796262056; cv=none;
        d=google.com; s=arc-20260327;
        b=GdhBPE1uGf7ZjNLWO/uEK2zThJ2VKOLF9zQORCXC/lR7Ff9knM6ejfHUNHce9jaYVS
         wZBjQJV/CszW6qPF6ddoXs6BNEEHL6MKy2IxSECvcmxDtfSYfkIVL5vPU9hpOuac1Ceq
         l2H7j2H+7JIvf3bLghQHFcWS2mLJaMgAO1KoYyVvRmdBU1p7L5OfMhuVfxEaDGRyLn7e
         5jJikQpfaam9DE0NmKx+IJS33Ql6wrb9brr9NuOPDAFQ/hCIZ8D829UStugDoox2vMHf
         txqCR0mCQ+PQ5yed9LTOY0uMU6SMA8y6O+p3eIIw97JlWXjh6iL7HER3AqOWFuBIoeJ/
         nyYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=h4+iPZtIXXZCNUyFh2r+pRI8mthJn+JPBk2mhunvXI0=;
        fh=0VyjIkC7ztsC+fuAEpcbWmul3kZdWUQv79UmBv5x400=;
        b=o4KgkR8g1cF6qJjom+sCztz7Re5YeGhuxPLUgr/PABEjiO2edxuYzbPx0JTxDuadwP
         dy6BhzCAvwymTHFrc/EDzi2U4MWSn9bGX5z31VK1vySUjA/TMkqPndv9FAq+Ivya4C5H
         76q7apDE39Pe3IEr1KNBdgSdR9UscH8/9+WFmBb5AykQ240mj/X+jZXLkee9FMkVDKIY
         jWJ3B0MfNmXLZ1DzAC9P5Y+lbVLZGgpXvdKR1dMAgQ5d7EmMw156idcFfsEe8wXzZTUn
         txMdr6ylMmwFMNm/0+ftE7N8OT9+tZAmNmI2WH2sbmpvIzTzl4nEsF3It6RmDwSSc9U+
         vhFA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796262056; x=1796866856; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h4+iPZtIXXZCNUyFh2r+pRI8mthJn+JPBk2mhunvXI0=;
        b=REwJdNLpUSSYf5m0HtJFySqmVj7rd/xqgP8lXEFCOCBK17xwx2YVelWSWOd1YV38Th
         yRK7Gnv5h6h+39Y0kG1kMU8VtFB33WZuGLHrJPA0WTVCjemMpUl5jMSkUyjMl0vXw4et
         9lOSry0kv6Nbvgd1DL//ixtaMSxa/3cY9KTaQCUUo765W7NhJw/LxP+pzhY38sLjlEzV
         Z6OyVsocwWbOG4thH2NYxWtev56yVkrBDuP0hcztX/4sdNOETYPBFTi9YXmH2+6P1d0r
         MEFwewzzfla3n5A+8cKqS7uq4aJJ9W+HBQ74t2jRoHYt18068kuGul/WkIeXAMr0xqFf
         LsJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796262056; x=1796866856;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=h4+iPZtIXXZCNUyFh2r+pRI8mthJn+JPBk2mhunvXI0=;
        b=gvtqQQZ5lxEJTMgdv9lnJxagsWM4S7zTMkgmNyRA/cuDq4o0miZBsSRlA6VTnmK0MT
         rxbP4NkMs76V+ffI5e2anVFaOrX923xRTrwsrGmjfoxp13gMagEdgUFG8lcO6jzWQko0
         h764VFW6ss12FR22jA93zGf3W/1mdUEEkQk2s0U3qzw3pzWHUn0Uhdt2SYflkavQXnvx
         XOBdSD4ZSP5NF+SAuWqMP0gbBWqhXgjJ0UIT00HaGw5LelGA0ryM+/64mkeGJJf0MCrF
         /vZYi8Bs5+8xyfZpcBCmtsWpB1dgKKEKXttcSGfoOIp04NO2doPDSU1tB7CAXJuH4Vm3
         cQPQ==
X-Forwarded-Encrypted: i=1; AL+hErE3m3Wi3d+s189SoXhqAVYNSw/Ywf3eOQC7l58YhvXROTN35RQbn/DAWjkbSViwtM6Wd/IKCzDufNyb/xs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8VjTWT07+jaXApNYFa2OG7xIiuU08jUzIdJvB7IL6fLHAhUQC4
	XrNXVQU8aP2JPpfDjoXJiXf7sk5VZ11ckaM9sX6wkIowztKA59Sy2y4uB3sj3Jye4XW0brMSlw6
	YGBTcqg2BwEYyZtISBPMi0peVEiGWbfz2fJCrwyc=
X-Gm-Gg: AZFdTZf2lz60YZ0StAhRZ4/vnTL/nsMLiDBH/5sUYUC37kqwmj1EH1fvemU9nM+Dv/w
	pzjKYSygRmsezz1kgr+bhnnUqOdFOx9blQsro7JmWrGbTx6IBIrtSykh9BlWhZEeVuAeuZWwseN
	hf7tTk1Ui42DEAPK4vGejNIzUMc9ElNjZkOmbnxK3H2cvLalzBeM7aDEZbSo/3Sfumhq8JBRono
	Ni9qAVnCn0HxCsCrpSp1K6gsGRoyaebwcg8Am4gKZHo6+BxlYYMNpVjtLi0ReYcffTApmNdPIaJ
	KAHkz4tnEZoM+jAEAemfi2Y7nmGlvJHOHjsbAKgrWs7C2addLtowdnHXJ+Lw9wLxo9EOVHx0vyx
	qsNx4Al0nD6frnCsdscn10gMgKtV5lXUiGtw9eaYHWfs9MVD++1Mb+buwfeye+uOkLrEiCKNyFp
	N/TMEOlfh4JhfuohseBQI9xBWkDWAdu4NjrTlZqTj8zBYTkACjhYY=
X-Received: by 2002:a05:7023:e42:20b0:143:89a6:9e9d with SMTP id
 a92af1059eb24-1b5cfbc264dmr134016c88.5.1796262055052; Wed, 02 Dec 2026
 17:40:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124020814.1679635-1-jrhilke@google.com> <DN4PI3EAYYBF.NM3BHJ2OYRDG@google.com>
In-Reply-To: <DN4PI3EAYYBF.NM3BHJ2OYRDG@google.com>
From: Josh Hilke <jrhilke@google.com>
Date: Wed, 2 Dec 2026 17:40:40 -0800
X-Gm-Features: Aa3M54oTrvZut7IPEXBA1NrqykNMkLT3H0-8aqEFPtBvBLpMKSjsccZCNFO5mwc
Message-ID: <CAAdrzjuhXwrs0NTFexN9KvicKKLtHuvK=+rpFYbLtGT6y-8Fiw@mail.gmail.com>
Subject: Re: [PATCH] vfio: selftests: Add NVMe driver
To: David Matlack <dmatlack@google.com>, Josh Hilke <jrhilke@google.com>, 
	Alex Williamson <alex@shazbot.org>
Cc: kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Nov 25, 2026 at 4:12 PM David Matlack <dmatlack@google.com> wrote:
>
> memcpy_start() is supposed to kick off @count memcpy operations, i.e.
> @count DMA reads of @src and @count DMA writes to @dst. This only reads
> @src once. Please do @count writes from @src as well. e.g. keep the
> first write and the wait for it, and then queue the other @count - 1
> writes along with the @count reads. Once the first write completes, the
> blocks already hold @src, and the other writes store the same data, so
> the reads see @src no matter what order the controller runs them in.
>
> Note that max_memcpy_count will need to account for the extra commands
> (2 * @count - 1 in flight instead of @count).
>
> One possible concern with this is SSD wear. memcpy_storm would write
> around max_memcpy_count * max_memcpy_size (several GiB) per run on a real
> SSD, for each IOMMU mode. That's probably fine on datacenter drives, but
> I'm curious what you think.

I'll update the driver to do @count writes in v2.

SSD wear will only be an issue someone's running vfio_pci_driver_test
in a continuous integration loop. It shouldn't be a problem for
occasional manual runs.

- Josh Hilke
