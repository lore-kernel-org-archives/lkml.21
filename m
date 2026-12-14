Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237226;
	b=xubou0Bz6l7c50qwm+IbEECYTwtsioFMG+DDWFhinDCP4ylJyQMp+QahGxV4tl0w1zIf
	 15IoyvmIJLViUE0Ha/h3Rf3rIe0akSSeR7rxPR4fjBBtZbSVP7QfL+AUjbRnEy0cCfrEr
	 L54t5evqIte4OWXkcs5l0plN7ZqEE3X7yGnvH9JC+jYn5y/SohQXY1CDDAcWey2qTrBkH
	 +8elYtp5M/a7ngLi8AV2xLPfOlD3lJzwG4wTODSY9qDKhfObWM7lJoxMFyqw1Ruyc18by
	 hr2lm/sAZINC+Le6EuJIqQZkutlEPJ2gi3PDQkLuh5zKezQJj4V8JUVu/86Ja+W0Iog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=hwhIoVL66G2pcuz6DBo7Ls5MmT0TmMBg9SH0hzbNDbA=;
	b=qRqaUe2iHWgxSPkvHSpCLKYDvVmTWGobHA2AXdzJgG29msJko+/ZaAjrAarKAvPcShEa
	 Kq5hw6LlBgyKsJBv8iUpABvvjFHLc4g+vUcz/1kkbYC5ube4DP2HuURG/LKOmyKIdKDY9
	 x/nQuJ3he4u87/CDVBQPLNnQ9inM8FlWEBoCZ44L0nnf7N21o36PzECue/VLZ5C+EziIj
	 RYcq7LGPNxs9UWbY2b+/UbwCXYWnmCJrJDuxmMrOggCcV4nPmlpJR0S1Jkb09186ZC1c9
	 7KX1RJWGJBjTLaALBF0sYsW2iUbQd3B01JLyt++PKyBBhKbMUi46qlAj4Dn51sOXrpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ZR5uz1dL;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31C73606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:33:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31C73606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ZR5uz1dL
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so25525495e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:33:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797237224; x=1797842024; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hwhIoVL66G2pcuz6DBo7Ls5MmT0TmMBg9SH0hzbNDbA=;
        b=ZR5uz1dLOdtJF1oK76wuqwPTxxDXSBQGcq/JtJkqz+Es6pktf9O1chEH0pSRLm3GE9
         pfDsYqYIz/TNYmIk6wiJKAkx6dq6HLecVol6IKllfi+9umOszifP86Zf58Sp/Dk3McSV
         HvNvQnzJKpu3vwARktvl24y5XBtE0WpjNLAIE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237224; x=1797842024;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hwhIoVL66G2pcuz6DBo7Ls5MmT0TmMBg9SH0hzbNDbA=;
        b=t8QeGzqpR1IlTQZKXx843fYtpAvvV2O5LoOGbJ/ckzTVzK36oi1fc7xdrQFV44avhf
         y3VQzp/JpBcF7B7SB8ayABH/dYNzIZA23iW2H0IrvyQHQlQ7bsUJR+RkbGWQo2V6LROq
         p1Owx9LymyyDKhMj66WsyGjkUQhRQsicTs4wPHJDk+yj/8qlpkm3BdePThA+B1r1J5db
         qyR/fVxJm0XNTBitykP7DcfiRXjwBp2v+y3Eme/Jv5/pl5htI5xx/4dey9KXZAMSs5og
         SSohdczErk0731WOzHYj8SqNj8genAaRJYaWPjbu4HFKjrGFQYCo8pa7FBoviQNeOOXV
         5QRw==
X-Forwarded-Encrypted: i=1; AL+hErEfwEdP1DEfcQ6tecl65lLJ+7FAxOmJUXlMo2jM0Q5NAS6YMYvdRB07WqKT/q3Oi2eKChYrhhr55XHtlQU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8xnc4ea875ej1b/bY35JEg+O5RavbWUMWqvwuatb8THfR7PVRU
	T0HYBWzdePQuhPHGNQ+3d9kftvQ7OUupGyVtm9t+h9N1aBSDe/dDZzA2s05EBUGbMB4=
X-Gm-Gg: AZFdTZdjdZNmI0UWXrhf8rLRcqtVkGjM81GdlU8Ka+wUJjxpyS5ee+V/AJBWwp2tvRp
	aTmAOjLsIqgAHc3J13YF7UbckOcb2RPbhuqqeMrk+2PlZM6OxAjVkhUZdkHba4bWI3uMX32ltJg
	L2kzMc8ignVGvJ5s9Ii3FH2qf1HwEJqTWywZLwjf97uqtBy4eQLygFiGA04yUuimWLesN+EMPSi
	wVkwiYrgVA+l9zKj8Cb88vQERYn4tLYhL6SDhJLg35I8RNkOWaG/aYS8wACgmPxvPcNpce4vOz/
	stPq0EznxJjAKWHXDXmNCiNESY8BkD/oS4lGAG9/mMEGVmpzeKImFHOp0y4sR8le0rE+fvAaJht
	NFPSp1jqc4Y22SMoB2wvVn+V3iPb6s6heJ9SMQ1x1EK6wvkYb2LDOzP+G8pltZd/AyYbYJ6BPpK
	QpKGuJhDscwxgOZYL/1lQDy2+18lUPT0Nn3Jwwc4O49PdcVkRliIRqphXN8wG/ryxdPdF1zlvBz
	jMcF0BfGPI5FzQzAo28XJ0kU+cbhqVXkIi8/W28sT9lyFLD49777jM+zu8ELDDONvWkeVwb3ZgM
	TXW8ZNsQo6hoNfvySSyjz6kf9AclqyWRtklduxkrdOr8KnQcoINVCNqJwY/ctNFfJkBhO8XraYZ
	zwVn9jhz+D2SwNZVtAQkTXQtzOCdTlvtQ+JN8OZVOMHj0Mpg12Ymc9jwVCvL6992GavvWeelGRO
	7gBoZ6LYuurGN1kH7pyf4jlSyOWtI+suO9AWvW0zns72yFOSZzP7a2w5sRdfPJukz/Gg17kRgUq
	tSw
X-Received: by 2002:a05:600c:4686:b0:4bd:8248:bb01 with SMTP id 5b1f17b1804b1-4bd8248bc8fmr34261455e9.20.1797237224574;
        Mon, 14 Dec 2026 00:33:44 -0800 (PST)
Received: from localhost ([169.150.197.53])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd83021f3bsm59091285e9.1.2026.12.14.00.33.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:33:44 -0800 (PST)
Date: Mon, 14 Dec 2026 08:33:41 +0000
From: Chris Down <chris@chrisdown.name>
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, Peter Xu <peterx@redhat.com>,
 Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH 0/2] userfaultfd: UFFDIO_MOVE fixes
In-Reply-To: <20261213-fixes-uffd-move-v1-0-41bf8de56e45@kernel.org>
References: <20261213-fixes-uffd-move-v1-0-41bf8de56e45@kernel.org>
Message-ID: <ax-p5Wfgkc-1DqrG@chrisdown.name>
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

Hi Mike,

Thanks, I've reproduced both of these on x86_64 and verified that this
fixes it.

For the series feel free to add:

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Chris
