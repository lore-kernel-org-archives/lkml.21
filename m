Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975792;
	b=nGqfrVR+IbVcwNN11Y08CWI9ZVYV30XgiZjonKNaD9LcBEzXiUCFACP1Nqbr4OJrCSMO
	 iqyvlWZbrewNk9+L8mJC1d/wb0Nmnz8BSrN3Zkjk7h6AE8nsYwRAwzjB/0KTS/UDijngK
	 jt0lolXJp9J66XAH1ayFCcPjIbtcJgADthpjcIUktbXEFs71jUmOk6RPHl9faI9YpBOjx
	 S1rQw7KOlSHRU3HxdOR9q3txKboo2O7e14enXNK0Q2leFXE21ohKT1P6S6W2mn7uWqRjn
	 0TTUZMgvmrWFOfM2cBDbxU1rplQLx/i1KGZ4/OBDh6s0Mp/8pLHdogNSbIoOO09zWtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=nq9dnc16w35K9v+WYqXKVlcy7Q5uxdOpigc+b45d9UI=;
	b=mznzP2vAeuO+CGKX3FaO1g7BmdlrFxYC6UJRqUQWhusRB2ZRC+UB/raEMQkVdjPrfor1
	 Kp891bhD95qXsLYZHMul7aKPAJtsicQ7ETcyMl0aBMf/3vZwhlK+ueF2X3ZeAG62nFiFU
	 iv6CIzzEDhhvIBw1A5GSo0QCaiTuOJEYKMjB0Eo8RsvxfGiXpBggXBoeksiW7E6vjE3h3
	 BdDEK0xdKM70R8Y/I+9QDpVdVo07p0+xEJUWbVlawTl3Nbc81UuIhHsDhl5tMZA2uu2uv
	 te0FmUnsfEuZUY9l8/XlQ6jxaZIfmtVe1TcsmsztOt/oshUR6n/byUTAQ1NMst4CGxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k3JASUrQ;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F385606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:56:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F385606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k3JASUrQ
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc1ec9e134so3507485e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:56:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796975790; x=1797580590; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nq9dnc16w35K9v+WYqXKVlcy7Q5uxdOpigc+b45d9UI=;
        b=k3JASUrQiyGoZMlz8U57WtSlm4c9L04Tw5ABCX7MXcHyIOK9Fh8BwcJ6rPdMA3aA1G
         bLNn7SRzj3Em8mykYh8RH8uRJaGz6ftGBE6YNv5DJmUu92E0l8u2ssP9g9y18FwTpSp+
         WpahkAXa+EEt/1d9xx7owVddxKsXlxNh7fy7xJGYKAZQLXwmrxMWfQo5SDKTP8UY+ERp
         fZM4kWqCh/DLvcQbC36wLZesjTfcR5UR8lP5V96EaaA7EBV3QkJUpcEEkB2Hhchs1DBE
         lgUXOwwnAMr2cg0cAuncGpOHUoqqU+kZQYqd0E2R9o5PVvOFOAnjZ6/1VgA8RP6dC90A
         cg+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975790; x=1797580590;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nq9dnc16w35K9v+WYqXKVlcy7Q5uxdOpigc+b45d9UI=;
        b=RUVbra91DFGQRPL3s4IDIWrj+vVwJkHl6RHZWbTe1RhjbB/Trg8v5MV3zbmHOnDYQn
         wVcFxjplfdNM+Gv+zcFHLqEUNh5hxgQ1e9QHw1v2IX//CfRSWYkA/cT3tqgoquw0th6u
         QrMv/QFR3zsfdHtKdhXu1Gw68mvDBbj5SW2JALurw/4X4d0q9J1A89AXDwFuqs6omSWe
         SQoFKZ0AJzEXmEL3FQuACQaicokcFGvXP+fZeeTEfOUEa0EjviZCtWkc3TNDVnyApHkk
         Y98M0nR62Nxpoz21SSvBM/W85j5A1zPZEM2ECcaglzzSka8NDP/DsKvo3JzP5RIBFJWT
         zFPw==
X-Forwarded-Encrypted: i=1; AL+hErHZgl7dtLqtwjhLWkoU0DsDGG036WsSZJITKQ+Sj9qmJfs18iA2itusbhoTUGsxUzrzIYNeDNPDouIuVQ4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9voRwVI03tD5z3smMwyUJK53GW0dw9guWSK3lx0kqJA+EmQLpx
	lN262JTAzhkP+L9OiT/LncdvYDmD/n2NEnYOyqer2UQIZNBCNJbBaREN
X-Gm-Gg: AZFdTZdUzEMtQG+bjtbOu8BirsDru0iD7cUC6jVyz71K8ZKK+6Yw3rf7ErJoLprCkpG
	DyMxvLFo5Qa8c3vANqM0PVXwKVb9djZ2zhcCk5LJm5O25V09a+pNHHkWqeNU3wER4KqV8R1kM2N
	ZdslLKU5kDltB0C+xMha2VYWG8q87F/LwuF1QsAaXwABHssA0zoFTnWa/tBRKq713EP4uECB4Ej
	fAfdxYtuiRVI2oYV47Q/AK8zALLdcJEUFu1JL9+xkSPuDhBDcymcbnw1C4LsWF0LZHUJD8EAVEM
	mpgtccoNAFIAK8JVDjGh6h/6/izVNMco5UQDEgBL47VpAeJJC77OFObbzux6cIRbmyuUYXd0n9x
	jDGUyY7FxjY3WNyWrlEQ+Tcx6qUhTnVJRDuUCCiOz6bepM6obgbiQcfx4cy2HfGEYeMy74eNs54
	oGjQ8E1ycn5+Mna5A6bc40ur3TewXNkyzNSaqZxTFYjKErbtMyvpX+Lm6tfZXtsSGLa0OxSBlAU
	VXQfTvUunhr0dma0qmMm4EluD44bSV7RaLu/g+B168pVXZtgeJFEOgIApc4KcZwJTlSV6KuCsmA
	mlCSDKeiP/ECABJVAQTuVoNGVqxwcN0BPpv1zK57hVYBcK9QlwLjhbA0
X-Received: by 2002:a05:600c:19d4:b0:4bc:25d4:b8d7 with SMTP id 5b1f17b1804b1-4bc27be0f8emr29720895e9.29.1796975790334;
        Thu, 10 Dec 2026 23:56:30 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a460e3bsm29261055e9.0.2026.12.10.23.56.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 23:56:29 -0800 (PST)
Message-ID: <14c11036-e2c8-4fc4-8e80-eae8ef710511@gmail.com>
Date: Fri, 11 Dec 2026 08:56:28 +0100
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
Subject: Re: [PATCH] mm/memory: don't let apply_to_page_range() get any more
 users
To: Chris Down <chris@chrisdown.name>,
 Andrew Morton <akpm@linux-foundation.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Liam R. Howlett (Google)" <liam@infradead.org>,
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport
 <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Tvrtko Ursulin
 <tursulin@ursulin.net>, intel-gfx@lists.freedesktop.org,
 Juergen Gross <jgross@suse.com>, Stefano Stabellini
 <sstabellini@kernel.org>, xen-devel@lists.xenproject.org,
 Peter Zijlstra <peterz@infradead.org>, Christoph Hellwig <hch@lst.de>,
 kernel-team@meta.com
References: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/11/26 5:38 AM, Chris Down wrote:
> apply_to_page_range() lets a driver write user PTEs directly without any
> of the checks which vmf_insert_pfn() and friends do. Drivers should
> absolutely not be (ab)using it.
> 
> Unexporting it needs longer term discussion about what to do with i915,
> gntdev, and privcmd, but for now let's make sure the tumour cannot grow
> any further in the interim.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
