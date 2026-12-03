Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796320177;
	b=Y/QOrd6J/leTIF+CbPmRWW/G1303rZzfMl0JOrlHTQCgANJ+l9o4He5LpRDHSO60fZIN
	 /eQ/ZsO3B/G2OjUClSCfb92rfHYaPQAEj1Q3mPrQZ5eNfS9FBsdfm/j0xgiYFj4gtqHnl
	 cEwGIS4G7bBw90FMonUt2uPHv+H4Mj4tZ50I95cVg5noj6UA2L4pmRr3Ba7APBzcCCWt7
	 Q3Wl2YNpbe2zoUSbmRh82XqFfQzQRq7FVEK5+ZVMnqh7e3eX0JihAYKiJpls0atHA7jl7
	 pQ438TdXWun6GMiba+wkof8xGyynyS2azKjcl4vvwR57+2B1glWmeFzp7804t/i2clw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320177;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=UiAY1AsW16kxfe0HB/NNPItmFNt8ZKPS/MIOq0kxkfA=;
	b=SXjFGu6G65mQ/jlN0zfkq0xiEJNtIhqpcZasDVVqN7eGXh497l0QznEKIcRK8SUY3Xw8
	 Sw9msTq0KBm3P65r5V0Jjd9htNYcXLbN63veLk0oktFST0N2EBIuTs803zUaxMVcvqBEQ
	 kXNHlEePh32YqGB9iQv0mqvIOgiLVe0Z+NKWv+ecA3h3UMTl0boN5gaWKPvYuor2UUO5c
	 MeUuC5xmoH1k5i1OU4mPZ/q7gpc9b4LD7D0eGBBj52cmtDdvw4WtwZIIsIZPlMHF6Nm8A
	 BaZKhZhCT4uHLOiC9TKR39cqNj/QJ+nnLLcm9No3rrsk7FHVqxX421GRpoGv4KdAFug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=idkmanager.com;
	spf=pass smtp.mailfrom=idkmanager.com;
	arc=none smtp.remote-ip=209.85.222.44
Received: from mail-ua1-f44.google.com (mail-ua1-f44.google.com [209.85.222.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EAED606A336
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:49:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EAED606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=idkmanager.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=idkmanager.com
Received: by mail-ua1-f44.google.com with SMTP id a1e0cc1a2514c-99071945aa7so7593148241.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:49:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796320176; x=1796924976;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UiAY1AsW16kxfe0HB/NNPItmFNt8ZKPS/MIOq0kxkfA=;
        b=Ehllf0pnK/wOZYCEBf983vq9hOl+aPpPqYWRDlUBh9XMkY6h/NdLsN6wlpUH61oqjw
         4r6a5MOe73AjvbxpX4RhdD+1YcJ8D0aSEHsCEQ9fsrNgxWCM+zy2A2rjheTuflA3wgvn
         a1xfBT43msFLgFDyMXsz0wAKe0F0q3b7M+Bgx2UhHNcPk+mhI2C8QMC7HGfXZHJkLb+R
         vDFNNZ40KZUiaK0pEy1qDjhQmGuXTu3gkrzxGVw9WxddP8aAXFiVlkszSKv1qrkvSsHa
         pzK/KO7DkCQBjiKAQog52oocwLpcYo0Osb+F3Qnl+eutYBr+uqNpVFZsstDiht4l9Dkp
         adgg==
X-Forwarded-Encrypted: i=1; AL+hErE/V78/j9Nz6GCJuvsxg3plx1Ch4yQnhSkBFQGQe3+mubZFCow1717Ind8Pbr8Dsre4TJkxZQ5XSyrJMYU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8+tJqF2BrT4zoRvkRyshf80ODB3C3AgkaObSjtq10ETStnLHnz
	EnRbD8E5K6AxNuI12cHRKRYPgFQ6C0wPD+/J18DDfu5iCBj9znWFaJhsPRT7DkgXGZc=
X-Gm-Gg: AZFdTZcxR7MUCaII62nf28ie6BouMdzoGOaMsq6eYqL8HYEIB9R8JGhmih6zrBFV6M4
	5GAEDCyoV3BOuKYgEIziza6FjWc54LlHGhXVUZE19PSDA6F8AGL/MuwCk+JtUA9xiN+pgd9NPFu
	I6k6o1h+fg6yzmmOUe0OHREtuhYCUYrMqYAoSTUQWSJEZfMpW6UUnyUAPefdLN7w3Sb5NpeXrfJ
	k4siP5cXdOUTpsotGe7Y8+aeHXs3G5WyN6dCfOcKP6IuR5QkEUCBjsAzJ8OyPY0MedrXhvF10Zf
	Ocgyak3RmhvmLlKYSJixyYEU+JWIFAKapv+oYJHtrhFTzV2D//y9vGIsZ0xJhQUlLcQ0qzcD1nv
	G9IEWNXQb9x2vsRJnP55pk45xx9/mKALJ8w+E8gUqTTDRUNne5UeHyVpsU40VvdZE4ettYS4HYc
	ZsBk+qj1sVygSv89qjGeZpSFpX2mWjypjiDIiYh3H7+oAtf44/OPZNVmq2CMOEGeD+1G1io+01P
	OUe8RWUmyBbzTuM8ggPO6hnotBGxVQBid3JfGszLtAtJeS+jWP0tT0m9qkqcFjgXod6Qt4tHE3R
	jUv8E2o24eMi4k0vPTpteoo+y20zkrJGo89KuDaQwHlJuWMma3vtY/8L56PnfvtPwc1oUw3wZri
	OAFSoplYW
X-Received: by 2002:a05:6102:448b:b0:7c1:7ca9:94bf with SMTP id ada2fe7eead31-7d739462bc5mr33336583137.19.1796320175923;
        Thu, 03 Dec 2026 09:49:35 -0800 (PST)
Received: from [190.160.10.70] (ip-59-153-47-212.alfanet.net.ec. [59.153.47.212])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6e033aafsm43828106241.7.2026.12.03.09.49.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:49:35 -0800 (PST)
From: Ing. Alfonso Kuen Arroyo <gerencia@idkmanager.com>
To: Kenta Akagi <kenta.akagi@linecorp.com>
Cc: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Ibrahim Hashimov <security@auditcode.ai>,
 Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
 linux-kernel@vger.kernel.org, mlombard@arkamax.eu,
 Kenta Akagi <kenta.akagi@linecorp.com>, stable@vger.kernel.org
Subject: Re: [PATCH 2/2] nvmet-tcp: advertise a 4 MiB MDTS limit
Date: Thu, 03 Dec 2026 12:49:34 -0500
Message-ID: <179632017423.66064.3687495030163187024@idkmanager.com>
In-Reply-To:
 <CAHAfc0e9QXPknL+safsVFdvcEFA+Q2F1LN=6fijovzT6E0H55w@mail.gmail.com>
References: CAHAfc0cDXFSNcm-ekhMLjw6VfCV+3P_MfmxEFSXGvByjdMyrvQ@mail.gmail.com
 <CAHAfc0e9QXPknL+safsVFdvcEFA+Q2F1LN=6fijovzT6E0H55w@mail.gmail.com>
Content-Type: text/plain; charset="utf-8"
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

On Thu, Dec 03, 2026, Kenta Akagi wrote:
> Provide an nvmet-tcp get_mdts callback returning NVMET_TCP_MAX_MDTS,
> set to 10. With the current CAP.MPSMIN of zero, this advertises 4 MiB.

Thanks for sending this.

One thing for the stable backport: 2/2 is Cc stable but 1/2 is not,
and the hunk here uses the comment line changed by 1/2 as context
("4 MiB arbitrary limit"). Applied alone to a stable tree it will not
apply cleanly. Either Cc stable on 1/2 as well, or swap the order so
the fix comes first and the comment cleanup follows.

With that sorted:

Reviewed-by: Alfonso Kuen <gerencia@idkmanager.com>
