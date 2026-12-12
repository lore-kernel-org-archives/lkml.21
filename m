Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797098799;
	b=mEjy5QRRXmWUTXiqnHBvpu2dOmOPQTuI+fkdLJ8TQEQO4aWd/YJAgkvqd46M219J/iGi
	 DKjXOHdbhFA8MFs3nBKUiMl5DKNyZfXj/FGoU6cIREyLIJUB08dO1YzvFuaY9RgkrKfms
	 ZsOi2gX3qDSUTMQxdLMcCC6m3MgDWmG1qIw7MBpj1kAahsMQ9Hu/j+/Lz/PnAu9Q3lIEy
	 6IkzhD2/1NtsBQflYou++0Ei6IodLr7ZxsnOP2SsLbxNurL+H29yhLSvGKUN3j0RVRdRP
	 J54bokTHCPqkPQHt2n1tvBZD6ONxzHEq9ZAVgFXmMiaHkYc5T3JXcDmMiJRY/3mE/0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797098799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=i2eBa82A7LrAvNsFeBQSeFGRFRLF9ivKrSwzJBQ/9R0=;
	b=CLfLzni1r+QDVe5XyNujHFeoUPV9sBtHoYCnGI5BYTk8ijm5sqaMWHdodN0bmv8SG3P3
	 lyXKdm/LsbkEVu3RUzPdDlnouqC017cq490KcibwlTUYjbwQ3JeCzZfIKo140AHRBC6LI
	 scUDfx6WB7w1VbZ3jCoqguck8srlqQLu8sq5HfsKAgsv+g3/EOaSjyGAekGlRoucvxisO
	 ZOCqkmjHd9QM21ycstfS+iBUn7ovPwXn7u/tyVlP4TDNaffoLqDQ3LGhvV6xCcdRlkkpy
	 5x8KbQwXLPkPmMICA2T1phecnUpHsdicyMUdoad+VbXRHFVIEJBOr5UFhIF4mebNUsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mzl5Yfqd;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B81C606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 18:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B81C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mzl5Yfqd
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so15993475e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:06:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797098798; x=1797703598; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i2eBa82A7LrAvNsFeBQSeFGRFRLF9ivKrSwzJBQ/9R0=;
        b=Mzl5YfqdOvWDBL2ltdWcp7sCM5bVjY2zOU44r1YG3u5PVoVLI6iXuZOa6vJxHpYk81
         +x+HYZdwSA5CcFd6YOYi+xoCPDh9JkQSDgU3mVDb6RpNq1oNgBV+UMMf7fKFxaGxR7Qi
         hSMk4H2mT17NaMZcD8o3QqgiOe5/E/AbpSI3C0qrRvS7SO5xwLqK7LCd2Pi+rigbjqf7
         0szxY/JSwA4chll3gB916J91BIr09A51hNFRsq6JpEkeg73PPZQLLd+/d/xC5x/lSEtA
         TnR1PJLWh7pjQiFQ4lhcgIfj80iOsH7XOsBgHXZ2HhxIegPPW9Pe9LDJC5kYLxVBnxtJ
         81TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797098798; x=1797703598;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i2eBa82A7LrAvNsFeBQSeFGRFRLF9ivKrSwzJBQ/9R0=;
        b=hhd1jhpyVQgAPFQsnXmshDk8zw0mfak62pcr5NjyUVc7KjX3QnDcxqzGYqssoX73ea
         5jsA+CGnuekIyXp5y72X2vRuedKGk++XJ5uLQhCs+hUtsyVdkacLz8NhDB4/BXG5BxuL
         H1GaBdIXdIiE0NgWuBFsnMIumycCAtxVN8Qtvrp+kzAEIMxpyWXEExQ9gWq5s/tsAlls
         k6ez6OLPz9ThWCiY04XD9MHpxOfDIUjPfryN3tsdL90HolKUi5MsobYuCHozBcddKSzO
         r+ryEgp7cyTh3GQ/T0xxIIefjNYF95CLC9s0UonkbdZiVBgHrVRCfFZMCDa1CAk6Vi8P
         7cSg==
X-Forwarded-Encrypted: i=1; AL+hErHtJiPRfOQvWcAkw4dFbgspf+cTTFahPh8Yr17W7fXvJDad2jkzAFjQ3kkeyRJvRghT//2Ogtr+Qlf/bjw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8l745EayKnhFW5RcjeIgEAiCqfYbn5p6Qet1tLd8wHAiESLHpz
	rhhKiIyIiuCvR15yAjI6qNvvZNDDaKB74aiS5rgdSygnKvK/Mt7lpmZhyFjXnX0a
X-Gm-Gg: AZFdTZdNgAnWy+tMlj8f3tao7622KPJyqw2ebTh1TvS3hB1FzlR+nFXQvIuYPs3qChc
	Ifk6tAIk80umTjeb8HhuXm9telf9Gsq5pPFJUgzWB29KtJq2d2Vr2OfqzusMIdHHj75CcXFbOt4
	8mltzigt4Llk3ycdfIWF9xWfHAMjZ/iulnPTFqarJl+Cn0IJcKdS6jjqVJ+mgRitD4mi/Hw/UpZ
	It8i0Yi/2zZFJ2GiPEFHy4QhyFF5gwTc05uM7ui4z1LC+3lKmR5/TRBntTn6NoedSXeriB28nc3
	ocWwISMKB8jrX3UXggKmDcW0+8qhsolEI632iaLOMgJx3MtkfMyH/NPuYoK0+WeNxyDY8H5lU5R
	9iMuuoXT6cljwDST01vSwIKYxaVer8mH58yN9x1I4ofvLOTASsKjc81vjMjFgAiRO4lgg9Wf+py
	4DOT8plFIsCnDeahMG0ItCuqdVeD2w9rtZyrGUZOivUXy6ZIQWHspHawtF40bIMmS1dSvCp1PS0
	Xcgr+9SdZeDIToocaBXKNjqINC4rlI8atCJC3WE/Tvp4G4xjS5J1rWDQAhLWq+Xicuki5iaQEAT
	KS8HSv6Qa2PNcFhQx77Nml72BdJ7ssdZddbPElz4BH2gVq4Ovt6LQkJMRCUJvk2/2g==
X-Received: by 2002:a05:600c:1d29:b0:4bc:319b:358 with SMTP id 5b1f17b1804b1-4bc3686d34emr38805095e9.6.1797098797558;
        Sat, 12 Dec 2026 10:06:37 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342fc23f8sm15225474f8f.51.2026.12.12.10.06.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:06:37 -0800 (PST)
Date: Sat, 12 Dec 2026 18:06:36 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Oleg Nesterov <oleg@redhat.com>
Cc: David Carlier <devnexen@gmail.com>, Christian Brauner
 <brauner@kernel.org>, Shuah Khan <shuah@kernel.org>, Josh Triplett
 <josh@joshtriplett.org>, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [RFC PATCH 1/2] pidfd: add PIDFD_GETFD_NO_SELF to pidfd_getfd()
Message-ID: <20261212180636.3074997d@pumpkin>
In-Reply-To: <ax1lx9ZxCvE1bRCo@redhat.com>
References: <20261129212732.805592-1-devnexen@gmail.com>
	<20261129212732.805592-2-devnexen@gmail.com>
	<ax1lx9ZxCvE1bRCo@redhat.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat, 12 Dec 2026 16:18:31 +0100
Oleg Nesterov <oleg@redhat.com> wrote:

> On 11/29, David Carlier wrote:
> >
> > +static bool pidfd_shares_files(struct task_struct *task)
> > +{
> > +	bool same;
> > +
> > +	task_lock(task);
> > +	same = task->files == current->files;
> > +	task_unlock(task);
> > +	return same;
> > +}  
> 
> Do we really need task_lock() ? I guess
> 
> 	return data_race(task->files) == current->files;
> 
> can work just fine.

Someone (or some bot) might decide you need READ_ONCE() (twice) to
stop the compiler tearing the reads - which it never does.

David

> 
> Oleg.
> 
> 

