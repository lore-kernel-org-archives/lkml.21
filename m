Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849577;
	b=bpO6T78YE/EMdnF1zj6zAiiETkNqYkp51zP9b7xE/Zyj54VDrMhK1YlAVZfZA3hNYFmA
	 /nIBv/nS+bX24D43PD2lhu/T9cKBZHlyDA+5s1qIL4fvtgZcFex/GL7kNLjX1Q3PBT9v3
	 NuTAMzjmVaJ/KWm/6ZbrDVnvNPhxZ1loqy9g4xFHQw8Zkpa25f8+GzYQPqXlL4eogiiLL
	 g38hFKKdS6MSgRcpBem6R0E0MWhaDvFBdVVvd7pWLLVGNn1OCtRUj20IukjXZNT/7kZOq
	 H0e8LBhaOB/FQNVvp9InswPFnty83AFdC1CCtDIruc6u5Cdv+uasJaWOJ3mQjxxxXWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=GO44iWqbjXeCx3BskxEARv0DNMUEJQW/EIpoji7BWoY=;
	b=qyHOli/f9hINrTOsHkydGHc8p/xOZKnq/R2D5v4rWz4tnC/xc8P2QbfeOz2qrjhiApxJ
	 QZpcyaT1RalerSuHLdF+sDYJP1ip9KATKYZz8+bmmA5nzoK5q8YOma6OsuyqQ1Hsg9S8D
	 S60KU4jjnldBRhSdXuWC8tNOdJ3qcZ8/bNzvXoM/Tm7I56719BHCC0jK29ug9F86Py/Po
	 +KP+qPMlbCKTsnqB/L0/CgERo91jYmx5OIIA4JNjfTPBuVianOrrVXI6o6UX4kdGF+YgH
	 gM+wVtF4gCz0/9SSg5wdcs/g+fzN+uGFoB5XJsZ3MugXoMRnUlZUZrhkmDgZiSBlUDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ei6VN6te;
	arc=none smtp.remote-ip=209.85.217.50
Received: from mail-vs1-f50.google.com (mail-vs1-f50.google.com [209.85.217.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3187606A687
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 20:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3187606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ei6VN6te
Received: by mail-vs1-f50.google.com with SMTP id ada2fe7eead31-7db23484485so475984137.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 12:52:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849576; x=1797454376; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GO44iWqbjXeCx3BskxEARv0DNMUEJQW/EIpoji7BWoY=;
        b=ei6VN6teZqQzEGmRL21VlQjZT6EM8MswN1/YwmurYP2U8+xR8qDFKzftrZngAcVvmI
         3tnvLkCKKdY+aAI0vUg6+ojzdvGpjwROzQDQ4vtPhP2n+Qv5+5a8q+ek/jKragwDvgSj
         8nOrPVe00+7p9cC9wCI4mRhd1LNrKo377ncVOmEK5i3XoNb59j1svtqzFyAYlydDMoj3
         smek+KCDGqrUYvPFhrUeqR5BwY6bAqMCMLEB/Xxhskha0OKbVjcUs5biZ6RDUko4PpUR
         apNnWpRPsubXzXiuZbW1QpN0OgphzevUB3fVLjuvC5bI77qlyB7qoJvlhhHoaYViUPYO
         Aovw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849576; x=1797454376;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GO44iWqbjXeCx3BskxEARv0DNMUEJQW/EIpoji7BWoY=;
        b=nDl+kTgZnPhTMqOG+4WJyyfokrsie3Xu3iZEVJXxkufw7smPFk/3QpVy3UC8NrLXQM
         KMZOSnxf7L+Rey2XJ2ocRVdFRxIek2LBuykopvdLWSLGlFKDeWU4msbhgNKaF9/8sgon
         /6aWVVZEniFOa1R/c6tyJ3pxH5ncFvE3NhdZVPrHp1p6Ya9TGwl4wH5FF5RITvZsZcWa
         sJFIMO4055VdZICLLcXp93ieNoUmJQNlLqwv8tkVQS8ojaz639qIM8EDq3vfgetfOD3D
         FdP+X1o1QF0PeefgzanI30cHNTbiLJfk2NrpcShDhDF0AU40AHXGhoIoeY80b42TmNa3
         y7rg==
X-Forwarded-Encrypted: i=1; AL+hErGWJ4L6NBngJmXmkj7ZzydBF9grqrO87lNHe46rBWnKBk0vk+0PCQrS5VwtrL6JYVxQV6FlA4uFJGtIlVg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4uxNT9NzIt2jgKwc4I3vKtxcsCZ3U0Kz9GBReqTn/OCOnP6Lt
	LqfRsJd6sND+JRAsJE1gY6dYwozMunSZjo8+z5BToa0ZVy2KdAdTqICu
X-Gm-Gg: AZFdTZcx8P5Yrlz9cYsfsT8LstS+gSEUw4xrFgIK/vEo4QCddpX7RSB8uq3D5JAV8Cp
	hQ90RgHD//wlWQ4YUAOvnV+zfaBvoORj8EnyL/UKPdsy1oKWz6P96gvoWQsoyReKsjH95nHXVe9
	COKky8Fa4Vy7nxuPPp9H8GgdpoV3lunFNbPf93iqK6K7tyAnpBdqfctyGrG9IQPtJm1aWw3U0Cm
	IElQCp845S9Z7Kr5P7GkGfW9RRPwbhQBH1BBnGpyTnabd0ZLrX37Bo8M9pZJ9ZCx6XcxRQiexuj
	zy/izrhA2nv5rYXaLLItK7ZJXb7xE+t68GBi42lbltfGUC40uugtdeXvC2YqGrovZanO3RwWY/y
	UKqX/7MhrwePTvdgF1u+v6RzfMAO2lmr8Bu+D7OOsmyqXLwwHPc6LkIQRk1d1cxipp8/5Ss+HEV
	3Rg6UU18z5Z5aCcVBgYL9OAuxa5uQwnkw28orOpsV2OxDCi3zo7VBJJ7iwVKwYiK1k02B2mnHY6
	lqGSIIbx/crRLt18O0V/qq1we5ppX91D516dfzFLIXqrf/rYTKgllXCIOrtNxZlMKDqDnzv0eyS
	2e5DysOqoVDUM9/9gRp7fKWqN4L/nwvLNpWsHdbYQwbUPNzb/1l9WYGo3QhQuFbdNlDHBCg1uIV
	ANbTkHrWKy3yGkQZmMg8O1f3wIWgeNbE2Ng==
X-Received: by 2002:a05:6102:390a:b0:7cc:b162:ea33 with SMTP id ada2fe7eead31-7db48f7e0e3mr1788188137.27.1796849575691;
        Wed, 09 Dec 2026 12:52:55 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db4851d5f6sm1290768137.7.2026.12.09.12.52.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:52:55 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 12:52:52 -0800
Message-Id: <DNGI0HTHQOYH.126408EK6MJP9@gmail.com>
Cc: <akpm@linux-foundation.org>, <viro@zeniv.linux.org.uk>, <arnd@arndb.de>,
 <seanjc@google.com>, <pbonzini@redhat.com>, <jmattson@google.com>,
 <axboe@kernel.dk>, <chleroy@kernel.org>, <david.laight.linux@gmail.com>,
 <david@kernel.org>, <chris@zankel.net>, <jcmvbkbc@gmail.com>,
 <dinguyen@kernel.org>, <schuster.simon@siemens-energy.com>,
 <dsterba@suse.com>, <daniel@iogearbox.net>, <andrii@kernel.org>,
 <eddyz87@gmail.com>, <memxor@gmail.com>, <kpsingh@kernel.org>,
 <matt@bobrowski.net>, <peterz@infradead.org>, <mingo@redhat.com>,
 <acme@kernel.org>, <namhyung@kernel.org>, <rostedt@goodmis.org>,
 <mhiramat@kernel.org>, <linux-mm@kvack.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-block@vger.kernel.org>,
 <linux-btrfs@vger.kernel.org>, <bpf@vger.kernel.org>,
 <linux-trace-kernel@vger.kernel.org>, <linux-perf-users@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <kvm@vger.kernel.org>,
 <io-uring@vger.kernel.org>, <stable@vger.kernel.org>,
 <martin.lau@kernel.org>, <yonghong.song@linux.dev>, <mason@kernel.org>,
 <ihor.solodrai@linux.dev>
Subject: Re: [PATCH v3 3/9] bpf: Fail sleepable user copy helpers when
 current->mm is NULL
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "James Houghton" <jthoughton@google.com>, <bot+bpf-ci@kernel.org>
In-Reply-To: <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com>
References: <20261209163830.476066-4-jthoughton@google.com> <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org> <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 09, 2026 at 11:02 AM James Houghton <jthoughton@google.com> wrote:
> Thanks, yeah this is a good catch. I'm not sure if changing the return
> value in this edge case is a genuine problem, but I'll add `size == 0`
> checks (two of them) in v4 anyway, unless someone tells me not to.

Pls stop acting over every bot comment :(
-EFAULT is fine.
