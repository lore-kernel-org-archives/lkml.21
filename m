Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798555694;
	b=oJDucVppiL9mfkBiVr6NMgyi3trRFOxxV8+e/qt2ZQ8bnutoQjR4/9h8xs34puGOFvmz
	 8MlBE5rNkm31tPQjD8WLcAn6t4a71aW5+l+KnVS9ljlU4Z4nGi1d4nsJQXOqikHUGN9yS
	 Rd9oYOtJ4HuPLxiuKp6pWCbTStEDTZ6eQ+NZyssP6g/3gUpD3bXQrqQQi+Po7lZVbZCeI
	 k3Blz4/wEwv7jv6MZumFitnicnW+W7c3bYj3GdYmNLkuurNmkEXRLcugw9ClnE4Cm2Ioq
	 7DTnz9UnvgcxGxdrl4m1gWUnt0YNAYXSAgZRPFvTyiy1MxX/njMP0pb5r2wDoZ/F06A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=LiI+P1dgS2ZGNFhiq7hkeQCkofleA6VhcGYpxn694HM=;
	b=CRcYsmHF9r7v6ZqDVJA7u3pu7rwMfG4BAKILtM18TjASz6fu5etxKmR6mQgSs8Ev3QgB
	 Nw5xsivaSxKXuxsspCeCkurqtpmpryzPWeDNSbCQGOr5T6/w4qCIXcfaQhvKrLuSq0e3Y
	 sw94v7sZX9wZMJufaCEz4NmxPh6NGQUgHNJ17d9YAB3RJKflfytDcmmSHWWJbr+O5mhXK
	 lH5DmrLn+x9o9WsQKZHHWCh70EWfCAmbCYvbs/M8ISCDJT8g17WtJCHy7grUpncaRHoOS
	 9d2tFPRRR0qdftKAFwXduqIApeFVI6Ipa7FO67yNrZwZMO+PZTQHPYco25gkS2sg2yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=SWNxrm1A;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 710F0606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 14:48:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 710F0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=SWNxrm1A
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4eff4679153so5373348f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:48:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798555693; x=1799160493; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LiI+P1dgS2ZGNFhiq7hkeQCkofleA6VhcGYpxn694HM=;
        b=SWNxrm1ATJKmuJREvx/wl8PthuVxlyGjlLAbXKPd0LuK3SHBWjjRIf6VinLrGQVC5N
         VlDWxxJHeiJLMsXn59FRLvD1Ccig5zlBkHvYB09hXPTQhPinMF5OC2cvZBv45jS1SwDL
         Dpk3KVAb+fbIk7WWlgmc/0nCzYq/vYO9XYksaGmMFBAagwx2myYqQXeI0b3DsaCdGXCH
         tIfdLfroUDWJK7bCUK64Ya6zx2I2MRFGZgyjy/c0g+wcu2vgzlUzLL+jg3QtFeUWYh8a
         eU5LlTQV5CxjeNIe2e2vk3rKTDWgoL+rXbWp4GDQf/xqgLdgdXSXY1ukCY82kMQwFFic
         JtkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798555693; x=1799160493;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LiI+P1dgS2ZGNFhiq7hkeQCkofleA6VhcGYpxn694HM=;
        b=QDLxRz+UYo/Azk3QCdWVbANM+URk3PTrq2vIh9OBzSHW0nYnEb3BpgI++Web+YJ800
         YZPzavDzNXJx65puJa6/3hs+1Ao24KCPAEoEXXnMNbsyPTA7mNa9Br5EVFI62lhcbY76
         G5XYaBxLKbgLw8jEvJrSUkTrXUVaed89PJjMxMOh3hrckx4O6K8ARjgWGnR8DrNPUFPD
         tIkgCBGS72noQ1kdBUB13IbeCgIkE6XfDJ4jt9bGyaxgsm0Ez1p7aFE7eEXuHfPDUHaM
         6zL3X62/C+yixRoj2VvvXDw6oH3wdIK4xDOv7ncbPn67G3cyEAbi/xInflEtGvqWs6Af
         4rGg==
X-Forwarded-Encrypted: i=1; AL+hErGlBAgvvqn6uYewf8Ire3o0fmnIcQoi2gGTHYRNl2qDSq6fWugrZPoIcddZ1QnjoolMAznH6Zr5GlZ85Zg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEunE8T0Z3q/UkX6k3P4tIhYKb1gUMCDhnnPIVWeuKsCygin3Rv
	RVXkvKyWduWZle/tm6NwF54Wh+CesN3UrNj1F5pcsVzSVQKAIMPdbIFF+EThvbpR1dA=
X-Gm-Gg: AZFdTZfR9ALa3Y1dA2psYo5gXpq8J4cFZidkDj/CDg1I0xhVZ265dG0tW0AmovUTLDk
	lPe8OUB2h1EF/+CM6u24gRKJ1ydp0KrRy5gxXBnONZJp9knN0hdTWuT3lUlW+e0MZqE1SZ3zbRR
	Mfi2E9ofyloNa/Tqv9MCzmvlkut86i2fH61lYlb2TXaNq08/n/06Qg1LGmFS/h97c0zz+u1m1ee
	7fvnzDugsk5ndKn6n7qpL6wfkwLsCyAVkkN7FM/NY3vuoOYGEu2bdyoJoZnyvVcS0MwKJW970VN
	F5lhMseJqlA0cUKigjFUTorP9+A+KvEXFVVglE8ngjZGJErtEopusK59hpcE9unJxY+FFSWn5QS
	yOYs3xTsFqKiYV0RLvWO+EJWERMZ4G2s8T+CWPaJZccB+zsYhN1WPThHhJ2j8ZwZMnnfwFeLKk6
	zml49ooTbTUb1x8xniXaT0RZcNIyIIRk+zpEvctajkTN7R69RAvvhqt3JC8at9Oz41kdvlZK5xC
	VK1sJ3hj9nstZorJ1w5bm6cZiTYDkyPCUba232SIopboFpeTNHusdGc1N4+ffa5Gj7pl6Jqg2R0
	UA8g1pB4tj77Cn2k9t2Q4tsH6DZqclZ8H8UzKjU/8G+1dqvvlTZHyWAWbnwqSw==
X-Received: by 2002:a05:600d:82d1:b0:4bd:bcf1:8f7f with SMTP id 5b1f17b1804b1-4bdcf8d60cbmr383389925e9.19.1798555692952;
        Tue, 29 Dec 2026 06:48:12 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm645317745e9.1.2026.12.29.06.48.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:48:12 -0800 (PST)
Date: Tue, 29 Dec 2026 15:48:11 +0100
From: Michal Hocko <mhocko@suse.com>
To: Mark Brown <broonie@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Vlastimil Babka <vbabka@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Re: Missing signoff in the mm-fixes tree
Message-ID: <azPIK_u29phQE9ZX@tiehlicka>
References: <azOnkjoNIPv5XgCk@sirena.org.uk>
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
In-Reply-To: <azOnkjoNIPv5XgCk@sirena.org.uk>

On Tue 29-12-26 12:29:06, Mark Brown wrote:
> Commit
> 
>   cbb1e21336257 ("memcg: wake v1 OOM lock contenders on unlock")
> 
> is missing a Signed-off-by from its committer

Fixed:
 + cbb1e2133625...1e4f656529ea oom/for-next-fixes -> oom/for-next-fixes (forced update)


-- 
Michal Hocko
SUSE Labs
