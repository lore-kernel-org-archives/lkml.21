Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.91
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659240;
	b=DXp1cFgr+zyNY+dbxl50txZKhBYV+OUzVKxJJ9ipJTQrkoVosXTpCk5rU2qzv4hezqWs
	 N92U0HAEEvmwN7qBXK23MXfdsUP4K4bWh8xnWAFP3LqEtK/wpNCLj+vJFs+vw/0qhCFOU
	 hjuaUviJkzBaUv0Rli2Vlh/BrLJMl9QmqNGJyOkWfTYrPjPyFLhlpqoG7wocmbzX3TQDT
	 3AcEzSFUUPIGH5qlp/p7CMN50HXOUzedCs9cV+um4Es6kXGhc1zyTifHGQ/P0k0qGU5f0
	 K52XPwQvKhr0LMi+WaLv7JHZ7oVzhcv3Dbe5DFOyr/H4hmBD7uBz7LMPiFd9GtemHGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659240;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=iEelI17AmjHEjz2c3KEyaP9m87xcCjg4myZwzHJuQ7M=;
	b=d3qygt2DPug9c6Ybed4gZh66cSpfqnBLmuXhPDoxMtRQ3+6AR91cPfDKcdGuefcCh/EM
	 Vpx1tSd26umYNiWyDzWvRj7zGkzY4n/DgIKRj0DQk8d8gWqFmW40hDGamsi+zaiERvbRl
	 4uF3aq/w0ZB59Pqbhioo+XXKzRfe/JEPFuRjcMFWibGy8Lhcp1FSHLfxlvyLjTs0UQZ1J
	 RbvYMjzm1AVlPFjS4gqcI4JsdVqBk6Y/YmXfkFOXljSfHuNt7/az2Y+DwcUsijMexgHRA
	 pHnPzFG+b4qYsPTs1jGyyVmBF7atB+vm8L4f1+4hvpG9figU1wIFbW+faC6mtiolDZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tychen.cc;
	spf=pass smtp.mailfrom=tychen.cc;
	dkim=pass header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=A8r4En7Z;
	arc=none smtp.remote-ip=198.54.127.91
Received: from out-zbxj-a91.jellyfish.systems (out-zbxj-a91.jellyfish.systems [198.54.127.91])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E647B606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:33:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E647B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tychen.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tychen.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=A8r4En7Z
Received: from tychen.cc (ec2-52-197-241-54.ap-northeast-1.compute.amazonaws.com [52.197.241.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4k00cG1pqBz8sWS;
	Wed, 30 Dec 2026 19:33:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1798659222;
	bh=iEelI17AmjHEjz2c3KEyaP9m87xcCjg4myZwzHJuQ7M=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=A8r4En7ZZYHFyVL4cjdCwZaDxTSKb7w6n45i9dt5ihi4a2WDPfdUuOU6AvLcwuA/1
	 0GkLCphiAYwavtjDrIrdIGzMELgy02OnXod0gw+PLdFyqq0VuZNuUq0Tfuv1bJqug4
	 6AIJhYkMjvEfzEwrIGgjIkv0fTk2T4Zx246CrPcB2Op5CrKAz9zf7HBV4gozhpMrm9
	 ARfcVfZkVswYOhAiac2iTEZvNyC9zqGqA6XUQNeCHLSyousMmKoWCIptptIXtR0amn
	 t8M0VPMcj3cCy2wEqRtNHhbaeMJiQZnfh8W2qrzHgg+nhIXJB/0kfPQc6ieJ9FUhM9
	 JrwJO09a/UwcA==
From: Tianyi Chen <hi@tychen.cc>
To: Xia Yan <yanxia@cmss.chinamobile.com>
Cc: bpf@vger.kernel.org, Quentin Monnet <qmo@kernel.org>,
    Daniel Borkmann <daniel@iogearbox.net>, netdev@vger.kernel.org,
    linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org,
    Alexei Starovoitov <ast@kernel.org>,
    Andrii Nakryiko <andrii@kernel.org>,
    Eduard Zingerman <eddyz87@gmail.com>,
    Kumar Kartikeya Dwivedi <memxor@gmail.com>,
    Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
    Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
    Emil Tsalapatis <emil@etsalapatis.com>,
    Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>,
    "David S. Miller" <davem@davemloft.net>,
    Jakub Kicinski <kuba@kernel.org>,
    Jesper Dangaard Brouer <hawk@kernel.org>,
    John Fastabend <john.fastabend@gmail.com>,
    Stanislav Fomichev <sdf@fomichev.me>,
    "Daniel T. Lee" <danieltimlee@gmail.com>,
    Gyutae Bae <gyutae.bae@navercorp.com>,
    Siwan Kim <siwan.kim@navercorp.com>, Tianyi Chen <hi@tychen.cc>,
    yana06070@163.com
Subject: Re: [PATCH bpf-next 0/3] bpftool: Insert TCX programs before or after a given program
In-Reply-To: <20261230075055.e221eceb261d1f51.cover@cmss.chinamobile.com>
References: <20261230075055.e221eceb261d1f51.cover@cmss.chinamobile.com>
Date: Thu, 31 Dec 2026 04:33:33 +0900
Message-ID: <179865921387.221884.17026784073691919368@tychen.cc>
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
Content-Transfer-Encoding: 7bit
X-Envelope-From: hi@tychen.cc

Hi Xia,

"before" and "after" worked for me on both ingress and egress,
including with a link-attached program.

> The first patch fixes two existing bugs in "bpftool net attach".

Both fixed here. Turns out "" also works as "dev" though:

  bpftool net attach tcx_ingress id "$p" "" lo prepend

I tried Sashiko's suggestion to handle this in is_prefix().
That caught this one too, without breaking "pre" or "over".

Tested-by: Tianyi Chen <hi@tychen.cc>

Thanks,
Tianyi
