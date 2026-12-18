Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595485;
	b=T2Csl14a14AisRo6cmo4+ehoRlNK4mvWMq4MYjvqHjl/TyvCsEYpfxXImwPYPLterkAP
	 MWv8nN/l124KPkSX2z9QzZGtAEroSu0iV49WfbTMkeVwtDCZyiht+n0h5P21Di/pR8J0F
	 fc2O0LNCsozOxVFZQwnJTjQxqWPFX4VeSscyppbX3l0Z2GwqAUOn9I6Zktl0oTC+UxbKf
	 +iao26qamvp54miKNRQpb+ph/wPMYDQR129rouholjRlrK8OhRWXE0wS71BPb6TXLbdHz
	 rq6vyRXeKD16SDdwmtt+Lc7by7T/Z3FVmA32OGJvXVz8IO8mxhbIeXLXr7LH7js3s8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595485;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/UFAnslkDr4Vl8tx3YeE/hVhmrd/xFA0DWA4yjhAA6o=;
	b=gYS2psnTZknN44JAYaiMT7bHm3NfY5OGtHrZRgCLomz0CJmZ/0pz6xz0R+vNB8XhKMjM
	 N5Cq0IqgbJtxAvX13ta3A3dwnSwaDx8X/cYiSyCJ/a/3P/L0Us7G7BHUO5okIT4zZTzis
	 w09F7EDLIPGbXlFIHH8MltkbipPtMjCp89x+E5APq9Od8wqlo4vsxaOJyEWCj9hSvik1w
	 CvskkwrhwpSlFsPfbxzYR6KloxxvfVmkdX/dqxjjA69Bx0fKZXlJLBatpOu+Azm13swjf
	 PkiNRHzTR9jbynnGVqo8HQ45nXvLeV2zw6JHaTPNrZLfCDtXxBeINQvRYywoNtqrjjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Ob51D/Q8";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=F0eV6fFu;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E27B7606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:04:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E27B7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ob51D/Q8;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=F0eV6fFu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797595484;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=/UFAnslkDr4Vl8tx3YeE/hVhmrd/xFA0DWA4yjhAA6o=;
	b=Ob51D/Q8orUbgGmKOC7hT4hh1XQ5mssorQkgGZVDvZeIrSqKUoTld5XwPexultSyzM9MHq
	MdjNG3PXO/QcjkAMFL8EbpmNC6yXpM/ytt2JVGrvpAOpGcrHSs+TBVBnbt5MXHnsTz9AYN
	/YalRpjG+8VsSzETLaM6/fMtMKjavbM=
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com
 [209.85.218.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-394-Y4KQIU1gNwK4-HwCU-gisw-1; Fri, 18 Dec 2026 12:04:42 +0000
X-MC-Unique: Y4KQIU1gNwK4-HwCU-gisw-1
X-Mimecast-MFC-AGG-ID: Y4KQIU1gNwK4-HwCU-gisw_1797595481
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c5678551fbcso183729766b.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:04:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797595481; x=1798200281; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/UFAnslkDr4Vl8tx3YeE/hVhmrd/xFA0DWA4yjhAA6o=;
        b=F0eV6fFupgz0O4rhtzpAGh3fjM8/3FOUqLlh9O1G44PCL8YxQrYwwR4dzTDyj42Q6y
         +r1TxfxQAlcVS40ciL4KVLzvQBOiqO5+pB+hQQ3Jx1wCmHc3l0iHINbqg6LRibMH8BMz
         RKM1Wt0ggnH16jwpB0C1RNKzuEPp1WOUuhHSkICdFpGpyMQv3p6j8ZG9KpzUBtxaKeER
         1ek63yHHkrLMZ7cv2+tMDksMV/g5HJjsgDClAKEnkGFa7v3dVGIqT4630v5eDkPe/mvf
         rMK0IvPzBw0hqIchOgcSqHbjv0vMtY+BOyFmKu+0eBNNLvXp98x2ZwKpYfUQPf2S44ie
         jMHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595481; x=1798200281;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/UFAnslkDr4Vl8tx3YeE/hVhmrd/xFA0DWA4yjhAA6o=;
        b=IqIx6Vi4+xNvND0ssdZ18iqDUBKC2ymfbT/mogjIxfrAizeWrklS/sy42WJFrFAJgn
         U8G5AJG9ITP+xBFo8aAVxrDLiFnzgblj7XrZOQgg7PKPblmpERDeVD7h6uXFoGgzDCOe
         itqTKRPiBf4AZhmhgbdR6fb2j8VxtXCx+sgmwmZLIBfa6Os95+To3baN0nx5YMvXMR4U
         8tM5CX2sN18gHAVE+gTRq9ekGtC1KSNICR40kyyTYMx57mrPLsY/nZOgLrp27+FudiqZ
         p7NM7BsohKiKSnM92to7OQ168DNjV5ygpVCLBIIOQmc2RMHlzxFRhLDHNv+F9+ZCuWOk
         sQEA==
X-Forwarded-Encrypted: i=1; AL+hErEV9OKC30G1ncKtg+DEHg6oAO19LvjJDpUdyriWEpiS3mBsuXopKq4Sb+D3qrCrO5YjRduXaRmJYVPEggg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzdsI93+qSxkg1Gd3PZRE3YkBRXb6blCXxtkZ3l6tm/HbYb5A4
	ByuwCUsarXdZZjlmMuiSx1/NKu6Ya147fHqrEavOzioh2Fne8s1JQNuhrUJKtRfLye6v4mA9Xmf
	JGyRvuc1rDJ3OVkSOThLjU84m6/3U2u5asiEXpqXUKhqGXLvtaREcixZpml9lc26ciA==
X-Gm-Gg: AZFdTZfBKbbOHLcnHmvuzh7NaH6id+FAJyPeTpilOJmGk3QwtadAOd/sFw476R9h9J3
	crL0ufd+ucjfBazD+wEb4EzCPE/IeQS9fTW6lmHsN8KqWR+XvFWkCzXgcw0AlNTIh326g0l/Ykw
	DktlajXzm5fExDtKOz5gGxJXsI4hgKeZ5Y/FsIHoTCG63oUmfF5qnB2S27rsdy2LXDKWTg4ec4u
	qsQLSDDLuMIIvTgRUgtfnRC3iJQwnDB8oK9lPvfQCktb3iuusf66Pc5B7Br4yq8KHAriAAj2oYg
	19149LHkpKB1DmQdx4K7hXcmv6p3QIAPsrz22CL9lk/xapbWKFUf5H2yg2+k+lHeBSsMJvXdHWQ
	YquOAPxHFeUrcNOKm1aMAL7QfU8arEk8oVAz0GmCN5o/0PB060aK7fNP2FMTsxsmOf162Fcdazk
	xsaEmzWPd66V3XkQ==
X-Received: by 2002:a17:907:60d3:b0:c56:8d59:bf65 with SMTP id a640c23a62f3a-c56bfcb0c5amr140722766b.42.1797595481039;
        Fri, 18 Dec 2026 04:04:41 -0800 (PST)
X-Received: by 2002:a17:907:60d3:b0:c56:8d59:bf65 with SMTP id a640c23a62f3a-c56bfcb0c5amr140718566b.42.1797595480613;
        Fri, 18 Dec 2026 04:04:40 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0ebf1df6sm10009073f8f.56.2026.12.18.04.04.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:04:40 -0800 (PST)
Date: Fri, 18 Dec 2026 13:04:37 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Yafang Shao <laoar.shao@gmail.com>,
	Dengjun Su <dengjun.su@mediatek.com>, Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/7] sched: Fix the sysrq-n resets and the rt/dl wait
 statistics
Message-ID: <ayUhVVYU3f9fbZHZ@jlelli-thinkpadt14gen4.remote.csb>
References: <20261210144311.615876-1-mathieu.desnoyers@efficios.com>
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
In-Reply-To: <20261210144311.615876-1-mathieu.desnoyers@efficios.com>

Hello,

On 10/12/26 09:43, Mathieu Desnoyers wrote:

...

> With schedstats enabled, /proc/<pid>/sched can show a real-time or
> deadline wait as long as the uptime. It also misses the sleeps of a
> deadline task. Four patches fix this:

Direction looks good to me. I replied on 4/7 about the migration case
Sashiko [1] found there. The proxy execution case it reports on 6/7 is
older than this series (sched_setscheduler() on a proxying owner
already hits it), so I'd fix it in its own patch before 6/7, as
Sashiko suggests.

On 7/7, reading total_bw from /sys/kernel/debug/sched/debug ties the
test to the debugfs output format, but it skips cleanly when that is
not available, so fine with me.

For patches 2, 3, 5 and 7:

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

My tag on patch 1 is the one from v16 11/58, as discussed there.

Thanks,
Juri

1 - https://sashiko.dev/#/patchset/20261210144311.615876-1-mathieu.desnoyers@efficios.com
