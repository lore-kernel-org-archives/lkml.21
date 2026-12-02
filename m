Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796175677;
	b=DYkpnh6slOVrxy11YitLNSCOeaf69FWL4wkBqDAz7krG2GOlx4/IYObMNqVMys7WrFAs
	 uoguCWRZ+h2JYrTTgSEUEvXiswu9MNsu0siIN2po4FqBFiwm8U+7UP52bClqUmUbjn8pT
	 HuT01XMUCc9WUQltn6M1P8fyEyNR6sEcxAI5qHpuX4fWZR8D2ZyHSCOBsKyTXd/6UjhwR
	 fMgVE7hi8ljMsXtTZ3a96dHnyNBIImJUz/dcoYJnCexKM2iMytrYcnsOYvT+BOw/S6Om3
	 Bo5BZBuAIgU5laHj5Tx9QpkiYob1GVPuOlHdBTt46O71lSGkP+QQmK9cqd0iTyh/FpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796175677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=AIJzy1hK84uLORiWQRV/JhtBxG0IsBfkMzRVBNp2hcg=;
	b=It5cplGe23XFsgGINVjbVbVDNhN/Nl2Nyc0eVd/BiUtANpO74w4hbGJbwPuYySdxAfRf
	 9nyHbo50IitB4oHm1t+FkW3epBHucfEZQEevrMpjTlP/jGq8DXgq3qg3Li/bAvO0exQue
	 ex64FgLR5inlPvpbpr0WkE9IgwTtqlzh8297vYJzPfX2ycoYdXhH2FiCNGOnoAdLKUMee
	 07m8cphUOnXMLU7NWayObTjncbkFG40dUoJrIXl6A1TAml3NgY1U+MxH9cUtZkgpWsVzm
	 feixLNpWdN+24n9f82mVV1KZeDswAvQnUD1UePK7PpkQ063KM5ZFeO2UIzNy3nsnCQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC641606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 01:41:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC641606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c4395d31228so2170072166b.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 17:41:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796175670; cv=none;
        d=google.com; s=arc-20260327;
        b=Rexox1I1Toj5Efv6v20/TfZafwDcm9oyT2fCzLhiWDvehEKO/J6RwYCqj+faIsHVZw
         K8S24+WzxQiTiJ/3iqsXnnDaO/F+9a3aaLoX5+3OwitkdjPX2KXe9Kg3Tm7cnpFM1qBL
         ozXygTATQVGliM7NkxNY8sO7XphpqDCX2pOeTEMLJJdAJZkQxk+qqF8Kr3nG9mu+GVq4
         xgLgcUMZ9LnPXRkYccZwxc6YwNNaHFBoqG+MrWMiJ3CYi/btifuj5UGJrOdaXRR4yvDz
         ephcveffCAanl0BkjS2iJahuYBiasVUkJpqCB+TmX4cAN2DS54/AKdWVvkLuh85+noNt
         /6rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=AIJzy1hK84uLORiWQRV/JhtBxG0IsBfkMzRVBNp2hcg=;
        fh=6DTjGovAjaOqukH3iIHaLy2hJ21Z6nzJsHwD/GlxR0Q=;
        b=mzb0VDnoLOjCA2EC7aP2kHrZ0s5vAX3GG9JGlxZB5y4ACqTq1PDUggmmh1fUunw5fG
         k3VJBF32oSMa/FFjDQa3jOlWqyY2gTQ1z7DGUTMa1JYwDER7zvICZ3xDxOKIeKRrQgOs
         ZmYvjeMlT2/RM2zoTq9dhIPW6IP+6mw/svh/oCIvIxbHDR/ztXNr31XzTmEXr0hvWDsn
         C4dF/yvf+v5MOvMYIcV4agEzBAw8/RdUfpyYw6SA4ZB5cE0Tkn8ra+nJiZiMQBl9UXAd
         rKi6Cb9Us09WudzAuDRH8kV9OU9KCiYKnrPEZ/Ns7qJNE2ist7U0o16gtwRVSfPAK4ve
         smFw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796175670; x=1796780470; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AIJzy1hK84uLORiWQRV/JhtBxG0IsBfkMzRVBNp2hcg=;
        b=LzJdnqC3IuEic5ksuju1YjydX1qN8XZbAbnPAx2uUJVa9V73b/KT2RTYZn0eCaXNBb
         Fel5xPbbB5YmpgPeu8ppAKR2mX237AUH/88KI3M5g7ZBQsNCcYgMCxGI6X/Ud9HLUxf3
         KE2QjPfRko6Ss+5ED7ivoDtE7xogOARwlWNBKOYVZOsRDhsfrPno7aYHHWZh5TQzhrtK
         PODrJbu2aQvIbBTZtW5TsqbHghLjwTIhXIznxIKVC/m+CoaBfe+Ujt2Mjoba20qW7/ui
         fZ3bcFvZvB1nz/1FlRC/YSm1UE90JRAwsZnf3yhow+G48XaXmRU9Zsumskyzzc6wqvWd
         XBEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796175670; x=1796780470;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AIJzy1hK84uLORiWQRV/JhtBxG0IsBfkMzRVBNp2hcg=;
        b=za5n+DSHxkxkZGmDJ6m3c+MXFT9v2hsqNG2LOSyFgNS2Bxa5kt5UP75S+DIRz5oULE
         Qnfa1gQldSnMevAUEOyIMHNsP3ZDeGiC2PX4YUEHe43Sm9o1gOa7rgTjulz6DA1ndZ6c
         sgHFFkAATAyp+SOrjz7FEOzXPwCaDg/B8nroz0wVNg+dye8n35yxSHaWylc9CCJJO1PI
         xP9zQoDr+rUuxOtBjf3G42SGZpfeYFi3EU0haf2/KZEKf0MeOUlFfKvdKPugQbvLyFAv
         lC1zNnCbqCI5aveXxEBhtEXqofNMmhI7o1HMWU3nHBDflvSWXKpZ8MfgWe/bYPUoix9c
         uc+A==
X-Forwarded-Encrypted: i=1; AL+hErE3U0oKY1UFyuopcXLogofOXAkcbgzaWN4tt4JZH1zo8Z0Xx0u3sfnaRtQQMfZd/UO7Au4txH6/tqnMQco=@vger.kernel.org
X-Gm-Message-State: APuU4Z9m1j1JPw3+gFzw1ROA+auVw2Ntsp2Q/12aNKj2OINq2VnnPAx/
	hLN4Acv78YsZyKzPWQ2NsbrToX8n3BxkO/PbApS20BNaCN/j7Mgj2FCv5n6MgG7w0USrfIcpgB3
	RFoAHmvZiyCq5an4mKxXL8r5oNlRvB+wHepdORWr4sQ==
X-Gm-Gg: AZFdTZfB0VWa6uLdE86xO2EeVQFUnu7ScbDm2muWWgm0fCm1N20MnGoq9NG5l8tUdwF
	sofqt43Y2FveWeuHe4ZvO7NjuMUQoI/5ZcYDv7Ou3tOribslqXb93n9sy+pZKN583BPWf+sDAu6
	x78UBs53C1V1CnAq8SwiTuJULXP1y8miXQOEgZ1GwUcbyqDKmW8qMucOOdDfXkDf5H41UNaMkJk
	ufaxzeH5bvlGgeZFcME1Ct8jcufyydqTVaY1/qu1aPgMROgnxHgUdIoau2RdvIQFSQv+rzZTEsD
	Z044YsY1rQxepa0GS55ioYk69kV1ufN6cnUTeWOebUlxHRRnmQtxOcD+VuKm6iQZa2TF76H5IXN
	lVD1Bf1e9gFGIHl6Dd/iJODT23fSfRyxpKYmcrDQZwiRh+IIgKcumJwez5hs5g61ghbq2h0snpU
	WGrYVagzMZyfmfivT41dAXkcQCAhI=
X-Received: by 2002:a17:906:57d0:b0:c40:d920:746f with SMTP id
 a640c23a62f3a-c513aadedddmr2606605266b.46.1796175670130; Tue, 01 Dec 2026
 17:41:10 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-ceph-mdsc-mutex-optimization-v8-0-5bb2299ef4ee@clyso.com>
 <20261130172806.129767-1-amarkuze@redhat.com>
In-Reply-To: <20261130172806.129767-1-amarkuze@redhat.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Wed, 2 Dec 2026 03:40:58 +0200
X-Gm-Features: Aa3M54pN2TcDnfBqxbWr1TqKsYDdqFduLSdp1zvcOrQMMeAu2_OmaXxAC7FgWks
Message-ID: <CAOJNxRLRie8YQkxoyL0tGW6d8EEmv0WkNDyn7KfGBiUXD4jn+w@mail.gmail.com>
Subject: Re: [PATCH v8 0/5] ceph: reduce mdsc->mutex contention in the cephfs kclient
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Alex,

Thanks, all three are real; I reproduced each one with fault injection
on a KASAN + lockdep kernel. I will fix it with V9.

BRs
Xiubo

On Mon, 30 Nov 2026 at 18:28, Alex Markuze <amarkuze@redhat.com> wrote:
>
> Hi Xiubo,
>
> Thanks for fixing the replay wakeup and the async-create submitter
> self-wait from v7. There are still three issues to address:
>
> Patch 4 drops mdsc->mutex before create_request_message() reads
> mdsc->mdsmap->m_epoch. A map update can free that map during the read.
> The ceph_monc_got_map() call also reads the epoch after unlocking.
> Please capture the epoch under the mutex for both paths.
>
> In patch 5, a delayed forward handler can redispatch after the original
> sender has handled RESEND, even after a safe reply has unregistered the
> request but before GOT_RESULT is set. A delayed kick can also send a
> request that has since been put back on a session wait list, leaving its
> wait node linked. Please give each resend one dispatch owner, reject
> stale work at handoff, and unlink the wait node before sending.
>
> Once request encoding runs outside the mutex, it can pick up the zero
> that __unregister_request() stores in oldest_tid before publishing the
> next TID. An MDS that interprets zero as trim-all can then discard
> completion records the client still needs for retries. Please compute
> the replacement before publishing oldest_tid, so removal doesn't
> expose zero when another tracked request remains.
>
> Thanks,
> Alex
