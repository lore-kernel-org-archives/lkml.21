Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728227;
	b=QAiirC+EoJ/+NBe8phEX7VqTSd+PJ73cuD3j9uA26KRmt2SU86qVnOMcJcgeE1C501oH
	 626zvy7rz9CdQl0EWrlzIxS8Fw4acM77au55euPVnASIY0HsG2/qdaDcMdX7rOgVBo+Yc
	 UEhuhDqimSdTeAJxcMa27RgjcEyoXXIfQiEkJNso14mSF9Mc5kXqyXHf5lqXrBu0Ntqq8
	 CwVbvOiS971ubcnzYaCvw/gBh8+EeUmVd6HImeYrVKeCGaJaC54drnieiy6+sgdWYoyef
	 WzsyWSidIPeSf0XD5fUdkN9Wh6tyvARvd1FxnA1B4basf+aK0fHEjn+JjCxivbeT0hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aNbtNNqfVqeyDe1h3wWk8Nfd8nmyi40BnxVu9QZk0rM=;
	b=iMA2rMWSNs4DpBKYX7aeJlW85142NcnCLsT24UvfhY6/kBIcnvrwLrqmBBfGhCIH9IRS
	 xpKvb+LpAMMtVy98U9d+b1UXTIpDTYIw5raYtFLt3EJK5wipWYGa9VbYc1+Wy+NiCy0Eu
	 g0Jkz/lmEImVkiFd/o1J9NIVMns1sNDQIjWmtvcfXporWryPjJwRGWAmaV13c4tIoRSJV
	 YIFwJjUZS9pspDtkW5KflQ7C7njTNKpc89LLMUHJSZT1ZXZBA29jZ0e4APqz3KCO18RFS
	 BbqLaV5Ju45s6oWgi1SaMGbyFZsfnaD8NUyS+pvD5FGEmhIusnGtqjSoFSDCcYvXDZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XaSDQ66X;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9C6A606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 14:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9C6A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XaSDQ66X
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so3081579b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 06:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798728226; x=1799333026; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aNbtNNqfVqeyDe1h3wWk8Nfd8nmyi40BnxVu9QZk0rM=;
        b=XaSDQ66XthZKUQs9+cVX19h1aZHOnvbDB4n3uElyBbGyrrmNJAFyNv+4jBY6GvsMA7
         mgL9Ez+oAea8fdzrIMxuzpBZK2BGNI7pLmvAZVRWIjWP38q06+vIFMlsuXwRzqc7or9m
         tbyjgXjYedJ56k0ZF9UDWT+IvnVgr9dGWHuJxIvXkj09ywOVRDPP8cl9PiPyEQyF/5pu
         vppf2PcLuFhOR2AiHeR3ErK7DWCbVNpBxPhGjsIwg58RZAivPdpw1UzBBL6xA3M0IS2Y
         ETkHKc+b9bf/7HlGSafw11uU1c2M8jA9iSjhyR6SJKEUtzPb+VgUqkgv6X5vd4Uqu5DC
         +NFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798728226; x=1799333026;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aNbtNNqfVqeyDe1h3wWk8Nfd8nmyi40BnxVu9QZk0rM=;
        b=Wt2AgezIpmACsfxUhW6Kbt9Cp5A/NpJwgWc+Fe/i+SObc71sxakvBUH9C3We2qlrnJ
         9B8WyMqH7hyEAHcP/tCULx6Xgw5CWUtk8ZXiw/h2KU8oKxIZjbvsbA3OXILZ7YXVrvxp
         yYtf/jZjRHOnVAMcfyZ70NEjZSfOrOUsURcVWWwuBHeIrYL6AVcCtjhMgYTonV40rCZh
         PdT0xyPaoKaLzqRpCqyyUajRqTiM9em8pk0t8Acr1iXHQmpkinBUCKiCpx3Dy/7sGc3L
         WJBeBNf7Dm5WjVLBalj75y2+ce9+n+EVSYaZO4eG+bZZxfE06mAzg8NJahzcxLcI+0Z0
         G52w==
X-Forwarded-Encrypted: i=1; AL+hErERhKsusTtd4/cuyx0yuytBSLi6p2HoP665BC5qxAyrLZrETubAXn5lCCRo/pwdBWacMsHcWt0iWlZoMHg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEG8LPNO//u4CO4cIT7aqmvA2h8u+E1z0vOZzVDhQ/I4jolhUr5
	Y8ltdu7OjGVKJhcsE1BdIgIAMp18gBsPSp/vY+5UxnrTiRtdlItqE+Ll
X-Gm-Gg: AZFdTZfOqGnoQ/sPDm2IMM6Ep/EfRU/wpfwMyGH4XUr5l6ihUxfZnoTTT+Xd4OD9BoD
	UHkzrH6IY8MlmIDpy7IG4vp4cYJeAeJDNoEX/Dc2U8K9xdSMUQiGsf8VJKOveAmsl+h7ByKg01j
	D5wy8FhSt1CK+ftJsDpYn1AGRdPe+SavFhinMG1LiafqGWRaVrwKRfFffF7UX/2LV3/4/Bwf58u
	S43TBJG9o9KZL8DE8xXHLNq/7NnFfTfKLhZw7TnOR63I2Xx/RgCBr+VXyajldy/p1xm5/rIITJ9
	16ebw+bgbT4C13KvKGstZw59uWMz8yWKgHSQjJlaghzkl7jVN6PFBz/r2u3uZ9RXFANG7wnfNDd
	5fJevpWASHZ7E7V8dyo5g25dOkzSzBVi+lf4JvVxdSejNgIiGV/0R3uGA/K3QKLgn7UL7MRldJy
	3vlk0whgVbCAcmekahLjbLPY+OqJvBpetphFT/oM+3TEbt26AgWdyvqT9Tmtou7kY8n+YhHU9zc
	5nZvrJI/4BONF3RGHmjqzJr/Qra5DTKbjOig+wp0Ai7fbABOOfi74QKx4+dBJ1AypRrQzdUSzyR
	b7tVO17Pt0DHe4ULs6mR5oXmmRtZHs+WcESjvDDviACOwHTJxQg7HLA+ncm1zWjRg2ta0Y+6G6u
	GdewIeWtV
X-Received: by 2002:a05:6a00:f97:b0:8e0:89a7:201e with SMTP id d2e1a72fcca58-8f274e29aa7mr27236017b3a.52.1798728226125;
        Thu, 31 Dec 2026 06:43:46 -0800 (PST)
Received: from DaejunLaptop.localdomain ([112.150.6.156])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628b576sm27501477b3a.44.2026.12.31.06.43.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:43:45 -0800 (PST)
From: Daejun Park <pdaejun@gmail.com>
To: houwenlong.hwl@antgroup.com
Cc: seanjc@google.com,
	pbonzini@redhat.com,
	mingo@redhat.com,
	mtosatti@redhat.com,
	avi@redhat.com,
	vgoyal@redhat.com,
	borntraeger@linux.ibm.com,
	frankja@linux.ibm.com,
	imbrenda@linux.ibm.com,
	seiden@linux.ibm.com,
	gra@linux.ibm.com,
	hca@linux.ibm.com,
	gor@linux.ibm.com,
	agordeev@linux.ibm.com,
	svens@linux.ibm.com,
	nsg@linux.ibm.com,
	freimuth@linux.ibm.com,
	maz@kernel.org,
	david@kernel.org,
	tglx@kernel.org,
	x86@kernel.org,
	shuah@kernel.org,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	dingel@linux.vnet.ibm.com,
	kvm@vger.kernel.org,
	linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	zyr_ms@outlook.com,
	daejun7.park@samsung.com
Subject: Re: [PATCH 0/3] KVM: Don't treat guest reads as writes in the async #PF worker
Date: Thu, 31 Dec 2026 23:43:35 +0900
Message-ID: <20261231144336.444400-1-pdaejun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231035628.GA98324@k08j02272.eu95sqa>
References: <20261223-kvm-apf-read-faults-v1-0-6264215e2c1c@samsung.com> <20261231035628.GA98324@k08j02272.eu95sqa>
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

Resending as plain text, the lists rejected the HTML version. Sorry for
the noise. The question about a Fixes tag is new.

On Thu, Dec 31, 2026 at 11:56:28AM +0800, Hou Wenlong wrote:
> For a read-only memslot, kvm_vcpu_gfn_to_hva() always
> requests write access and thus returns KVM_HVA_ERR_RO_BAD even for a
> read. As a result, KVM falls back to synchronous GUP before it can
> queue the async page fault.

Thanks for catching this. You are right, the series misses that case.

> If you're planning to post a v2, could you include it in the series?
> Alternatively, I can post the fix separately first if you prefer.

I will include it in v2 as patch 4, with you as the author. It changes
the same kvm_setup_async_pf() arguments as patch 1, so it is easier to
keep them together.

I would also like to add this tag to your patch, if that is fine with
you:

Fixes: 4d8b81abc47b ("KVM: introduce readonly memslot")

Have you had a chance to test it on x86? If so, I would be happy to
mention that in v2.

Best regards,
Daejun
