Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797103583;
	b=5FewmOobXC0/HSk2gl9UMcUKZLIsQ8I7VrzBKwwEdyC/yFaK9IAWrtf/nTind4lCbblG
	 XMVu2jCPGwROzg+mau+i/gN/o+6nmcV72q1wzTMNjf/a0u0LM60J6z97NXvIyihK8uzxu
	 Hbgp5MGI6fBw8+V+C7FkL2GAvnyz8yYzylbvWOFmYuDVj/kMB8FDx2rEd5rax3sRxAbjU
	 i3dHzdedbHNBCVMtDxUBXTibGvxiDCHmGxaF17U4pWL+4ubfz6vGz1cEUA/VAT+GOHSxT
	 P0pWz11998AQaF6vadmzeMcRXvXMBSYExnz3+0tgJBEsW7PVsPbMuL3Kcdx18RgD7hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797103583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Message-ID:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=SdD4ooTvXoI33pkZExCA+R6JyYr1nsv+fNC+rtvLcJI=;
	b=s2UOO2IcsMfeFBjXZ/nRRyQsi64fuiCOBq84NfUu7fqnTT+FmD+qPl8kWfGfMbWaRZUv
	 /w7+6sOk+u10zWGUXH9Bd/GyIqTszH1oWJRr07zXIrzagpwjP9gRxHtxkWOU4PNR0puy+
	 80KMuVAbCg3B4xzEcSOsL7geZ0oRDTc2LGEIPGS+5heTsJAJ70NSzQ/+ROJGb2ADmKpuM
	 JWmMY+KiDw52uE1hYUg1l/FjWX/YMnQTX6PQznbfzOHLWbfBKYKBZF9QqgeCIj5zfeJa7
	 EaV71chIsV9tKAzNmrAdW9Lz0GRp0pf6VHl5mREp95Y9Ail8vZXW1O0Zq0CFiW76aRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="IJ/iamnp";
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61241606A33A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 19:26:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61241606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IJ/iamnp
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-91c1f548f87so26793876d6.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 11:26:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797103582; x=1797708382; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:subject:cc:to
         :message-id:date:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SdD4ooTvXoI33pkZExCA+R6JyYr1nsv+fNC+rtvLcJI=;
        b=IJ/iamnpnv2Pxzdk09cDIpzo2opLDrEYjlI9OHs/2ZLsAJPb+oc22LBPLipDvOcvI4
         ZNZlXqHbHLBE0gF6EgyhJYq7rbV/TiDM18Gy0ey7NU/O61flbvyFZbeFAhCz1f/TNhbj
         bgRBxGFQM8nsn8gtOoFKoVBMWGHa3yik9gylz7ylCGydVUMespoNUkZW4QgvvVlYOs7N
         xgVh4086cT2L5NiPVgVWUXknbaoKg0+zF2eP87FS2k/pCtJUPNIvKz1NyNQ1HqUSbN/1
         x3QchwG/Fa5/oYqtTMermm2wy8BVrtxBu5Ba0X4BnNRPAkJO3NkDk0b0OKw74PmY4hwl
         lTAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797103582; x=1797708382;
        h=content-type:mime-version:references:in-reply-to:subject:cc:to
         :message-id:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SdD4ooTvXoI33pkZExCA+R6JyYr1nsv+fNC+rtvLcJI=;
        b=hKyuGGpGe5XK7nAx+ls4kLZCFqYmp/X9wLo8G+cW+O/vFpJKKjXniGp9/bp6E/2PSV
         KmX7fm+Y/e+INjRFWETOjNcgCPXxOQLa7JTAHSc7e5Ic6UntPepZcousWpkAbGF7dTqR
         XyVhMoqi/PR38bLwzsSF3n4xLVqvrpp8GvI91cReTOXS3eWNqc8TiYwkLAZIcKrNysiS
         VDwg2dHGACIkD66D0KVrU18hNQ6OBECw/N5/w7EQ69NRF9k/liQIenrxT3Gb8BhT534t
         HlhZObWl9xa/Iu3MzkwbppMSlYZIoawfDHALpA3hnBkXcW8gK4qVCarNVPK19TNpiTAo
         SlhA==
X-Forwarded-Encrypted: i=1; AL+hErGJR7an+8oLMCW9HvaXHQQ891ozkraj9dwbmwc2V6F5+fyUh/0rTP0trPLliVE8uso8UjRoApmoXbNETEw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3h5ZrdBuFP97FBjKrox8oS5WvIpqmag3NPCs+LC6A3U2pzvHH
	NO6r9x9D/nKAw2Ybwm8uAl8VmTeDye1oWgT3ysEcnjWrM5d0GtoIVHQk
X-Gm-Gg: AZFdTZdRfQ2dzmUzWQcvC0jMGfJ5Qin1TH7Rrgad4ZHHrQ05DflCpcrmac2fHV1Ljpq
	pq9EjOLQ5lAfrDm/U/BJZ10BQHzNqCmbfI/RaoaXIBEUi9Fy5GIu90HiCLI5jsGYMx7dwrkZunD
	F4Om1IA1uJm1l6Fu/56jU+365qS8veMhdebXhlEBA8fF7xMJMA89ZI8HDtF9irbXkzoQ6w30hje
	By71mkV8Snm5pLon43pyKGeDxHl5mqKlLCaqxTN/ZCNXONdtp1X88q4cHbu2lXjDwqgngsR/4GC
	2QchCxfeYTdWlDYPkmgCy/7zjyyP/Em7bnp1TH7mdxkmyM7hKWVysPutLd//LevaI67BC9JHyxQ
	DnCkArNIoKfSm7/Ii8RoAxzxeWAtsRzQgTSdFvBmftgfU/WtdZ3DFzoeLvNpfKKFYnGuqYGT7SM
	EqbaThQwkKVl4rFiCgbgV/fG7I3qSDPmUexm5LueUZpc9CCE+QIXWYcPfu9MM7fZD6UeXQxXRAd
	JYb8lj8XkguZ3wvWMiyXMmDjoDd4MatQmqRl09VqCbFIukhmBuxoRatvAYHpqJbuRFLeLVdH93c
	FvZrb7GRaD2dJOeJU3iu6sln2sanjnCUDB/nHtPBPTLXvtYkMAEoKG+WWvkzULcx7rOuWghmyKn
	SiOa3HA==
X-Received: by 2002:a05:6214:4013:b0:91e:ac55:fe72 with SMTP id 6a1803df08f44-923fc164bc9mr31975836d6.36.1797103582206;
        Sat, 12 Dec 2026 11:26:22 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f1198bsm50920126d6.38.2026.12.12.11.26.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 11:26:21 -0800 (PST)
From: ndokutovich@gmail.com
Date: Sat, 12 Dec 2026 22:26:20 +0300
Message-ID: <db0b648f5fdd7fd798ee9fc6338b3cde.ndokutovich@gmail.com>
To: Sarthak Sharma <sarthak.sharma@arm.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@suse.com>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	John Hubbard <jhubbard@nvidia.com>,
	Kalesh Singh <kaleshsingh@google.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Park Tae-sun <ts930@dgu.ac.kr>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RESEND v2 05/12] selftests/mm: mremap_test: skip test when userfaultfd is unavailable
In-Reply-To: <20261102100211.141831-6-sarthak.sharma@arm.com>
References: <20261102100211.141831-1-sarthak.sharma@arm.com>
	<20261102100211.141831-6-sarthak.sharma@arm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8

Hi Sarthak,

I applied the 12-patch series on 4ec72f133408 (mainline, after
v7.4-rc6) and tested mremap_test on a kernel with
CONFIG_USERFAULTFD=n, in a 4 GiB guest:

  mainline:            not ok 26 mremap move multiple invalid vmas
  with the series:     ok 26 # SKIP mremap move multiple invalid vmas - missing uffd

That is the only behavior change I observed.

I see 05/12 already carries David's Acked-by, so the only thing this
adds is the before/after on a kernel without userfaultfd.

Thanks,
Nikolai Dokutovich
