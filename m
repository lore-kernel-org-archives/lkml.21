Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351787;
	b=qPWZ+siy9n7sni5hdndM6lp8uDWdm1Ax/HCQ4ui2naOYI7OaGVTNc0mmvCufY0wlM5op
	 AI+2nuiklgSTFtFJRq1zelCu8iBgJqNI89eqe3FpQijGLRm7xB9m7woHieg0EQ9gUMsDK
	 /XA2xt4w68I2AvSi5QsdLXDEqqwk8f/W+sP/bRNoelOoJW9caEhksHFGqGVlqgwOlX70k
	 niXjix+N93v+NKzJc7HI6WQrxH8bymqghPbIGVcdVpVILcmE1br4vZgCRF4qtzLp99cwg
	 TsaaLBj2HiLqGQ8csgLHaS5oA6sjfUAu3thBsPRIcPw7r8ZWMA8/dID7RIW0AZp4RQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=40JfYI7oj1oLsucgHB39Hz+sAbvqg2qF93AJdgMcmoI=;
	b=FeOFNDZqz3GvPfPO9RzBBionDxraOZhn7iQdrkstfK2qAWVlfZr3/zEZvLPFmQGj637E
	 CfLpeyOmzhnl/D7McMBBVhvF74e8BDdjG16YilL7EgMA7rfb0jQUevAdQgq57YignSx9/
	 fG7Y/hOfjLuGTsJtba4Xl/Uz6/ccVa1XwY2Xty6IT8cOAAK52jg9oy2Ld0Th5zlgN8khE
	 CyLjwfTk0xlr5BC9A0ZgG94KK5UOeDxj3rpVhVDUyxF04Crs7YAAA7Qqk76SL5wCwiaDv
	 KQBpKkRulVyN83OzyEiOH6vA+ko52IRldHc/som1PtQ0NutqIo48OVhpeDNv4N3+n/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wpgDO/s1";
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 520B6606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 02:36:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 520B6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wpgDO/s1
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f04fab527eso5077365ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 18:36:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796351786; x=1796956586; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=40JfYI7oj1oLsucgHB39Hz+sAbvqg2qF93AJdgMcmoI=;
        b=wpgDO/s1Zy+zocJf0MdXWiSA3gtmQSpCCvOr2kuxHCRSRFWz7UvcJLbXMzj714DuI+
         K+7+//vAjAg8NLqS5bru0WyrgHokKYfVI98YZhaYD6cmJM6qo7Q3uH/9T4umG6KTxi/h
         fL1M8HNjhHt0III+VJEfpRTHDcQ+XqA+L6j2IXKLKeEOopI0Ee84H9/wNDo8UQBImO6X
         9/n5rLcA8/fXDYanvaCFxV5aJuuFn1FoIj1i05P1Z3bumfNHXj32pw0dOmEaiFAHQqjW
         qVqgDkq4n+E2zo9ScOnWftjDnjnQqIjR92k1gdttx2NaDOchY9MKr+WE3flEzya4yZSF
         549w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796351786; x=1796956586;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=40JfYI7oj1oLsucgHB39Hz+sAbvqg2qF93AJdgMcmoI=;
        b=kO956CiyoZ3IKrFRc1RF5R6YXj8vS5OvtfLqL/3C9U7lV5K+7a6Ay2cHZPZO41Zyja
         JRGQ0SuzpZaDsZf8lE0QbH+7spZf76fR60gYVRCiFERAHiK9uxEZ0+RVM/q+irWM6BZB
         MmYgUJxHew4p9DufC5FLMUDaRfK8VpT7wn4C+St1jDQYQZghDqOTludRaZNeObr7UUw9
         LchjvmfuTbFl6u8ueO4npz/zXsUeM83uv8GWltVxMPr7E9AHj2Qs4Kq9TYCdEDDa8H2A
         fKBFaBaj9Afzb4u4MPTYpevdovk6XN97nIYahtiKnP+7dW9U2wX+CTRtN4nbjkV8OEK9
         JP3g==
X-Forwarded-Encrypted: i=1; AL+hErFGL87yaniB4xdQTWz+jW/pshejg99HtH5kNRLzoC23y25TUzEHgXe2ekiGMjZWaPkruMUz6F9Hj9Gbjjk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8NdOsz0ptnRPqcNnlA+VDvL9ztPLCLPnmbCcdsmtcSCEOxADeC
	5QMNrC6R44uHNjJIbOvrbrt9i7SYE11sL7p1t6tqJt2kdCqw4S68j6U4
X-Gm-Gg: AZFdTZfZO2efR6nXVYLJusFVufwsyoKUrutkyVH5ZydZGfbbyvDSFBhU7eRQ/q6KYcf
	awtgsBDyUntxW3oR+MUuC7jHypesF4asJ0eRa+X8eA/ZX0JdUqW9WikK/Md7F4HUv3s9K6Z1NY5
	A/K7MIJ97X4dIxHd3mHu6GkUBOvnU+hek8ezju28Y5dfApzAH86Ay1qsU3Gweucj0Cf1GFUFuIk
	az5VI2zGA7t4J+N55a/5YhYHarNvQ7q56KPNCSjdUrbsvV9DtmUvtQi1BEPfgoxxLWwC2pt+7eq
	JqUpIbrBj2Bff5GLN+XO7d85DH8PFSrPjv1YL+Isf18OnWn5khdo3Cztzk7o4E066WALlTlqDAP
	rjz9F073u4eHX67PYJ1qOSaaF8HWjdciuF+tx5sF7ulbrQPNMhHgRAk95l+zhyaJYhTtMPzs/H6
	lhqHohN8//oPAR7DV8+B9tWfsf0QtoYWpm3GSjqvcJYdTPcjgV7NlRNg3b1RkPuYhxA9wrwpbwH
	FCdDYsg6X3YlM091bLSsVgvKWI+XqW4F3EprdaSLYlZmkefppxE2ANe7lTKlqA25ZwhWQFm6eqn
	CdlzVOfFcRZ3+LqClsHQDrnVGt12MqS9rvBh+H2TKa5Pl8KR7Z1qVaj89Hz4aUYnTaPEtHvgUIk
	62NmBrR9BcIBSpOZ8y+AyHN/m1C7QtWjqbY4L4PtKiYP5hd8DP+lKt7U=
X-Received: by 2002:a17:90b:3c84:b0:3b0:cc6f:1046 with SMTP id 98e67ed59e1d1-3b5e06c42f9mr415060a91.67.1796351786496;
        Thu, 03 Dec 2026 18:36:26 -0800 (PST)
Received: from localhost ([153.61.198.254])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc56313sm1367425a91.14.2026.12.03.18.36.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 18:36:26 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 02:36:25 +0000
Message-Id: <DNBLK9RDUGDB.9IRD3EGPT1GZ@gmail.com>
Cc: <akpm@linux-foundation.org>, <peterz@infradead.org>, <mingo@redhat.com>,
 <kees@kernel.org>, <tj@kernel.org>, <eddyz87@gmail.com>,
 <memxor@gmail.com>, <yonghong.song@linux.dev>, <martin.lau@linux.dev>,
 <song@kernel.org>, <jolsa@kernel.org>, <emil@etsalapatis.com>,
 <ihor.solodrai@linux.dev>, <sched-ext@lists.linux.dev>
Subject: Re: [PATCH 0/3] fork, exit: fix BPF use-after-frees on task
 pointers
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Chris Mason" <mason@kernel.org>, <brauner@kernel.org>,
 <oleg@redhat.com>, <daniel@iogearbox.net>, <andrii@kernel.org>,
 <bpf@vger.kernel.org>, <linux-kernel@vger.kernel.org>
In-Reply-To: <20261203200612.26376-1-mason@kernel.org>
References: <20261203200612.26376-1-mason@kernel.org>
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

On Thu, Dec 03, 2026 at 12:06 PM Chris Mason <mason@kernel.org> wrote:
> These are AI generated fixes for a few ways that BPF programs can follow
> task_struct pointers into freed memory.

The bugs look real. fork and exit are the right place to fix them imo.
The verifier can't tell a released task from a live one.

BUT the title is misleading.
The kernel has the same bug without bpf. fill_stats_for_pid() holds
a reference on tsk and nothing else. Then bacct_add_tsk() reads
tsk->group_leader->start_time.

> Patch 2 makes a released thread hold a reference on its group leader,
> which I don't love.  If there are better ideas, I'm happy to get
> the bots cranking on them.

I don't see a different option.

Oleg,
pls review.

Christian,
if it looks good to folks, could you take patches 1-2 via your tree?
I'll take patch 3.
