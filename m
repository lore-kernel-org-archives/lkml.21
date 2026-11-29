Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795983374;
	b=QN4DkUHF6VSajy5biWxWiJjUTinyIN9UI8DRzJzVQd4vOyjIx95X07a2E2/emNWchwRt
	 WHa4D5c7IiY/PiKc6EgPkS65bAo5OXc0fW4/6MBhziVFneSA5aWOodYGmERgFWTGCA03b
	 avbijwXcAMqQAPnY/SomR+zvx9zZlk571oZANwXD+k155v0yLWPblzrRd/SK88SSB6T/2
	 4LeBVSHUXNeySYTvs4/numGS8ZsTXSluqAGlDyOs235XrRSp9/LfKez7WZWq+6JGqFhN8
	 J2RyAlGdxvnPiVMKx0K6WwuUEn5HcSS3b+KcvKGqI3uoTO5ud6uPzylTi813O4859sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795983374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=G0napk7pFZIfSHn+lg06sjPKV9bqEVW3tlOkWc61qjs=;
	b=Kuo3QzYiKxWAfRkP3JqWgc5HZUshxmHA+Yy4nSo9wK2NpOedGSj5kGiMuuBP6oBtNQZ8
	 tHjyD+qiE8kAvxaqYsVb0BpSQXzhxUQYlXYmuwBTLo22VfZ91ah0MCb0nWrSmTL5hZ9+o
	 mXqyfT9fwt+mmwUahjlZ2SiUbIDGfRsACHuK+HpcpX8SGiuFzZlh9KkxH/K3OtJsWWUyS
	 IBFH0jeYZUtpp4sQA0TbC9OMTt4nvw5YBtMTT854Z+w3faoTLQaUPVmZPU7ZN6NRSFCWt
	 AsGZ6MvmAzaLilhOcQwh+dPK/ZRDzMXnZOc6BUkBg4rjF8VI9dE6BVVTt53lGjUlXCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kVzpd3zy;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDBD5606A331
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 20:16:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDBD5606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kVzpd3zy
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so81384585e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 12:16:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795983372; x=1796588172; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G0napk7pFZIfSHn+lg06sjPKV9bqEVW3tlOkWc61qjs=;
        b=kVzpd3zy3VbFXcKMuN55lUX0AHSsRXTGQbPoapCku5am+XtDxBy8k+VAixmUu4+yvc
         U8iaMSz7p/Fmp9pX7jy3jMPjvdbM1rHr+SciiHuoXQ2PlaNPVqHwXoZOgyIkHEz91jRA
         nECBpHnwi9mVSqto52xHI3xWJ6fxDsYY08JRvdb2LKCuYFlTjrpvHIcZCTL781rTvAjw
         fUFGbm+xLbxxwQ97Ro4+2pmOGwGlKr/ABVe2PePgLIA5DGYDJOtCjeu1l8+KfXJCDNFz
         VpPSa+ed43k3Fa8B+7d5TFdGRZH/7Jkwzwbn00Bfe9qQaB5yuK3R3FuX7CuE+2P+AltD
         qE3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795983372; x=1796588172;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G0napk7pFZIfSHn+lg06sjPKV9bqEVW3tlOkWc61qjs=;
        b=15aE1Rd1CEWP3QDAQjfVPBOnBNWiUJOi1ipIFpj7/inEuYgW4pcA2s/JrPALKiQrZo
         PacZtJ/+rz4d+K1GYSHA1PpkiVV0JSd+X7m2zMURYoaDcWoUqv5rlsRgTaftDcxS6ntY
         5v0v/c1DLdtlaJkztGHf2OhQ/oXotjSmuEqu69yzgDsfalwn72DKnkQ4pUFDLfgluP5W
         2K8NgZNgOVi93xLWmfyWuRQicDSTqhGuPSbD/Ba7NLdvljwQ4wcezv79pvtR5dG4kg7H
         MPThBcjDwjPGG+T+JZ2NdemUSIDaSbTeRwQIlY7IatMEAC3OtsEUfAxJZxyjuidnl6cH
         76JQ==
X-Forwarded-Encrypted: i=1; AL+hErHOq8oPO8cI+mlQeYWLJSA9NItIJCrniNytRcaUOLxLH1sCmZ7et3uBW+YWs3Kagt6qlJiqdDh4bamxTjw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/O3lDgVEPi/rs5OTbJSUK1uqEvd/qysZ3ivmcn/g8EvWHe0xBB
	rcYQYcQGQaomy9IDLQ8CVN3Hnlorvhh+KXSSxxkoTL/ScM9Dz7olcoXW
X-Gm-Gg: AZFdTZft13Hw7dRh52vjCqyKFNVhY9ikdrqrGQz2q2jBxio3sAr8R7j65X6LrbrDIAA
	hCfLMy0RDIeOcl2NDGCEmalCBSexe/XYkhE/0s/KF4Z+ESJzTVcdE0GiNpuWbB92x95FwBeXcDF
	z9UQbTuEl110SdoIglf7mzsa1zfwdMKvv2a9rBBCUPkJE6i7WAkZqx+p1oKQSjoFqCyvgGRW1q0
	AImLUY7SC5IubGvqRZ8qPGKbIk/rLxZTJUoW9ZOqgpx2v+j3ZWXDlKe17uDegj3A5kLDsp4cjq5
	Nr0snN++QQgxjM/lKcmJjIX3gDb3AsqMTAFLHX2hzSQeUj8Wd1sRKjxu/K97QGJgSJW8jnelDqi
	dqbV5CWEUlKX68iJr7kC+qgeQQjlcH5wAmrStkRLgp76a0tX0a4vq2T3J5qVYjZMUnfHqg3tphp
	d16VQJr0XmpHrxzvMvyv62mOhaoRw7aDbQgem2aiXxDYr9EUxInIdTpIh+dFtNA76YEEp96lKi5
	uyDAPryX/zaKwUSHpMBDidYymt1eooUZvUUEcqDf2EMU88+wKRDn8Bm2T3tN8tZIZN6VkPgYPEQ
	B7vmKWyAU61DDMF+zlyaLKFB
X-Received: by 2002:a05:600c:4e0b:b0:4bb:6f45:2a79 with SMTP id 5b1f17b1804b1-4bb88817920mr673569435e9.22.1795983372220;
        Sun, 29 Nov 2026 12:16:12 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1369686895e9.14.2026.11.29.12.16.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 12:16:11 -0800 (PST)
Message-ID: <8b84555f-06c1-4af2-94d8-5fed898977ef@gmail.com>
Date: Sun, 29 Nov 2026 21:16:08 +0100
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
Subject: Re: [PATCH 10/32] mm/khugepaged: don't wait for userfaultfd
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
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-10-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-10-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
> khugepaged and MADV_COLLAPSE can end up triggering userfaultfd faults if
> MADV_DONTNEED + UFFDIO_WRITEPROTECT races with collapse. The fault flags
> are FAULT_FLAG_ALLOW_RETRY alone, so handle_userfault() sleeps in
> TASK_UNINTERRUPTIBLE.
> 

maybe is worth mentioning that the hang also needs the range registered
with MISSING, IMHO.

other than that:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
