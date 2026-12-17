Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506803;
	b=WfpX36ae+J/A9yZ9yW8vf7pRrTp3MVQFk93GlzzwGEwc4vG022fp8HuxgLrNA318yJjP
	 FjCpQfcgM9luSBQ8DaXuWA8Uqa7G47IN9Q8Gcwq1zqUku0QpGHmOIeg0koW89B9y1g0jl
	 KoAeEeqVjRvhHRQLOh5PC5J9a9tYCSCmHQQh39y089+cmwRb9EGFI4l02BRdi7p0RjTxu
	 bYqnpTj6uFfCa4AD634nGuF6KfVhhO9Y+baKa39+2b+ohN+sVzNO+h63Vx8YTNa0h9BCw
	 eEbMnCzznOQ05SyG8Lg+cS/FdyhdRe8ZicaG/+ybk7el0S3xBDgpe8GtcOZYlPBAxxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506803;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=OzPkyJ94GybjmHWPBNgjIMXZJxfw3E61QFiEedOw0rA=;
	b=VPQr66xeoaFiWYsKk8n68xxKXy1LvVhW65M5ZcJRWU5MM0uHs1YbtaqgLILhQwlMCqBd
	 Jk+RWD4WhlHRDeGI8UPxKaeTDDJJ6V6szxkFuSZ68OaEgdWt70wsnAbHiOsSYzBGDpktb
	 14CVwNjoIDYZUpmjH6WKhSZXtynXruXMurOeV0o3OQeCXLCha+BAjIHRx2B/5CwIbrxr4
	 BWJCKQwxrTdL4GpFtN7GFOSZVLO0Ue5DpGBbCnQMP5kpyt1WszByKbB8/iYTO7UE7YjGw
	 bNYLGjFvgnSpqNBYC7mNiDBgXdmtklXYR40m4bedzFjuIBgXok/0uBGE/q8UqnrJQOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OmsV9EHZ;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=jU8H5TsZ;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F1DF606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F1DF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OmsV9EHZ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=jU8H5TsZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797506802;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=OzPkyJ94GybjmHWPBNgjIMXZJxfw3E61QFiEedOw0rA=;
	b=OmsV9EHZTR3L/0UlB65dSsP9Jc9YRBiMgUQIPnCnu3tBptLs+scZDqcyIb/IuPXUPcOahA
	QYCagQO8+e3+K6XTDxUFHLpZoaJoM1rbeFzCkIhWUj8VQQDbNOljblb6wlr98VVHQPkP48
	45dy4m86GIMBi0Ic2OvLO4Gh3XRAOYw=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-330-JebnfRIFONC0L-nr4GNcdg-1; Thu, 17 Dec 2026 11:26:40 +0000
X-MC-Unique: JebnfRIFONC0L-nr4GNcdg-1
X-Mimecast-MFC-AGG-ID: JebnfRIFONC0L-nr4GNcdg_1797506799
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4ebfadfc453so327405f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:26:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797506799; x=1798111599; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OzPkyJ94GybjmHWPBNgjIMXZJxfw3E61QFiEedOw0rA=;
        b=jU8H5TsZxDz6MNbudO0ae+62P8tv4MgeDNRWlxZ9GDvpK4tDx6edt/SXM9EOPSJu2F
         LVyE+mkixCn6xq5qwPs4xt7SBXGjvyTnhSX4GudxnRd9QUnFmLCpMfmdAZKQm6rizC55
         yKCo37mEORMjIb2X41n+GrZ/Dy2sFZmwRyZjoyn0gVgs/G6SmkRXEHyp4EZxsMlFlOCW
         EOIIPXX8ghbekYsz7gGN19DU3dDWOBxHPqiyABaQ661CGYlasGxMyBsq2Pzdx53lvBJc
         j2cxJgB9tbl0E+jKVozx9TrfSGfkXFW5osSsNhBJ2lbnkMbgv5lDA6oLWk6IdFOSj5YF
         txYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506799; x=1798111599;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OzPkyJ94GybjmHWPBNgjIMXZJxfw3E61QFiEedOw0rA=;
        b=yOG0PzP6yzFsC8U1xNOibZ8wI771IJaZo5x3flnDRh8RS5VJa0zML+jHqIN9A7T7uP
         BOrZDskM9O18TxDtVffknB9sVuTrVqPpEOXpGkx8YtWf2SpRQeaKadD6cSliPI6VzPAW
         iBlVLC5f6qOy3G/Ulxlzy1df5/Eso6eAWK8X7arrtn2VYNlVOtSn7JbsMP3tWZ0Q7Roa
         C6KtZvX56Pk7mWC90MwvRWZagI+qk8nC8ZRwO5Kqyi8+paNiqMfHNltCMqKQnsR4QGvZ
         fNuvK+I5ZnKgI6HiGuZe5EQdLnjp/vO8NqNfERoPef+W7a5WMXDIBLmz6hOxnE+BiiUE
         Iq9A==
X-Forwarded-Encrypted: i=1; AL+hErFJdJc51VrVhKWKMk8q6geAIGzqdknRb0/SoeDAz5S9EDGXzWRbfWCPFID0zBTeg6kEmhqAG72TfhOXMU8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgaqOJmbGpHp4SzbAa8MekRKNIYf8vShLa/YDItaEwtUTObrPV
	lLu+znPWreuYOR38iSSnd4UtXkFQvqVWYT5RykCQUbGhpXFaFekuIzp3HxEjgf0/lWz/rP3cZIn
	zUPbNWtIWIL1qoBIz0B49/cnsbiIO1oUFSoG6//PcLw9UG4hjn2E2z+t6zTIWC2BOGg==
X-Gm-Gg: AZFdTZfd4+EwGgVXKt2/gpuwO8uaO3AkV4zA84me/ybm5IvkgGg2yXC5iK1cLLxETPX
	Bzr95RzyilolgZJ8K+oJyc7ADBQ9WvOvrhTrFAwfJemZhwmP7nIjE2ZXqb1rUMBmGihUP0MgxUe
	AcysYT9BPJnqTAXAG0tJeX49HGOUdqrPbcJt7nKHjvAyo9Si/Nsbu31zTZuY9opN33ulvWc4QwW
	YN6R93cMmLWVujgLBcriQmlkCMogDAIzGVNa9OuI/jDBAUlUuwpbJZkVaeea6tq3gIPobReU62X
	YW/5Jq3vfe1ci3W0PZHuT79usqz51eh+YadMdU8itfZli+IL9Dj1YRpucAzskjriknzzq7OFkMK
	JocLXN7NFgVfmLxTmb7lsUZd1UoZgvq8LqsUHVptnGpKNj6ZwUXenZoJUlls21r7G5YHPOrhD19
	d+tOkWfobaiPj2O5mE7Rw/YPdYrOnJ4Pg6RLP7HnL7q/qb
X-Received: by 2002:a05:6000:2201:b0:4ba:a47a:f21d with SMTP id ffacd0b85a97d-4ec1ad4df4dmr2872337f8f.1.1797506799396;
        Thu, 17 Dec 2026 03:26:39 -0800 (PST)
X-Received: by 2002:a05:6000:2201:b0:4ba:a47a:f21d with SMTP id ffacd0b85a97d-4ec1ad4df4dmr2872291f8f.1.1797506799022;
        Thu, 17 Dec 2026 03:26:39 -0800 (PST)
Received: from vschneid-thinkpadt14sgen2i.remote.csb (213-44-135-146.abo.bbox.fr. [213.44.135.146])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e75a6sm11487085f8f.52.2026.12.17.03.26.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:26:38 -0800 (PST)
From: Valentin Schneider <vschneid@redhat.com>
To: Keisuke Nishimura <keisuke.nishimura@inria.fr>, Ingo Molnar
 <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, Juri Lelli
 <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt
 <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman
 <mgorman@suse.de>, K Prateek Nayak <kprateek.nayak@amd.com>, "Gautham R.
 Shenoy" <gautham.shenoy@amd.com>, Yicong Yang <yangyicong@hisilicon.com>,
 Barry Song <baohua@kernel.org>, linux-kernel@vger.kernel.org
Cc: Keisuke Nishimura <keisuke.nishimura@inria.fr>, Tim Chen
 <tim.c.chen@linux.intel.com>
Subject: Re: [PATCH v3] sched/topology: Fix sd_share_id of CPUs without a
 cluster domain
In-Reply-To: <20261214164220.533352-1-keisuke.nishimura@inria.fr>
References: <20261214164220.533352-1-keisuke.nishimura@inria.fr>
Date: Thu, 17 Dec 2026 12:26:37 +0100
Message-ID: <xhsmh7bh8no5u.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On 14/12/26 17:42, Keisuke Nishimura wrote:
> When two CPUs have the same sd_share_id, the CPUs should share their
> resources. If a CPU has no cluster domain, the id falls back to the
> first CPU in the LLC. This id is only used by cpus_share_resources(),
> whose callers check sched_cluster_active first. The current
> implementation has two issues.
>
> First, if a CPU has no cluster domain but there are clusters in the
> same LLC, the id may be the same as that of one of those clusters.
> Consider the situation (CPU 7 is isolated/offline):
>
>   CPU                    0   1   2   3   4   5   6   7
>   L2 (hardware)         [------][------][------][------]
>   cluster domain        [------][------][------]
>   LLC domain            [--------------------------]
>   sd_share_id (current)  0   0   2   2   4   4   0
>   sd_share_id (patch)    0   0   2   2   4   4   6
>
> Second, if the L2 cache of a CPU is shared only by SMT siblings, the CPU
> uses the first CPU in the LLC as sd_share_id, because the cluster domain
> degenerates into the SMT domain. Then, cpus_share_resources() returns
> true for two CPUs that do not share an L2.
> Consider the situation (e.g., Alder Lake):
>
>   CPU                    0   1   2   3   4   5   6   7
>   L2 (hardware)         [------][------][--------------]
>   SMT domain            [------][------]
>   cluster domain                        [--------------]
>   LLC domain            [------------------------------]
>   sd_share_id (current)  0   0   0   0   4   4   4   4
>   sd_share_id (patch)    0   0   2   2   4   4   4   4
>
> Fix the two issues by using:
>  - the first CPU in the cluster, if available,
>  - the first CPU in the SMT, if available,
>  - its own CPU ID.
>
> The ids on non-cluster machines change too, but should not change the
> behavior. This is because cpus_share_resources() is not called there.
>
> This issue was found through random testing on QEMU. I used coding
> agents to help write this patch.
>
> Fixes: b95303e0aeaf ("sched: Add cpus_share_resources API")
> Suggested-by: Tim Chen <tim.c.chen@linux.intel.com>
> Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>

Reviewed-by: Valentin Schneider <vschneid@redhat.com>
