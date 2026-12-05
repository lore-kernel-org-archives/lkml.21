Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796455359;
	b=0aue1uh4XRYRl0TsMbxX/7iBV/L3/QN/TVZGfWNJiDGmEG53ZXfHCtEbwURJOlHvBFy5
	 JDBqdoYC4B/w5B2yF7OIlY3ugjQlk/ysXOqRfM8JNyWkvTgjQ3urhRbrRy6BAZHDjc5Vw
	 jtrnJnjQ0zjXqffnlcVuMrNREcp2SiDFqQaiUX1QKCE1DWFsxQIi3mu2LqfDAnYXKWIL1
	 7/VoOXGl31/IwA8eHa+hNVsBa063UUz8gYbze/gP6N37yNp025cFc7HK3MYMFbrxQx7uy
	 DVUkLoHfDf2hBXIvJh6Aw4vvx25sJS14MfD5/R8I1ykAxAWtv8ecB0fJFIWejuuIplg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=C30BTXXuqktFcdlCOqVxVLCZYaqkdSJxaMH6xWAz1+E=;
	b=D1BIBjgKdEy4Og60xLohzkO4LHgMotkYZCreX/TpbD4HQNrN/oaj4n7Cy4liSgpUAIPa
	 CgGJQXRqDb02ZT14kFnWsLoUzanlLaJR/NZ356vZEN53ZT4JLVjWh1kiJRTYIkF48LjDZ
	 R5f05uCUNSBmMoApnH943KGuWiRYwEZSWX3f32SUkpaUI5SGEYS3XTFo7VHoEGD6VoQOl
	 OftNHsdDxda+foYVetJH0zslLYs1I2C//RmAKLwtxgovrAmg2uuYoGFFmZXd+/W6efJk4
	 gfu4LQgfyLR2vDaJyQ47u4JvZKNwdsoYpgVQmS8/FC4ZNx7GJ0+exeulBZy9FdKY48Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gAgdGyDA;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C64F606A334
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 07:22:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C64F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gAgdGyDA
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so963394a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 23:22:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796455359; x=1797060159; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C30BTXXuqktFcdlCOqVxVLCZYaqkdSJxaMH6xWAz1+E=;
        b=gAgdGyDAwzYlq+X4f/i8EuP0yr7ohoh9oNeEm3lMNd9kIYuOL1iLAA/hr8wknPaeqJ
         MqZWGRxaS6PVXFnArVzWiy6NMiEdCsHFtZySh3Aus/tgDqpbzy5swZH+KSF9crYP3uj0
         uiMA+t6lBN2jBdYuEK5lRC+pieRxhF9aDyVhNPmLfYGXjsRxqsja9SuWHjEHxJ7kN/Kv
         mN2j4e9dWVYNJzrl7j2OdFDcbw9jRBSbak/6cGrDSLbZ9CNMPmLRlyk9vYCSPYO4STh3
         Wvts8S5X1TW2x2k0EDRS0fo6w9LhXr7+R7B7lytN2PYQO2GoU2AvC9ALgWtCGPuND+x7
         80yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796455359; x=1797060159;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C30BTXXuqktFcdlCOqVxVLCZYaqkdSJxaMH6xWAz1+E=;
        b=Q+wRw8Z+wfnD5w4XhbX7Lrm8gfWVOkK6dKw8HiNiXgUB7ZS2oo/CH3aOOoZQPyHhgP
         M/TuC4SkqXk8Bi2AiQ6ZtrVB8vvXJ0diajPZZCBB1hsBk3kFNMw6RBAVTzL4flqBCt/X
         lOJAKtPDxDb6uA4eD5LWR5rCQwySZOZPkf0U6DLxElFE1aDryMaQx9I5kZEpL1Sc/L73
         1b2adgg5WNU0qEVs1Wp+Ajf+HPIpyMneTqEtISyIF54vnVxeOAWzlf1kmYUG+JbycpLY
         YFXfS1VKQwxlDd+CZwbMl8A+4DtAv5QiR+tnqCt+mE5rsFzC8yz/0+mqwp5PTcdK9fLX
         n8Vw==
X-Forwarded-Encrypted: i=1; AL+hErH/IMM70iLtzmSaK3rjtEvWeiqvREHF3ufGJtdRhEaDV+TNvzy5mkUCE0qjD1qp9vWRNU4KdX08o5BQ9GE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQqA9N0HFzrKZDT2ITzrMh2OrOD7RrO9vvL7k4KRCbSo5Z7LYl
	qLiJG5dDuZ6NmWmW8QhOmqHEmSk9cFRgovHgcb8jhiXi1TkxqKYFHdLF
X-Gm-Gg: AZFdTZewvQStgFFSZZOZ0+Qd+53ZpLhgV4TVYCRyCmbMN6G8WR4i2yL0AX5loyigUKd
	K80oLGXpNaklaLYiBOIKNucQabwEj3v7jevjUBsEDBdnm+FESZ5VGZEQeTiVPmqjjVQFu5Y9+wA
	SeLwkacIegwye7NhUyQrQ5HbnT10Fg46BZaTZMVbG2/7tzcpiYuEVbQSQ7QG5vZZapXNHUwkXmn
	tso2m0ERhjW0jF/VbZbmGdpwoxubS1lCPY/6LIGp6rFhQFK8NKADqHtw3W+f6iAejCM6hXFUrEe
	LoHFHXEFrDVEuRIko1e87yC6PTBHRBXmrfyVKcIzIjjMQxFr5FOyBmIgjTz0iYImf1bXAhB5eJI
	H3Eq719guGt4arvyTGBBp7ZHuZx9gGe/Sxk+mmrV1zfGAg7rKrsaX8Istgq7nCG825n4NF5acRc
	Mct+8dlDjN8Bg0PnzECLjtfZ84EYmCx0639VFsJOxtB0xw/v6wi2oeWcT3dQkmAM9v70yHclgK8
	xwSafh2ORQzRP7WFwBzHtJRJ3k3F4YFEuyzFF6uRLwHEs0cSuM9ywIjUSs6NA0mSWu8wGxBAZC6
	UlAaNT5L6H4LXz7Zq2R3xZ5A5hWJ0IQR2Lu3xwePvGa2i6CxboGYO5uI0rsRmt+BtgyybPh+2Hk
	MXIeKVpGoEYwOlJmjGfibeYa9YhQ9l+cN+YM=
X-Received: by 2002:a17:90a:e704:b0:3b4:f92:ade8 with SMTP id 98e67ed59e1d1-3b5e05493fdmr4000812a91.7.1796455358528;
        Fri, 04 Dec 2026 23:22:38 -0800 (PST)
Received: from localhost ([153.61.198.255])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm12861550a91.2.2026.12.04.23.22.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 23:22:38 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 07:22:37 +0000
Message-Id: <DNCM9Y5L54DA.1I381KX1BX8JY@gmail.com>
Cc: <rostedt@goodmis.org>, <mhiramat@kernel.org>,
 <mathieu.desnoyers@efficios.com>, <daniel@iogearbox.net>,
 <andrii@kernel.org>, <martin.lau@linux.dev>, <eddyz87@gmail.com>,
 <memxor@gmail.com>, <song@kernel.org>, <yonghong.song@linux.dev>,
 <jolsa@kernel.org>, <kpsingh@kernel.org>, <matt@bobrowski.net>,
 <ihor.solodrai@linux.dev>, <emil@etsalapatis.com>,
 <linux-trace-kernel@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf] bpf: Take the RCU lock inside the raw_tp recursion
 guard
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Sechang Lim" <rhkrqnwk98@gmail.com>, <bpf@vger.kernel.org>
In-Reply-To: <20261130151752.1529419-1-rhkrqnwk98@gmail.com>
References: <20261130151752.1529419-1-rhkrqnwk98@gmail.com>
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

On Mon, Nov 30, 2026 at 07:17 AM Sechang Lim <rhkrqnwk98@gmail.com> wrote:
> Fixes: f7d327654b88 ("bpf: Have __bpf_trace_run() use rcu_read_lock_dont_migrate()")

That was my diff, sorry.
Things have changed in bpf-next. I don't think we need this anymore.
Pls prove me wrong.

pw-bot: cr
