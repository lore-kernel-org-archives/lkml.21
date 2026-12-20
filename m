Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797802907;
	b=ZLepu5z3iNUBl+07OzAP+RXjdz9urjXOT+0rdUvtBpQaILATxtTUc8RtDb00+E6Ajkdo
	 plkYR4hgiGTR2olaazk/HRk+T/znJUNZliCrcC8+QYdproQxRHwR0PrumT2R27Ea72qsS
	 LR1L0qOtm3I5n0VT9VhXxU6WYKHx5MEjXDeQrB3iYybTyRYDPMIq+IwxKZNm28ILqT82s
	 QQN1xAzyOuL2wjN/wSO0hpbOqJomShs/hy1iAJWZEb2Gf81TG9e5cUsR3jCCG2+B3mr4L
	 oLuONOSI2YmSxnYUg0KTfSy1i6SsN/7wi3/g0jo6xO7yFVVJ6doWeqh4YwC9slYfH8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797802907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=q81Uiz97dGX9QaIN8wFh0TdGTH1G1YmYpIKxWSCfxX0=;
	b=VQUA74WrjsChwse44BJ7zfmUSIFcWfqt7BQNLBN4W5o+g1OnVRCMoB80Y86wykXLKmzD
	 FCAGju/viMQBbFbp27m6KFNbYrMgB8EmFSsNDUPNQiZKyKXFtXl1/yJE3AfRx58Gnz4Z2
	 K5rjaOU2Z1kgySuGt6l24moXGUnbchlq9sOFQLrzBCvgc38PsNR/AFHwuQxPchdsS05eS
	 Hd4UVP3iZ0Phiv6XfxvjF5g31luJov6oLBXKMT0Bh7XmcZ9fNXrYf5akyLGp7uNQcwKSS
	 5bSjm9d1ao8NTtJiUp+iZdYVVdNDrNbwwoSd91RW6KuvtB5TnuxvaMozP9f3d+0iPdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TMUED2mx;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AB62606A33E
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 21:41:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AB62606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TMUED2mx
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so16734025e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:41:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797802906; x=1798407706; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=q81Uiz97dGX9QaIN8wFh0TdGTH1G1YmYpIKxWSCfxX0=;
        b=TMUED2mx0UiF0JfDCQBYAXhQqKEL7WRToRMCXolO7a7pyPJwgzqatCMSsVDGjT5qED
         U4pGRhG7q4xLZ8zttw25HuEDewN6FuXQNOLlo/dvxvhYjy1k7kw6GoHl9GL1Zv2kje/g
         +VcrWgwrRtKw5dE1NNE1g/ac7FkIzuxC+G/KI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802906; x=1798407706;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q81Uiz97dGX9QaIN8wFh0TdGTH1G1YmYpIKxWSCfxX0=;
        b=AEMQRpZrp3sHd9oNEP7B64VRcGdofFyhE8ClsirKLs87U0UQtN5bbnzP/8SawYUIm2
         np5nK/ZF2uXvDnASbD65ov6PIpIXGzrtDPxAZ0nQHIVeBJxc6fJ/RNZWI6BWLev50tfj
         8huB9OC1atzmEcXbC62S3l5LL3xaDBOqXGNyVc/CEOtZSWdLIhQK8Awe01JL9lsaJudS
         jgbiNE26MQf0NuRc5cwthnyqSjccoLG/vuE75dRHk6NPgRQm9xNSv2zn2ctki4Ov5td4
         mPusG8m2RercHiGh8VF6hUobEpYwT6undXtJMPJj8T+nVinzDio1UNKqu7mOOjbgTPgm
         ke4w==
X-Forwarded-Encrypted: i=1; AL+hErGZZ5cEz4dh0MXSrxm7Y8N88ZzSIOpn/qXAqEuS0F3qHcrCrj7DkFS2h5BullZCbx3lWYeZt0pGPnwTCiY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6ZKDcet2c6lhESX+JJW05qx1wwrorkxymrhsg3d4RlKk6LL0+
	ndPKIHFVfSCyC8XwbCCgl0xZjSYlMil+CZdXTfYsQCGoUapjPZE+hr9qEA5uPsCuxKY=
X-Gm-Gg: AZFdTZeM7P+ocP5T5T8tfqcMfWUsEdKfQEPtqNp5qmXj5/vIk71yu/0uVPdPKJ/QDhQ
	ClL2L1wvSWgQJSSL5CvzssQFOG/8PoyCVWr1qEsQItlqfXhsEwPy/2quSdGFvWrhbh2wCUSKuym
	9TUOqq3sl/SWmaja3BMB9xXl8fP7ozXkei116GNn+Mnk8dEtlLXELslr21O6nIP4vNQ3fDvHkXD
	GC+Cirw1icF7o7tTjpjM2SHBZ6Li28DXUS/510gUZEw9U9PdtqWyC9ngG9aw6tNTW8dyyV17KuZ
	kya2almsJM2virH2N7pLpOTAgchT+FTEAfGVopF0RgMiTm+nygcvRpswgq7L0+wF4epgxAAaUdu
	wfkJaDVVd8wwTzdsiLUeXScMGByvQAL14gENOzcNYSTc1rK3RV8UNPn26JK8GRMK/OAuc9jAuST
	3VmqggQqbBAKFdIz047nTwGRbP+slhSMJZBM1z+WLt4AKpjS+0Yc6H8SpLRrJuXSrJqsyimeznr
	rmmZxwGSUMjKqapNj9Q2RNzaSv4a0kHwTKXma7/t2WifMVwGH865lnXTpg3wyGV0qDy80LrBsr4
	EZMN0CApG+txjQG4hnUQtBBxxzh7Vyhv8J5gHEhWaGhHXKLNIO1ZOrV+ur1NSBCyZYzAdtc6MEZ
	tAtrshPKYewS5dHMYibRuNY391y89KDSwfq5n1EH+noW6SWX2VH1F4+2rTewOEYTeWxpmnE+7Bs
	k0OOnxSNFyHjzQHEfZ9bSukVKmLvkPNzy18Wkr/19qwk3RLtbnU5BZNxPLOxQlBK2Hq6wU59Ifp
	qBkXmCh8ZgUHJPbujdUWclhvkaWP0fcMZbz6FuMwT0=
X-Received: by 2002:a05:600c:1f8d:b0:4bc:1be9:99bc with SMTP id 5b1f17b1804b1-4bdb25815ebmr85091835e9.12.1797802905847;
        Sun, 20 Dec 2026 13:41:45 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm151924375e9.1.2026.12.20.13.41.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:41:43 -0800 (PST)
Date: Sun, 20 Dec 2026 13:41:41 -0800
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, kexec@lists.infradead.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/7] liveupdate: Make failed retrieves distinguishable
 from dropped files
Message-ID: <ayhLlYZSTkfbe_Ws@chrisdown.name>
References: <cover.1795857773.git.chris@chrisdown.name>
 <796edd4ceaa5cf5a28403dab816c04c47754c4df.1795857773.git.chris@chrisdown.name>
 <179722196802.970686.8301377917650347244.b4-review@b4>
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
In-Reply-To: <179722196802.970686.8301377917650347244.b4-review@b4>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Pasha,

Pasha Tatashin writes:
>> +What:		/sys/class/misc/liveupdate/incoming/
>
>I would also prefer /sys/kernel/liveupdate/

Sure, v3 will have the files under /sys/kernel/liveupdate/incoming/ instead
of on the device. That also lets sessions/ and files/ be directories inside
incoming/ as Mike suggested which is nice.

>When you send the new version addressing Mike's comments, please also
>use the new live update mailing list: liveupdate@lists.linux.dev.

Will do :-)

Thanks!

Chris
