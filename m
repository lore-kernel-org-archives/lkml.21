Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535439;
	b=OGZOzY6n+4dPefDZFMQ/TEkYTouoYJpQpfk1IiLB1Dj291PjW8AcUwKZ+F2GMtezyzTw
	 mS7yaBz6xbrD7uKn/PUrokvFQXrg9RySnEpR73+9Vmdn0qhQCaZYJyJS1HRm+3r+4JoWu
	 LQq/UgaKLSylQoE95BIIUPnbsiHQ/s1edyisC+UMLMp9Q1tP6insNyXzPo0KiAkcf8vyE
	 HumQLvj2b3M8LRpcBn+/mDAPzA/9CbHXfJBjR+apb2GXi7i32SCr9QdsUSeAEOS1s4ADd
	 zCxFaiUB1AvFoEX1SsQn6Ea+hJ9YwqvPREWR4mWg4F+s8C1WKvEVKWG/kGaauQc8bAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=fWprkjuG50Gy3AOdo5xQ/QYRIwe1opZYI+bWVc1VIZc=;
	b=G17EfqU3HEUyURZsAsvMU18twPcWsW9cIsHqkghQkjkDiWofbTEHBI+VUEK6HFBWUh6V
	 hw9vsYFFHa4Ztkrha/F6nQV95SZtUf3VOV0ii+360bB2Vrl3XdfowrCHNhNHx8nMdweAN
	 hjw81fXQ+7vFcs6hy8X5y3wgQAt+XyuKW2pe4z08tuBhYoWU+f4JHmfB8g3AfgwxkTwW3
	 aLLjtn8f1/oCIY+2cRx+WOqdwiF0fLU8ibFACrTgS6iEIBI0lxo+DyQchu4KODRNYy2hD
	 BRMCS3i1vBr1ZcXTysJ8+Fqkqf1Jz0hGBhg/lA7l1bbxAwD5Wn3ioaFbZyDKKXuCaRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MYvXoHAC;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C305E606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C305E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MYvXoHAC
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b505a2bb1cso1055650a91.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:23:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797535438; x=1798140238; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fWprkjuG50Gy3AOdo5xQ/QYRIwe1opZYI+bWVc1VIZc=;
        b=MYvXoHACVVGNPFdeVqGV8SD5KVUFUypUwbvthZjCFs2yVkBfdNgzzkh1c0rsRnqcin
         Um7alO1aAN9kmPHCqt4huWrJ2FNlJ2ByCWnoCZXXgKJwZCDzsr0IxQKyj+TFZU5t0VwW
         xE74Cqu67z8eceZw4CVw8NzyumGfqmaXlCEvnKkGT+ZMrzOzUlyONHw1NlhSZBTRMrpT
         EhfgaklkeLJyjaNFXzvsj5fT1TP0UZ+dI7z7zaWbB7kVKkrdHicQqcfCZQzyyqHGIDYj
         c1UhPetZAKkgnZ8jTkyJIbD7oWok7gntTjjzr+8w5N52m4Fg/8H4RoGd1FZfwJYghpqV
         UW9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535438; x=1798140238;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fWprkjuG50Gy3AOdo5xQ/QYRIwe1opZYI+bWVc1VIZc=;
        b=hGqd4ATcYBx70JEqRYpA+dgtG5a04nSq6AcsU0WYepPc8iDGgICnetgZCzds/rOoa4
         ondOdDgydvsZaVSHyUYWwfqOR5ANgv1JbvBmHs6T2zR3kswE61b/SUtw9vViu1QTrDw0
         17CQtIjMwjC4AIkhBdey2Qn+DUp3PE5LM/FijsXPsIe9c5B5iLZF8B0AAukL6q65UtfW
         4MhQh4D7BUvvnjiCWeC24PXSIKaXJAlN4WjCSG/57r4s8S1xI8q8/OnwcDG45Y42jrhB
         M3Ja1RSqJNG2VF2HbbySMQKyJ7BM5VnltREs111EcN41n47qcqCgV0q4jigldW5g8WUy
         QqhQ==
X-Forwarded-Encrypted: i=1; AL+hErHl5YkAFcdUU1cG5x9g0PSl2iJEGcD7BDwDEifA1g+GR8PZ9pGV8V9aOjwiGEq4GXCQX8jugGgL1oXMFb4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKby3g5pjUbuxO0oVbnMoX77kxHc+dTnVlm33niKkf1LwVRkm3
	ZA15tWjSTeTXJTaJlSarMXPfauRFTTZRFg7UEET78cNZgTpst9z5xR38lwRUb5Yxdb3+VkunMND
	lVQoWux7LYlkLc91ptD/3C8OIO2aPIS5M7w==
X-Received: from pjblb6.prod.google.com ([2002:a17:90b:4a46:b0:3b4:f698:72c4])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:48d0:b0:3b4:393:452a with SMTP id 98e67ed59e1d1-3b9701fbfdamr1807982a91.23.1797535437846;
 Thu, 17 Dec 2026 11:23:57 -0800 (PST)
Date: Thu, 17 Dec 2026 19:23:57 +0000
In-Reply-To: <20261214082234.52772-1-zhugl3@xiaopeng.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211101645.1859675-1-zhugl3@xiaopeng.com> <20261214082234.52772-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217192357.1498036-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2] efi/cper: check the context information record before
 its size is used
From: Priyank Rathod <rathodpriyank@google.com>
To: Guanglei Zhu <zhugl3@xiaopeng.com>, Liu Weibin <liuwb@xiaopeng.com>
Cc: Ard Biesheuvel <ardb@kernel.org>, linux-efi@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Guanglei and Weibin,

On Mon, 14 Dec 2026 16:22:34 +0800, Guanglei Zhu wrote:
> From: Liu Weibin <liuwb@xiaopeng.com>
>
> cper_print_proc_arm() walks the context information records of a
> processor error section and takes the size of each one from the record

Good catch on reading ctx_info->size past short ARM CPER sections. One
issue in v2: size is still a signed int, so for large len (>=
0x7ffffff8) ALIGN(sizeof(*ctx_info) + ctx_info->size, 16) can wrap to
INT_MIN and bypass `if (len < size)`. Using size_t size and collapsing
the two adjacent checks into a single ALIGN(sizeof(*ctx_info), 16) /
ALIGN_DOWN(len, 16) check would close that and drop the duplicate
error block.

Thanks,
Priyank
