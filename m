Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796710531;
	b=gyFDjeY2H34x+eyLl6bpT+wGWA9GIn5lTNI1B6VwuhAx68rVmxiOUBpC7qLBygMXAaox
	 Y5fG3yn5+hHtXunOj09Wd/pG9DdXDDf1P+nsHbh32RHPsFwj3n/cC6sigcgxUk7qGcFNB
	 5XBAkQb8oqtvVJt9BZJrWudRRm0V8A8hAfUl2TNjsYk/qJMi3QItVcLVUByIOXzDwcKHV
	 XalZPohOIXBlB8DPI46seObqYQeGTbiBjcqN20eb6+zNkBfYz9Orw8zLZ7HhsNzYw/4eV
	 ZI5z8viaHo/h4wvHvAyhLKFA2Gg0xwkuWm90s5clwI2tLGfkbvM5tQzQoKk9a30DdUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710531;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=v8QHsxh3Pas8Ast5qa8LAJGVQoZkM2p7UVk3HoCBxDw=;
	b=K+dgzcIb+TEdj3HSdQ/IqgD6sfA39V1p38uYeigIV7rS5omFL8tjKVkoKsl8lzMW1VRO
	 jaPB59I5UBcAczpqzLv4Bw7j1MokcSMUkD4roOslHxUaCl0NH3llTYxK9MXDPyLKn0qYs
	 Ko5ljAv5Zmxxz6s9/c9BwLluJrVYQ0l2YdHDzlTuESXxfraHE88Rd+ZricwdYEcISAX4S
	 4YjNHyWdBKH08pSoAaiB738Ke94KGOV+bJhcpT053/0v+JMM/1ybuJJcEJU0BTfh52OX5
	 9oiowuw9P2dOdrrXJiDHP8PWp7qdctpapBvd/BiHlEeyKPy0fcLgeUdO8gblyrMDEtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=illinois.edu;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.231.201
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8602D606A33F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 06:15:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8602D606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=illinois.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-56d3169ad31so63242b6e.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 22:15:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796710530; x=1797315330;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v8QHsxh3Pas8Ast5qa8LAJGVQoZkM2p7UVk3HoCBxDw=;
        b=1qi+VoyyfS5Lh9H1Cj4VkwtgN2RJCTTupyTlcbU8hX22zTqlFXxYxmwgTp6Mlz1m2X
         2mISQG2lkioVWlkRlv2Rf+nbwBBItYucPXR8fISpj3OYtMcTW3G02eGiTchSvefP6ht/
         KfEfuNK5q4kVctNNpmSaQmNj5JxHJdSmItEx4lRtFO1c4jm27JKbG0vv+nv4otv30WDn
         eA4G6oJoWE1kqF07iNYDT8Lhm+kj2rN6ElkD0zKgcckGEpR4FnLh4OWlum9SEqKWiT/w
         5F0nCiEqf/QJ/PWX+wtv51N8CCGO0rfWAaK/XsNinleTXNtv+uSjI/cKS3XAm1yEeUfs
         YhCw==
X-Forwarded-Encrypted: i=1; AL+hErFnYd5256NgQDLGQ2QldV1qfyhEBDoFEHCsZVvMP2O8l18wdk/fOHhu2CDwCq5564kDBy0tP4C2qD3M2cM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+kkFXtBe0SEbdl61N/EQsc61WbM85JhGAJ0FyHoA8j4mVjP223
	8bNUv05Zb4z1Zs5cUn+9QC5DFttAAxnt0hhPyVyQzUeCjrlE/r+cnFvL
X-Gm-Gg: AZFdTZfps8K4wGcc5EfDkuM2aTv5KoL/bpLL61P+07Pr/TbvZHS2I8XcrmZPtcoSmMf
	E/5DRRC3T+TkN6yUrqeSG/fWfXxg1OrUNktdTcGF1Gvm9XZoNj0vhWeiTs/VnXXAJ0ACXWxnrwm
	sOvbE3LSqu7e49NCX49SAao5JmdwlEB17wP/pe+uNFXWoqvSxYsy+20rcAnnaUyezIQp9TmOxBF
	vcGZSkHGja7ja/Zwkco5CsIfqWSfDlUvqnOhbP+BphypZ8QxQ3D0+Yh59yTyd+m7Ok05+XvarHY
	lhPRrtj/sIoPnppzte47/a55yRLPy71GEGs/uWm/Ng2GSe4ZPwCS4dYc5i7bGfavt0pntL3HAOo
	cqStL8eUq/WoxHtsGCF5dqAA6h9X0WfkKxibH9NRtJUkcnVlXpnHt7M3CDiRmC7o95YAJ420vMM
	exKRnrbdrrGvVmX+NjO4AJrFIXEV4TqsynaWy1SKipdvhMt7OMvdT9poD8nTZzwyDPzkn96NjAB
	mx6F9sJ2RVTIdS6XxXk0aozMmHplQXqzz6AHk6NESRdJ/lhp1mcq7IfOx2NMX0RWEIS4M+KL3j/
	ITRoHAb7IfZwWYEkPY/oj3IfqQ==
X-Received: by 2002:a05:6870:961d:b0:4a7:1685:49f0 with SMTP id 586e51a60fabf-4e3d5d34a21mr10736622fac.11.1796710530494;
        Mon, 07 Dec 2026 22:15:30 -0800 (PST)
Received: from ise-boba ([2620:0:e00:550a:eb33:cf13:bb60:3a33])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3c1443901sm9152236fac.14.2026.12.07.22.15.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:15:30 -0800 (PST)
From: Weidong Wang <weidongw@illinois.edu>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zijie Zhao <zijie4@illinois.edu>
Subject: Re: [PATCH] serial: 8250_pci: don't re-enable an enabled device on resume
Date: Tue,  8 Dec 2026 00:15:29 -0600
Message-ID: <20261208061529.1263976-1-weidongw@illinois.edu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261112-c3-n108-v1-1-d48f8da5894e@illinois.edu>
References: <20261112-c3-n108-v1-1-d48f8da5894e@illinois.edu>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Greg, Jiri,

Gentle ping on this patch. It still applies to tty-next.

Thanks,
Weidong
