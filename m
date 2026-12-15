Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371366;
	b=QbqhyiVLkndew1cGnN6GAAnO+HIHFhWJIpdnv5wHYuy8gNAkGxGrwQJzn+xBxNwlwFkB
	 F/22dyG3zS4W1u2VUarTEoi+WzGVDogUA0YSzkEq9QE1H3XRjiga1OqlQQJCxuzusqViK
	 4x8jVsvdgP79f2CekrL7g2imcb20pp8YJDQGXAc2IqrHNWcM11MSzXU3YegBfeLuH2sx+
	 zco7gU0kLVtKaj0VjyGAqM2+f7yZT9BsCJZXSIGSZVFbQXd1Xw/8ExbEOIH4u/XIgaYmU
	 SIK1DtGnvkls4goxpncx6EE4l1Igvw/l5GI8NUN6bhS7qGeZTgy1Saipu8sl2NnHVDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=WQWBNqnxD2kvXmdQkvZ2ZgynBD9ukKc0xQBXk8PVrNE=;
	b=0cUoWnxC0dL57dNxrfMbfdbASVbVJ7S9sCMByz1mDBpyhwx7ckL7ShovBZ8cJ+KIRYLC
	 SScoUhfNDrUqtfxEFTLPWgNqgzsWOGUnJhvg0CHhSUMP4TVRSX0YEa/BHxAD91hOko2iR
	 gMXhQUmMCIxr5oq3qXqgtXtAaCJninck+iIQZt2RiXm9/3EuhvRuhc260hAbbZyUeFeLn
	 muZXnl4B2UCo4aCI7d9JQGvaadq1zOXC3qlGVfWudlmTekHjPiefkBLEp/A/s2kqVyFA5
	 WFo6CRDI8IFj4b5nj4xK4bgKdZ/W7jpJfGqkpyFymVjakTl40yU8jOlg9M/xIL3X4pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=JjfcBUUC;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0889606A6A2
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:49:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0889606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=JjfcBUUC
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94b0361b7cfso121869185a.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:49:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797371358; x=1797976158; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WQWBNqnxD2kvXmdQkvZ2ZgynBD9ukKc0xQBXk8PVrNE=;
        b=JjfcBUUCF0FyzA9kGB6E9POPYRjZASScT5GXGTJ3iRbzT5blzRqTSLgt/9LKzClWbO
         /DwIXHGZHU+jXInonhoz3JiUg5kmSGZW0q+nqK/4RUbqHq7D+cSa28sfEiFdNJ3d/KAr
         Y2exN9iou5nuJxeEzaB3QW3G9fHRby5tF6xXiedok6eRzXD+hln6GelIlu8GOVD/09q8
         On92/1DoW7ktf+xW6GhZdfhohzZy1M7DU/Utow3JN7/Zblp82KTL+klU4MZI3BNmVK7U
         bBc9d8BcqGWJRTVwEMC0S+6vElPacZgmzIeuQDengy4Xc4wq+WRqPKdOmh3H9aGRCaTl
         Y1qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371358; x=1797976158;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WQWBNqnxD2kvXmdQkvZ2ZgynBD9ukKc0xQBXk8PVrNE=;
        b=jLFFEoxLM0OEADpP2mg+5p+aOAs4s5qnU2u18gyjmmc7K6MxmKtyUKaeoFc0+y4PiQ
         zg19RX3PD5gvC+Y1oud1xeMJrgBz9MqkBK8HYJx02qnQk9BKxAU3u1NIsxS/16tl5XNA
         tZYmCt3DWMz2IkD7f+wxa+JjbVncBZYbxpMU4/ffiadT9Dmx3lE95QsBaLrjCl4m5w2O
         HLGzoUY6LkR6lOiPfC2DCWtFY31he7gRpaosQCrz+8ASM1sPDEnToL2u/SHDVP+reiX6
         OBUJIvPOAnzVCnZqYvkfHFkrJXhWcy53JDByzh3e7P7L2vjhwhFBHn/+W9oAanC2g842
         42xQ==
X-Forwarded-Encrypted: i=1; AL+hErECiRPSJJBi2bQPN5sX2zoS4ZOrGIGQhHT82u9XUi/IzCXOc1CGLRYnNgyGSIKO8k9ggRJCcxTWbwegzCc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+nnbIz379PLRkwKohMA2O7paY1c29ZXPBt38hXNf1bGxkH9sO
	K26CUhhKfVjrLYfRuyvF6ck+bs7WPRrxL2p+QhD7pvOb8lKjZdQ9K5GUtq++Hm2kKcvgbd4UNOo
	FD8TF
X-Gm-Gg: AZFdTZed+XFDM3rce4v9uN3RaLuUv3WLhC5oh50kXilKx0brqWq+lMbURWr2O4+z+9b
	iPl7XQuHnpDkSG5GBQWpLL1FvHJyER/jYgW0+GRi/1cTTLSvzloaOYOuAeH8XxMwFC2zByN5Izr
	+iCGpBJLGGirAkXWYmjN9KKP7JkYKD6gK0K1NZF0GzpbE3r2mN6LPpa5MuN976dCfeOp6KgjXM4
	smqf/aZnT2/IfNCU4TZienHuIPdHhGp3uBQwJ/OK3ZnCYP9B0p4Nashh6V/O+X1HJ6sHyDW7WXO
	iKhGNpgbH40+LqtK7SXfNaooWWwvJ1uqpAp95zJxHYbRHFOherUo3HpWmZ9Uet509T8prQmLtXO
	TB4FMHAwdRNRaQ8jI91BZ5S04g6ugZWOt7MOZhljqoAIMb6BYxc/JRBCiqKzJqmJcu419jKYpkU
	XQ6cgIYQ18fPg0VzXjToN1umStMLXn1g4YkUxG1XrzTHDgRlx1CIMV2oTCqpt0exegv5PMOgyij
	/4VAPoe25vN8WrMhgf0Mc5ni+W227qN7HFXIQgaiGjLR9082hHjY0w5JRUg/0Up18R7NsXIvK4x
	J7KKExyputQDc+GFAYtrmeMo15uJTa6b+eR4fvJgZQYCRhYgJh4RoXuTfkbCAlo18c1PNTxkKZr
	u/VfD0gs=
X-Received: by 2002:a05:620a:25cd:b0:947:b201:fabb with SMTP id af79cd13be357-94d49343fe9mr94487785a.58.1797371357494;
        Tue, 15 Dec 2026 13:49:17 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e554c0dsm42034385a.20.2026.12.15.13.49.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 13:49:17 -0800 (PST)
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
Subject: Re: [PATCH 2/4] mm/mprotect: do not add error to page count on
 page table alloc failure
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, James Houghton <jthoughton@google.com>, 
 Peter Xu <peterx@redhat.com>, 
 =?utf-8?q?Micha=C5=82_Miros=C5=82aw?= <mirq-linux@rere.qmqm.pl>, 
 Muhammad Usama Anjum <usama.anjum@arm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Andrei Vagin <avagin@gmail.com>, Stephen Rothwell <sfr@canb.auug.org.au>, 
 Kiryl Shutsemau <kas@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Ying Huang <huang.ying.caritas@gmail.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>
In-Reply-To: <20261215-sashiko-bug-fixups-v1-2-8973fe8293d6@kernel.org>
References: <20261215-sashiko-bug-fixups-v1-0-8973fe8293d6@kernel.org>
 <20261215-sashiko-bug-fixups-v1-2-8973fe8293d6@kernel.org>
Date: Tue, 15 Dec 2026 16:49:16 -0500
Message-Id: <179737135641.1830275.10699053583235927448.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-15 14:22 +0000, Lorenzo Stoakes (ARM) wrote:
> Since commit d1751118c886 ("mm/uffd: detect pgtable allocation failures"),
> change_pmd_range(), change_pud_range() and change_p4d_range() can return
> -ENOMEM if a page table allocation fails when populating uffd-wp markers.
> 
> However their callers add the returned value to the running page count and
> continue the walk.
> 
> This means that the error is either reported to userspace as a bogus error
> code or, if enough pages were otherwise updated for the sum to be
> non-negative, not reported at all, leaving part of the range without
> uffd-wp markers on apparent success.
> 
> Fix this by checking for an error at each level and propagating it.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Fixes: d1751118c886 ("mm/uffd: detect pgtable allocation failures")
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
