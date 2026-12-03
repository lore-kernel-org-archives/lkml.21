Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261713;
	b=gX2U8C+q5YRStqjCUDiAburUkPnqnzZy0FbN3FHwuyynoKHTLfZeCt3CrfR7k1e13cLP
	 FrwaAfWrbKe5LusIEs0skQrjJ+jlq5+RcYI56L6QkfkUCccOm6UkotET4m2AaTqDw189n
	 G78e6A92AulggXS6oD8hHcEwlIDmOt1fI7Gy9gHT2vHo8U8ZF5s/hK7AWEQ/eAq0kDWIc
	 xvVW/yPc9DnY7wfJdwbqdtM/esn9wyD7EkBsSipEwDRGkifMFoKVLFHRXaZpxgivUe2GL
	 U5Y70SZGV3C0Pahe5Yvu8FnL9u3TOQbHTXOQe7PDZqMNITTWv17qCDJ5lwWJjIZ2BJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=IwS2ejav5Uv+ThoW83yrA8sXEwM1wLiJSIGSbSSom34=;
	b=kY2c6pda4Pvhd63/OlTJgm77jZQzNe1icq+A+gmKoD8TLszm5ZM9CNtmSWKeQHfp9Bqr
	 Eel0/n5gknq0vCJyMPHIh2ey5lQELOmBntJmrNwm339XcaE5m5iN7eX76WyLWOUgiYV6p
	 S0lDGMbfXyq4A/S84vMsx03uY1IwzCR2sRz8cPhdf3HOJPQ4ouKgCeVZawRymMqCIeuXP
	 kwnA9DxLeFVknInTZMf5JZ3DUVg9XGyiPsq1qL6JDPpHswpVrhk5MYXl4csG7jZHBOXxS
	 huUass+5mprwXuYi6Ddq8/ukxAcdsw5K0KbSqPfm1+lxryzXSff+iSetNvjjX0QDjUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bka6zMop;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBC9C606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 01:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBC9C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bka6zMop
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so5937698a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 17:35:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796261712; x=1796866512; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IwS2ejav5Uv+ThoW83yrA8sXEwM1wLiJSIGSbSSom34=;
        b=bka6zMopw7HMKpId8AT5L8R7/3wHiuYAhgdqvuIe7PiylvzxT0mZCNEpx1g6RhcpYU
         YQeSpbLyNd7QZzh/ie6CZ1s5tfUEBN2wJxnT7ZC9iwARA/FnIQzWaxY9iO/Fwgk9CY3T
         80cH5RLD+pjFUIBeTcRzkfepFC4MEq1hurPflqawH2m1YViptWLOaKltkCv7K/S0OQ6+
         0iHzLp4YW3FpYsfkMkw5nYvdd/6xja8+9wGFXmWYi3z2VQAf7ZYb8I0rPDOZbIbHhqYq
         1rzuR1yNFAuquPHH8P4HOdQ7m3h6wOQCKFWf725fQwjl7a3Ybym0pwJwdyPYZOCvNvmL
         D6gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796261712; x=1796866512;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IwS2ejav5Uv+ThoW83yrA8sXEwM1wLiJSIGSbSSom34=;
        b=BP2dlA7RBsWY0tjAXUdA1DC9BaOydJcB1wSic4CkuU9TSndlDGW5EGAbrnWksJxYSb
         g6z+IK6rc8v7hX/BS4KjcVzweFCELkU2MKdmHLv+U1GTKfHjtRUaUea/xQrIjW4TJrqK
         8QizE22k7xg9wuHOVnGw6vlCzgR+qU8GkFNxD9oMTTmYImof0pZ93SKmHzsHIKFDW8BZ
         06XOINCWghmuneMoesuvQSCxdL9knUvB8aSv41RL7YeVVe53EbFVq+F/VBxfZE6+cOSe
         mkV0ytK4iLshx/w/qI5is3e5tkiusL6YdMhJr2luP6LU8Fr9+1XLVN4xp8Qc4PEmgkbk
         1WAA==
X-Forwarded-Encrypted: i=1; AL+hErF5BcOq9ppItXQAJHXs3VWqsBse77bxs1A1k6vR2HbYKnJRKcJ89sWo9CsX/84BGFdaLZvDvC9pf7yCQno=@vger.kernel.org
X-Gm-Message-State: APuU4Z/TD+Pd6AKBieyZMXPd4dwPv6QBg9IkbIpiYMRsQ3eV6wcFLDlt
	8yFllJ2Z0/DKbxhUMipUtttf5WzzuTH/C/cF7lefQgRftslfOQG38ibx
X-Gm-Gg: AZFdTZdLIP2goQf7dvmq3wJEIgHaFLVliwHQRsrWeo4kEih+pbg3dMDqZMaiYvC6gPI
	tSZGAsh7Lb7KS9Ty5lHCPMhweIGoNjZERipHPco8h8bs87W2BgOjSYu2k8YfVCIYCNMHKNpRXcJ
	9aJImqG1PrIV+Gv8AztGqU+LvYOyT2HNGrgrkFBSSrKQTVyijalWAZHFO56XaQuIVTS9gnuplrw
	raHzEv8p7QwA23CBlnKaQPuVn/VL+pSyZ8lYN8lnntdVSgTIRUIE5j8NSbiPiuMjgzCvNIRk5PL
	vqX8ImOGRroViUW4AbnCShRn/iSPN5a4EUP1YNpwmYKUWj5bPoRS/CvGT/nKqSSlFY4diV5ESBU
	Evk2+94aWcEMAMe6yuMDKUbJnQ1hWsU8bOAX3ksUdNXuIRqvi+MAW435JNMt23FCEtEc00tR/fq
	lIKhVPAc5NqWNCkSlDk2YCz0RcAlKrzzQN5WsJ4LGTxIFwu/foxuG7FYbvefmimtSOO/CPNZc7M
	T3USQAKZTAO2wYHLIAzGccEKH3NkD0sA9+EJ1pRuu10vmDAmDJMgnlNTRcFFIAOgXcT5IEhAcle
	f2OZiSKT0Wyz6p/VpHdx8l2qdGCzhMyR+7tducOvlvQa8ReUyK1gQvHWCQDN/rLQAN4BQxuHGCY
	SqQS68ZjWy52oGpLVeJYqmRG5rodnlDQIj90WDgXOyHoe5uRHrknsz6TU
X-Received: by 2002:a17:90b:3a45:b0:3b4:184c:c216 with SMTP id 98e67ed59e1d1-3b41cb0ca88mr38728415a91.53.1796261711940;
        Wed, 02 Dec 2026 17:35:11 -0800 (PST)
Received: from localhost ([153.61.198.243])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c78769b4sm1638345a91.10.2026.12.02.17.35.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 17:35:11 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 01:35:10 +0000
Message-Id: <DNAPMU4HJ0JT.2GRZYJ1G9KU29@gmail.com>
Cc: <dennis@kernel.org>, <tj@kernel.org>, <cl@gentwo.org>,
 <chris@chrisdown.name>, <linux-mm@kvack.org>,
 <linux-kernel@vger.kernel.org>, <bpf@vger.kernel.org>, <andrii@kernel.org>,
 <daniel@iogearbox.net>, <acme@kernel.org>, <yonghong.song@linux.dev>,
 <eddyz87@gmail.com>, <martin.lau@linux.dev>, <nathan@kernel.org>,
 <ndesaulniers@google.com>, <morbo@google.com>, <justinstitt@google.com>,
 <llvm@lists.linux.dev>
Subject: Re: [PATCH v2] percpu: do not put btf_type_tag on per-cpu variable
 declarations
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Vineet Gupta" <vineet.gupta@linux.dev>, "Andrew Morton"
 <akpm@linux-foundation.org>
In-Reply-To: <71419c88-4411-4962-946e-d01968e44cfe@linux.dev>
References: <20261117220824.609017-1-vineet.gupta@linux.dev> <20261202110336.89af512bf2a336c18e11556c@linux-foundation.org> <DNAI9O880A4Z.3AT1X3EJ6KHCM@gmail.com> <71419c88-4411-4962-946e-d01968e44cfe@linux.dev>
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

On Wed, Dec 02, 2026 at 12:04 PM Vineet Gupta <vineet.gupta@linux.dev> wrote:
>> It's really GCC behavior. clang does fine as-is.
>
> Because clang ignores the construct GCC warns about.

For the variable, yes.
But clang keeps the tag in the type of &var.
this_cpu_ptr(&var) gives PTR -> TYPE_TAG 'percpu' -> T.
So this commit will remove 140 such valid tags?
Doesn't seem fair to clang.
I'm probably missing something.
if not should we push/pop -Wno-attributes around that one construct?
