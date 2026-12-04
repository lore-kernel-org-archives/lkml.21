Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350694;
	b=wfMVUxDpcG0csTR+Vp1AOVq5LJilIf5fGvje6mp0BHswkCh90Af/poac06JhnTQHU27y
	 pKWZc1PLJgrAutYWwNcSCUvCxgKTqVOrwZec7TdJsMVhMu9YulI7kaSTyLbh2YMy/oLls
	 FUPOgeSqCa1DvEpthZAIGJLF9jM1w5u7YjfmTe5DYSiRBNkKww49WT8rgEnjKsiNdh7ya
	 fy3uhFlC1BAa7X+5vyW0drigqGmokAYK/vKJin+NyuZ07/A61cGBNZfaCnLvfVtocnyf3
	 akyXe/aK3wjoHCICME2StKcYkDLMqM7L29ubgtguD/4O/ueWqC5P8bknzKGdae8f49A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=9dg/DgqgGFu+Yc2CuhRCEIshNQR2Eon+OOAcafhUH+U=;
	b=aFnQPnsbFXk+v1aarzCe0QmadppdZmnyoBFHwr8QpSteMjOSPfJQrVPwM8GtTQjyFUBU
	 +tGTORsxtNboOkfaa7uOHQRD7sbbzCovVJiXx+uuakTFpoF/0gd9KX2cdMHExGndgNr4a
	 eApvv1bzbi9zCPxlAfO7Eh1Z78yu6tVYIeiSj7qBcj7t9XaAFVN6YoupgOTpyL2rBn5MC
	 UAsDsOqy/G12hadiImjBwJl5WIu4WRhLqjaVU8iiWXzhgftlG3MwZBpXzO2X5lfaE4Aei
	 +uBUX5XHrvugEjbFJCf5Efddb8c/NQZX4LEim2yjy/AseEWz5O5xxy1mari1IHpJ/4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="dE/i6S1q";
	arc=none smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4259E606A33C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 02:18:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4259E606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=dE/i6S1q
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67c6a0abc2eso527581d50.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 18:18:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796350693; x=1796955493; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9dg/DgqgGFu+Yc2CuhRCEIshNQR2Eon+OOAcafhUH+U=;
        b=dE/i6S1qgO+n4+iRjKk41hMBmuwnO5vJRgEgSxbx1WyhLNk48KnLLuOCcqaFMInepD
         ax+ClzLsrK7obVC8irrXzCQ+A4/TDf/DVbjVsy/hickA6kxDBBM7w8MEK4htc2hW/YdR
         SLDuxlFmLb/8oUjGx/GoBCC3kANhsa5huTGEo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796350693; x=1796955493;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9dg/DgqgGFu+Yc2CuhRCEIshNQR2Eon+OOAcafhUH+U=;
        b=FrG6Myqhk1LbfJSVm5rCOSQJQxm9KEd0TZ39UEZoei7Dz8wy5h4evpU8nXpzRESlDX
         LELirZ+GptecdHh81NsvpayeAOOXY58Xl70wMG6GmmkyCE20eHcuJlQAnH4cUvVvOMQL
         l80fnir5p9sX20y+PhxDbDds2IS5feMoBzjHakRip9dbhU3rFh3gBfcBaOisMkWQMlUM
         oJBlEkt9NvB8J09C0UrUirKA36QkbxKbJ17ZZJQhV8rPB9e0nRIj2iFMt1TJ3N01xO1Q
         C0s2f3+ZrHTDQuCfzlxlTmxtuTgP3CwMBdcKE2jHv83RKtPZP73sEvZo+TZC7GDWHyJH
         UwEQ==
X-Forwarded-Encrypted: i=1; AL+hErFl6YiSRa5ZZv1Z9dRwT6sUAWuRPSeEDa5NlRgrWEj3wkOH1oNSgrUIBuoJZ3Um/L65+EX+7XYEe1kX+G8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+YAB7/IACKBWJIYmWXVv7/qXFcpyAceqYBMmO8soUhmnLwKd1Z
	Q2YjJtR7u4E6+RqrlD6tHqQK/tIrqNbqfWg9XKkvzQlaPJ06k6/pnIfr6GhzX+3DOs0=
X-Gm-Gg: AZFdTZdJJfgtkx+hPVFc6Fy7h9UN0Z5xbDEJG5x7fNDYxzSxZ4rWsJ8Jp5l6KBQpyTN
	Fl5AH8FuCH0V3PtwmOR8sc0jbAcjAXADwU5PZl+lJXCJit2mHhtH1549rL1hPeUcM0dfay9CpjY
	6s/Xz+0ZzXBAeoddTPXoyD6orfkFBSndiUrZ+IF0FuwdSFfd+1u8nK4/HZkkolGcSEoyHY4gBAs
	WUnXoNyfVhGbt99exH0tnplQfXFcGz7/qWSnAX9f0ANVZvrT9yUWvKVyeMfhFpYkBfrPZMPg4Od
	1jsFJZRRjkZefgcNQfPwI0YqiEf06oOmTmIjYgtxzEe2JvjxAPM265Iho+0Wh62PxVc3T95yDWq
	6SyMUa+vtZJQSmg1gPtZKdT68SX5xXJ/3EZG/Zd7Xwe8wgQ3+cppP0WyIISlcspgjS/C7dk1BRD
	zvjUbOETkM8P3I/dZa1DRRDwRDX+frqQOpT9hmRiuMsEONRkXnKvC/7OkWQSZrEjRaxFJzqZQzI
	qz0hnNrUYs5kZg36SQGirSb/poBtb4Uyj63W7++I55bz/PqNdBRyj1iRyXdceE6RV/HLCIMHNdR
	VtZ+H2XT0WqN3AVwG06IYFpmBZm8YaPDER50FWyEuUCeq0afDgt35vlC3eeqvXYkqwmOZ4tcKRV
	ck4KUfsGLZ3bJmqEedXl1rghfDi8pBdQIDS49RbH3LER7yTFaQqzo9uXm5EnSo3O/CzksR3+yLC
	hmW7EQeiqS0OtFAIHlEG9/hMgQVfpIgvdEVcgcXIpiey6BwE1LfDwmjWb74zdxg0XXI1tIeKw35
	dGMHpXv1PnpGHrMJkA5rmAH6QdICK0Bp1vLT7Dag/uU
X-Received: by 2002:a05:690e:bcf:b0:67c:70cf:c90e with SMTP id 956f58d0204a3-67f6ec8d9a6mr272143d50.39.1796350693224;
        Thu, 03 Dec 2026 18:18:13 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0c087d4bsm459656d50.4.2026.12.03.18.18.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:18:12 -0800 (PST)
Date: Thu, 03 Dec 2026 18:18:09 -0800
From: Chris Down <chris@chrisdown.name>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	Chris Mason <mason@kernel.org>, Paul Moore <paul@paul-moore.com>,
	Kees Cook <kees@kernel.org>, Willy Tarreau <w@1wt.eu>, audit@vger.kernel.org
Subject: Re: [PATCH 1/2] mm/util: don't let get_cmdline() stall on file-backed
	arguments
In-Reply-To: <c182f78c-49b7-4526-a3ef-fd56c1b12c0e@kernel.org>
References: <cover.1795891579.git.chris@chrisdown.name>
	<3b7ddf9df487575f1fafa7c35d8653ba0181329e.1795891579.git.chris@chrisdown.name>
	<c182f78c-49b7-4526-a3ef-fd56c1b12c0e@kernel.org>
Message-ID: <axIi4bmIfw6VkxNa@chrisdown.name>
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

Hi David,

David Hildenbrand (Arm) writes:
>Guess which commit description I prefer ;)

Well, now I'm not actually sure! :-)

Either way, please feel free to take either patch for the first commit.

Thanks!

Chris
