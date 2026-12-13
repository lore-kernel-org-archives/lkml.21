Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159330;
	b=mdDxqLm7vM7DSnD7GFt2ZRkpNlJPVPJbMhWWT/ee8LDSRKVS9rMo3ZDefzuSqB5dTyCg
	 kDC+PThZwd5l1QEdPWK7n1LpElc8GEdr6vCO15u/VYq4tXRKcldQVGIwdKMGTC7t0wYDy
	 CHom+4vA1CUtAZGaBoqcHujoMGbGPoQtR67tJIuor7FHWp3Me12M9zmTvxcW4kwQOxKul
	 CeTW9MFojs016lgVqO6L8FIOYFxSJyDdVe+nLRuBO+0LvRhWn50+vjfHq1DoXcundTkzg
	 bCL9vrC9c4S2mzZVn5NnEo2yG6cPkaotTgtL2vkA+qe7lw70HKzY76HsyMrn0PfrSBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/Wm0QyRIEPjakic7mUN7sGizzmy3C4v/Uzhhlceu2gw=;
	b=5nGt2vBxi5Kx5qEFd89XGhLeCsanOq7GAjnOVtSCO+R+QmorYxA5k1UgbCCu2HkQi89/
	 6wSRkqu2/WiCEYJoR3f/sEZnwSmZ/MTFDRN/lJ+m0gHI1EozRNM2ClmhfP3D3ZbDm5J8T
	 CA7GK5oXdfU3SbwWwElh3cYSwSFkpv6XIJ9D/gWJpWCP92SfBiTLIpqahpdz4kGrAlBLa
	 kQozfdyltf7I0mT+oVEOWKFAIpviMy95I0APQdXxnT2vRibvoQJbkUX2aJLVvVNMiXaA0
	 k8cUsFLnMbD9azB6aRhlHbZ3dMan66Zo2SevS/BnoQMRvicBZ3e+S3t/6U9KMPU8iJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nMcz6I6v;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 695AB606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:55:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 695AB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nMcz6I6v
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc28257948so21059155e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 02:55:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797159329; x=1797764129; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Wm0QyRIEPjakic7mUN7sGizzmy3C4v/Uzhhlceu2gw=;
        b=nMcz6I6vF6RitYU8jFRWftz2JdEs4LXaGeIahEqZY8zxe7usaUAwpRVOUVOZOWv2wA
         tNVSO9+DnRkMs57fzEYTCx2hHL2kO+8DE7WaJ4HzkiKu2Kdt18BnsZycPAnFDD1D4K73
         4Lvcc1pSWZVI5zzJul6C0H8MeDH+8xN+dzhO6tCXAJdl3k2dLNpYEQ3pJl/8pIGdvCnk
         PHjxKtv7na0T9r9AAnR7ySsE2LVjEulUHfvsjqQGtJeCrkUrkfIDWgfaoCXBciy8SgvR
         VAa45tpjyJJKN66mkmH5PBJxVs42PIq/DCA9uo4Md6wChnf22hdsE+o9lkvvpoJc2eFB
         zSnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797159329; x=1797764129;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Wm0QyRIEPjakic7mUN7sGizzmy3C4v/Uzhhlceu2gw=;
        b=jrXE6iT0Ci6Do+MqxAH7v9QJjidB1PbDP4+tkdq5U6Q6Mw2XaN2I2uDh0seEQzaGAc
         ntHkKEqAhKbJzqQymWibZbJKIOSXTCpqk6N3cTQ4eddmPJhFfT3fSIc7g4KVK9hLGNri
         egHwi24gVvsD1z2xXh+VIyxse9UHdwnykQlGP5DTpxJJehLcgoDs3L3YRpGospSRl4Cc
         TFwMNDQfZj2pkls2up4d0OuD18R41P7qX/qxhjo6QpG97zPWcotUjDSmip1Pm6+oQQuh
         gi/m1h/hlH8xzeTAILvHW0JF6LehlTp/7Bkk6ygkZcjVcTYOhjXaqqwH4KmTASn0l2O8
         zHQA==
X-Forwarded-Encrypted: i=1; AL+hErHKpanItHvtDrIgD5qBN/3PGre9KDeStKa8y9DTpmHIgTLWOUDHOeAmODpOpWF/GtAj/x9GdUv6yfU1lSI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8b9KL3MHbpU7OzM7CPp8KCzugYOgtidsmkgyYRMbLgm8w/MFlJ
	VUf+18XNPtzY1jjzlYTK7angBeXfNK1puBIqx+KCvdShVgcPmSEc1hJVntOk1VLx
X-Gm-Gg: AZFdTZd04dpgukoRaVDCwJcyBcEt0w08XENz6iY24ab1ANj5tNaIWpi2TRmO0leUfB8
	jmjOzQ7BnJsry3J1sreCuHohupbamy60K1VO2yUrQMuv9tEwe0lX60Qa6K2SbjtpBt1PwIQmS1k
	tlucWvco1Nrm5bGVIeTJz0mK4aMYzYulFH+lX4o5qiab82/TjGcobaMX8NpEsanP7j+czKcoqW4
	6e6XL0sOX6EutDsyoEqaO0anR4Joif+e+mFzMUUuFu7YcuWd8zuOb4jW9qIKO1MgecA56P/riLF
	9mO0G8PpoUuuzYjBMrd3LrcPMsXQDsnbeDnLRmQh8AHyjVGYS3DOQyiFnQeiPeCH1EEB6okT/VL
	Jox2H945DuTkMTRbmpvVD16fvnebWZgTqjnCnhU8o0RuaB3hsdWEuCuJPpaaOVmb82sEF/BdprW
	Q+qXJMnXMHpgznxAqw33xLnYl9C+K17cJUClJ3DqkSPafFmaSvTEqNtkOJlhUN5qp5msHnLlnGW
	tGhaCnIfaDdl3ZoyhgLnBeN5ZaaSMprL+PQ3aDctX3kZDDv6Npb3/zmDPpvKiOotYVKvKo/GiSe
	NXBZNgtOyh5touGaYtel0506ZJbpe5BeS+qAVxEl0SSMCKFkFLuOfPjZ
X-Received: by 2002:a05:600c:800e:b0:4bc:67b9:d1f2 with SMTP id 5b1f17b1804b1-4bc67b9d3a0mr30743365e9.1.1797159328587;
        Sun, 13 Dec 2026 02:55:28 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cdf9sm3187880f8f.39.2026.12.13.02.55.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 02:55:28 -0800 (PST)
Message-ID: <79f90f1a-7fd1-4720-b677-3f7fb09cbf47@gmail.com>
Date: Sun, 13 Dec 2026 11:55:27 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] userfaultfd: UFFDIO_MOVE fixes
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>
Cc: Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 Sashiko <sashiko-bot@kernel.org>
References: <20261213-fixes-uffd-move-v1-0-41bf8de56e45@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261213-fixes-uffd-move-v1-0-41bf8de56e45@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/13/26 10:39 AM, Mike Rapoport (Microsoft) wrote:
> These are fixes for two UFFDIO_MOVE bugs reported by sashiko.
> 
> The first patch stops marking moved THPs dirty, so a THP freed with
> MADV_FREE stays lazyfree after the move.
> 
> The second makes UFFDIO_MOVE treat uffd-wp markers in empty PTEs as
> holes, so moving a write-protected range with holes doesn't fail with
> -EFAULT.
> 
> Both fall into the category of
> 
> - Doctor, it hurts when I do this
> - Then don't do that
> 
> but since they fix something userspace could trigger and the fixes are
> simple, I think it's worth taking them.
> 
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
