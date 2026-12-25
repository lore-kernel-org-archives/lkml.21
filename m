Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798225700;
	b=oVFZ62e6GVN89PcLECxTTBb6yxnrxMJi4/TNom1387bamakNNwM+sZCSZAK7/8WXaSNg
	 zt9nvT+WMWTiwrHsh1HPhHrTs5sAiyEk/MAhOJmV8gZ2bxVZHJwKrwDMOBqIJWlLjUorX
	 5WeXRc1V2c8DLIEMzUhZVuCzz4CiHUKMPe6U7HPfYtzT2AAc5sgzv6t+c1YsUQEyX+8B9
	 xMqRJDWEK+GiwRg+sRZyjBvIrYR3Hmqk9zZfeogJRcnO+CVJBT1hkPwth9bnBeqXDhDgq
	 qD5SJtNM/P3FtLxAbCQm7MTxeHQnSzM6eWBmM5ChwjWvzMlsSALxrRkoLn5nxfIv+lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798225700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=OifBIpSnI18b6xHCVc92+CZeDK7sQbsxS6mVQWjVxxk=;
	b=Ae9EtMjIoyj1fUHnPAR8zgPUhylRcZol4AqE1nQ0FXQNCKVRXgqYjBrTecgFkGACMnki
	 a3KSOGgfNXP1jIuC/6PPzR7dGjWbXYDwwB/mj0l0WOF/y8qfPlhP3N7hgsJzKKUXx40Z2
	 hWg/X/YvDDaTOS3W7hvw0/Io/gkC0hJvgBhxLhpsINnbnDu+4ch0oyytpqhMeA1JqHGfk
	 GAf+4iVLOQ4q/Vcq2tEtj934NL4UVbKpO84X7P387vJeZto++LH2yjkjZ4PBovXJOjaCR
	 +Taowp1REe84AsVKLdjGB88CKTVvD2D/rNl3vOv4bU7VUq9KOk6IXnZHaCuKeTRNFJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=tUf+ELTJ;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83746606A324
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 19:08:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83746606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=tUf+ELTJ
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-49d05d51553so26239415e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 11:08:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798225698; x=1798830498; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=OifBIpSnI18b6xHCVc92+CZeDK7sQbsxS6mVQWjVxxk=;
        b=tUf+ELTJDHxCOe4XOGBce2FCe7PN3kRIvY7WRlaVLiJblPSIIiep39yIrTtHOrb0uD
         nld8XP1XpW3+UURkZLEElV7yDcs81tc+YcnnAm8F1BKDZV8kqw7dnELHesgmu8dTImjP
         +InmV50jQpSTm56q+weI3K0IHAndB9Wu2u9jo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798225698; x=1798830498;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OifBIpSnI18b6xHCVc92+CZeDK7sQbsxS6mVQWjVxxk=;
        b=iO7NgoXhNczXMthokPah1mtNC+avkcB0ZnJBq9PF2Dd2YuP5vndX1vouu75T4ahDRu
         GhP76Rh7B9BMCVO0SCbJcJfrYZtCV6VmhuTbWffbU3yK4YMh+r6NjXwT6mN2qDu7xIcc
         rGIFkBEj6gtNypBbyI9PY2eIBR4943AbKpWR8G5DyIeQMCvdibM3R/p/g4zPv4K70H2g
         vu7G+XbhCCuiebzIklSW6qVQkycqdLUoSz9y/LrLoTWOWu97QP31LGAA5BpO9psfRlcF
         UdS/4iK01eIM8aNqSrVMbYFIdMVyIevIjA5ihXcRvJq5O2nuAVPpxCpmculZmyo/zrs0
         Yi0w==
X-Forwarded-Encrypted: i=1; AL+hErH5EV+9p4Gp4nZpufAwhzh3XHMnBEggVIoevDlEq2dh1wohFHFAvtwzNdt7hprk+EhSDPygt0cxVWOVR/s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHmEcNG+H8+RU+Os3pejTh8tTyBF+LzmwgZYl86mPWF9ujwX6/
	HZ1P6oTTIWO9pFt0Hc8YTKgLxMiW+RmKne+OvbQDxK81dB2nQUNNuoLZQ/wZxG/ToVs=
X-Gm-Gg: AZFdTZet5IgrL24G7KWllqlaoU5UBxHhYuigwfcTMBaF/FhzxUoQOBdIp3WzmC9XHZx
	J6NpOsSMg1Xdt9FWvHG761O6sMi5rA7kVBBmx4jl2DC6tR74J0MX9PCwi02zJvIxAUNch0xVdxB
	m1xoZ3NQ38fSnl87ayRLwvYnW7K0XXQdspXYZfVu0kHGSoTFoqf17GqEPViZc7m4h8CeZ/eGMuo
	k78bq023l+cA0qlX9Ireb57Dj9VJbmyVDWFRMlQTjszLZszCzMThpOithqr/N+UVZKYs1Ih535o
	naj1G22tUky3//b8NR+aXWMBAM61BOos0VRrpYkozqAcaZ5y9HMsgfoXqv6kyjN0g2Yl5UklN4a
	7o2O68+uGKbu2C9qmwlzixcWeTlU7PZs1akFA28rNo2i6mazqH0kg0XaBGP3+sX5u5/JSHKJ/N6
	C6dRA/ye+ZAoluLKRAgpzv/gmyRXid5IFUKOZ1iKQczP1BWh9SmWqGTDMtxWz2MAsmNqeG2SRCe
	UgqRfLAgTj2fku9PggXB22cSXuPHsEOtuODkJKbccdinFbrOYVf2ZGY6VE4XhEymoFvjj2t92aZ
	0KXDu4L1Yen/hdSHQ9VsvXsZG0VMFn+lZ4mTE4PabsfMjQExNimhEc1jsd8P3A66dN6SZcaRzKu
	ogzfCMKwfmCIl4WOoNC2cel2Ira5eV+ias2XII9ay38SS74LHDMDyqJwR5mqOAcwmKrgwbgawc/
	pLy+u2YOGG94YQy3jyNUc++c64rhm21Gs0kPGbnSgkI2W0OVOfcyOI2fe3k93H67kyz9sjXt9rW
	1MOd0G+
X-Received: by 2002:a05:600c:3e0b:b0:4bd:ca55:7194 with SMTP id 5b1f17b1804b1-4bdcf8e81ecmr209899195e9.33.1798225698619;
        Fri, 25 Dec 2026 11:08:18 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a372csm19653121f8f.16.2026.12.25.11.08.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:08:17 -0800 (PST)
Date: Fri, 25 Dec 2026 19:08:15 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: akpm@linux-foundation.org, arnd@arndb.de, bp@alien8.de,
	dave.hansen@linux.intel.com, david@kernel.org, mingo@redhat.com,
	pratyush@kernel.org, rppt@kernel.org, tglx@kernel.org,
	x86@kernel.org, baoquan.he@linux.dev, catalin.marinas@arm.com,
	graf@amazon.com, hpa@zytor.com, liam@infradead.org,
	linux-arch@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org, liveupdate@lists.linux.dev, mhocko@suse.com,
	msalter@redhat.com, nivedita@alum.mit.edu, vbabka@kernel.org
Subject: Re: [PATCH v1 3/7] x86/boot: skip huge page arguments without a value
Message-ID: <ay6_H5DMDhe04pJ5@chrisdown.name>
References: <20261224202839.438231-1-tatashin@kernel.org>
 <20261224202839.438231-4-tatashin@kernel.org>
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
In-Reply-To: <20261224202839.438231-4-tatashin@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Pasha,

Pasha Tatashin writes:
>-		} else if (IS_ENABLED(CONFIG_X86_64) && strstr(param, "hugepages")) {
>+		} else if (IS_ENABLED(CONFIG_X86_64) && val && strstr(param, "hugepages")) {
> 			parse_gb_huge_pages(param, val);
> 		} else if (!strcmp(param, "mem")) {
> 			char *p = val;

"mem" has the same problem just below since we then call strcmp(p,
"nopentium") with p as NULL.

Please could you skip that one too?

With that fixed:

Reviewed-by: Chris Down <chris@chrisdown.name>

Chris
