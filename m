Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796488487;
	b=ThyOaYpnPubYAwdb8A85aaVRI3NWV0/ble4PutFs/PXbd1cj/FA1BUnMz1NHXnQP6E5f
	 2p4W0P2rl6abEib6FCB+XPBUm4onmWAGPttXVDvUil7RjlcI29KZ/l25hze4omo5zO+Hu
	 +QLUUqIV8P55Fa3yqDE+dXU02xRJj1WGpnC3ZgeYZ1aVkv3RToRCI8fMO5HCtvQIcOefV
	 zJusczYPQuDpN5/EbEddhUnJj3kt6Ec+hp/3Zvt4FW2pKDlHKTsHdXQHbJXdly6bCr/LP
	 jBgXMpXd2TflsSWUq/at9+GSUwKrXmwHM1dK897ihEdGj8OuY5Dw5GfdxY1ETpRs2jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796488487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=iKlBCON4jmFqvM89MEvMm9h4KMhDNlGyzhPYTRCjm8A=;
	b=Lv5xzN2hxO0FwA2er8eb3MUV3N3W/8vVrvfsUQfO5sxdjKZvQqoLZ4yYLG2IQbor/qBN
	 GAvp/MllueZMsXm3rX6E/ip8HKmlJHy6C1hqzdcVlYwenSNUgteOoF0umWFxeKJLHw4Wq
	 ulIY3XUxUBnrhNJuZaIehwMIUxt4EXGAxe2sfPDXycAGV6n97hibwqE/zz+IXWpcq2QY0
	 xzfsBy52qm8fNGBNixHVsS2asATsgrGQQomVF9+3SCnQMwgPqCs9mnRk2Yk1xccJnl+tJ
	 p0//njmt/HSwok6ctGOuW6eQjhZK2gXaYfLj/aLl+MHLlU6BfqOWqQL8cEXWzqJdJKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kGGEFS0l;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A25E3606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 16:34:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A25E3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kGGEFS0l
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f03920c477so17905735ad.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 08:34:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796488486; x=1797093286; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iKlBCON4jmFqvM89MEvMm9h4KMhDNlGyzhPYTRCjm8A=;
        b=kGGEFS0lSNyf+reBBSs5c6c7mRzXHeLgtwapn5eSGqCKPhAf0dGAU2fdcnmaZaZa1P
         ZUb2rebOT4chqwC+HnQ8UOp/jIgg4WoXZzp6k3cE6vxxg1sC+LD2C8qSxpF3ww19wfSK
         1y9J3l2VVKoe09EWJiNnQZogFkWHKlu3Nz/YVk4LOcNDCOWuUsabBaFhuoRzK4Q2O4PE
         pXS/xhyCVdg5WaL8DqL5raMIcsiUs1nKZktSDdLuo3UwOjYcXxD09N7M6qonCyO/Wa0Q
         ee/wqKD8FPef7zhl+KoV5D+6HRZaQNIna/IIlRY4j9/zycdQGGc902OBzfCA+Mo7TbVY
         B7gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796488486; x=1797093286;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iKlBCON4jmFqvM89MEvMm9h4KMhDNlGyzhPYTRCjm8A=;
        b=Q9tOQ2oie3U3fhFuE7uJj4objGvbD+p4xVnO2rmn1jHByZqhbm1Fb6e6mrTPt5MQVE
         Roy9aOhpa/Yp9OGHNnhuZHHiySy85PWIPLLLWPUY/90ywp1RzwQyyOntvnbcmU8LRw7F
         vJE0B8sVbz5Ps61nGwPlGQvcgfuSY2xuO4+ji9DUbYI/xbHa9LiliI1vOkQAdQPeMlbY
         n3ebS1ymgMIMX6Myl6Ruz15ZwO7u3svHpQN5nrbBd+vFOkKni4NI2sv3/QnidKIpiKh+
         IVlPG3TKeBD7az8g5LTao5Sy1mFiY5aiFuBNAbN3OuU7XAWZb5LiytNSR0UoSKxpoE1B
         ddvg==
X-Forwarded-Encrypted: i=1; AL+hErFnBeupbKPVAtvDxgh7kAWNMpeycMOdUuJNngcciCfI08M89MbvByxGuucFEojBS9Hn5mjorYQA8UzoqCQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjsVsWIpOjnDJUBuxPEme8E0hFkz1n258Sv/xEiGsi6O40a447
	WseGIqNcEEaapY4HPAOv724WwUlAVLiSvGa8N7JFi6CgGqUZvs8jDgpE
X-Gm-Gg: AZFdTZd63AdSW1RhhaCsTTica0dN0K+9cMitaUmWvgP8KBmix5EvvqFPru8eCr+FLZH
	O4ELu6fWK+39o+hlRTmf0FHZcf0g/i7w27lOWtoFItDHxZFqJMMP17jdl7dIGG0FTN04ZEWPI9d
	vAa3kPxaNrYSFp3J+2+2zieft/sN0+vhOs2COPNzu/LxVWSQPThIIbkYfj46ALCQ7duRWBOp6Gf
	uwgVOuXyLo3xhVHjKaZMUc1ZlYb5EpicGjlg2DFmNkw6tG2cJi1JQjwRvWKVSny6ULfWU0qRjpo
	k2DY7U+p3cu+n7+V7DIb2jT7dLErzQXZbA2RduLK/uti/ah3BsZLM52HBzxD+rZ+f9H9gQShBKk
	VwLSyAG4JEomGaB/hQu2kVjXrjHq0ToG3fYM9tHBl98zf0M6UuvSkCQEabdluVTaQwWiQe1enTV
	JP9zurXB2NLdK/7EKiljOILSWVuSrELJ+/T+NR1H52bRzOPsp+NPgRcofalvkQzspggdzkbGdmO
	VuiAENc+r9uD1TJ/08KCqgsNKlE8jPtUkyk1a0bwIJCEgpjH8zr210CdkFSAJ3/zfZGDW0jYiau
	+xcn+JJBp72fStdRRKhjpvgTal458QJtRKwdDpmBz0HGRcmJ8kaMdV37znJ4DSMfX4BwjFxmVMy
	D21sVPv4r0OtnacONeJZYhj0CcIkqv57+tXd95wVdHL5+2xc/pEqUK/dG0Q==
X-Received: by 2002:a17:90b:3d88:b0:3ab:c80:9370 with SMTP id 98e67ed59e1d1-3b5e0653325mr4371608a91.20.1796488485600;
        Sat, 05 Dec 2026 08:34:45 -0800 (PST)
Received: from localhost ([153.61.198.247])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10dadsm14691935a91.5.2026.12.05.08.34.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 08:34:45 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 16:34:44 +0000
Message-Id: <DNCY0OKQZ0ZC.1KDUESVZLO2VK@gmail.com>
Cc: <bpf@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v2] lib/buildid: Avoid wraparound when aligning
 ELF note sizes
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Thorsten Blum" <blum@kernel.org>, "Andrew Morton"
 <akpm@linux-foundation.org>, "Song Liu" <song@kernel.org>, "Jiri Olsa"
 <jolsa@kernel.org>, "Ihor Solodrai" <ihor.solodrai@linux.dev>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>,
 "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Emil Tsalapatis" <emil@etsalapatis.com>
In-Reply-To: <20261205131119.105160-2-blum@kernel.org>
References: <20261205131119.105160-2-blum@kernel.org>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sat, Dec 05, 2026 at 05:11 AM Thorsten Blum <blum@kernel.org> wrote:
> For u32 note sizes, ALIGN() wraps the values 0xfffffffd through
> 0xffffffff to 0 before check_add_overflow() runs. Parsing can then
> continue as if the affected size were 0.
>
> Use u64 for name_sz and desc_sz to avoid alignment wraparound, allowing
> check_add_overflow() to reject these malformed notes early.

The code is the same as in v1. Only the log changed.
The reason for rejection is the same as before: nothing is broken.
It doesn't harden anything either. The owner of the file writes 0
instead of 0xffffffff and gets the same walk. Size 0 is valid.
I don't think we need this patch.

pw-bot: cr
