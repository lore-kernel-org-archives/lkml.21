Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261401;
	b=O6PLYu0Jpz7I/Vj+B1e61sT0bjIROJC61Te+jA7VoxCFZg0c22TpRgRXNyK5AQ8VxO/u
	 ZS//jrydPa+Ctv0LMmRvvnQclmyVCZnyB3ezD/6PSbYJCY1uUXJSzFfUw7099wRx7W6h8
	 NbyjE34RETkFsBz4gdCIhx2doDmIJ2MxcWSezfo4Y5Ijzkbe13pgrhsxfgPYSvdyCQvEw
	 8gmk4BfsJHFf9YkOJoc0h6qP6EGyb0xh82QalCvxB+TkCQ3FNsgywtDR2UPlWzdSDdyNn
	 1QoQH6JMD6uVD0akMgXrdoLARyTpoeEw1RE1qVh2hnCg3SWhxpXih9rkm/UtnHv7fJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=/LLVY8WNMtuLfG9TMOjEUp/VbD0icj/G6F3X9b8rgPw=;
	b=VGhFDd3wxE1/1XRCC3t6OWZCQfDrod2DRBAwzND2pisU85aoS8I3AyqOrvESlCoXbj7z
	 bmPDq7l0ZD5TpO82e1VbfZz9V/mT9By83dt8k41AjO+Sm44UfRQwHSjb/LnQOX2cJIKyw
	 ZQdprfTsZdtiLjRvzQecmrLcI6o1sf1/WV8lsRaZ0rfzLX1drwUH3QgSNrlRYzcRLhwPI
	 +je+TgjLWBlvKsbBdZPGnX2XZwMpgM4u8hplwJo9fWJQCwVykZnUJ4np1vG9lApmct2yj
	 Y8dCJWY7c4lUsuiW5BiweNMXlrRlHtiXOVsIXKy4wD+it33mJkK7aw3WhEQSg+i2pSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=GRKUf5hM;
	arc=none smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E0E6606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 01:30:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E0E6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=GRKUf5hM
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67921b515a7so14003205d50.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 17:30:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796261400; x=1796866200; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/LLVY8WNMtuLfG9TMOjEUp/VbD0icj/G6F3X9b8rgPw=;
        b=GRKUf5hML9eCa3dflii71f4o2/r6O/v+e+I7UIqoAj2M9/960QDqNq9qldtX18qVTL
         H6iGgtLknL3UsUXNDjWNjaxNfUTQKQJGszz+hFHvaVREWDIeeZCEUZZspYIoU6KOAcJR
         +uQgJf8Dtts3GW6QnkfnngeEbnaZKGD4/OX8U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796261400; x=1796866200;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/LLVY8WNMtuLfG9TMOjEUp/VbD0icj/G6F3X9b8rgPw=;
        b=24e4GmbfPYwlwyjdl2bDT8P6vjpSceGuEs7kgAVpigfxDxI8doLNyTL4FNafD1+o2s
         RWThWZJmko4yaP3tgbKCpNCCx0SlZjC6o1KfEkjsDBI8asw339srSo9Z4YHy1bJdR+ja
         08UVQMlh4apDnLLq5zu4c9ZWeK/uc+BG0lbLo4/zaaPHZqjA58eFmgC/y1WtXiOoS69v
         FR36wp6TL44RSrw92GZM/tTfCrxnTUkliLnPbDa8E4oM6DL0MCBUhQP4gbMr0i5gFINp
         ZnQKMylrLXPGZlhNz/VFwXGwTnI3hY7NyNm47Ukf4RTyATXb69HueMdSCRUXpuxcCXvX
         aR6g==
X-Forwarded-Encrypted: i=1; AL+hErGgsdkFIUYEu6avnAXkPrpkh02177Fgkl8fONjYc7TQ14fIaTC/H8ow+afbezF9hayB36hNnHwnSPda82M=@vger.kernel.org
X-Gm-Message-State: APuU4Z834SFyYjgtkNK3DJGeOXQwbxj/+0EhhsoQWymeICi365b0cBk/
	+BeH9RW56ELADqJoWxsEcCaDRaA7okDgKqWFL8+RhEfDZvL/eQ2BElsUzmzQnb3qbLo=
X-Gm-Gg: AZFdTZdA4PNAOx18Df8cXFtZZq8X4JZx2pVSW5IK9QzoAG58nFOsHqwEy4zCjwj0wNZ
	ZHezJzN2lAfK8p2IQzxYx9nLz0JAkyrDHV47RbBch76wzAzYMrgFSX3hAx1o0fqHtVLDQQGwT+g
	DMKy8dxSOppidNl3wkXDNQVwsQfjzK6+XsRFNTUR8NG4+jNBAyMzvjBTf5okb12yFwqLOgW7X8h
	PmRxSUAlE1FgFT5+6Y7HgWSUNz5js7xEh/GIoaJqv287Trp+zW4QvyzJhBn7s8ZR+6qG4Fk9H9X
	G0DPpMKD6iqGEIkM2TYtCfI8BvBLsgBfcpi5yjAduihzIvyhGk+8rw456XeisRKTX2ctwonEMVk
	/JJ0bkCI5fSv7OsnQ2eFBHC0bVvXUZ002nwdBd1v2BZ3OuUS6XDvyaOyuVnQrnX5qLGyjNXPkRK
	3VL0zKWDVSi3Jf0cY1ZFLJDOlld4ks3Be0E2/1I7fwJuw4ZSQUwzXZtlguWfKyo+Lht1rXRLrQY
	YSCfDjt8g2wM3U/mHFYAhFbLipLVx3EMTr8IXvNWwbeo5HpQRIou/m2CaiuC4Y793R6rw+doNl8
	MARxmrUKttsHw8l4pqLo4sVg0x92muLNnHHnYrySLNTzjlzpr5N3xDFByIC3yIWwIP39VJKKl34
	eyB57/Y9EWtzaqVU1X/zKxF6pdO9k8lcnKJq2k07ynFqBmbAgO/0Ex/K5r4QpEfSjvpUB2pMu0z
	fEkzqBpd1Kh3g4G+YxC9rj0hMFqqEua0lcL5KW04/8DfDqHmzoAkW97dSIWbdYceK65rGVGrv0L
	88OFB6EooJtC6AEqdbyNiU=
X-Received: by 2002:a05:690e:400a:b0:67e:4934:63dd with SMTP id 956f58d0204a3-67e49347cb2mr14049305d50.15.1796261400091;
        Wed, 02 Dec 2026 17:30:00 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df338e8fesm18960155d50.16.2026.12.02.17.29.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 17:29:59 -0800 (PST)
Date: Wed, 02 Dec 2026 17:29:56 -0800
From: Chris Down <chris@chrisdown.name>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Vineet Gupta <vineet.gupta@linux.dev>, dennis@kernel.org, tj@kernel.org,
	cl@gentwo.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org, ast@kernel.org, andrii@kernel.org, daniel@iogearbox.net,
	acme@kernel.org, yonghong.song@linux.dev, eddyz87@gmail.com,
	martin.lau@linux.dev, nathan@kernel.org, ndesaulniers@google.com,
	morbo@google.com, justinstitt@google.com, llvm@lists.linux.dev
Subject: Re: [PATCH v2] percpu: do not put btf_type_tag on per-cpu variable
	declarations
In-Reply-To: <20261202110336.89af512bf2a336c18e11556c@linux-foundation.org>
References: <20261117220824.609017-1-vineet.gupta@linux.dev>
	<20261202110336.89af512bf2a336c18e11556c@linux-foundation.org>
Message-ID: <axDGFLDgI4ZktCmB@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Andrew,

Andrew Morton writes:
>otoh, Chris had a good look at the previous version so that and a few
>weeks of -next exposure is enough.

Just to confirm for everyone on the thread, as far as I can tell v2 is
identical to v1's first patch, so my trailers are still valid. But if I
missed something please feel free to let me know.

Thanks!

Chris
