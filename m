Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796014218;
	b=MIRQMUR/VqapsUnZSN+aUo/4YhsX2smzoGVd4qrJnYnu3lWAkwW4XkzuPMqQ8IQozkW3
	 vSzWFRRadfPxtJAocMEHbqn+n06iBg6WmD+MBSLrzwEcqBZ+8cqFh4Zat6/rALdXis1JS
	 5uIQAJ4u7W/8GeZKpEd4a14OWPcc6NRUgA4PLglIt9nzBmiCmc4LKFQ+JadR018FqXnRu
	 RUCt/1HBxDXO/D3zgimq8tsVLMM/0t2nL0dh9FRbRy3XIpjYqjv5jjYIkEAQasMSGUuBu
	 XTAiLZftNARNfWfngPz73wybuBK5FoTg2QZTGoAGcz1VrP3BPAfYYE/oA4gldEHwR+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796014218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hP+ispfblD1yX2booe938fkazxGuFejfDyWQHd4CBME=;
	b=F1dOJ/yN4BHk5QPRUZpbAE5FOnvCjX2X51LHtroPXt+rVSX3+OUyr3fi0ErYDmsEc5Uv
	 sTrgIPro/P3ugWFyPhoM+yEe0poigO7+lOaXKMkNdWzH8KreUQu9cAbKBxiXu07dQtiOQ
	 7qzY/CkoR3aEipVLoA3Zf4q53tGj3hsR7HOMMHXeZ0RtaSMMzDuXocmeNHYC+ZXgAJx+/
	 AJyYJHC3+6yaBxF/uX5Ynr2xVXNhNj4VZrIuEC8QTFnbjVIcJfFCbf4NjtTOkxqCi1YXq
	 e+l9nSUGlIqGOGXFlAX9KqC+/ouNCE9FN6CZ+5do3mZSONUZY/6u8vWUGDjmevp7eOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iME4c+ea;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF7A4606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF7A4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iME4c+ea
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38699cf08dfso13531860eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 20:50:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796014217; x=1796619017; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hP+ispfblD1yX2booe938fkazxGuFejfDyWQHd4CBME=;
        b=iME4c+eayH1KVjUIZnDUTXr5MEiLM54onBTm0OLZq++H3T0lVK4oNkFHhaxedVqYeD
         1YP48ssCcQZ3RbpUoJS1fL/ra0srnTu4pKZxDAnJB/XfpLBAZCzoPWLlv90a2PuzFPL5
         M0E2sL228iLDxPEwkbArZfFrs+b3HaJulYXtQYh6uld6pLuLbS3ih3Vr2K59qZe/WJJv
         60Isn05sTDBkimlwxwRcr2VmoSXJq6xC5OlkaqRSjwiz7pPvr1rLV4d3tyLO8VqlAjet
         iMvf59kkMjp0MxHYoo6l0V5cXwplbsMGAZKEiECOb0eKAQjz5td8VVZH5jc6K0PUpgxY
         cXCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796014217; x=1796619017;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hP+ispfblD1yX2booe938fkazxGuFejfDyWQHd4CBME=;
        b=exzByobbP88SlhLlo+pPu23z/iRmo/VO9/jy0PuCOfjhUX/QMTGshWVAhd68J7zvEy
         FX93D96K+QwrGfruJjuZXtg+UiSuVQC0T+7PED3oKIoXcNL7PHsSGFIMOcOqazVjZOVi
         Y+ZUNMt0OihVGxpJrX8zGeWnMALH4AKRU2ooIhrUXlGJU9NiR9krLn1dCAehoj2lN6//
         F86DqqHct+nvmpKLQxLDKqXi5RdIEf5tpByg38uGK9+0D6rVeDKHnsBx/v4v9Or+7gqi
         RV7HuacQAoTx4TMQK1TtNywPvwPWouAzdsvVnDRYT9zO6LvzPPj6/HEHtCDUsqVYjPoo
         w/Iw==
X-Forwarded-Encrypted: i=1; AL+hErHldHheenxPRA1fuo25UfyGq9VUcJsrnuImmvfF4kioZSpPuIc8Gu3lsbZGC8t60h8d+D5iN2ZfkRSfiDQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qb9efN1h0gHF/vkm4kkvQpHOi3yFkOmqqNLYOJS5DYgI8Ih3n
	WdxldIm95mVtahSsk7/jGvvhnnQAjaPwg6RSLWJcmeMFKW811srrKADm
X-Gm-Gg: AZFdTZckzO2pDjD1jGvSwm3MiAah+w8Jzw0e1R2WHWIjCL7qe983obvEBIxd25TnS9s
	1DKjlWhDPxVb8GBsU4sdGpM0yID9YQkh8IwLdSz69NNvapQ2pGeQnljgvGe/O4+om6LQ+sxNMVL
	On4W3JiLTiCA7oJ5Y1tNWDQS2oYdquzqZ1P+hqfndZJNZAMXcTHfiJOvrwv2YpfYKIUam2sBtpO
	s6wDrqbucJOvXIxTeT0CwMhZQRlKr5lY18L9gucuJ77FCfTTzt1XbRJGdMyyJHiA0RVUKsCG+to
	jFNQQ4RIyS2gSJRFwErH85pyXsRJSFYs68q5wANRewuB4Xw7IY2Hwd1UoZ8gegOp8lK8stuvxen
	mz9HqmINN3z8UEthE/1qMeP1qgcj1wyJiQWToj2Lo5yTI+xG3AOqjXT4cMe7nxfwYQM0V4TnFWC
	R/ZL8tnMXzBRc1PiekUiJTkYCVbcol2u3q2pBqvyNYs7v4S7LaXEOSJtwdcsOl+P8Z3WRzSKWXz
	64E+i0IeHqeBfRwVFAsT2FtotJnJ4YqKVhoDXHyyxjywjSrKKs/u8R1/hwTx7v2PklUbCgPrspl
	JhVdQu6GOevx/98T4giVZMq5L75AD90iObuPOtnC3aYGYeKyq8CbLBgeNinHM7LZJrjZHNeDUIB
	LMI6r7YUQ+QXlVg==
X-Received: by 2002:a05:693c:2181:b0:36c:b7b4:407e with SMTP id 5a478bee46e88-3856fd57eb1mr32678822eec.22.1796014217017;
        Sun, 29 Nov 2026 20:50:17 -0800 (PST)
Received: from youngkk-vm.localdomain (67.216.200.102.16clouds.com. [67.216.200.102])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm55485359eec.17.2026.11.29.20.50.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:50:16 -0800 (PST)
From: Cheng Yongkang <teel4res@gmail.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] NFS: defer access-cache entry and group_info free past RCU
Date: Sun, 29 Nov 2026 20:50:09 -0800
Message-Id: <20261130045009.3414328-1-teel4res@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <7efff03de5428b1f203e1d5d44aafcba547cfed9.camel@kernel.org>
References: <20261026105230.1150218-1-teel4res@gmail.com> <7efff03de5428b1f203e1d5d44aafcba547cfed9.camel@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat, 2026-11-28 at 20:06 -0500, Trond Myklebust wrote:
>> +	INIT_RCU_WORK(&entry->rcu_work, nfs_access_free_entry_work);
>> +	queue_rcu_work(nfsiod_workqueue, &entry->rcu_work);
>
> Why is this a workqueue job and not just an RCU callback?

There is no need for one.  I assumed put_group_info() could not run
from an RCU callback because groups_free() uses kvfree(), but kvfree()
may be called in interrupt context: vfree() hands the area to
vfree_atomic() there.  put_cred_rcu() already drops a group_info
reference from an RCU callback.

I'll send a v3 that frees the entry with call_rcu() and leaves struct
nfs_access_entry unchanged.

Thanks,
Cheng
