Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796097296;
	b=slJ6eGZqV5AMUd47g1eKJbsuRU74buL8ob+QznJuj+wZAf2KdIKTG4Ml14dQNPYCJfUW
	 zeJvA83sRFvJVo+MCuvqbvwsozuKQC8LRM8BvSuvvzWGCejm7T6vw3vRStdBv8RYaWBwh
	 LJw9327b18ncspsbZn9bgFmnJXTpYyrJTRvQENH71v5PN0EDtQhIzeMyHdE6hmfQY+fgK
	 1kYIjq9JBs8m3MKbUpFBufBJZ7tQyoiLT549t9YAov0x2dWwYk3xGQNjgMXGYfQ8d/J9F
	 PNUvTsjxNwZs8TrIhw23gAzQEvydumZxYrzBgEfNVID5HFZEePcVQWv/cuG/0beuM7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796097296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=GwCunIRTSIqCr/ZwSP+FGBpXCcKi0Z7ImwYJgcPr8YU=;
	b=1TEs6kTncVyYcL92QuGcZN5ILksLL6hRFnMaNqkETbmxaruZzSetsoQDvwmai8/lGnnJ
	 UoNjXjuSwDESN9FDC45c4DMawovSeDPhjiR01p4Tuf/3/Lp8zKh+IFfTHp8srwhRnE3UF
	 dt30kki7HWWiQ4DmhErRctzIO0lAUoSrwmrB/ngIwlQwF7mogRkJL8AgwZyd4Pd4jo+RM
	 +CY75mNd+fv5jkVyPu/ZGqZ8xyNsv+E7uJYZ7TxohgwtDpAzQ614y16oFKrViNI+sJ3R3
	 dfPfVPCHy2KtEwVmR2SiRf2aA1AwxSK6PgWwGXuimjeh0YqaZecIHsYvFr0icPNvYag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vwYCY2Zv;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9208606A327
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 03:54:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9208606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vwYCY2Zv
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3ae691283ecso5294723a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:54:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796097295; x=1796702095; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GwCunIRTSIqCr/ZwSP+FGBpXCcKi0Z7ImwYJgcPr8YU=;
        b=vwYCY2ZviTkfC8rG2GARMGaYmqOCDVLQ6cK6PSkHPyAld+VGT3t0fQuMf97RTCQU6V
         BxXP7OmEQvddUqPKmwYS9S3p4/1Vp+ZhT0M21L1cjG1SCrSawpTFub+p2wtETy+H0DE6
         LILaBcyR44p/mGkTtxMp4v6ZS0UGVuMGaKq1eKrjr8s5M7cqX4XDKFQyFdgRkG9yOQsV
         lTeFWLHm88VEZEWcCPY8x2nV3kKsltdwdLFVvAj5ppxWrp1RSa7mw9xvnBH4uSRpAs5z
         kFnaBhk8qw/mPqvxKmN9CCohkMVZmSN365ksTxkKIrQQinAizjQyvQOVFFJtYMuB+1Yi
         UbZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796097295; x=1796702095;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GwCunIRTSIqCr/ZwSP+FGBpXCcKi0Z7ImwYJgcPr8YU=;
        b=Pba4eoBpT6Nbt1m0Kk3dyFv22UPUn0dPl6z3BWF4ex+vSbzsLIODO5jHHmwPojoWqN
         Y4dgS9I1YBMn9vyNMgnNJ788l2QKpcbsyPbqdf1FFcaZ1AmDbHAdlXf+V+uuSLTvNdbO
         Dfml8aVUn00ADaxGnMy0dEayKeXtOT9VdW5xbKgVqn0A+1cWNqSTIAjszPWYYX2l+OEr
         3SviwLYzc23XD8tzrYHgdhArUtNRBM5oeOVhuQPxCF7tmUYHt675eg4g1V/NgQLEOKNF
         uv1v6DLDUODQjWo7wnDk3u1Qt3zI5YzGeHctB0VFI7W3/79K0ZyZlA56H/h0kjAQs9Df
         XeBw==
X-Forwarded-Encrypted: i=1; AL+hErGqn6w/plT7+30mUwvW0BW+aBZbNUcNZdmBpJfwIcODMtnDxSjR8ggKRpCm8qgB/q1FFDDiRoqLw1/MKgU=@vger.kernel.org
X-Gm-Message-State: APuU4Z978Om8Y06Hf72VFGuBBpjexa83poha845BsBAybfUb2WCtb0tx
	rTvYUqATFbmfvSROXPpe+241Ts3voPsbble6hyM45vdaGeHYOL/AS1zJ
X-Gm-Gg: AZFdTZdxI8zOyiZhOmsW6+zs4IIjxXCtMQfw0NTOtEEz9Xn88SuOc/B2G0PkeCcE3/Q
	UCsuUx2ASOfZ4kNXcsWmmAhiwJ3S2QuFfKaU004wD8HHGfYpa6XFyI4u89y1XoHPav3q2e+zETw
	2h+w2QKz3m7KkPHVi+PeQooRaTyPiLXeXvg5xHSK4YaDq7x5wqtnTV9dulzxiDF6IJihW7op/BU
	QOvwak5RFujAZWWgeYzOkoo7vv0TisS1aFvtYQkwQhZ6KLQJOCgmYS/vKXqCupPb2n+puG7KOUv
	J3DqjSbQlcuh80LTPbQtPWPhSkJv+Ha2Vxh1i+gRBxjD4MglGmPefVQ5HJODvNqjaCArQGDRrOp
	KobQou9lmEr981jh+LFyeEqwNk8r4RUX3PQZsuu1BnvZuGI1kPoXB6SVczp9hmBrkOSHS69MYm2
	vQrAR/iuh7XeYlwR3MsSKILDkRRiAHBsY2lVG1xttCxBT+3dKebPOKWcJG06g3BbqMsK0VaENDU
	LfqD2hq622jZILoJ0VEwXlPeFoJA7nEEh878JhrSRc2h8FxlhMH5hzhr3aVu02TIgZcr6Neo/mF
	JkNFHVCB/uAB45MAQHdRpilX9rNuSWcjIKeThqfkFf3f2Fo9Hj+oXQcojTDfNK5CtbsykEclFmY
	wKLiRNAmf0iWqysxVsv1HE7F0BnqRDALEhw==
X-Received: by 2002:a17:90b:2f8c:b0:3ac:9ed8:f301 with SMTP id 98e67ed59e1d1-3b41c93fac6mr24330436a91.30.1796097294811;
        Mon, 30 Nov 2026 19:54:54 -0800 (PST)
Received: from localhost ([153.61.198.247])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d639fdsm58481237a91.10.2026.11.30.19.54.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 19:54:54 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 03:54:54 +0000
Message-Id: <DN93CQ1BUYT4.1FBJXXYBIUJTR@gmail.com>
Subject: Re: [PATCH bpf-next v4 0/6] bpf: Check recursion per task for
 preemptible programs
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: <mikeba@sentinelone.com>, <bpf@vger.kernel.org>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>
Cc: "Martin KaFai Lau" <martin.lau@linux.dev>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "John Fastabend" <john.fastabend@gmail.com>,
 "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Steven Rostedt" <rostedt@goodmis.org>, "Masami
 Hiramatsu" <mhiramat@kernel.org>, "Mathieu Desnoyers"
 <mathieu.desnoyers@efficios.com>, "JP Kobryn" <jp.kobryn@linux.dev>,
 <linux-trace-kernel@vger.kernel.org>, <linux-kernel@vger.kernel.org>
In-Reply-To: <20261130-bpf-preempt-v2-r2-v4-0-bd28389dfd64@sentinelone.com>
References: <20261130-bpf-preempt-v2-r2-v4-0-bd28389dfd64@sentinelone.com>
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

On Mon, Nov 30, 2026 at 03:54 AM Mike Bazov via B4 Relay <devnull+mikeba.sentinelone.com@kernel.org> wrote:

> fentry and fexit lose their gain, and trig-rawtp another 3.5%. Should
> the bench programs stop calling the helper?

I would keep it as-is. Can be a follow up if necessary.
