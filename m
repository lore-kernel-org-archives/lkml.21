Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264895;
	b=Qc3mRwMs76gpsXYnCQWqUHA3XJHA4mJ0pJcvLyxz+PbS1cWgnZQlgEJOHhYIj/NC3VrS
	 /HldQmwCkNDw3Oi5nVRKywWhu4VmNZ9QXwLpeH0RhQEi6gjuyoriTVCKgN30VdbHieL0b
	 fwqbcMKruQ96uAWnNogPhI1J98UiUomVCT7H64Xoa9dcL2aAZaYIzTctvt1e30cSD6FVy
	 3bLctUBMk5Tv/tD/UC31N2VbNrJ5Pq9zdDFnml6EAYfKLoQlTKKJFrSqiV38od4xA34qZ
	 59YH7tvMxvaXmyKfSgojaFRxNwBxOVOyU/ZFSsUzj0v70Dn/XlMoBriWbCjygXxW4UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+xAy7oi9lLopUUiqaKZONDHU/BGk0CIB0/9FSsupFKs=;
	b=ewAYzt+vcZbA196n7zrIPh+zPD1CRcdEXJy3nzdPS5UKDL2Z6jf6LrzRBzd8nxB2vJVX
	 fgj5ryivAXieGE0pBW1kzQRcfbisvVeLzw7h6krTiE3NR+MKFN33Ybcxexw8OuR75ym4B
	 R12E97yStMOgkvrx6sXFufl2xZG6Yg580aQfF9S4hx+WQVJ+H4PKtV6hfy/5WH4s45vxg
	 0iNUCJSrHizLrUgKW6VxDIkA2yUCBPEEzIULwjxRg8OSzI9uNytfGzPExRwgaHQfG+TI1
	 SsclwwD1jTZu0aQd0IBVdGVpLfQ4Lo6iQ65iCGtGBUfdB81bYrG1uXHhMUG/ToR9oMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmpxchg.org;
	spf=pass smtp.mailfrom=cmpxchg.org;
	dkim=pass header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b=FmXgEspM;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62706606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:14:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62706606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmpxchg.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmpxchg.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b=FmXgEspM
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b5e346b658so33124107b3.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:14:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cmpxchg.org; s=google; t=1797264893; x=1797869693; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+xAy7oi9lLopUUiqaKZONDHU/BGk0CIB0/9FSsupFKs=;
        b=FmXgEspMTu76gmizYJuclO4Ot+VB/xDFhARSkd3aONzUZYZ0Xbe5DcfL9xli5dB2l7
         BkZb7Dd28cP6h5HQV2OvRN5xdjBAS3qE/CiaIpdGuRBLFiN4sv5vSomRaOPU3UnE7cPL
         q/6i2WtgoFaeYfBsWalrDZT7i4MP1RcmY1QpG9onfDswGo9B9Kr8nZFRSjALx4rJQ18I
         JNvW2+sk98ib98+j5stwcx/e1EdxiZIQQhSsHVCoA/qu4lM0xvZipbZEL/Wr7yv/S67r
         vf9tHLeZADHb3BhrsEc4mWFQ/8m+caM7s8vOO9XyZDGMCv1e2nMGiR0Q9odWNXka7M7W
         pXCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264893; x=1797869693;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+xAy7oi9lLopUUiqaKZONDHU/BGk0CIB0/9FSsupFKs=;
        b=ci254NtodnJT2bmdE/YTW3CljY95ZqJdg/OfFOhUDmx6flrasDYdWaTBXzdmism36R
         FB05ujDN3A6O5ss9lpqDCK7cshC9bThUO4ectVynoORJXCyBnmYGEswYV4POCxBlHnTp
         Ak8L4/O3iApKmvbLYoYg2FPRKShX6fFCULz0zBb5zfcADr4kcXrc9bQMxCTo1dAIV2Yp
         zG2qoPesnFtpoF50q68+7q1Ee2IbY2wW+1Axl5oQ5kDYKBvwtXyj5NAFg93xHcoWJSZH
         zlJigjoEKs+H9Ag1sOb6n5fOupX9uemxF8cAoadcUu3QIvl/BkJVJYnkga+KQBX/dx+A
         q/Yw==
X-Forwarded-Encrypted: i=1; AL+hErFJRtzupgfpgUU1ZhjGeUE07TO/VuIzdBy5YaogJ7ZjHtVAju5NDhtYTTy8vALh8UEsLqTDoXqL5G2p7bY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKmfbAeNGseaiwdTVry5h2fJDovouEPEpeZwNZuSDpIJp5XbBy
	5zNqOXjz1FCwmed2l6Kj30lkC5UJUkg3ah96rtYMrIEFDAzePgaya5Zx0N13YWXFDL4=
X-Gm-Gg: AZFdTZeyokLFI0f3guXSUFP4CEDjad98cUD6BDSrSwNrIDKHfMBQsvh1evlPOHZKVNb
	cEQsx5axPx6XsIj+HiztZY/Cl/5gOLhRfIWG6m5Hk0yeWuytOqhYwpchLEsHkGCQZmZ/kQ7md02
	r21VrpFw3OGUJL0R7YT2kMg+d4mVpPfrkt3cyL5znhP0S5VJmJ1o859jYZJmiMGR4VH4F6jjTDE
	9tvZOV/b5AVyXie9xQsJWancV8/mLrOgXUxOraFX39bdutyBcYXuFm5kJ6yEUY6oZCgNG5/XRaE
	sCv9pDIiccaGQwHMuFzFWQqP5SrO0cA5IE1lqYRJ15cmPgW5gSYm/xDIBYVUMKfNxYWc3btl0Mw
	Nfcfvj6cBrVgwIn2FASWn62V8fzTjx/DU635ayanPLcCqnZ1JDRqt450XS+AXBB+MynSu+KXlrN
	m4KwgdgMN07RAxw3YRVjgWlXqNjEwVotgo72gFnp0X0rgUvzSebHfAYcnrZ9F7A7gipQtE9Fcuo
	a+1kdnyZhAHtB6ZrJ1Pscj7IewKrEEpAAw7l//z7nqONlninzRrPZ1/cVIAEDAIrJInq8/XYWGM
	kLwiiRw8iV9WpNugIJG9c/kINB/zGoabVSPO39FklUREZSMXarvl3czvTACoBXGBGUcq5w==
X-Received: by 2002:a05:690e:1207:b0:680:80fd:112b with SMTP id 956f58d0204a3-68080fd1223mr1479886d50.52.1797264893181;
        Mon, 14 Dec 2026 08:14:53 -0800 (PST)
Received: from localhost ([2605:8600:200:dc6:365a:60ff:fe62:ff29])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6806965e2c0sm3173664d50.9.2026.12.14.08.14.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:14:52 -0800 (PST)
Date: Mon, 14 Dec 2026 11:14:52 -0500
From: Johannes Weiner <hannes@cmpxchg.org>
To: Chris Down <chris@chrisdown.name>
Cc: Suren Baghdasaryan <surenb@google.com>, Ingo Molnar <mingo@redhat.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-kernel@vger.kernel.org, Usama Arif <usama.arif@linux.dev>,
	Chengming Zhou <chengming.zhou@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH 2/3] sched/psi: Mind cachelines when laying out psi_group
Message-ID: <ayAV_AMexfDO0FtM@cmpxchg.org>
References: <cover.1797236338.git.chris@chrisdown.name>
 <7c7782c0c86b54ae2259f5833c52ab08e36a0f76.1797236338.git.chris@chrisdown.name>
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
In-Reply-To: <7c7782c0c86b54ae2259f5833c52ab08e36a0f76.1797236338.git.chris@chrisdown.name>

On Mon, Dec 14, 2026 at 08:20:45AM +0000, Chris Down wrote:
> During psi_group_change() we read parent, pcpu and enabled from the
> first cacheline of struct psi_group, the pending bit of avgs_work from
> the second and rtpoll_states from the eleventh. The first one also holds
> avgs_lock.
> 
> Let's keep fields the scheduler will access in the first cacheline by
> moving pcpu, enabled, rtpoll_states and avgs_work up behind parent:

Ack.

>     struct psi_group *         parent;               /*     0     8 */
>     struct psi_group_cpu *     pcpu;                 /*     8     8 */
>     bool                       enabled;              /*    16     1 */
>     u32                        rtpoll_states;        /*    20     4 */
>     u64                        rtpoll_min_period;    /*    24     8 */
>     struct delayed_work        avgs_work;            /*    32    88 */
>     struct mutex               avgs_lock;            /*   120    24 */
> 
> rtpoll_min_period also comes along so that avgs_work is split in the
> right place, because its work_struct, which has the pending bit, ends
> the first cacheline and its timer starts the second. The timer wheel
> writes to the list pointers of a pending timer when a neighbour is
> removed, which would otherwise dirty the cacheline for every CPU.

Lol, that's clever if not very robust. Thanks for adding the comment
in the code for posterity.

> Struct size overall in practice remains the same (at 768 bytes) on my
> system.
> 
> To see the difference the groups have to be cold, so I had one task wake
> 1500 others in turn through pipes on one CPU, each of them in a cgroup
> of its own nine levels deep. On my i9-14900HX, the median round trip
> went from 5815 ns to 5622 ns.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>

Reviewed-by: Johannes Weiner <hannes@cmpxchg.org>
