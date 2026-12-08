Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796732668;
	b=2acTtyLDrJhyCn0TL56W+02WCMYxuIjth4HbV/a8taYkoTaTzYh/f7sXhd7csqjyQA4+
	 HudMXtIYUvvPC0fTwRcsQCYecVVHa8chdHXj1al3tc/BBZ33cttWI/SRI/qVISil+FtsD
	 T65DeKmhrcb4T/SkNBzqgmXrB84kZjFE8lgQ6zM2bNxhNHuHRC6My3bH7PGCfjObu9jAZ
	 RfnI/vU0IJcqnL62qD4b21h6ZklZKZJTIsfz3u3RzIhvNVkir3q9cjt7hg9Q62vD8l96B
	 /tQnDxrN28IW7M9nLVGmhMuJVu3nYIRLFXCptWESb6vrRP+ZUyx30KnS3x0k+3OKVFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TksrcdPaQzCYdYagZwNFcljJIBv2S8sRBEQpPIvmL6g=;
	b=btyVeQT4TD1rf1lcM+74+YWC4uBz1jQ+FgZdBTy3/c4rhfApcu9ud2uKAwNWa77TqeXq
	 ynB+OzflqN9p0bkEYpKOpoEPk2QrAVZWONO9Owz5bbiNSWu8Dx21HKHIHJtOYYW1usIaO
	 fy+Jw/nkUGPl2ErH0XU2spU5D1vwTK17ezKK60Gs9L0USnazOZg9wdDcI5F7oG/hSCNZP
	 iIGNTo5Q3/ZZzw9lUhJRowlArjD4Rby76+aTKENImdWtTn4Wz0Qr5hg+5gJaFFazJkn6A
	 r07QYvBMPyhYPD/nRUO+/+IwzgniqSeK1X7+X5qdC52ezm5zxmcmhhRenxaghZAKgcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="HfvSr/Go";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FD30606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 12:24:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FD30606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HfvSr/Go
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1a3c08d6928so6406772c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 04:24:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796732667; cv=none;
        d=google.com; s=arc-20260327;
        b=JHB4m9ZdOTttvAyBKiTJm+x0iKjC3pvC5ltJ4KXZtob7P9YjrZYmVAeV3aAd5la4PT
         B0wBkMGJIj3bkH+bQzgqnM6GRxqCdPa3oRxuIizHhwJ88Eu8dBq2q2U8qaKS/JCxixGi
         3Hq6UQ4PKDG0yasLj1EEqcPRfzNO1tIFeZII/evFiALyftGq5IiGoQtaOBCOaiBRgmr2
         k4yydlCKIMpBI1G++W/+nLOSixMhZ8attJuPEdGcokSd3Nn9JzNMJcd/jdoVPMM7r6L5
         dqYvD+QiHh1PJBSqppXM+Q3x3eBUV6FUpbmPU1B45sYk5c2grOH2lzrV3G3ZhyOAV9q8
         O6xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TksrcdPaQzCYdYagZwNFcljJIBv2S8sRBEQpPIvmL6g=;
        fh=SzsT6M1/EBNdJV1yySsksbBEhqHXm6Ih0ObS4JwN7xA=;
        b=DBYL10gkPy2h2JOCPgfsMGIPP5Lo9VNAuqeLfitcQiBuz0SC4C9jcrTUw89T1lCahE
         r2UzJNwUQkeWexZCX5SHHCO0ivgE/25PsPW98wUpqnHghYg1mp+MleHZDoSXJ7I792zU
         p/xFPDMPFJgcDmkrCc4Vah/EHvMWBNk1KYlVXCzVSNCHBF01XcZhthRGxGGbQFNVoqMy
         LzpeBUPGq848e4kIqkQioFjTaFJXuP7l8OFLqS/zh24tx58HfkfZk5E8w6JFEa1ArurV
         /5Ur/6f8vq8gFZu30qt5O/2CwfhTbhQGGxt1gqvKZWW3670iJQgumHwjhSfl824JIkDj
         jsMw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796732667; x=1797337467; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TksrcdPaQzCYdYagZwNFcljJIBv2S8sRBEQpPIvmL6g=;
        b=HfvSr/Go6Y+MDUsbtlf4bU4vWy+N4PXELPFrfF4xQxZnYjiDjybSjDvefpRgXSx7JC
         v7KSUmP/EYAdbzla34F47rawJcCWvmYQfm/YVWb0lVubjWQN+XEjkshcMe+2yC9YqJdI
         qceNnPHiVsbdUMA0kya+cqm7UBl6K/uocP/H7oimas6qV0Ojt4RZZRX/6x8L2B0y78Q6
         crSN1IFJhF+S7c7HRnpH+Qy4t0PNfOjZBKb0AUe48rZelAJUG94W7aoOX8VwdRMz/vjA
         hWXiRkWDq47jPUfOapBDkdUo1NzeynOAgNqeAOPRneOUCS/HKTd+19geOd5FpZBS0P10
         mUOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796732667; x=1797337467;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TksrcdPaQzCYdYagZwNFcljJIBv2S8sRBEQpPIvmL6g=;
        b=D+z6z2Mn+ELv2AkdIByRmSlitqNl7+lMez4aX6jtyyVIGO9P4len03RSXYk+Sw98QY
         CBqahsPVAPxBDiIGfjOYI9qPZ2XeMBfzuZdHwN046OFSNkoIMHn8el2Ut5e6l0Eh0lEK
         FVGp9dPgAvN61Q95GVQlUUqeBrqizGSaalasyTOPWMWb9kZT90rjzzZ8la5buoCrP3fA
         2OJdOSRLQeWygUb0Fax5M8o5kNbnO7z4egwbCp+Ido1TUZanNp8DTEolLcf/cbVeCF1T
         myKxu0rv4DU67k9zliw3ZGEUbepYjR0CbFMWNTTLKMm6sIk9A39vh7sNBl9fRDrb7Elo
         4dJQ==
X-Forwarded-Encrypted: i=1; AL+hErEigud+KzODmt83EcCHu0Z46FkEn957WWk55K4yzEeYjva3EuhKBCXRGkjFGhYgG8sSJZEFeY4gfGmDJU8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+A8rjveG304yCcCGXwlgYdk2gJCesP11gCL+urWRdR6GJozF45
	9cLeIwRuKRhP/Yla+IA8hb0hQLI3EVYPID9NYTD+3jafEIq3bZIwjjsvXIRVQfGEU9d8nZxLBA7
	FSotHsESbws7MFAp9YdFnTunSu6MLiSLhuJsXudGG
X-Gm-Gg: AZFdTZcKJc32IwO5aUIk0ZBqMYj+qF2YIftjUyWp0imqyQF70+jWmxDv2YFgqgmA5uv
	YBJLVX5dRLV46To+7v2jo20OEnHbSQGfLCSktl7VHha9T3EKolnswdzjDIaLXB2TiRE0Qoe0Jqn
	yDv2lsqwXtSsJ47dIs2I186bJmx5iv1xNkejpIX9xBMDCu7vdjnAkIewWhr1CtvLcJo6qGmQdiW
	xLVE4kkiEMD8U5qKu7V8awFk/pNtt9smDEw7wJy0Kz9IsiMrj4fsSLoDI9KyOINR+XL7eM5MOni
	wqtVIXfwVYkRW0Fb2eqDjZjKIuh2f+fA7Er0Qp1ccd2jKqtSAQGYqBPcY7FAM+m/OVJziC16nTc
	xZ6ch0NlUvEaELPF0C0D2cJsGQu3wC6Cy2+/50xupLeKarCdVx1zx+0lB/zZItecSJbYwj1TSdO
	SoKDnRbGkwy3LX+NGJCHSP6K3FYV6oDVDciAr7Uho4p8eP9ON9kVAIQ6cVgSMpl+y4XaZIcQ==
X-Received: by 2002:a05:7022:b1dd:20b0:1b5:d170:5d3a with SMTP id
 a92af1059eb24-1b5d70641b7mr12791170c88.3.1796732666786; Tue, 08 Dec 2026
 04:24:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207215739.3458898-1-tavip@google.com> <20261207215739.3458898-3-tavip@google.com>
In-Reply-To: <20261207215739.3458898-3-tavip@google.com>
From: Kuniyuki Iwashima <kuniyu@google.com>
Date: Tue, 8 Dec 2026 04:24:14 -0800
X-Gm-Features: Aa3M54rYWo-zxrYSs6Za7oUOuwrNNLEXbFyFoEDK7w3MDpVy0O6P3YAJVLXIhLc
Message-ID: <CAAVpQUBnestedE4KAg+PYTxvTGU_d+Fct6cyxQBu8jjmNXTMPA@mail.gmail.com>
Subject: Re: [PATCH net v2 2/3] tcp: set exact recv_skip_hint on mid-frag in tcp_zerocopy_receive()
To: Octavian Purdila <tavip@google.com>
Cc: netdev@vger.kernel.org, Eric Dumazet <edumazet@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Neal Cardwell <ncardwell@google.com>, 
	Simon Horman <horms@kernel.org>, Arjun Roy <arjunroy@google.com>, 
	Soheil Hassas Yeganeh <soheil@google.com>, Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 1:57=E2=80=AFPM Octavian Purdila <tavip@google.com> =
wrote:
>
> In tcp_zerocopy_receive(), when copied_seq lands in the middle of a page
> frag (offset_frag !=3D 0), the loop breaks with zc->recv_skip_hint still
> set to skb->len - offset, the entire remaining length of the skb.
>
> For multi-frag skbs (such as GRO or BIG TCP skbs), this overstates the
> number of unmappable bytes: after skipping only the remainder of the
> current frag (and any subsequent unmappable frags), the remaining full
> page frags in the same skb are mappable. Returning skb->len - offset
> causes callers to read() the whole skb instead of realigning to the next
> mappable frag, and causes tcp_zc_handle_leftover() to over-copy past the
> frag boundary when copybuf_len exceeds the remaining bytes of the frag.
>
> When offset_frag is non-zero, compute the remaining bytes in the current
> frag and scan subsequent frags with find_next_mappable_frag() directly so
> zc->recv_skip_hint covers only the bytes up to the next mappable frag,
> avoiding a redundant skb_advance_to_frag() walk.
>
> Discovered by code inspection while investigating low TCP receive
> zerocopy rates with BIG TCP and copybuf enabled. Reproduced on an
> unmodified kernel with the new tcp_zerocopy_receive selftest added in
> this series, and tested against it and tcp_mmap.
>
> Fixes: 05255b823a61 ("tcp: add TCP_ZEROCOPY_RECEIVE support for zerocopy =
receive")
> Suggested-by: Kuniyuki Iwashima <kuniyu@google.com>
> Signed-off-by: Octavian Purdila <tavip@google.com>

Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>

Thanks !
