Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796283516;
	b=RRMWmjdWs1XixmRX+Dj7I2zNBXK+bMYNemWT5Pkh4mkwR+mWGUoKR8DG3dbK2aTFtwZN
	 qXdAW9qHXgjj1X8AMIgZ4whaIHjiwBsZfzGu8weRmW1LvTT/73n+dcmCUD7zoyRuzi0bo
	 0PGwXOGJ2LcyKddnSHoX2JzJ2PM6dnZOpCxDQ8/9y1p6LOA4nFukG9kNKg+gx4ucV9dMa
	 +aeANU2UDDvDecoSe0eczFeKkylXRpQaszfZ9bsPjc5H3T7e7B3dCURfWSkQy4W1uVQD1
	 Y+rJk6Te65r78JLrva0it9zJ+gbSxX2vETfdHLXGp7d6G7lp7CYFo52SOeBBMKor3LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hAaOUkQLTNxJwFmdaiNpljOZIU11Kd0plyPbIZJXiiM=;
	b=QZQUvasTC6Wr6uyJg3fAtMqVbOEZ8r9tFMgA8j2q7NyH9GVhrq09zIcOFNOMQ3K9JY5P
	 T+rF0xy7+j4BDrhG4x00Cu0gWyoqIu8uNks3xlsJUZQe0sBFORl77z7aR/BW45Y4nmfaO
	 Tq1d06/HcD81UoRmXAMS5OypRW2mntPiozr67dzfIdzNa1a4l6tnUH7SPan/lO15+t+V+
	 O7aMaFIJEDDQOFNqUgNsCblkCmKJI55Iu0zJPfgNdUus2lDbLdldVm/WaA+zNc2EjbL8/
	 hkMWtpjlqyIgRxkQLogbVvOcw7Rl6ar2Wyb/KnPZ4qAmjmihYkkPl0T8bPzynPfiKug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d8B6lEAs;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 565AD606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 07:38:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 565AD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d8B6lEAs
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8a06e79e152so6800651b3a.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 23:38:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796283515; x=1796888315; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hAaOUkQLTNxJwFmdaiNpljOZIU11Kd0plyPbIZJXiiM=;
        b=d8B6lEAsznJap0HUZsvqFQZ7t/JXWEfdm6Uhoexus/w0N96HreVlNhS0qFwrEYURMC
         2cGSvOdvjsN133vlUM5RIYLez5562uz/R7Cxn7K1jJMB+TVPFXiVzJmADM0wOvG7H+GS
         tyGYHwHZU3h48rDDW0lgcQ+3OQdIfiIPHBYGwvykGTxlgNj2pgnT9nbxfZ2PqRkG+NLl
         UIotviSS+ojn1FFtX1pxngYmlqbt+VFKo9cydUj7taqsfahTnxbgylhUYhzG7eMqrdC6
         THltQPw3vN8nbIlOlfK7FnCHN/cH6qY1zGsndZEpml+QfMfz/nqqptZA0sRR4yYF0X7V
         cQzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796283515; x=1796888315;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hAaOUkQLTNxJwFmdaiNpljOZIU11Kd0plyPbIZJXiiM=;
        b=vQji4fDrjD1Gxn6KAwFx3ALw0HK7kL/GNYuEz46F21QpWGW8UmvDAsyyrXGzlSmi5G
         iP0gnrnfN7ho4tBW5H5kaJ80bsrZqNFCypIpwH5FHVnGQaTuISlNY90ZvVzNwfPZanAW
         B5+pRucmrTrB4NVn8r/QD/mK10x438s2rEpPKCrzIBtPkxxrtAhgoxi6O3kx48XBYNMO
         JdWFaQNduuZWCrMAOG+RjU1DBodDZXhe93zwP1Ke7nnzQEq/niM6JU7kCILQX8HXKuay
         qYH2zf1nN79CfSp3boY189K6bSovSSoX0jYds5DsOMIttp2ZS+T+miW9z1lvqMdNMtnq
         IQcA==
X-Forwarded-Encrypted: i=1; AL+hErEabRjgezqCzBcRPe0ObCpxRkD9rRreW71ozYYiVCvi4jUCF7WoNeZO0qhOPjnNwjogThDQA/fM2anbDDA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8wWhA+JINmTJdyqu8d/Cnkx4+uG3TS5EXUlGyA7fm38f2cM/XC
	1/fPkbtklRNfRT47Ry8jhCtBGT5l+mXtKtvGM39pQGbVAMnTP33kGR9t
X-Gm-Gg: AZFdTZeW2j6k++l3axSvuvad9S3cxZeVrVdOv4EuYKjb/M75TqX0iWTnkqi9fx/INCu
	4sSNNi0Ig/5/3bMk9Xtb2DjETXPP1iVHGcCFb3YM0X/34X5+GLebobGNX4Fj09//ShTLmA5HO6G
	TOdUdfZkNku6RcbblTLHI34Wtvgm/36vPKeQmxjiY8+Fa2y95zVxskVq1umaijS8x/8pG/TOeed
	Y4C4IkPHS31BL0IyiCPuWoj0rTLAZQbohz2qhimS+VOsbCfrtIWKAaffmZO4H+BrB3YsP86HOyW
	rn4WqVtFG9qD3L2/+65CvMAOtwh+ofibfugB9spBnpzSsHEdGO7AdMtoAib9old6p0ej+wsqYQR
	1PMV+rAfs7st0ENfRzyousnGhk2nBxox2h86xmbvRwwB6fIce0AfVBntpneNxdgcvrzWIakdZt5
	09FO+QksgS0MtjKQ0F2TBVQtHf3tBVaDXVP3/zZ0MRy1ThtAmE4dCGOEn4h4zTnTn3yiVtlZx9a
	pFhbdGzMkHcW9Tvo629eQRA4OIsuCG2mLd/sm2HScbui0lR26/YJJoHiVStdMwDhq7btSATrgBR
	lmW15AmXH4x2a7a7lBQ0D9NHEI/FtNeX33TkmhBGCXAiBQ==
X-Received: by 2002:a05:6a20:9e4e:b0:3e1:558d:e37a with SMTP id adf61e73a8af0-4014c94a73emr43099451637.26.1796283515373;
        Wed, 02 Dec 2026 23:38:35 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cea748csm22661975a12.4.2026.12.02.23.38.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:38:35 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: kprateek.nayak@amd.com,
	jstultz@google.com
Cc: peterz@infradead.org,
	juri.lelli@redhat.com,
	vschneid@redhat.com,
	arighi@nvidia.com,
	linux-kernel@vger.kernel.org,
	zhanxusheng@xiaomi.com
Subject: Re: [PATCH v34 14/14] sched/proxy: Add deactivated (sleeping) owner handling to find_proxy_task()
Date: Thu,  3 Dec 2026 15:38:30 +0800
Message-ID: <20261203073830.2469126-1-zhanxusheng1024@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <4b2f3354-9688-4b36-ad43-dce817cbe985@amd.com>
References: <4b2f3354-9688-4b36-ad43-dce817cbe985@amd.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Prateek,

On Wed, Dec 02, 2026 at 02:26:24PM +0530, K Prateek Nayak wrote:
>     /*Back */
>     raw_spin_rq_lock_irqrestore(p->pi_lock);
>     /* Preempted; RCU grace period done. */
>
>     activate_blocked_waiters(owner)
>       /* !!! Use after free for owner !!! */
[...]
> One way to get around this is to do a guard(irqsave)() before grabbing
> the &p->pi_lock and that way, you should have an RCU-protected reference
> for the entirety of activate_blocked_waiters().

try_to_wake_up() starts with guard(preempt)(), which also covers the
activate_blocked_waiters() call at out:, so no grace period can end
before it returns.  The last put_task_struct() and
put_task_struct_rcu_user() both free the task through call_rcu(), so
the owner stays valid there without disabling interrupts.

Thanks,
Zhan Xusheng
