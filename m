Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123719;
	b=4Pl59mBvHzOMl2VHXKw/JxUAh+aTsUVEYO6D8Kc8e80j0Kahlp+WaweJ1j1jSTt5Igwe
	 DjDhWOe++cVNuTCJU0ZurCyUM0EGa9Tbor8uTCd6RzdyBRsTWQTgk5t0RuXw8+SDki04Y
	 aFLHxLrWYDvRVSaXj21NNQoT+s0TWrhSIO+bCAvIH95ZeTVuqpR+s/bPlnGWfEdaBOMmn
	 6i6I8oQBTKaO3nhtlGT8E5l+ODrR6UvvGHi/0JN9hbYQMoH44XzhaEhwbLKFszF3oA58d
	 XjLQOtyqPCHpvwOtlIGzV25rYLAauX9yR/tgNK7YxhTE4btykxCs6Np0WP8HAKJP3Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=tadjJJqmKTgmfJdOfyv9r85Lm0dxtyn/z8p0hhiVzps=;
	b=rP+pJ4IYZUeBtDDCJjbtVWxn0Pi14jCtTyiRvtTIbdFwiPY9XPC3GO2Cy0Vd2mMrS25k
	 8VRm1w5GRhaiIrzKpQUVuQzdBfpKkjGCaVu7lfXCYqNBUkVXMHO59ysKLx5B+Z/PjJZ9v
	 pc/ePsn5G9H3v2IcxyRLpAFfWb3Pt5vFmzQ7tsRDDs5QKAmLlkS6E39WcaA2qSLe2F3G1
	 L8l1wlpYQOnZGOFF9QxAmXYNiTuCIW7BRb4IqToZi8VzwpWIGzUdE3qtUSJaZ5NX0aozJ
	 Z2PkptCjOAQNOFQF4xGpJ5ug1beWOYW85m5/nnH/WG1xXZ7PzC7cvijm1NOHmf20Diw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JhyaDolH;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 605AD606A33D
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 11:15:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 605AD606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JhyaDolH
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb6860f867so564155e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 03:15:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796123718; x=1796728518; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tadjJJqmKTgmfJdOfyv9r85Lm0dxtyn/z8p0hhiVzps=;
        b=JhyaDolHuPXRY1cLcIsCnqaBEWvrLvxus2JLlbSlowKweStSRRXMSgPGl1iaVHB0qo
         uhSO+2tN5yjA2WOSD0rlCFroXQI+0kxMS3kNoQcscqtl7l7T2svS7h3UGD7+NRG5AYLC
         96UhMKs/ekau3pvt9aAjCSWcv1MPEXZSPcQ7/5yQCbTriDt/TFMb05inexhHPNrBnORF
         Z6KvsO5YjX/hZe+LzaDiK1rptedFT8xQwGk2I9S45k414O+lAc+bIDjvhEZhYDIvUniQ
         4YZndCc+dERDJBX5tkVuUX3N4XJsi2/x/DEnc/UyyD9o4HCxqL/yJxEeSvbCYpbX+c1C
         HatQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796123718; x=1796728518;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tadjJJqmKTgmfJdOfyv9r85Lm0dxtyn/z8p0hhiVzps=;
        b=UpRg9WnoJoAhpqLm+8KqvaG2Vxa+BXL9kBS1lp9uHSzAuILSBPG6zlboPII9b99yp0
         8oxzbVCqndWWN13ROHNh/wjXgMPnh3hYj77TO7YIn8E8df98Q0HL3iqDbWBFDvK0qfil
         VXUqP2KJYx5vY43f69OZB7Ca7BbBbcFVKuvb+laPWs8f/7D4MX9M9i0jF2yV/ga+I30b
         LQsRPEFhuYh5oitOVJwcSEf+LSgwzddSreIgxllIEBUpmFx+fAqWpbZ9wYPu4uNxsdZa
         upSnhBxleYJVBFON4WW6l4jqRoBoBjpUfPBIt5v77S8+8IOrl57eSstGkmUjFvV9noph
         K0xQ==
X-Forwarded-Encrypted: i=1; AL+hErFPGy5vJ+KisiwocTpowi1KF72U09XA12ipdjGeWKmTtH544Mmip8ToUiPij0gGqB6dH4NIc1KYfEc4NPY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+qESo8si386BItjHrmFCQ1kZD4IltzlZnn6gR3rgUpuPkoKJc
	us/wRbUhdscDG3qBmW41RbR3ihJre0z/HX5k0FsHXUDPQpqzAtLPIqKVe1x5DDsvpA==
X-Gm-Gg: AZFdTZeQ+l8v2yWEqzERLB5oFG0vyGpV0nqUbDSmh7bqqQYKvyjS50qF9KnK1HdgVRX
	V6ercjnqMz0mDXn3DMxc9tUGzTurElc6NqAOHD7fxrgpZmov39K1R1li9BulcNZf1FQIBGQYi2u
	vcD5am9+QS7f02YgBsApMHBnrpCkq9pnoYOUEMF1+Hyif7uqPV5z7K/ionpQdMXzaSJTLTXaDZJ
	FNZRBoK0RcsnklZr+dekcQKc+F0PUyhygV7zx3QBnrGMKa7UPZlPoPnyYu6dc0SnYtnyj5rWgue
	rD/TYj2wz8i5ymXxWmffjLpkg3h5lmbcGtrhskp2rZkb2ROu0fDO9v4l9A4ZdciH4pq5M8HhILv
	9NNeoLzUI7fevmvnSbmA6jPhXuaqm02pMYHY33P5S4pezRVlQbZod4eB0OIjzI7zuCs8/HACKcy
	+O0R4Hg+JQ/2kwIpSaPafIS1AdSFS/RTUtvmW7M3DKfFNRN3vuiw4MaMeNWSzIK5wVUUVsfKkoT
	IdNtcQpTQsWpddT8c15QvwtiyBz066JMbdB3PYXnbrCSLMAqlGokvsJtJ/gxxBu+Vhn9tMlOGEu
	sAJT1YjeJcHtcaRSF0sshh4KV6E8pdDQxt5lryZ/JBy5XzGv/77axz6DgicmQcRQ2Ln39g==
X-Received: by 2002:a05:600d:6512:10b0:4bb:7ae3:3517 with SMTP id 5b1f17b1804b1-4bb90bc3163mr5004415e9.4.1796123717325;
        Tue, 01 Dec 2026 03:15:17 -0800 (PST)
Received: from google.com (160.193.189.35.bc.googleusercontent.com. [35.189.193.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110ba3sm58415072f8f.35.2026.12.01.03.15.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:15:16 -0800 (PST)
Date: Tue, 1 Dec 2026 11:15:13 +0000
From: Mostafa Saleh <smostafa@google.com>
To: =?iso-8859-1?Q?J=F6rg_R=F6del?= <joro@8bytes.org>
Cc: iommu@lists.linux.dev, linux-kernel@vger.kernel.org, will@kernel.org,
	robin.murphy@arm.com
Subject: Re: [PATCH 1/2] iommu: debug-pagealloc: Check map overflow in a
 phys_addr_t
Message-ID: <aw6sQWcQUKEithht@google.com>
References: <20261130164628.3170884-1-smostafa@google.com>
 <20261130164628.3170884-2-smostafa@google.com>
 <aw6oAp4Q1Ca7Ww4W@8bytes.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <aw6oAp4Q1Ca7Ww4W@8bytes.org>

On Tue, Dec 01, 2026 at 11:57:45AM +0100, Jörg Rödel wrote:
> On Mon, Nov 30, 2026 at 04:46:27PM +0000, Mostafa Saleh wrote:
> >  void __iommu_debug_map(struct iommu_domain *domain, phys_addr_t phys, size_t size)
> >  {
> > -	size_t off, end;
> > +	size_t off;
> > +	phys_addr_t end;
> >  	size_t page_size = iommu_debug_page_size(domain);
> 
> The __iommu_debug_update_iova() function has the same bug.

Sorry I missed that, I will respin.

Thanks,
Mostafa

> 
> -Joerg
