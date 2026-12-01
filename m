Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796152633;
	b=vgv+pd/Vpe6/qB2LimlYIjeBQ751qDtGAjc9dlqVLULvEMYVh3YxhZuWyUOzkQbzcunQ
	 YPUBOU7AphH8F0gbSyfW2ONaPoddEWxmgsOM5XqbdBd13vEYfWWjA6etELIVQUiZyEYQn
	 IlxZnXJcoJ3aQFxo10amF731L+TNFja6bW1Igw8rhgQB7KL3fqU7Z3ukOm6jZx0sj5T+I
	 GIo7N9yj9QFzgOQdDQ5fpqR7SI7+YsTu3BHh5zHj6F+JBoh2kxnEo4ZPay1HMuZYm0Eqv
	 SSv29UwLTGM942awzOvtRevXVmIcStILCVmXPZSWyjX7j2BqbjGmzgjncuLEbHKpVbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=q5j8jQ4LXb7OhDzIcIlNVXFwe/xn0FGZYy+kvDGMAQw=;
	b=VD2cXprfxVKFjCPgKvRlUU11eR7ugU55IClkedFQ2pCYzggSlb1Lvs1wO38k4fzWF8mW
	 MtAQtUJpu8wLer+WcZtqvDN6QDQggrJPxgsFJs0AU2fP6oHBfrIiSOap6WgUUhe8Gi8qD
	 oDDTvXeBhtTfC66psPcjwrfeZl4T/pd3+bc2ZwU6Fu7/Jt2FgYFIYRGfkN6fzVy+vrgCA
	 VjmbsHCgl04jXvorhNKTDgSNai14KNoizUXZeZKHVdVgp+W0/g5O4pB+lF0JjnYPgIy9O
	 2H1k/KcPPSGbvMEw2vM2U9JsgzZ4O7zxk20s8tOqUbScWzJEsDBOl3m9wzdn9oRkrUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xnisEfVk;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 786C2606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 19:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 786C2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xnisEfVk
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55dc111ae86so45980321cf.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 11:17:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796152632; x=1796757432; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q5j8jQ4LXb7OhDzIcIlNVXFwe/xn0FGZYy+kvDGMAQw=;
        b=xnisEfVkkr9Gbs59edGya1IfRC3fjLc3cgH8zG0gD/WME71n99eA2a4G+cjVSjmjom
         JiPn0CrMkIsiTryokRrKr9UFXo3HfKDH9Fam8zU9d7lnVKFCDiY69/iCaNfqdNggbhAI
         y6FrVNH0CSBYGGBABcyYRpRAA6Pix4mg+EH1esRE3NwHhj584ja9q5K/S1mLl1WQva8Z
         ZT3lElj+IVG1jourEDOpZTrmOHVjN43JPBSvhlavacf4NA7aL1hxLlRwDmHm73gJoqbd
         gpXi5JbsKdlrvBk7ZtJcJZDL3oJ11ogKvGl6ati9QkYR2gdttGYer2jQ0Z8y3AnF5zPl
         cBBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796152632; x=1796757432;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q5j8jQ4LXb7OhDzIcIlNVXFwe/xn0FGZYy+kvDGMAQw=;
        b=0dVQzcF7DpQvbqvvHaOB2PTo+m7tsVkjWu9ROi4yrIlp6E80/hyFT4DxH53ePTKFq8
         CJNLrVy3CkFOk+o71vAakjkp0fzE+95I5GxuuaPN13z5qkOIGdjfeyYoiemn12HDyTdY
         4RDTcTrqeOfepG5YuMzP7J7had1gg1uaE9gLVbPMY6nAG6Px+e5QDuUfP6z0PpPyaQbI
         XgfnBWBKQNi10YD96y5RZfpnH2/I8W423/bnbY5ItNLQq/LJp6e7TCbOAL4fCfzzVsQx
         UsILgbujc94+/clVageJP5uHMArLqBONYf3ZfPWR2DgtVZu60X1qiQ6vVnhO1WKeMl9B
         H1lw==
X-Forwarded-Encrypted: i=1; AL+hErHqmo8PWQ2cfF5QocCkmZOwYbefD70RYNDPfo+6BuVNq5DnIU2hSf/pR1v5uFzzrovPBbxBMFoRsRUEZnU=@vger.kernel.org
X-Gm-Message-State: APuU4Z98xkuD/vURWZuZ6wE5rBYOVik4eco/H8MA50q/4w3oWQrpERti
	s8F8op2bskra/royxVt47ABGj6p+clLtjQaWGc9DrDrqrmxFH8j2kNmV
X-Gm-Gg: AZFdTZfXjNq22HgcKR/4km0nID6g8Z4hpTXkQlqlh5Rqpo8/tgxddlSzFNntDNygIpn
	/tEj0vhEdjiQ/j9jb5CZPqjJn9jsg6IYrOfOPijxE/VxU4Q/aaWSKsI+5AKFgFFYrwEcLPLOz1Z
	wOSl4Vahz+YIf3shz4SVT0lcyI7PPMYJZTJKBJUcv/1sJkrfvSwpmM0zhHd+VrDUz4kYxJdprW+
	Obu9sH7EfIoimnhkMNFR1FLZ4t2BovbuEStOrksgLMcF2+HZTHEb7kNFWz5mUJMpk/4L8a3VMk4
	bOD8UH7RCbldpf0cEjdXpp3kF0RE9HbZNzhvVMdhp6/RdCMkwPd9mmDutca68hdyIypGGzJPFPY
	CtuUljG308nMmQEsSyaaSCsm3FnPEXdlgoI2k2l2zIq419rh1TnkVxI0z5gkppI556AqF3olSDZ
	iLurToxz7tAHvkK0pMXUfGn2CiH2gK8bxKGH9hZyWT1IyecoTdhXnfCFQFbSMFnbaEAFD0WeoBu
	mGSPV6Nxfq1nFo6T0sGtMI3wUEDbdWE2UYmqdFk8wKxV59PjjwUbZMdeqaBwTeUWQykBavsDdHN
	Ir/Di2yL02dtnjaoJrcboW1/pS/v/2vZToN6Zkt/lITMrhwPxREqhuZDv4ac0HF+f+YdU5XiVlO
	CfPP7
X-Received: by 2002:ac8:6906:0:b0:535:2283:20a3 with SMTP id d75a77b69052e-55d76a1f731mr665960111cf.33.1796152632245;
        Tue, 01 Dec 2026 11:17:12 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7882e2d1sm316147081cf.14.2026.12.01.11.17.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:17:11 -0800 (PST)
Date: Tue, 01 Dec 2026 22:17:09 +0300
Message-ID: <a899d2a344a82c437a1aadb81f2bfe96.ndokutovich@gmail.com>
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Xu Xin <xu.xin@linux.dev>
Cc: David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Shuah Khan <shuah@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/3] selftests/mm: skip the ksm PROT_NONE test without FOLL_FORCE
In-Reply-To: <20261201071530.523346-1-xu.xin@linux.dev>
References: <20261130173950.41003-4-ndokutovich@gmail.com>
 <20261201071530.523346-1-xu.xin@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Thanks.  v5 goes with the shorter message David proposed, "FOLL_FORCE write
not available", so the CONFIG hint is dropped:

https://lore.kernel.org/all/20261201191644.44219-1-ndokutovich@gmail.com/
