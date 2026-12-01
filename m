Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106922;
	b=WBRIGcYBVBLTPIa6Kll6VEqa2tLWcYU7JUgYyCFlHJME1MkvWIf7RYay+LH+dOyA2aEK
	 rEATNnd3rnz/9AcM/S3PNPdp/gB1Kmc/8F6sEy7F3HniNvU96mlAhoTef3MvOnAKhBfw1
	 jyWLFt44LFDADX+HqLlt785+Y6csLx8TuniMhqQu+rogKZsKaTwd9OVOU/BbLm28jVAWL
	 JTeLX5943G4bXr/c5406nQTQHGtqxkYZbNFVQyZXzgC33LDa+rs6ZV9kpjgB6ax/UBa4A
	 Aah6dVlJ74RF2xqlIPSrhM4pUGzZvv1tN1fADMX6xCnFtHfRBNsF6FxEomaEU+E9YHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106922;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8OTAkDTAikCHDe0yD/WkbUHWrDsVm0ZAYeilK9NsgsQ=;
	b=p2fvdgGEeJ5qeyiDsGIrnhszzMgpAoeQkR93DnWHsyE4jLWqTlu6xpaNJGE0h9rxDlte
	 lmlDvfTv8wnbyC/2qkMS4H+BoVeCUv8aLe8an48v6bnnI+sOyJIIIP46AhzLTDK5AzUpv
	 syDs7KvNJeQWswZk+WPzR7GnVfNkY7dKiIE0CTN/UMMTy3QLwY2wCLCcQPKzAwd1scxZO
	 5n4QBBll/TV7jq6zdNFRyDGinToZMAB1wdyOHykYK8cync0BLWxxjkRfOFw4qnEmxZsCS
	 QsPxh8CfT5LvhMEELlBBsqEFwGH8X8rTHEePhq1mX/rG+SGLLBxo074gTNGn3ftMHIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XzzJrBzQ;
	arc=none smtp.remote-ip=91.218.175.117
Received: from mta0.migadu.com (out-117.mta0.migadu.com [91.218.175.117])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6772606A33B
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 06:35:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6772606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XzzJrBzQ
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=8OTAkDTAikCHDe0yD/WkbUHWrDsVm0ZAYeilK9NsgsQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796106919; v=1; x=1796711719;
 b=XzzJrBzQcO2tPgd4JdQ5THKZdvG79MyLZT8+xKgTc7Mk25+BGSUynalT8Q6IP205wzPtH2Rv
 Z9JxQDleHeoEQjAF8GOyoGv+u85SKfw98GXWt/IZpOVwFfvH+7S33130akABh12IivNmzWm77aQ
 inTmKwy+/jM9cXM+ujMMcJU0=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ee6bc510102f8f40;
	Tue, 01 Dec 2026 06:35:17 +0000
X-Mizu-Trace-ID: ee6bc510102f8f40
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: alexei.starovoitov@gmail.com
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	emil@etsalapatis.com,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH bpf-next v2] selftests/bpf: Use unsigned loop counter in test_buddy_alloc_free
Date: Mon, 30 Nov 2026 22:35:08 -0800
Message-ID: <20261201063508.51277-1-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <DN93LPR1X2QA.39YLUWPCTW4F1@gmail.com>
References: <DN93LPR1X2QA.39YLUWPCTW4F1@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Alexei,

On Tue, Dec 01, 2026 at 04:06 AM Alexei Starovoitov wrote:
> The answer is the same as in June. Pls upgrade clang.

I have upgraded to clang 22, and the build is fine without this patch.
Please drop it.

Thanks,
George
