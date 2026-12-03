Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315761;
	b=qFJJWK+/lKjmFPXSTtlhudtvjcgaeuWO1gY+IUWBRKcsVUaok/geQ0dLZByWnq51nvez
	 7ZKfrr+Q2Zihs1X9aWhR0oFSAe6Efak6Vu3a63e+5On8Nk6kGTZVftzdDpxqMXuVu66Gw
	 0nrc4Am87o1eSt7dvNuJPahLnbB+2vVnS9QgH9OsLBM0KxrCiy/lQys+AV3i3813Kfih2
	 gqNinu87EywDJBOqnOMLVsdD85+LLqUa58aBNtgz6x19YJFQuW4HcWOF99RgFUQ7BswhH
	 vSExZO95V/iom0aJr+ozJfqghG34K92hWR9iuOiJHIO1HxadA7iWI5F7KO655PLRdkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=COlQ2QdJBcG3JkY5whcLamZq5JVCnd+DBDcMdl/odsA=;
	b=KQjzGLAiDAxNg0YrCBWOkxV8ZoX9qALIeQSjqzM2Z8xT/0VlAIExQJgiMB9rSkSugTz9
	 k8AwI1FHJva/GG13hs8+WD9ICBXjrOwCVcun7TFRwbI3tBYie2o/Zhtso4lpZimZuEAOU
	 JoKcSnvYmKeZB4ZFJDHhxHrw2DrsCJBTQweaM7hLdH+qo7yKZFPhtlW5iNx+8zwULkZ7e
	 AfCVSq5rAr1FXkuexKqtCQ6VG9Oh698c9X+tVdnkJzfDGVh54KojniEkKJnL6CBlgrO8O
	 sMEs3KvuYeodtFDMGji7W7DBWmvbpVpBfDEg4vgg1s87p+dN4bHYKLuue42sYgbnU7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FlyDgWCT;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82E38606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:36:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82E38606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FlyDgWCT
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386c71feeeaso12774021eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:36:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796315761; x=1796920561; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=COlQ2QdJBcG3JkY5whcLamZq5JVCnd+DBDcMdl/odsA=;
        b=FlyDgWCTpAODf+8IGfMzAb5kkdG8m2vBK54ByWHw/pw1pzDefVfxbRuVcWw/cUKvz0
         uHMcEQcTxoZJ9/lUKPvpm96Qpw22bCKTJYFzrq4lc7onMGK6FcInV2R+X2tc945lgpY/
         31PV8CZU/qXLObF5sm3Uvmi98185gipTR2eQAGVlz3hxlBn08aKSkX5LN2k8uOmpIqGq
         gWQm3KC8A01HKzkrrkqUJ9qGYSDzXA6r7AXdJnlTwqvbyPK5BxOHYs5MwaM6XRuyPmGp
         yRPSz8om+W1Bo8+P2csR6vepDafO1d8ITN9pkfsHzuItuk2MoY4pzjn0bivaO8+/d3NT
         sizw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315761; x=1796920561;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=COlQ2QdJBcG3JkY5whcLamZq5JVCnd+DBDcMdl/odsA=;
        b=W0v4YDI6xRBIqlrdSy/tit/nt1bx5e7nLMVeD8rXJFYDGqpDjrYO6nVcIE9Bu/OLmy
         +UPtMvGT/M5uIpR9dXV2TVMP0pRXFUX+OMBt6L22i+rGQck2mXbgwv6HSTCfAJ9Xi8pL
         KNICqyIdJD1GNwX9iTwFpnz+4xzb9zpOSki09QlUsoLkFqKw5IP4jQ+hAamvmOp6K9bq
         DQ9PNv2CXV1h33lQjvcP56G45lbqsJlo1iRQhCB/y6NGVTnhp1hz5W/SY6F6tEpW7ruh
         Zdcsmijbo8Ix5jU86tk5yG9pUrGeidcvbjbqan+4EDpJ+2q/jkgW2BWmUf00MaJ80gzL
         kxNQ==
X-Forwarded-Encrypted: i=1; AL+hErGzalQ55UcoAosZgnv0sa3chDNaF5Q/jOCXdh3Eqtg3Gc196hzeN6RCK/5gC8l3Cz1XSnXOTYGdBNk40Aw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+byDWVwBmtjyHYkJHPjhSPT+QXfmDwFOCDPoyGTFqT5I2JcWVX
	D3qZhGwRsnyh5KSjSBb1+EGkXbVMFxZ7fDwUG2rah0xXb3ASOmQ4ZSAWkHDNDKct
X-Gm-Gg: AZFdTZeL8IDMLGl094hfyqh58iLQemZqXKGdP0Sw8e1KzI6gQoUwojXHhJiJUA4EnOF
	G5KdZMueYfkr69zF0DyB7qt0pKBJg1BfVLMGXTI1Q9LhsXIr3QJMrZVhdEDF84jHZP/9hw9djQa
	FF67q/TycfIJ2q1XoBhlD6eLj6kNmEjwPsZ5IfHsl2pCcuzXHzYtm18LVyJD+uu7nFSKFO7MT8T
	TBKaI70nYbDS9LXjWJSO41v4opnUjXFG7O+q9AMvTVcai93KMLJSKP3Ijn6esMv4VBzsApiLQgj
	KkJ41kqUkJqFEtSpv+zVZwZMu6/qujQ4CTD+Zyf/sidPA+IzBABXHT8XPMJMMcIjKJO4SeC+eqK
	GkAiivxLKK2+dnKdCS/3ks6VpivnlLY4q1nqFyeRoT16bKit1i7knOckfWiUMjMsFZj+L2OF5jZ
	ko7v6sYhA3zweF6IV0yvURSBGtW4Ms7nzsbAT8ePJv7U2HZDlt6dpFY7+uzll9glpw1aBiobGpl
	aZ+DjCR4rNNjsZR7Nxrn1uvYlMiSqy752K41wRV6CRMU5eRyMhj3M0TD6EYS9EggM2ZXb8=
X-Received: by 2002:a05:693c:87d8:b0:386:b896:319c with SMTP id 5a478bee46e88-386b8963d3amr32923320eec.35.1796315760233;
        Thu, 03 Dec 2026 08:36:00 -0800 (PST)
Received: from [172.21.0.2] (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567daaf70sm129923650eec.28.2026.12.03.08.35.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:35:59 -0800 (PST)
Date: Thu, 03 Dec 2026 08:35:59 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
To: Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>, Xiao Ni <xiao@kernel.org>,
 NeilBrown <neil@brown.name>, linux-raid@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [BUG] md: md_error() dereferences a NULL mddev->pers when
 SET_DISK_FAULTY races with STOP_ARRAY
In-Reply-To: <179485814811.2717200.2781687925159937094@gmail.com>
References: <179485814811.2717200.2781687925159937094@gmail.com>
Message-ID: <179607220165.564818.9943258872613147725@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Song, Kuai,

Gentle ping on this report. md_error() and the SET_DISK_FAULTY/STOP_ARRAY paths are unchanged in v7.4-rc5,
so the NULL mddev->pers dereference is still there. I am happy to test a fix or to send
more details if that helps.

Thanks,
Kyuwon
