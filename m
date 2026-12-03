Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796292970;
	b=qSZ/LbGS1DcbNpFi3nrrFLTvscRhnRsIsfk0HChzY3R07SZu7W4rneeGfyvdYc9JaaRf
	 Rnu1L2Rv3od0IQlLEm9OFhGLRif8r73RDbKFY+2vDwFsyW97BXP43pWJ9vv3lUsqqI30E
	 wNlyNE7BNuqe38oPFHpQ8ykzO7iKvGAhXoZngEsovnDha1cN3bZrtfuTEzFV+7e6Ev6uG
	 csjD+FplNZNnq701Pw7BuZ64+bfy8nybtWC/kH7F6utamTmaKp+hooWKwefU7BkN9bi2i
	 Gv2vnQtOBH7rFCVaTTFZ2qQQEaDdFfR3EaBwfqFeouIFwM6KE7PBhnFZYW58G3sEwCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=UTzsEuzVXT9ewdr4+57Y6DW7LAJ1bwvHG/TqhwuzeUc=;
	b=Ug1OwIhkSPw7YBds2TQvqi/KNCGJsRH65E1uG+HtGG1pIiyP6lxSKVLjCHpjcptn0+k3
	 /gpb4pFyMMWepnfftuLpdgEzIMWd2H6JfYNg3hzzZvzOFIJ0o7ODZagQW8abag9kWt12W
	 foprCp5QiFGdR8OchP+WIyUJs9SNSM3Fzs47Ep+Wp0qBXxBcLJYNsE5ynfuVNoONP8/x4
	 wQ1gyHeBYGzDNm2jI2hwLGgUMp0li19XTMTlUB8Fdswb3q66Y2NVWQtSHbiqaXLEfU8Uj
	 nuFFOk+kVL+ziDZlLno5WjUD/Tza+kAJ4zwFzb67Tn1esivPJiUpgTeVtGYqk63uudw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b="ib4S/GY6";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5965D606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:16:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5965D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=ib4S/GY6
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5adf7eacdso4540153c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:16:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796292968; cv=none;
        d=google.com; s=arc-20260327;
        b=dzxnoBO8PCu13vVrlDK1bpmrBhqk1fJw29/+NRXAB7SEIDU0roa0TxvCqBHHxDIUjx
         tPGub9agRXVgvOQ+47Q9dko/+NxgvQkibhXPhwowuFroM66c8SH2FBZ65eIbKIucqLPm
         7tn+WG4TnmzyZXx7H9tJphTXYxVTdWfXj0PkUXMfpoWvVIy60gTxah2Y1RKHvShCEYAX
         8U//RxopkEhzQ9NXk9nTyfyBSN7/1kS8Jn651KfoS7w2gPM9QuIfo7DbKFNyz90AWz7P
         TFs4WzPLYnPKa7TmiaUQoMdN1Pfx/pkOC3sirlwAx6blnGe0OAeywf2qYgG/cvAd1StB
         uE6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=UTzsEuzVXT9ewdr4+57Y6DW7LAJ1bwvHG/TqhwuzeUc=;
        fh=6wUMkNiB742rkXphBGkRCObyijlL0qkW+IdOQw9x5Gw=;
        b=AptnVEwW1pGOavXo4fpqCnSZxp1H2hrcA/6yz9sVi6lqddl8zZZ3FTtbEU16bwQSgj
         GOfl34LOWcKcz3BPD/slOQCfcLs4ogbxfDvZG4YEikkBXMcAIZyRGICWu7S60PBStJYO
         KvQFbI0Enq2ujoUCUHIH9ieYh6K0P5SdZmA/TrDMPKvF0mY5ROUOPBI3I96lvuBvDXqz
         vb8aXAS5C9LqIL4sa6dDa5ZHCYWiB8YqfMJTNrva+kTgy8alo3yxwXWnf9aW+rtYsTQf
         D75ojX/x/MqeKoVybyJp/2lTH5Nq1J+eXpTDAXRs8Y6jrxQmBNxER5OZDm0mB2l4z2cl
         pD9w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1796292968; x=1796897768; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UTzsEuzVXT9ewdr4+57Y6DW7LAJ1bwvHG/TqhwuzeUc=;
        b=ib4S/GY6M/4WFEzT5PK4rqI1p2s8c7eUfDyc6nPFj0KcKf4Abu6sxEQW0dnClDvyl+
         gWLaxWfZ1yprQxGqzX6TcN3nkOzVsLLSW3kdJZXoH9mB3abFJsoslYWMdG2arBcb161H
         Y28e4znU7rcustETxZKK+j/mbzMu3cdOIrzoA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796292968; x=1796897768;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UTzsEuzVXT9ewdr4+57Y6DW7LAJ1bwvHG/TqhwuzeUc=;
        b=KrfOGVGprOYfqEv0fOG01oBrJ+34e6L1XbI/hKd+zGxg95Upz5Brnn9Z5rfOnSO6nB
         xSrL4Ecyr51MKtrNoMoj/ugXQ24sfy1chxvfV3s8yRTlZElfdLFWQjV9xYraLUJqJrEW
         eC+uvy/7FIIf2CNtPCxZBxlRmyzhy6AZnOIjulSEmhKRkecJxi6sHJ59iBbkcFDBkbwb
         rgZi5VZwCUKQMoj3o0hjkuVvX7zruC/wo8zeI4hpr2WCbkKGWBvChWCriGq99WnOgNPf
         h27z3xHy2NbGnETtOvSCoOSZDWrjGAszqS75r1lqn4I3gFUhZrtxc5o6adCxbA8PvY0n
         CccQ==
X-Forwarded-Encrypted: i=1; AL+hErEajgaDHcZLuS5qM2jQSaTYMlXpVA1sedTCzNF8LMxe+AEsYdUgiLaqKvg5vEMXmKkw0DroCQ03L9XrWIk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8LQMMXdrpCuBuwm7zM7L7OOCBuKS8Gymy2IpRt1qK8tSpiR27c
	2gXUi6HYkXkdY9AfuuF/kCJO4LmMvpXAQ0tAe+81Ycrn5Eo2idt1RYr0UEwHmGY+KGw25RrBHKx
	YLx2JpnZflsrSJM3iLs1vRfZgODgG+TbUuT8S5hfoBg==
X-Gm-Gg: AZFdTZf4DX9Dk6+9DOBH21GpjtZRwvTTyIopLFJzEdcsS5IlervUIyUnJKq7E/WjyRL
	h+S8YKloElhB/ipLiT9tewTXv44seUbgHr0XhFgm/LVv6Qxwyk7T9viVctRN17y7DWgw1vRYsZ+
	+5wiI2XQtA+GDmgeqmLQSaU5IkfnP/HuLVDi7VsqgY1XjAVX6zckoKEtg66fHsHpYmA8inZhMm+
	y5EDbnZGHTKdwBlm4R8p42ABow+tWO360FqcJQt+37bj0Gx/xVsn+6+cvejw4at4twciV8bbZfx
	EnyzLuS1dht6jotOuefivh2+RMbJBlIS9k9vhKPpDb8pIokPgdFTHaOxUmeE26yrJvO4ngm8WWh
	C7v6qML17xhnTkMJp6k6P37XB0CQ8iHy3AFGqcrVk
X-Received: by 2002:a05:701b:4555:20b0:1a2:2da2:b278 with SMTP id
 a92af1059eb24-1b556894b6emr46375891c88.14.1796292968124; Thu, 03 Dec 2026
 02:16:08 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202073219.96697-1-artem122novak@gmail.com>
In-Reply-To: <20261202073219.96697-1-artem122novak@gmail.com>
From: Daniel Palmer <daniel@0x0f.com>
Date: Thu, 3 Dec 2026 19:15:56 +0900
X-Gm-Features: Aa3M54pPhBGRW3aLoshPbfZBo_TcKiDWrnz1sxI0CGfJmGDQN1vv-3Csr4P6Z7U
Message-ID: <CAFr9PXmM_9BOnzrswXShPJwvcBtsxA4ZaXFHeE4K7t+4NFsq+w@mail.gmail.com>
Subject: Re: [PATCH] m68k: add Zstandard-compressed vmlinux target
To: Artem Novak <artem122novak@gmail.com>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, linux-m68k@lists.linux-m68k.org, 
	linux-kernel@vger.kernel.org, Finn Thain <fthain@linux-m68k.org>
Content-Type: text/plain; charset="UTF-8"

Hi Artem,

On Wed, 2 Dec 2026 at 16:32, Artem Novak <artem122novak@gmail.com> wrote:
>
> Add an optional vmlinux.zst target for building Zstandard-compressed
> m68k kernel images.

My comment is basically the same as what Finn already said but if you
are going to add another compression format to m68k make it lz4.
Anything else is not going to decompress fast enough to make it worth
loading a compressed kernel from disk or network and decompressing it.
lz4 also has an advantage over gzip in that it's not a complete
nightmare to do on demand IO for the compressed data.
With lz4 you have a block size and can fetch a block, decompress it
until all blocks are decompressed without much effort.

I think I even sent patches to add lz4 a while back, some of my m68k
machines are booting from lz4 kernels...

Thanks,

Daniel
