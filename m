Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796428980;
	b=KlE/CY5PJV8DddWcdRKyvm6pq2phxjr/tVzZnv3KpkkcMLEV9U7q3L92HgZLX0aEylxJ
	 7Z451JLOA1E4UuB5vWQUPDnxSjPzaJqsbiQ9+FMHSfnMN3hCxiXdP42W/rvCoGriEcCsZ
	 GhbPLFPUjPCeNRkMI/ir80wedOlDaIfBC71PERSR1E4S9dJWzp5mkO+AI0NnG1d/Z5HB/
	 r/v4ppbS38wEitP93uynT+23PGWPnc0cGp5gFhm61Zove6nKy4EPvKGLuMWX2yRHpxhkS
	 6EBD4aVFY6kFJPC1xENiALeP5NvOspX5Eg0nTbxtHZCZKKZYRpZq0jc7HpbBCO9gpPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796428980;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=aZK7oc2/xat07ku1q8d/SPkkqR1MPJrp0dlbSeQsEgU=;
	b=qYBsP2Sw7OfUPDdqikrLA/sX4PVV3AbY8QsUzk0WZWkAJDZM7WbmahVRjuVk+qyRnspx
	 zJ0Tp9/J1IL53CGS26qVrEXSBS0YwFyoW9l34P/563TfuXSnWcV+yWXCHPIinhdqQzdtJ
	 Zt1ZCbp0jD70B+sc7jed7+nTUYFGKVhTxSPDSi8DHj0pN1gTjice0h8KHyM3XUIZ6gdC0
	 K9xLDB761YMU2iJBfwcB3hGboY0+m78q9ANmRxzeJBIoWNBA8+alQTwhK/AI3nYWsuqBJ
	 6ZGT8NyAIjjhcSN8me7Q/2x/4gCoCYgzbK1SaBRMt8KWha8Z/j0NZfyrjMDJF11KCyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JoxbLmAm;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GC6QxEoc;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AEAD606A32C
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 00:02:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AEAD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JoxbLmAm;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GC6QxEoc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796428978;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=aZK7oc2/xat07ku1q8d/SPkkqR1MPJrp0dlbSeQsEgU=;
	b=JoxbLmAmjOJMauSUrBcNxipQevKBhIUc3x/dXos+RXAxBtiFkzzzeFCIWHuhoy8ZbV2kNQ
	7TuitQ48qHL8dtZcoJmuaWEifkJHbW2YHVVsFRjsZGHc8rCrWl4KSqVShs0uLEBdiE8HT4
	YmYfsQz7y/93dJ7zdgQy0TDmWaCrzy8=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-107-kcN9M7oSM3a5YbrOojby5w-1; Sat, 5 Dec 2026 00:02:56 +0000
X-MC-Unique: kcN9M7oSM3a5YbrOojby5w-1
X-Mimecast-MFC-AGG-ID: kcN9M7oSM3a5YbrOojby5w_1796428975
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4a589b28bddso934424f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 16:02:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796428975; x=1797033775; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aZK7oc2/xat07ku1q8d/SPkkqR1MPJrp0dlbSeQsEgU=;
        b=GC6QxEoce9kO7BBhWHjW9CU4kFRFRWQs2Sv5ii65TpheYtX0S7tp/nD37bQtRLuU/q
         JK1WfaXsWw/Xmph7KIo8IMqtTr49lbHF1DTGSVidhBr4nrn1Ao3ZX9wo1VC+WwottsZ+
         oj0hWo5b4jqjDNg7D63//1U5YWhYxlQmoXSanN0NIsg6VbHQfR63juVtZ6l+J8P/gtgJ
         mNlxeQBOJP7D7acqwApWho1upku/cLC/FTMuLgSnscAHzJAzlpMxNYam+E2EM8WCZxWv
         szNq6WfeBTu4RdPhnnBgoYYJ098/4jKg2hwI7Z5RM/i+NMDmXMY1x/unC4lxymVyKrE1
         ouiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796428975; x=1797033775;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aZK7oc2/xat07ku1q8d/SPkkqR1MPJrp0dlbSeQsEgU=;
        b=JtSJm3wiVmdPxPM5xalxSHka0mA/LqRMpDbifsvBU5KOYBHeLDZPEr4guJkmpVXx/6
         boe99VlX8DP2T5XcNCqW2bMQc/E73tNXvAN+KgW3NbVy5CZ3xeNqhQF0LPM94erfeoiH
         1Ta1hQ0oV0ryGhBQCpaQczdS8abx76Ofux+dCixvy4QzJINrVH6HkwlSdSnHm+jejLnA
         nqkNqIh3dceS9HZMylm8zckLXVE1L0qJsy5gl0QohMXW6u3OY/OVCUqXo8KKZw9CL2/+
         0mEfAjlRm4oRfAUpCZG7yBALvjAnSEF36YNIhoHIpsGGQYYcP1Kw+NUX+671xW1dG0YU
         7C7g==
X-Gm-Message-State: APuU4Z+kkJkDSt3VZUqngufnBKtWD2pnVTrRVkK46wjQIYspYCOZXemL
	R+bvwV+y7NhBl3BkIjcdUdXkWyG6CV1lkUU609nb3KtU2aR+mGnEz3yBWzyF8Qv8wfNXdewiMCO
	ei5Z/itaI7iC6kCmILwAYh45TeY9EIzbtCJjEGqfIEArIQosMB7i11ecCh4BQKBHhbA==
X-Gm-Gg: AZFdTZfQqusRHqIRqIpkQi/lmCGm+nLfFwExAfKNirHywYk47zKZP+Tv8wBoiFvuTbm
	zLzwhJLeH5h6E9t6FdDygVqb8bZqv8paHUw5vHw9PJPvXp9K5orMllfHzhQWLEJmYdhU4YJrFqR
	Y5UnfCwtuUL9iL0J+4coaqY69O7v3fpJkFUofhpsfr4lT9cvUr5Q+TFnJLQTBA+XsBAOKHyZAdU
	U+pFoM2PnDG4uEllN4s4Eqkqc5vjw3wbVmzuQHgReY1s1Wun8G0fcynO/6oHl923PDxIJwxQLc/
	XtI8On6ozlqMSqvooLJIJ3Di4UPzlvvhQcHC1aER5jKfLf9waX2pGuc24ImBMqBxjQZ6Zov/4cO
	JqoP0sRfEGWVEzCwMF87FCe9Tt0QBgzXXSrxiC/hb1+A=
X-Received: by 2002:a05:600c:848d:b0:4bb:7007:4a5a with SMTP id 5b1f17b1804b1-4bbeb8d50f9mr67677025e9.23.1796428975397;
        Fri, 04 Dec 2026 16:02:55 -0800 (PST)
X-Received: by 2002:a05:600c:848d:b0:4bb:7007:4a5a with SMTP id 5b1f17b1804b1-4bbeb8d50f9mr67676655e9.23.1796428974929;
        Fri, 04 Dec 2026 16:02:54 -0800 (PST)
Received: from redhat.com ([2a06:c701:73fa:9a00:793e:eac1:d749:dcc7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfa05sm8385040f8f.35.2026.12.04.16.02.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 16:02:54 -0800 (PST)
Date: Fri, 4 Dec 2026 19:02:51 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: linux-kernel@vger.kernel.org, Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>, bpf@vger.kernel.org
Subject: Re: [PATCH] bpf: ringbuf: add wakeup coalescing
Message-ID: <20261204185630-mutt-send-email-mst@kernel.org>
References: <DN9U4ZGYM9RU.1E1JG2E31R76O@gmail.com>
 <20261201195613-mutt-send-email-mst@kernel.org>
 <DN9UONU9XA39.1482A0DDDYWDR@gmail.com>
 <20261202020853-mutt-send-email-mst@kernel.org>
 <DNASS50ALPB1.1MW0MMZFIKO4L@gmail.com>
 <20261203014921-mutt-send-email-mst@kernel.org>
 <DNBN9K27PMWZ.9QKBB7PQ9HXY@gmail.com>
 <20261204024719-mutt-send-email-mst@kernel.org>
 <20261204042919-mutt-send-email-mst@kernel.org>
 <DNC7WM60THPM.17F6U8MGWR3V0@gmail.com>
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
In-Reply-To: <DNC7WM60THPM.17F6U8MGWR3V0@gmail.com>

On Fri, Dec 04, 2026 at 08:06:57PM +0000, Alexei Starovoitov wrote:
> On Fri, Dec 04, 2026 at 01:30 AM Michael S. Tsirkin <mst@redhat.com> wrote:
> >> Apologies if I caused offence, and thank you for the suggestions
> >> at optimizing the monitoring program. I intend to forward them
> >> to the vendor.
> 
> Is it falcon? Known issue. Get rid of it.
> It can consume half of the cpus just doing few parallel linux builds.

I know right?

> > And needless to say, should you have other suggestions, I'm all ears.
> 
> Did you try cpu.max? With systemd:
> 
>   systemctl set-property --runtime tool.service \
>           CPUQuota=0.5% CPUQuotaPeriodSec=200ms
> 
> or by hand, "$MAX $PERIOD" in usec:
> 
>   echo "1000 200000" > /sys/fs/cgroup/<cgroup of the tool>/cpu.max
> 

Yes of couse this was the 1st thing I tried and I remember I run into
some problem then as it could not keep up with the reports. But I don't
remember what happened, exactly. If you like, I can try again and report.

-- 
MST
