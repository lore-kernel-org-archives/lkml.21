Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518384;
	b=pKKVZhmu3R+vM0NnfWDly1aAvnn5Y1aWoepgBQLIQO7soyj6g7Yjq4MnoQpPmf140tm4
	 6mSv1cdS2VxNXVfHeOhq1zimr4ZbKP6SGi+kmwbsbh/6mjOY126C/AE/BFZyrWPCQG7TL
	 UuWD3nkn/Qek6ivTxYsbJv57RSddirCXzUAweQQe0kFkxJSGjiiWtDP3ZeIGR/HcSGT/x
	 eNKJ0Mo3WaXrCFv/RIKUYax2TvcYVVnlbTdQDR62c+ANAV634t6B0KF7hUnOtAXrlTp2R
	 VZpndpAqpYYRlx+qfhNsN4GYZvW8kG4oZR+q5vzaloyUKWV8BelLuo9X5zUrIW1oEYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518384;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2WTEa8c+WuOOCU13QYaVOoKOu8M9WMZL1g+uFQyR4Go=;
	b=R7DuIOfKaL5rgaCfKZTacdqlb49x1PdeleIh+CgWY8fhWK4o61bZA2vPbvqM/OOCUc8o
	 0GF4gHj1T6oi3/KIe0P/jGT6SKDGWDFB218+fOjtBPmSbCLpi7NhlOjI3aknMgDWfY9FP
	 RT6BI184N7rq2BhxhaQnISOt7HnOvTQM7TcIH2/1j2WV3PKCSeR8RpyLxHsVPHwQ1obWO
	 t7YhO59SFUUHv/Js8sAoOo842ThtVMzqEUw4q4zWjJdnC1ydJEMeUkR+EMWdjvl+ET4qf
	 M5OOamirZQEcrruYe1hwS1vpdeCtWzy2VFx1MzV28dNYW9OGjbci8/BJCuqj9akUvqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NLPGJxim;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=T4MQn62W;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC52C606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:39:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC52C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NLPGJxim;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=T4MQn62W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797518382;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=2WTEa8c+WuOOCU13QYaVOoKOu8M9WMZL1g+uFQyR4Go=;
	b=NLPGJximAtkl/KE1EfYzqF1Ir66vtcw/yVXIvPlbeBGHORoAIaTVaYPiCmCBmHbCcVcjyZ
	W7ayYJtkFb8opooq9NjZirm3n1EMs1YOVHMf5mx58ftKOF+o880nFepKXzOyQg1LnilZgP
	VpZFsDDEjKtCZZYv2rorFhyL1UyYwmU=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-404-2PEgNbISNe2og4tezWoFww-1; Thu, 17 Dec 2026 14:39:40 +0000
X-MC-Unique: 2PEgNbISNe2og4tezWoFww-1
X-Mimecast-MFC-AGG-ID: 2PEgNbISNe2og4tezWoFww_1797518379
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bc23a9d3ddso8812005e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:39:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797518379; x=1798123179; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2WTEa8c+WuOOCU13QYaVOoKOu8M9WMZL1g+uFQyR4Go=;
        b=T4MQn62WWgGJF1buzqfCUjGLer+5CAmQyLj5oqIdzROHYUmIiyYAt8l0+J0XYfIEuS
         oefH4FdQZz+OHPumvemoppP8Xz6fBhSqbMW5jj+1E4Cky6olyzElce4Xsjkau5TNlEV+
         bpSjCAP6imbZesnsGoMH5MCZq5cxRTzbEzn22LsZa7JY/AQWjrrPdfzlvaTUHjf810uG
         doEL9r+DtubFJQGGq28zJtx5jjTXEgT9RLardsdqZcobVBtEqkbt9C3OPUTz4AZqOGQm
         AtGrE9HAW/ti5oYY+LgZxwh7CmvW+UgMSi0TD7hzkV97igM8ygVIfSWxh3DlEQuzVfpi
         30zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797518379; x=1798123179;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2WTEa8c+WuOOCU13QYaVOoKOu8M9WMZL1g+uFQyR4Go=;
        b=n8AFezgOGgbO1ylnrpo5ILlS8LM7h1UX5JFafJm0wUuGIH0LqApYjC8xJkykRgISno
         FKuac/BQkWb7C3U1eSzN/27FQxnF/fRzNe03Tpf24WW3jyyPwDjuhxr7fzbDKMU5/DSv
         DZNIT1yItOTUBJxri0rOr8cFIQN7BlgS3DdD2VZbQ426Hy/TGmF+26/2QTw/M9eauQ7r
         mRmDNXvLLFWL1zIE3lCu0k+H9LicLqjbSmu6/PmWcicJnjsekpsVDMrjJi1z7NsF5BoV
         yMKMGLWXUy1uTjdWENfkhTVS4HQDwUJyg52//g6rfBDZG0Z9BKljBBpyJxaVSNeHG4xJ
         s7Qw==
X-Forwarded-Encrypted: i=1; AL+hErFkDEzWEYtQaHPWw05dWa9/DDSBAeVMZqKuhpDkWx9DMO0vjRoLRPlMJ4lP0WTM6cxSmFCFK2EHauf4GFM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdJeDATUvR6qkQTsYwJY6dRN/5Six9Ybvq74aG0vqXbos2tNCt
	gd79TJ0OWb6u9NPLuIwRVEil1YsH1xxKjSR/8pyFlUHLZzUWw+8xhuDZwiWY6vcYdnRyAwfWf4I
	aRhe9YjuFG0QRHazcaSR7i6YWA1Vf1d89m85yDxCHhuTlNcyfIIF8wjyPnYHZvluDsw==
X-Gm-Gg: AZFdTZc99bXxlCyWzpAy0PNbiPikOuBeuf9m0qQYWdznwr9XTAvFHTuING7FEKS8o4X
	Tq6wGlmpXC0MlcwGf5TJa4DGyzsbiGAJLE+hx1BfHcIWzKLu99fN+JMATOu6r8C6CHN9W6jvrfI
	KxEI4qqrAofpqANy47IA0ruZ7dQO5a5A6tRmT+XQI/yC+ngDCwEKAKMoNiHboiROF3A9QxRjn+V
	cG3vpNXGxA/VscPDY6xNvHNsgUZjAuBWUhn2F+BHvxbpOFBIfsg1StUoMRZEteegNyCLbibGD1I
	onEQpu+e3NDrkVvDM43L5PK5Kr+St/XTqFrxc039m+bQ1QyKSsQn8EyJCOmTN8KkE1Yljx9pdHB
	sXjZl/Akb1E5Xkp0hS5wcM7IpGs08UHaACbp7jqEb3xZlxP62sZTzkT8Sd2Y3DX20oyhZndQozd
	Pj644Rr6chbwpZKg==
X-Received: by 2002:a05:600c:4f51:b0:4bb:7571:5743 with SMTP id 5b1f17b1804b1-4bd9e0ddc31mr36005515e9.27.1797518379456;
        Thu, 17 Dec 2026 06:39:39 -0800 (PST)
X-Received: by 2002:a05:600c:4f51:b0:4bb:7571:5743 with SMTP id 5b1f17b1804b1-4bd9e0ddc31mr36005315e9.27.1797518379094;
        Thu, 17 Dec 2026 06:39:39 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327cc2sm12706197f8f.37.2026.12.17.06.39.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:39:38 -0800 (PST)
Date: Thu, 17 Dec 2026 15:39:36 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Keisuke Nishimura <keisuke.nishimura@inria.fr>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] sched/deadline: Use rd->online for DL affinity checks
Message-ID: <ayP0KG3tCL6LPljs@jlelli-thinkpadt14gen4.remote.csb>
References: <20261207144504.294612-1-keisuke.nishimura@inria.fr>
 <ayPi7bjXf-i_P5g1@jlelli-thinkpadt14gen4.remote.csb>
 <ec5386fc-11c5-406d-9669-7e38b80695db@inria.fr>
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
In-Reply-To: <ec5386fc-11c5-406d-9669-7e38b80695db@inria.fr>

Hello,

On 17/12/26 14:43, Keisuke Nishimura wrote:
> Hello Juri and Mathieu,
> 
> Thanks for the review. Your points (and Sashiko's findings) make sense to
> me, and I am happy to have the fix included in Mathieu's series.
> 
> Is there anything I should do on my side?

Yes, a v2 please, on the current base, with the changes from my
previous reply: test rd->span & cpu_active_mask instead of rd->online,
keep failing when that set is empty (the sleeping task on an offline
CPU), and update the changelog and the comments. Mathieu can then
adapt it to his series when he picks it up.

The first commit of [1] has deadline_bw_test cases for it:
hotplug_isolated checks your isolated partition case, and
hotplug_sleeper_pinned the sleeping task Sashiko found. They could go
with the fix.

(Mathieu was dropped from Cc, adding him back.)

Thanks,
Juri

1 - https://github.com/jlelli/linux/commits/tests/dl-offline
