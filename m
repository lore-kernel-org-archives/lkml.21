Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795982332;
	b=lFAHObqLIgfro1i0aDXn/PK+XaCulwB7lI72+/UopXeBJuTKj7N1GBsDy18UB4wmVVdX
	 wALCIo0fRnY6EPtgxIIPEogp8Wy6b2xs1D4ZpPUzhNznCsXgs1g7P1ioE6WrjTPdUEifC
	 kt7hUbFq01hVjYj+0a6BZA/bJs+varYtC9WTu07z+Psv1P/XknStkHdc5a5FNfzeqzLBG
	 qqJvR9Iy/OMqoGpb1dbqVT0+5k95Jr0bxpIyy3SZU+kS6f7eUXyfL+bWBK04zVGBoJexf
	 6QXCr+8l7rfkr/EiuB+qIY2VvIGdhhFUjeZkTd7eHKGs0sopNcESkkUEjjnkbN9UxgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795982332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ViH0S7/UpxnIdS9Bw1i7+pFRZ9JRIszEWkqCmJcMzs8=;
	b=JIZnizkiJr0//AiWCNMNiixDEfArLncvWuvWoNvFKcftnwx63X1qio+nPSWXTb4Y/i8H
	 fCbGVUWwzgDMI95HR3tIUFxWXwcr0pJDRjqVI0V8fmzH3UP8Uz4sFEGKQNfEdhEGnP0T2
	 pLYN3DasrCS8ibCNpCj77IfqxHe7gjgL2lglUUCzlARASV8ruIHCFJ+dz1p2aJhVfueOl
	 U1ZjZ/nWCFICKCh4RTl5aiD8thOSCmVs1IGHTWZCK+xeG0+qK8FVTCXaI9exZ3gsJaiGP
	 kpT++Xw5vHFxUfvSLPVv3z8POuIaeyc4dJGhw1z5tVjeLziA7xG8z3x5ByPayVtpXBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rAs1gYrZ;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26222606A329
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 19:58:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26222606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rAs1gYrZ
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a42b34e930so8617006f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 11:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795982330; x=1796587130; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ViH0S7/UpxnIdS9Bw1i7+pFRZ9JRIszEWkqCmJcMzs8=;
        b=rAs1gYrZVBFp3QK1sDsTd22jHvIDxWtnE6bbDUMEWjiDOFomOqM8eW0znIXke7I6wW
         NzCQmwfzugccTCy/rMptdDTsZS6d9OOEQYqVoN82mGMW7cngczpwrxsKwcqkro0+M3EW
         p2pRHQyRz/qvy8mxImIeTpz1cbkjpj616Rak08Gtl2bHldXq2Woy6RWBZomXMcxZh6Q1
         C/pzzJ8aR0k/IliZFXlZc0F+mDLx8BfMjojDy26TpjU3yjwwQTaNQAUaI1zAXipV6C1c
         a/apz/Rp436sP51QbVN83kbrTc9F908ovdt/wRvIGfsgzHkzICpMjOuSvbRWFlxNmOEx
         5Hyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795982330; x=1796587130;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ViH0S7/UpxnIdS9Bw1i7+pFRZ9JRIszEWkqCmJcMzs8=;
        b=HCN/IU8JImkTkeRY/dmf4XI1xRMlUAYoMLey3vo80ASZHrJWQuzhUiPxcu55TrRi8B
         0ra3WqkPfHfsTQWu062ma31AgZ/h6ctCDIyO3kf1mc27uV5BxZAe7tu8YOYZgtyKSqir
         LISYM2Wm1inxfx5LRvC3+yOWJ45kVispAkjFC7WHWGvScQIIcIVgl4CsRgfnENYjx8rv
         syzOLSEWddBgJewHaixIpcJV5a6f39mijLW8LMqBr+0coW0G8ec+LxRdiumoImQhdVNq
         AnFuBwiGDW3OSYHpuIgU8PjVoa7JmsiAtqJqIRnAtRnq06TowDP8yATw9zWvhF0cB9DU
         WL8Q==
X-Forwarded-Encrypted: i=1; AL+hErFk/s2r43Udj2bzC4T/dX7VyTiqFaftj74ZvJERLHZBNgzfUWpeD21MfWk2i49cjcrQiauTTBc48ecn/3Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z9sXdPBkCSsFDj6uF8J8z6YoZ+eor0ZIticDZrsIn5KqBvtj16K
	GrAWkZ6HFbxrxVg7s0uhohStiKUaMl3Ruz3ZU1IL2g+haklA/FPz/l8R
X-Gm-Gg: AZFdTZf+A149P1GA0n7VNl1dyIhhBj2p5i1edQIKhPSWX/VGcEvjt3hYv4mDNr5kZpE
	vsHVWWtg8evP5W8R5gcG7bSiTndTlKIlMCuf3ITst/aK2akT4E2ZugoFUx80OgH28rVaQN7yjiN
	H7Y6XrRwtxqofk2NInnXLQVluNULeJgUTbxMRf6mZpi7wKeaEY3GcAe72rQjbiB2wsLNZPB3dCZ
	Dxn6KgsOudR+n/vdjdBEzHXY2MIsoQbE78r2R8iuxFbk3yv+DEA0HkPpzc3A9DMO6yXfOxCCrxc
	Xd8T67ql65XCtGGm4Q2W+WjhILmd7SGAr1ajNga86T1f0Q7vH9KDghvpuK0LokcaQ3JWKo4QRB5
	vX60WHKdun866FypgjAVHkEOx1ZjeATUAb+gWChIVDdGzGjRW93uRzfkC81CpwYQpzkaaL+B5/I
	hnhZ5faVUmowwOW6FvPS5qyBSJ2DwODM4UgBIGXljKfTicRzwsf863XawOW49Himtr6N41QVxt1
	exPeWB/bjmBHBDhzc261YCdc6lWNZWVbYR3y10fzVqlZMjuoJnxamhVN2qBEOm+8iqDSn1G0Bhj
	NJA6ugvYOJNtpJIpgh7+EHNqyQ==
X-Received: by 2002:a05:600c:4f84:b0:4bb:8701:a2df with SMTP id 5b1f17b1804b1-4bb88809950mr632227615e9.17.1795982330255;
        Sun, 29 Nov 2026 11:58:50 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8533579csm744855165e9.2.2026.11.29.11.58.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 11:58:49 -0800 (PST)
Message-ID: <3e51b81c-7ad2-45f4-aaa8-2f3bc950f370@gmail.com>
Date: Sun, 29 Nov 2026 20:58:45 +0100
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
Subject: Re: [PATCH 08/32] mm/khugepaged: flush file after unlocking folios in
 collapse_file()
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
 Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau <kas@kernel.org>,
 Manfred Spraul <manfred@colorfullife.com>,
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>,
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>,
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>,
 David Stevens <stevensd@chromium.org>,
 Kefeng Wang <wangkefeng.wang@huawei.com>, Alex Williamson
 <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>,
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>,
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>,
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>,
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Dave Airlie
 <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Hagen Paul Pfeifer <hagen@jauu.net>,
 James Bottomley <James.Bottomley@HansenPartnership.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>,
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>,
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>,
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Alexei Starovoitov <ast@kernel.org>,
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>,
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-8-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-8-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> collapse_file() calls filemap_flush() when it encounters a dirty folio in
> a file that is not open for writing. At that point, source folios earlier
> in the range are still locked. The writable-open check is racy: a writer
> can open the file after the check.
> 
> On ext4, the flush may need a journal handle, while EXT4_IOC_MOVE_EXT
> takes a journal handle before locking folios, and a journal commit blocks
> new handles while waiting for existing handles to be released.
> 
> Consequently, we can deadlock: collapse_file() waits for a handle, the
> commit waits for extent movement to finish, and extent movement waits for
> a source folio lock.
> 
> Let's fix it by deferring filemap_flush() until rollback has unlocked all
> source folios.
> 
> This has medium urgency, as it can deadlock ext4 in some scenarios.
> 
> Fixes: 75f360696ce9 ("mm/thp: flush file for !is_shmem PageDirty() case in collapse_file()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: rework code; simplify comments and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
