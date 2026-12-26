Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798292868;
	b=QCDvO2iVMLS8nQZRb98Rkq5t5yg65CKYukV6p+EBfH2PI40oSePMZ0hWvNePGa6PgXEn
	 K6mt7+c+MECObmPCoZORBylGCv+3IYv/DMC/2Z7tKLl/ToK7FSs+56L1Ah66nhm0aQEsk
	 X/zKY9isSDDJ1W3n3koA2VXU9gAtneicD+KK4kp3cHbeVTXGah620SOmHhlI30oV9hyMd
	 1OzxmxlWdHIVUtc9OU6r1jK/Ii8pE0NZqI17XUIdiGYkTHK9b+B5CPkc+/hDf3/hjG2eB
	 JUmp5Lv+Pl19cSpQ7FB27PKKg9rur29RcygH/mHEg7QTcnGCya20B9mSAMrbkPE6cIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=vaSFF3H4PPd3duScVD5roQG7hRfEv0WpXCN9HtA4SEU=;
	b=NuLcUBSpS5Ni7jtVg/xwy9Hl/zdCQ9Ew+orDV/Tq7wdhGRbxxrulEUAYucithNr8nwCU
	 0WYJJdWSDbHPvs3IYUWEWio+ok3hlBSS8qd0L/XjN9rwhs2z45P77lGAo+jUhyVv6FlvG
	 OThU7X17LcGP3adBlNecloYAA/nuRVLMMKfKDylAvg8U6IZUyY2HTpVtIfRV9ehmE5VfB
	 3W90UX22A8HHK+6R71RVg7HflSfaZ7QRn5uxcIRcP7sEz2v3gfCVluHLHnjPsV7XQolhs
	 kW3KrmjNLS08vI4XZYAR0BjSv6IONV6vlcMwz0JcYYvtJYINo70a1NENzBG2vKhJSog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tkBJvFRg;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 926B4606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 13:47:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 926B4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tkBJvFRg
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3bb70a29d57so3264894a91.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 05:47:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798292867; x=1798897667; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vaSFF3H4PPd3duScVD5roQG7hRfEv0WpXCN9HtA4SEU=;
        b=tkBJvFRg9YZXnBggr1GK19QVBKNXxXuhkoGc8lgCZP/uKUa7FHbL32BatDExttCCp6
         iR+lFCa5aPH8O9ZSe62Fs6Yqk36NLcrn2jDoAru3+zaAvVv+OZNikOiM58GoVSJOdWew
         5dQhidHDQgfaqmw0vv+o10CkQesTb1ozsGB99sZcfR4nWQYfhOrvc2vUyss6Gye+Ly5N
         9LV4bNeXIcIyvOav/87eHn+jLSPYHUGhFS1w4c1vQbNm4/HLmQQV8Yfocw0sQ7NrNGvy
         H+HX0FLXEoG3fuO2icAxn6p7IbGw2LLQA/v5cEF5UK3rBUROPCn/OJQl/k0uROlSlMu/
         M6qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798292867; x=1798897667;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vaSFF3H4PPd3duScVD5roQG7hRfEv0WpXCN9HtA4SEU=;
        b=YzoBaiKU8amFLf++sJ8MHfOm1Lbprs8dSF62BoyAT4uXSCe6RzLZN9G0DROBhruRwX
         X8kqXauMYUyWFTrTJ1x+fjhuv6WMGQbD7Z4sbB0LdwaC6YRVqWzAgA2eei//XX9Vc6QN
         kJgrECLdYkQ4NrYUr8bQSpUnkpspZXokojuPQW3Vpa/3e/Fg8riX4iOHV/jtuHBwradE
         ZKVBpYQ/gG5aPOMEPKK2rxuCks3WFX5hG2Gy38UTpY1/gobWV3v4SGx6rZ7/OeJEtsqg
         9xEIrXp6Rn8DZy2qgz95l/a9gtzzYRoajD/OzN8NtwmOamYCUNPAHBH3z2NeoKcCxVYt
         u0Cg==
X-Forwarded-Encrypted: i=1; AL+hErHKh4HC+7ERESiKKGQjbiQ4qf3bgRIDqeZLCwjzukVBFL8th3bFvNhKVvQpmrCaA1XKOZlytuoWL83vcfw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHs/MRol9ka/a5PDep3oxZTUl+L5JtxFE4enHptdGlkJpGKmJyq
	c1cM+/wMEMoi/p7TpV3gmU9HcN9iBHEq6trBa6aPrQ37d4qQtBzrC7x9
X-Gm-Gg: AZFdTZcUSWNO2QJSPeUtlMN42Fh/W2Pg03oozANDEzX4O9q3A2wO+0TRv9bIf09M8Nq
	4RKGKMrz1vIjs3b36Uic6+s28X7eIKYmA28XuK2ZmbOMoY6iQ/kWlU8dfLllF/f3f+6JQepaBFg
	ZTqyKMa6HOlWe/JVX5vaEM6+gl9RlmJTMsoczRBAW1AVo7cOmwjKrcNNEK0dZZ2+N13v92gJyV4
	/ZhBgxQSPuNDdVIb0FZq8Z9MZJP0IQWNLTPjXxMZdWY3PJdFTklXzb5fjN2+AqKWWQfvD6z03oI
	4IMKAceXKPWJ6741PSEvSOUPo+PxOqIayuxu6l+1+oeBxfydwD0P3CWF0YVSND8mA0paVMkbYq3
	ZJF9v9IriWxdPvbBqYCMh7dNi6oo50/XO34B0fK7/UHQAbE0ugsFpx/vF7sEqunwSKr/EXSJyAD
	0ZRkSZ3xPyxTe7VNtuK2qb8x6Uj+/f+Pdc7eVHNxO27xL156YmaVAcFnza4E5pqOG/1KkpGBqw2
	xRtqd32II5g1yTRjLfYLchD83Ao1XAZ2rKi7pJqQwG2NrDeSI9njO4UxAsEWaa3tr8AtFG2iHoz
	6z81L70BjLm87zwxsksLKih4Vxwze+o4I4BPKfdW6leEu4bfWi63owo1oaU8JCJK/okoBaOPoOc
	eQQtqMJSQVdm8
X-Received: by 2002:a17:90b:4c10:b0:3b5:9a2:c8ab with SMTP id 98e67ed59e1d1-3bbbb9d8657mr11439520a91.67.1798292866815;
        Sat, 26 Dec 2026 05:47:46 -0800 (PST)
Received: from nzzhao-ThinkCentre-M760t.mioffice.cn ([43.224.245.179])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4ed87bsm23349168a91.2.2026.12.26.05.47.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 05:47:46 -0800 (PST)
From: Nanzhe Zhao <nzzhao.sigma@gmail.com>
To: luojiahao.fs@bytedance.com
Cc: jaegeuk@kernel.org,
	chao@kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] f2fs: compress: fix FI_COMPRESS_RELEASED checks
Date: Sat, 26 Dec 2026 21:47:42 +0800
Message-ID: <179829279027.3470626.2167195048731958519@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221130827.1005815-1-luojiahao.fs@bytedance.com>
References: <20261221062230.3151139-1-nzzhao.sigma@gmail.com> <20261221130827.1005815-1-luojiahao.fs@bytedance.com>
Content-Type: text/plain; charset="utf-8"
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

Hi Jiahao,

I note you put patch v2 in the same thread as v1.  Could you please start
a new thread when you send the next version?  It helps patchwork/b4 and
reviewers track each revision separately.

Thanks,
Nanzhe
