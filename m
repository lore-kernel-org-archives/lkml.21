Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731474;
	b=NaWjM2xk9K2+9A9mzupA8TMwZf00sY0MdHU4q5KLBJ659InPS2HrhyjktJox0eAKDDB4
	 iQnv4eHq7yBVCrMbePpJNk6qiTKzuBDFi+bT9n2/4DTU3V/3hMYtPbAnB+A1RHMCXI2ix
	 o0jpMEoFtqV7xzQxYlLxi0twrT+JK5Sur4JYWaUhCWJVrKe5ce/bsTYosRurgErf7Fh6U
	 Y13kaZ80stPtejN7dxPhUGgC5V75ALWKqx54zkAFwMnieOOrtpsLao5SSOZtjeqyt2a77
	 e95ChXD4umUq5dyNnnwNQXYE4fesJhUUCjkleh/SFiyndjuMxNHv5a/KMjjieHhcGvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+6tsbtEiAvzJ69Kn3+PEyR8k9V+9KE8ObQMaMSpXTkU=;
	b=Gjs71FzL17mxn0ZqbrQ0gPWVH6GSd9szX4+ZzAnWIWm62C6Zm0G2YjiBbskyZRXPs1QL
	 ImjbORX793HhNfMTWjmm95dVIbBTmy6Gq4cWeBC1AtwBeAWctPJmCdGdlFClqNyagPBp1
	 ErXsJoO/erNEaNGb7AHugqU6KxoOikYZbzdfVc2/ok0T4FUtRYogsDLM8/p1nKDhmYLWn
	 eBDh1SGrEp+b7u+ryCrdPoUwygLbEZJQiuugPRYsrBAxOv9KYHLH6p6o97UIf151h/mq1
	 7Z/YdkoQpuEJw7YOfXULevKhddv6LmM3fnWgE0Gy2MzgxMjvaMGFH1tgPxyB2K5QosQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mVtUr7Pq;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00B0F606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 12:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00B0F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mVtUr7Pq
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so45892375e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 04:04:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796731472; x=1797336272; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+6tsbtEiAvzJ69Kn3+PEyR8k9V+9KE8ObQMaMSpXTkU=;
        b=mVtUr7PqpWgucK3fCIwGd7TA3g0cEeocvOIgBcBbIRbgnNkWmn8S4IDISxSIfmJZvE
         rYe/EF1hNY+dVB8/68/1c8ubxg4bAwFRtlnCIn1dh1B+vlpIRVilphMU5s3ZMqnNvjNZ
         2PIgllBkH4cqBOsCDEtLcY979RkJjvBtPLYNijNPoQirtiIQILhbspGsH9vHticAYAMi
         HRwxXV5CeUvxsiob6kjDyHu63w9KWha+dvKgA3BsNm6fCHuLAw+mqCoEE0WMV4yFsapV
         ul3P/AEQcFcJV11GQhzMm5BMDE2fD5/E7mFwh/CxN5am3ZelWC06HBQcEqFvroJEuYrD
         QrsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796731472; x=1797336272;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+6tsbtEiAvzJ69Kn3+PEyR8k9V+9KE8ObQMaMSpXTkU=;
        b=WvSyH9PHxh2b8X7xpPsrpF6qbHXOhLZJxM25Ho5OjEtT36HqYWN6o0hVhe16fkOJ1R
         Q3IBoLOXo0yAu7/fz90VwDpn1gzffSRNApD6pkcCgucKGlsX9iz20ERxw8lcXnsll1OM
         IKPe3oKyzcUzCN5mCFoa83Yeir3apEd/o7bxMDfxcScZzD37+A9BKOl3vnQmHfKfI8oC
         F36SD2tKjkCJAXrt92An680XjR+JaJ22HPIXO2ZPjNalpnIvVOxEBJvkBZYecCZCwqeL
         3NEsabwYHWlNSxMZ3Ad+BRdYvuBWLm9d35bcBaS0DrzELAgqpkcwEnf6Zd9dklgxRV+H
         Di0A==
X-Forwarded-Encrypted: i=1; AL+hErHyL3CqUSGkJOSA8UX/I4gLeEAFrL5siacJgVONTQo8PA89+aunrwNLuR6QI3iwfD3aCxjwTpqb1K+oAoc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+7LjhHvIZCCyoO48Rny7nP47rhex4juV3mUa6iOjBgIo4erbJY
	LXCnCtLxnSnnxlXOsr+dPGfQtaqRWnY4ylq8EAmG/8tPrPllSKuXm5Df
X-Gm-Gg: AZFdTZfBnkI0xM0ZesSImI+qljQd/xxZV65e4lIX+Rt1ejFPG0CHBvyoNMtPg0ap/lX
	TrQwRrCQ0RWcprmhsSiqMdXPhE5+cxoPbEQO86F4U+1Bvx0kIIYLUxL56mO6MhJOKNYHYjswZL5
	WUuqdbomt1k/U+NxnPSqnuOXbYR9PsmLNxZMDlTr+W6bRKT7D/c21o75dt4vHAp80oyxv3QQarI
	PzpmtiOfqg25wk0oJk7xKMQ3NZLcgehkE5wOVneQmfAfzB1e4HnKJdZ/UZck85N9jz0AcqgLKCY
	fV2LhWVTscSaAu7RiAT9YGTkYAaZg49dZDjnt+B+WXvh+8DKiRifbVXV8qaVisSbRMybW13zall
	K8XKbFrrTcZvf7/CVVZun4rfe0aqcggyCLlAG57bjfFajyjqgBtyNjo7zCwwZk0ZvzD6qsG7rdu
	fYpnw/CLsYQ81XZl8H9zDJdeFFwkVD+2gK6s/peHPyllXLUQ0VAf5xVS8+grPVEtz7FIPjoaLO8
	5o+aLLouJhQ+zwZoSNo+Q0GNgKge4fK+VraSAj9TK/IuW6IF9VLzH7+4VO8KJCTJNbaTfmN9z+F
	O8DK1bjsJe1ialhP6olO9MJMVzk+7N1Q65YFytz15eCbY5fiAWXso80asK8gEixb+I4w
X-Received: by 2002:a05:600c:630a:b0:4a2:133:45e1 with SMTP id 5b1f17b1804b1-4bbeb8b91d1mr270732485e9.24.1796731472056;
        Tue, 08 Dec 2026 04:04:32 -0800 (PST)
Received: from lima-fedora ([185.184.13.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c3b1easm75008825e9.10.2026.12.08.04.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:04:31 -0800 (PST)
Date: Tue, 8 Dec 2026 13:04:29 +0100
From: Mihail Mihov <mihovmihailp@gmail.com>
To: K Prateek Nayak <kprateek.nayak@amd.com>
Cc: Peter Zijlstra <peterz@infradead.org>, 
	Thorsten Leemhuis <regressions@leemhuis.info>, mingo@kernel.org, longman@redhat.com, chenridong@huaweicloud.com, 
	juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com, 
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, 
	tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, cgroups@vger.kernel.org, 
	linux-kernel@vger.kernel.org, jstultz@google.com, qyousef@layalina.io, 
	regressions@lists.linux.dev
Subject: Re: [REGRESSION] core scheduling latency with idle load
Message-ID: <axfvE38cSESrMvtc@lima-fedora>
References: <20260605105513.354837583@infradead.org>
 <20260605124052.227463677@infradead.org>
 <avt_mdiPQ5gwAisa@lima-fedora>
 <add0d6ee-c28d-4274-b8d1-58638abac47a@amd.com>
 <741c53b8-b0bf-4d5f-9cbf-3a94fd5b6abe@leemhuis.info>
 <20261207144704.GR2668564@noisy.programming.kicks-ass.net>
 <62eceff0-a653-4511-b87a-6df547c78ef5@amd.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <62eceff0-a653-4511-b87a-6df547c78ef5@amd.com>

Hi Prateek,

On Tue, Dec 08, 2026 at 09:34:23AM +0530, K Prateek Nayak wrote:
>  /*
>   * se_fi_update - Update the cfs_rq->zero_vruntime_fi in a CFS hierarchy if needed.
>   */
> -static void se_fi_update(const struct sched_entity *se, unsigned int fi_seq,
> -			 bool forceidle)
> +static void cfs_rq_fi_update(struct cfs_rq *cfs_rq, unsigned int fi_seq, bool forceidle)

The comment above the function still uses the old name,
se_fi_update(), and "in a CFS hierarchy". In cfs_prio_less() the comment
also mentions se_fi_update().

Thanks,
Mihail
