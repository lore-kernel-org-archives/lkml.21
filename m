Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062449;
	b=w5odYYYo4PWjE2sPNIou0JuXp9E6G38ygcEQFdPRYMYUemkDUOlQVlGq8HNBn0OuW3Ar
	 tQxEGV/eVbYCW23wwerKgVY1u4FsrFyLTxZXRNb5aLoanF2jTnT59kYC2HQPNELvypVkG
	 riHma3wYg+N0gV3QSq4v6JaAv5zeqV6JVesnJcRXdb456P4XwlAgDkyNcMCixwNHyAwPI
	 ZRLxriq5J7IntIRJAbAGtGwcTSyCTgANLjZT1eNTbZsG/ygrNLFCj/3aUKK4aANhVJm4x
	 /K8mFnJQV00EsD8t++rwFMrJpkyh64d9pHxjn50hhRrP17SiRdul75d8tjFZQT2MI4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=vJIYckdDX3+h/32Lg6ZgofafJlFz0D8myHQvf+tGp8I=;
	b=fvCPVpqVkq/U21BFdxhsVpQQOXZqh4tAl7U39d0ZfaCLU498q/CS5jUnpsqeoLuB8YW9
	 UNEFGS/IfZTXCKFmA20zvt9oVHy+kfxccmezeVdCqobPuGphiAC6SSpIy3AUqFS9b1A9o
	 uzvmxBCy5ubxnZ1dOMn+ZpCkv2EZqXG/PhHmypnfcfBq6wbJKyyJXVJj3gC4fTnOi6aYg
	 CseLqDX2vsff6kEsh8iLk+ISsXOg82oc3xN2xy/kzgDkm5rk8YFwwMPC69tZ6X4iaRtqe
	 oR14g/xH/TMHTVsQ0DN1HwwvnTRPiiuPm+DORsVKZZ6UeUtlAbbACW6JR1Geu2tNMTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ZnepTiZn;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ABE7606A33D
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:14:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ABE7606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ZnepTiZn
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-92125687442so105766696d6.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:14:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796062447; x=1796667247; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vJIYckdDX3+h/32Lg6ZgofafJlFz0D8myHQvf+tGp8I=;
        b=ZnepTiZnZ1XTJfHfmMfonDmnK8HSdprGzm+sY+dn0BMotiBDqpuWo91yI6j7ztOxGN
         cB/z1ZFlYnUvLaQOYhxcqV0F/0vpeVTEfc/2nZZcRdSplqIQ7XhL0KywNntPCo4za58A
         vV+YOvtFluIvZfejp+dqItLm8qAEiQ619Ga9ElGccrAKYerD1LTOiiESuYGxvjSvgyft
         NF8DLx/5vXLmnebaPwBvgVYKYFPeLgqP6v42QX3WAkfc1FpIG9ddGNYUr18/Prul0gBn
         YColCb4L6GqqnAOyhi+ZU3lniVeGPzqN0dSDb9APl+Fy0+L2Ak66a8aVe66PDtdMGCfm
         Fcsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062447; x=1796667247;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vJIYckdDX3+h/32Lg6ZgofafJlFz0D8myHQvf+tGp8I=;
        b=QFi3ycijNp77+kn3D9ko9Gf65c3bTYvlAzJIGEe+o4obn71WFBfSo91uLQ1vaO/9sf
         0cm0sB7gI9Y0aqcE/Ij6frVB1YZ3GuPWWX8VNmWdb0BEJ7WKQplSamXwWjGMuecFPIfu
         tDbzC/CLBiHAtLdTOy4FQRwIiQdCZKCgyKMvzM3lvIWHp+mrBsCFyzy2lUFu6Bq7Z9ZW
         28d0bDmbY/lt2l04C+UrgpvrgGPhaEeirjGpSAr5cRnfaUFD1zICJ+BTtC6LT5f7b66b
         NsD49evHnMZxQp40aPZI0D74Bf/2FfxcOVAVQuvojlPIVcSSb4CkQgeDyFPuzF9TpKs0
         VB2w==
X-Forwarded-Encrypted: i=1; AL+hErEUmGVEwCzVP91RSafI6oPt6GDhHtC1Xeb1PG1QgnJwtwCZCSi96J1CyzU+PxVY5hjqMhE0g3MiUxD5JXs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+CCL/OfsRGqEraEQnX0b6Wphg7+wdzJKnY4jxv5mXAgK2Agf5Q
	/zGK2nC5BL481oC0Xa8LJgasIBYolUIh9BuJ+27WivekFQe2kPseP90njTxcENIwXy8=
X-Gm-Gg: AZFdTZf4B0p4sAGBXVQS1sDd0U2MCLKtAcl10rfWvIcvqTfntNYZqnbQVMDjy3UjKou
	aFurljeUG0rK3XpIYrxvias9n6baTizvTdfdJ4O4lo8wCbZa1W42betFFkMYCQafoRxusbbKnnM
	MIXp1XtwTo0R/TtGAgrcfSnb7YAO9DksEPCpxAtd8QCvXwEsqE8r0rCd1z3mVLEGkls2mtnB+BZ
	DFK955aDbkSEf8vAcRp00SW+IOI+Md0uVZ8dx1OLZ+C1JaqJDUpN1QgauWAzzLH6s4KEYs2QNI+
	u+yc4AXlKUdF9s/7wKKrmp4AJ3yWkBXQZnax++XSKdPfmMSV3Wq6Ia9NfZrhj8g0UrwdPO+LuBw
	beRegKlyp4YDpw7zOtORL0wHnKO9TM9r1H405M/c1sFupDlabWf+yttkkGVFp7U23wL/UEjhN1W
	3kT+u3JDuLe5IRggkSUWLPIvEEuXnGiNQDqp8HjVeSCPcs4RvsaEMbvNswFUBpVyBXnpFNNSXIY
	dP54rQtEDew85z1LsVH+5AFz+RuHkbr7SptyJBOpChQLCipOODkJi7Dz1NkKPdnp9RYtq4kB/r1
	CTTQ71qj/gFkBy8YPhLL+JzRR/IVjUdwSOYRDFqwLg9vZ+Ts3aCsoFOA5QYXWRtZYTkZ/rVlRBA
	gi12c1knbi9224PEZpPEsPOHIKjn9og==
X-Received: by 2002:a05:6214:8622:b0:921:7b03:3fa2 with SMTP id 6a1803df08f44-9217b0344e2mr331996596d6.55.1796062446965;
        Mon, 30 Nov 2026 10:14:06 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134bfe82dsm298696636d6.0.2026.11.30.10.14.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:14:06 -0800 (PST)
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
Subject: Re: [PATCH 23/32] mm/mempolicy: check access under
 exec_update_lock
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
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
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 Chris Mason <mason@kernel.org>, Oleg Nesterov <oleg@redhat.com>
In-Reply-To: <20261129-fixes_core_3-v1-23-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-23-f66094116801@kernel.org>
Date: Mon, 30 Nov 2026 13:14:04 -0500
Message-Id: <179606244459.412063.15223256711330589043.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> The access check in migrate_pages() can race with concurrent execve(): if
> the target task execs a setuid binary, migrate_pages() can migrate the
> pages of the new mm, which the checks would otherwise deny. The impact
> is limited, but we should just handle it consistently.
> 
> kernel_migrate_pages() calls ptrace_may_access() on the target and takes
> its mm with get_task_mm() later, so the credentials that the check sees
> have to belong to that mm. execve() replaces the mm in exec_mmap() and
> the credentials in commit_creds(), and holds signal->exec_update_lock
> for writing across both.
> 
> Let's fix it by holding the target's exec_update_lock for reading until
> we have grabbed the mm, as move_pages() does ever since
> commit 13f77972b94c ("mm/migrate: find_mm_struct: fix race between
> security checks and suid exec").
> 
> Regarding dropping the RCU read lock earlier, as explained by Oleg:
> 
>   "kernel_migrate_pages() calls ptrace_may_access() under rcu_read_lock()
>   for no reason. This is a leftover from before the commit 313674661925
>   ("Unify migrate_pages and move_pages access checks"), where
>   rcu_read_lock() was needed to protect __task_cred(task).
> 
>   So we can drop the RCU lock right after get_task_struct()."
> 
> Waiting for concurrent execve() is not really relevant, and move_pages()
> already does the same.
> 
> This has low urgency, as the impact is limited. No need to CC stable.
> 
> Fixes: 313674661925 ("Unify migrate_pages and move_pages access checks")
> Reported-by: Oleg Nesterov <oleg@redhat.com>
> Closes: https://lore.kernel.org/r/ahMt6xyUNnacZU8-@redhat.com
> Suggested-by: Oleg Nesterov <oleg@redhat.com>
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify description and comment ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

