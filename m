Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797436032;
	b=3AZs8L7qp5BO+KX4ujomy6VY8eUfMgFOQJWYhmUaVdSN0JePCeuH6H+Delm0MRMScgei
	 UagL2RxhKeJk7wP2FvGcEGtXHvEBnWuEIZfa9e6vpfAxleEGCDHz1vB4rNZYccC9Egx6K
	 GWxJrJQU9TFc4YikO74lqaL4k+4oeaQicmrwjlrlqdCp/9LNLUNK2XHR0p6xuDq/Utys1
	 dPmp7wsTcfbfdq3N13KDV4N1kq7MZ/UJX7/ERb6B6jAPKK5cxiTBLy28WFXNVdEap+00v
	 VZjm1PSotb3MlCT5juEGJut2BGvj042Mey01zjePSHMM88c1Lp7gKlYO2K/emyw5QEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gYmvM5LZDcTUA7stLc6D7FRRwoNsYNwIl2HnOF5X1Jc=;
	b=BNYIJ/rOXziz+wXU0O9W5wkTKdVkDTCjOWP0iO9yBUSNFgPVxLM7toTH1VyZvOFEbGHP
	 xYAj1PvFtrpZNd6j9kpvgch4x+FToP2IxuQWDjXdI8JOs4EeGbdXw50R6TsnoK2MMXzPz
	 stvU4Ko5oLag8ljTKYX7ldyy6ApS3gOqJzTvhDjDfKzuoYqSm0WsIfSjs5UZij/USAfTE
	 /bL9f7QjUpmrlZxoU+/VocPEi27KpMNotP+LyyR+3kl9W6KclZd5sKhd8osRN9Wgx0cZS
	 pYKWW5Lbwtgbi1gR4doNpc4F88R7MhvLUMTMDv06kuNt7SuJ0WevXADkpFTWxnzmEbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N+ZN1ZE4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F23BA606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:47:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F23BA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N+ZN1ZE4
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c530a7692bcso309416966b.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:47:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797436030; cv=none;
        d=google.com; s=arc-20260327;
        b=qPNlJlTkNEeD0HkZaRoQL+Rbo71vuEMw1ycg+3jiT7HxKJ/TWrv3tlPE9JlrsXejMk
         IPgCvOLlVrZ2KKG5HXpZZkNGEBojME9ixfKR49jNDursaIYVyHEDT61ntRNeE0Unyvgv
         U1hF7hntuVVriBCTkRUqs+ANdROd1wJoDWqZT+wjCADKXG6i4ABK+PwqCGzZ021EgHY2
         Xk5JacrzsE7ynSsjpFeT9QoxIDPZ/mTpSclmV2W975rXYbvrk/JTB3pnUSf/nZI5uElC
         PO1B1tVyqvzOrvhpl0ybfhPLSOuRGzkvK1/DwA/mGOs7Dd+WAKTK8KnsvEngsggOO8Sl
         c7nA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gYmvM5LZDcTUA7stLc6D7FRRwoNsYNwIl2HnOF5X1Jc=;
        fh=pluAamN+870YWK1Xk3OmkqYvMfxgVr8cqtvbiu4gZjg=;
        b=BmfyehECY5O0XE2udBoyZPRjNoD/eJp71ORsN9t1ujs+XXFwPuwwMfIaelCtfDDqdq
         BFWbIzO0IWWhQuZRrvnyPgIQ7e64JmP/nMPxEu4fUeODPxh2CoWWXeM/tUooepWSfH3H
         KjCcCnTvjRW1RYYd4ndHVEiNrRV5cibQ6gpynlkR0JqIY4j7kgRkkTRHdG+BHaz2hyTa
         QkQofVphPv0+w2zhrWlwcpej36qbiFR4UsQ0v45XhgFUffGDZfFY+vBpO0Rltmtn/A5g
         F+9BlJFYmfsYfZPo5maNV+/varFCpMeiIUdyblAdSGBBRgDj8T066gZkg8429LuYtPGI
         A/aQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436030; x=1798040830; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gYmvM5LZDcTUA7stLc6D7FRRwoNsYNwIl2HnOF5X1Jc=;
        b=N+ZN1ZE4accrHo/HKYDnakz1eZKqPHwCWcrcdHoiKbjXd9lEwLUAPuxM2y3pW887fo
         DcSTTpV5rDYzTAjuHrJqSi7IbAmDfVlcQsE2gDWJYsmgeYNs350NPrfMVwT8YGxZBi9l
         aHImNaeISxNVMfwZGd1z4uSHaTpxkODjTTHnycvmjhoYtAfsFSp5He6KB1pO9WibuAg7
         JtbybyFp+Zxj9aCsGmJ69P59/TVmx6SyM2i6BOZ9WdOjKS68zF+9d8DB76IzlflcfQ4d
         Gyszb7NIS0vnm0TO7/V06nP3MNrLR3Vmp5gTLfbkI9VpRqwfT0W0RT+hwy6dIaA2WX4i
         789Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436030; x=1798040830;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gYmvM5LZDcTUA7stLc6D7FRRwoNsYNwIl2HnOF5X1Jc=;
        b=ozFAKEMeYlZ7uxRCWDBkM7OoM9QZExdBk1E9P1FWSSG3ddmJIbFNXBoES7Nfu8Cyq5
         e9yABGZUaAUzhiHZy/6gWwT9ihNX2kNBTCLQ12LufamJlQFIjESHlslJu45G6RCWEwdg
         s6EXyEhWflsf20fv4uCxYpjkbLysHF+MNzJq0uG0YNhkaqtnql6luUcTohwc40662NIn
         wgSNaQbVHVnO2kR5w7oWmK7+vh2yE0jci5rhpjkmbVeIdog32w4OL7YpLhKQzMz+buWE
         Kj1jNWzMQG7Jl1BMTW6/g+SJxrOU00dFUOqyq1MfBE+N8UQfHu8tl4tix+52goaMr9vw
         LlGA==
X-Forwarded-Encrypted: i=1; AL+hErGRLfM8n8meT5+grNU4tHApYOBULW0ZKBkjBl9KbIEEFKvc9PO7xCVUYrPlrBZ2eqDpNTYvBPS1Z5nbsyY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFctcphJdJ3+F1dtSc7MwC+xg17iAjmFYwYiCmX2U6fQBjbXqH1
	p1imc8rAyWbL+i/oXajHHuMJmxsA8n7TaU1UKbG7MUVa+Re83FOiH7jCl7Has+mGlzrQXBdKV+R
	r2meyeAfhUINvaEcOmhsOnlX9z4PSM8s=
X-Gm-Gg: AZFdTZd0EB5lG3U6/jANvjVisDLGD7z3ljgRlzTV38XeH4PLkCMLIpnsZJvLpWxZ+ci
	jw+tzossf47eDnXys1XjYyyNikhNfPXb+9cmHT8wxs/ISMcyx5ojELgpell2hZhrRQ3ELldNDnk
	cmQU8v6z383z2yDUz1zALXPJOJAE47YLRxa2pIITKyYjhnMDEXWXbrDEvjA81azEeN1n2gJPUAF
	IS7yBPMNg0fhg+oTd7LPJGYwvA77aj+7HRmjlmbNLf9b24gbpnn2u0u9k+XQxnw+vVlk7+BXgUc
	G3E0MAUnxUIV+MokOZxKp20i4l+0J0icTQIAnfYyy1eTrzMZeX4txrStzi+iZ1dTwirwl1Rd/Bw
	vc/6+QwgrxTuCrZjlmMP73rMQ9s9SagCdKJvpcuBv0OVM+UCi/RCQu/BXY7s=
X-Received: by 2002:a17:907:1c88:b0:c56:61d6:f8ab with SMTP id
 a640c23a62f3a-c5675177770mr213551266b.43.1797436030091; Wed, 16 Dec 2026
 07:47:10 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120211711.75786-1-juanagusnicco@gmail.com> <20261216074418.4c0054b3@kernel.org>
In-Reply-To: <20261216074418.4c0054b3@kernel.org>
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Date: Wed, 16 Dec 2026 10:46:58 -0500
X-Gm-Features: Aa3M54psID6p1f0n5-i356VVmqldOT6lz5Ryhp5zDoaWnQFIsBF1SxPCrOnca3s
Message-ID: <CACQ4AchRjwxwZ-iKZy5Con-JZmJOJM-TEQohkofMdcaRo9kt5w@mail.gmail.com>
Subject: Re: [PATCH net v3] tcp_metrics: hash the destination address with SipHash
To: Jakub Kicinski <kuba@kernel.org>
Cc: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, "David S. Miller" <davem@davemloft.net>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 10:44=E2=80=AFAM Jakub Kicinski <kuba@kernel.org> w=
rote:
>
> On Fri, 20 Nov 2026 16:17:11 -0500 Juan Agustin Niccolini wrote:
> > Subject: [PATCH net v3] tcp_metrics: hash the destination address with =
SipHash
>
> AFAICT this patch got lost due to various maintainers being AFK.
> Please repost to get it back into the review queue (unless there's
> a reason it's no longer relevant).

I already reposted it:
https://lore.kernel.org/all/20261210075201.78370-1-juanagusnicco@gmail.com/
I think the bot missed it because I changed the subject.
