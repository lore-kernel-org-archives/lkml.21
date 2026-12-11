Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.201
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796978313;
	b=nlCzrAv+7QqcIPtu3uFo0pR/EsjaENoeu9TGpYdIBgNfvlRN9lpMJp7i6nMkvx7EssUs
	 KpfiL8LmKtRZh9BQVH3k5gYGE2FhI4MGp8LBEn3JNmn3c+dhzBBcvMKkylq5LuEsOr6rc
	 12oAcrEf2wRqfbGyb6pVYUL7Z/nzJAsvBkFr5mXmNdvoYHxnCB7ryOfSZgcHeTs6p3bMu
	 M8b9rott8wvaHeYiz0iqo3SyxbROj/1QXuzjd8vw7ppwf417/pDZoYz7vwOiYe89oGNft
	 eltChqO/Kjz2DZ0giGp4Rb9AKKSQFgUyZtZymM4CyYChycguU6DcsDUw22AH3YLcXeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oGCKa4nc/oWMI++CNOeyWsc4lckkAl3uKQ4M96dQYdk=;
	b=cdy/9UAj9U54KLF8SM6sS4nTrYvEmpTPoJTAKFRdh99yw1YEVdjedqVZFSsmMGiVrOdn
	 qYFVuzLV2B15hWLQ8HjdBYQBqapvSGMTEXjzjOwM44IkPsivbq5wajrbMPQWEtZmS6sw3
	 ciqxxG8TciAmP8DeVBXYG6wv/nSdwvjyYFlg8QN8O4qo8nBZbPkD9Awv2RPQRTqQFLjVN
	 RJb8oyNBoEDrW51B64Qn1Fa6CZQlMJkwtOUWb3pAM5OTS1B9lqBjxO8KKXfJS8hyT03EB
	 reeVMZjXaRh5bc06EjDRmiIPjBEw8/UD9WYKGBTyaEMBUSmNFoZYogkj4GeSgg1sqPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k3z4HZ1k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.201
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FEC5606A6A9
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FEC5606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k3z4HZ1k
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-57f0b8669c7so279684b6e.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:38:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796978311; cv=none;
        d=google.com; s=arc-20260327;
        b=GJE6Egzry89UYoXiMFPPEAaSdy09KEw5XU70xiGEtapsdmkro8lOP9+04Ah24rX/rf
         CO9va3pWm1bmCFff7NhAXvW2fO3R7wEXa5h264f1KC0zDDWvhNE2GnO1LyLn9ZhMU3XO
         ubFcbhQMtX2gfXt4ZzQ8G03L/mQzAoix51ZH7UYOcGiODaV6W15fHQW4pJ1/I5Rr4Pom
         yvwz0+WnuALs2JoMq1gmvHDvV8Ox35d+W/uMb2KNQMbYKVbtAj75qSC/GBwivkFzoPfm
         1TTXwTlA5Ib7Yuo0W0dYtdZZZiH/ZnZqlt//S9fDhCxdkNb2Vx+h8A+QeNaUXrBfHJyP
         WnjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oGCKa4nc/oWMI++CNOeyWsc4lckkAl3uKQ4M96dQYdk=;
        fh=vyRCV3Ga75fbn+4D8iIPG9EW4ei64RtUb7ZoPpK8/CI=;
        b=P25mlMIHVfH5n/dJM0qA0fzzbJ+8UwQQchR6Hmvm45Esh/349DY0ZAOwpK1H/UlSn3
         NzO7DivTuvYveWatNQj7h/k7YRGq16bE7fp7lT5h1Ycx+mkFiegF7ChsxxNTp0rTiXIa
         6U42pZmXLqj+xL4mQoLbMum4HzQCDLX3vTOMB3nievNHY6v6OhFGXiJHsxo5hoOb2Hha
         sX+gLZSjRbSml7Hh1Y92cmFZppjZjMeEJc0Epns4sZ7vjVMoxK5w9sjykg8Wv63Mvk2u
         5ZkuC2hEO/1Bjc40KsHPi2xjTY1UL0/heAEfRgIu7yIw7egXfe5izXcsux6KvrWbWay8
         bdkA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796978311; x=1797583111; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oGCKa4nc/oWMI++CNOeyWsc4lckkAl3uKQ4M96dQYdk=;
        b=k3z4HZ1kQqRnnRY9ttWpuHnNcG7nAnXSioSon637bzib/3j9S4UgP7hUMMwgrpmJ27
         MCJEiB93KGzEPhYhuXs/l59rMUBZvYGzPKSHVt/lLl2RbJh8U3SdklKexegBg8aa8STm
         EqBwbYhe9m/M69eXTIYwxRB4dOkx8A1yg6V3Ciy5WfEWp4SKDSe2r2raXEItUNVS5GEV
         L8FoEh25bgmfFLzkeUVSh1r14P+F69QlAFP6qH5gujwFmngN7wvhRJ+wmoqBFgvzmfjq
         HuYgZXYi7zl+Z5TahEynLJxtXi+q1TWE6O/YRAmrGT/UVC5bcW9eyKfFHjLfJhAQm1Af
         KY0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796978311; x=1797583111;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oGCKa4nc/oWMI++CNOeyWsc4lckkAl3uKQ4M96dQYdk=;
        b=uGvGQO47/re49v52NqKKV2e1Ixc4tqmPwxpRRlhPpdpM5ZRpEaTqg3qjCWoO3uNMqZ
         quy/jot6yYpEGpS3Ujsb0iOeJ84PNUvsKtuzKWy3zjx0hLczQnEgCzoDcHqKX0Eox4XU
         Dz2dARnmi1EktRMQ9MasVabRgi6pg1o0Z61z/s880z3KY0G+e98ZR5w4yQM2ZnWqES/l
         mQsp/+P9oKm1UHs2cVlztBCIXNXjBHut+JCzPOZZVsWrG6nLOMLQN8hkfxPUMWVFSTvf
         NGR/Z+dvKAZ4mi22FK2Ml07aGLQXg5h0t65rPCpUjNrOGYiQa89CAP6r+hVk+I+E15F/
         Wfnw==
X-Forwarded-Encrypted: i=1; AL+hErFdbbfleov+6miEL94v17+hsLMfYZfW1jXtbW+CK36GQV8I0AoXg9Cqj0gcEZnNcXFLBC+aasyWXD/JoJs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/QsitMLOOiLtHXYrGd33GCSZs4BZYIKYgvOaF2f25te+bGV1zU
	xdtNA191hODinOdiIFmijVkjBlbhsXfeboqspmg68DRN18nrxkIHhnS2l3+blQ2dt4ik/yfv6c3
	gqTI+2Tz9Pb8KDtHbgBhPLck0VxsJotg=
X-Gm-Gg: AZFdTZfEjQIm17pv9QUDnLBySc0YMRENRuFEQDaDxRyqLQJuAGomwPDBt0ODC3qB32p
	wIfkx/TCDH0KksfWCAFuKWzpLbWzqSn10oN0dCXvxkljAPaIIJ6+RM7hvqFDbxcn0crmdJNYdYD
	BWG1Z/x4YjsIRQX7Hy9hTBY3WRQ7yzTQGbWKZk5FRaQFIn8HkjYqpRKxlxJLGuvGEQ5Xn48Ftc6
	pSVOp7gM6m+XZ2gDh3YqKA4gXfQ0vhfxYj8zoCMb+zfa0/sbxFlDWXcMG60HQHTIxbGyIfjC+iV
	PY2NHxrvxZ2Iq6GtFQCFD0o6xCLPmqOAtSW2BDf+QUPb7JVgC4rfljN0QBa3b24/ZZZr8/v2w30
	/IpfGRuOv47m72iEl+9yOGMKzV9SYvkE2Ucw/VN859AxlfMK46q0ys06IaT0rj/v6JuMSOnmX+W
	W/hoFF14DVEd/juh49WfRwFNtlAPyY
X-Received: by 2002:a05:6808:244e:b0:574:93c0:5ae7 with SMTP id
 5614622812f47-57fc6294617mr2267611b6e.12.1796978311450; Fri, 11 Dec 2026
 00:38:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-hugetlb-resv-drgn-v3-1-01d0c5d08766@gmail.com>
 <0b6577eb-f9cd-4494-8168-07252ad24c21@kernel.org> <179687823067.2.17019287329055344427.b4-reply@b4>
 <axuSC88jPO60EwR1@os-N5J97HY9XQ.tail2dda0.ts.net>
In-Reply-To: <axuSC88jPO60EwR1@os-N5J97HY9XQ.tail2dda0.ts.net>
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 11 Dec 2026 19:38:20 +1100
X-Gm-Features: Aa3M54qRAwFXuwGwxyWlT_4tRyPzEJZ8DUqpeMJkRSvbA2223P_4kIaCEVUleGM
Message-ID: <CANOyQmEkp4eHFVmx_d_ErSWfsET-rQhjEkE+cjxpai9hwW3PrQ@mail.gmail.com>
Subject: Re: [PATCH v3] tools/mm: add a drgn script to show HugeTLB reservations
To: Omar Sandoval <osandov@osandov.com>
Cc: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Ackerley Tng <ackerleytng@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Zhao Li <enderaoelyther@gmail.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Karl Mehltretter <kmehltretter@gmail.com>, "Liam R. Howlett" <liam@infradead.org>, 
	linux-debuggers@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, Michal Hocko <mhocko@suse.com>, Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@suse.de>, Mike Rapoport <rppt@kernel.org>, sashiko-bot@kernel.org, 
	sashiko-reviews@lists.linux.dev, Usama Arif <usama.arif@linux.dev>, ye.liu@linux.dev, 
	Jinmeng Zhou <zhoujinmeng@bytedance.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Omar,

On Fri, Dec 11, 2026 at 5:02=E2=80=AFPM Omar Sandoval <osandov@osandov.com>=
 wrote:

> The bar for drgn's contrib directory is "it is relevant to drgn" and "it
> has a short comment describing what it is, plus the mandatory
> copyright/license stuff". So the considerations about how widely
> applicable a script is aren't necessary there.

Thanks. Then maybe later I will send it to the drgn's contrib.

Thanks,
Aveline
