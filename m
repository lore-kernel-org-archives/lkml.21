Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797779766;
	b=0om+Qi06w7c5Mq0WF5ChSD/QFnHXJbrvpyMbyR3AtMF1Mx1fnvG/PhKLcFkFHMAASGMK
	 F3rckqpk1IFBAnqEMLuCBUo5yqUtqkCLOk8cBL/0eDxRhrQQI9orAW/cshDsXge8vOXW2
	 f5ul9j3XVI1CClYJPiztfH/39iQcct1CXK0TFNAU+pMqyed2JytEO3r5lJN0S2soZUOla
	 ftv4XuhfSN5JqMaKu8x0+qxlP0Rlr/YLCpTb9gwJNrllTVxkoH715JXvt4KD8OOGylLRE
	 sCqD6TololGWinkxdxAo0qEWS3yTEQLgKmAL+sET0jhT3NL3HuKAuNyCGX5M66zlQPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=ak5Q+WZcT0t0YnIvkd6RB9VZOb6ZPl37hrcWhP1jZJ0=;
	b=r7VpUY3g52+sOxys4NjTTiF2aWULVrx2AVEI+86hav39vOWtpwKqQZUpGvRRPXWHRDYQ
	 HeW5/ZqhfCVQSi6Qjylm5ykXfI+tcpjrLAi656gbT+YLECa63VQ69BX/WIXoaQ5KPoMZ1
	 ISbtBalfRzwapdtaXfuvR8+/a9kG+Qx6e9LOl++G2SxS8Q9vxOBxuqlEFc/1Svx97ouPr
	 qNHbPtdNEg55YQtMqn+I/eYJxjcSg47eY1zB5PIPEyhrP+mee0GXgxG50mdaDBdsEV7He
	 yfnBRgsPExggf8bv5uV00K+E+u5kBZ+NdvtfjtDxmlPeQCfXvNK2etfWszh8qofJbXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=HPd0piO9;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0EB7606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 15:16:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0EB7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=HPd0piO9
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso1203885e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 07:16:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797779764; x=1798384564; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ak5Q+WZcT0t0YnIvkd6RB9VZOb6ZPl37hrcWhP1jZJ0=;
        b=HPd0piO9O19f/kBrfHYub0mlHrdunOeNa66Lr4Jb+LprFngc/rAhxlnNBNZEh+hevw
         gRq6xmSCdCp/welsLYtCEirJZq/RC37WYXdJUXRFdiKNB7+E4/6mfJwaeU6teWcjT5AA
         7WF/bbtxPFUX33ePcfE6WZfnTTzqgOjQhv3IU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797779764; x=1798384564;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ak5Q+WZcT0t0YnIvkd6RB9VZOb6ZPl37hrcWhP1jZJ0=;
        b=IhSOwiPiAVTruU016/5+HlS1YlguJCupORfuSfCjefMAle2sDEIks3BRyBBq1Sm74O
         IXO/pBiMVE8jWjPIPTWUX7XOpJeNlKMSZA/6811HurXl1rgLQ+e+/lYUfqOdJeAj2cZR
         tJJFQYeR7ur73dtwnZDe0TS0Yb53qkWwO1xyjinXP98ywpXYu/zzpUQg6E2uAVVRHMf6
         m9M8wpLJvmMQuopQyKnnh9cTNJbTMiaRO/cdrHYyF+fl9LIvaRW+9BJwzk2YidSPMm+B
         0npHrF/yY0JFtnJPag5PfjwrejJL/vV/h2Y+/m1WqagRcOYOiw8rVOnrWYsN77jXi7tq
         SO7w==
X-Forwarded-Encrypted: i=1; AL+hErF8JGI1jUOWfIsS91ctASTYIUyGUpoCKwUfuj6xXqA16Fnjp2pdmDhclxtXTv2AjNt0yNAqrbb248Xl7vo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwLVzr5cDSUU+akKRMrvTrW378MsBWs+6J91VP1MqZEjuDt8EJ
	iSUptia3Ya284bFWRNrDrXC6o33M3vt/tACRuISDV2+7YqWdFo/qhKY754TbBkQoMoM=
X-Gm-Gg: AZFdTZfIfGckrxCf3ZS6HAXHYnADtUFF8ipd9X+BeNA04k9Ylq9Td+tMpf0xYeuPW6g
	VSnze5Is7QH3hkYkm4yyueLYIEHn8H5xZxAnEqvrbolLk/+qcldY1skGEOK3d+borbIOiE8pThl
	U8LJe0uB0B789P7rg5n1hDJMK1iPD38V1SrFk8rvjNb7HQQbB2maUpzlvJ0xsKtUkRLSQQkRkrs
	pIxf4Q3i45NwX/5MsqFDqNCaoBDZo7Va0UGV2XT460nWKL2YJUq15P54/UT7w5r/pTEpjf6t7zb
	dfhsOh845TuJz2la4hZvUDnP95ZOVNwi5mbxfQAeEo8eaFCnqUSpHVXP57+rFn/ooXacQEy33oy
	9cEThrBZdDr8TOlfK0ODFSTkowo2C0F+hGLy9MhtDABv0yPc+ZBxEwNNEj7yUNprOvySqWD7Hlf
	5AXBIchFN16RYdkxYstEjeSh51y8MZx5BhQWSQroGj6zGKNyjRXS4AL1kdRypXI4O43DRvcIxs1
	HCFGR1aPrhUeiC8jzgG/SJUI3qM8+koYZzjCV+NxdZfOJm+JKsg++PaoltcVp8NRw83rgCHsX4N
	Z7nvW38FgfrJHuPXo53PRFTSdlCGc6rDw//OiINl1WU6OwuFumlqukd/mD/jb57+8p/+sDd/PzS
	C3/e0rj/v7tmK8D+48Fy//okZOb3gcpk8XbL+iIrePV7AqAFQqEJSEtHw0Dlf2ISPL6wcFm+81p
	2N1NVcTMqCpSLgBaIwK4V2CAzmm+5S/HE6Ju3e4Gy/rrTQ1cbzy+/9RW6LboOrkLo+a4BI5yBhL
	6WL2bqxD9xbvqiaYT36HAQVLIQICRo9eFE52vE6QO8=
X-Received: by 2002:a05:600c:64c8:b0:4bd:c099:7cba with SMTP id 5b1f17b1804b1-4bdc0997d87mr21801845e9.31.1797779764314;
        Sun, 20 Dec 2026 07:16:04 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm148734245e9.12.2026.12.20.07.16.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:16:03 -0800 (PST)
Date: Sun, 20 Dec 2026 07:16:02 -0800
From: Chris Down <chris@chrisdown.name>
To: Mukesh Pilaniya <mpilaniy@redhat.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH v4 0/3] arm64: kexec_file: load EFI zboot images directly
Message-ID: <ayfxMnMTdmnxzQ2q@chrisdown.name>
References: <20261218-zboot-loader-v4-0-40c431cd185c@redhat.com>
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
In-Reply-To: <20261218-zboot-loader-v4-0-40c431cd185c@redhat.com>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Mukesh,

Thanks for asking before carrying my tags over. I've looked through v4 and
retested it and all looks good.

For the series:

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Chris
