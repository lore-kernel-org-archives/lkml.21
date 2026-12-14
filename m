Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275219;
	b=M86aUmoOmqteokdHsP04AUasCsEx0KpdJOYkCY50dDLexcgfq48JaHK04HCKlswsiE5Y
	 mixy4uXk+SCGV6PegFFeWMqx4HgSqxrYjowsOEnqRT40yDkCzQQFkGEkIzF3EAqdiglpB
	 XKxEP1cNWU+EQsuJkebP5WAnWKOrq0O0u6VPoq5aOJ74AAAJu3DmPLOD1AmIyfeZGLEVo
	 CzwBO5lEDVCrptOmBTQ2GfgdA4yV3UU67VDXhldfIAV/UCRgfoD9Ml/mgvO8XqYFlZ9/T
	 ZxctvJ2i0H5nvGefJUSP+cIrvw14bnlN/bBIAFXYMb6wIHqREXJ8lvSGAjhete4e/Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gqjHEQo+Xk200wQsy5aLXFS1nGQhpXfzNi2Lt83tCJQ=;
	b=2Fyk4Vdf3OVo3K4WifT1SnLhz44as2hAVnysPAPPkDbcA3we9DMFyNoEteTSEyqexygy
	 y1xmGSVT001xBAnagEeDYEGU4/BFzFskZSiAvrpITSskQ1lLMonKrsqh63rXAVJS7Z05m
	 tszVcu3EJTCqP5SatuUH5bVhiT9J+1NCASDbKKQoVN5T5RghBgM4u31ZJclqO4JtCvg9/
	 /whsr2pzrsS0zKlzf7KaQYPCpZVAR1hxWovYIqSZQqhcpEAFRgcUMB7IzW71/2j+I7AMg
	 6/xctVK/hfRUa08wJtVgU8YMyVxGmI7Kn8CsLROup848YxiMp4O8iS4cZIe0K0vEVnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zpDKq9Sd;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B2A1606A324
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:06:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B2A1606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zpDKq9Sd
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so1700411a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:06:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275219; x=1797880019; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gqjHEQo+Xk200wQsy5aLXFS1nGQhpXfzNi2Lt83tCJQ=;
        b=zpDKq9SdBWGXgThmqJ3MgwKwvOU2C4zrYdwsTaBl4Cxhh3dj7PQYxG4zho95Bnxv1L
         D7KQ6ylwm2U8yF0a2M+X3m6pf7q2jyKNavUM6FV7cTzExcZ9yAiC3c6psD1Yvk22wQUA
         stCmD4YV+a/hj28NtF+6HOkszgBb4LWa+Yn9kN2w1yU1R1nSC6OERgCctTWVOz7kTvRl
         9LqlUwzwR7DYTwsozm8GS5DXaKo8l4t3RXvWaYxbi1Fjs1fWY/0VAY8/Eb9+xG9itVMG
         wRlpFAMF+LNOocOe1qGEbLbGV4zFE35VJBj9ieAxSwy5GWC2r6AonJ7Q9amVCtg6ccT0
         Wx1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275219; x=1797880019;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gqjHEQo+Xk200wQsy5aLXFS1nGQhpXfzNi2Lt83tCJQ=;
        b=ZR4IrlEGcRZvS+q/BwEMDtkbWwbNNoyKTtuwvyDit7QhipNMerS4Io7maE/rjJ4kul
         ZAxE8UzK5wdlYOpFEOJAfBmVts7g506rvyngaKAjrL3GtP+dMn86Wb/SNJNEEnPI0MfD
         RTjaSx+0TUfff92h8bEgNsnikrXeOokJUdqzy7nkOF/nl8xFF7PSWboAShZAZUrRLk9i
         S+bcsQmAiheUDHPiIycqNJFqg0pTpl94/IisUBp6T9dnTaPJM5wLGqrIfiAkGfu8trw0
         +mSAutJ1MIP8VhAwk29v3Zn1KmIg9fdcueYMqs+wPShL2kicLCbtltcinTyZ+b61OWgk
         pvwA==
X-Forwarded-Encrypted: i=1; AL+hErG0N38OCFiP2/y4+LVSpz6AnH3qJblJ1UGD7/GhNLoMomBP3KfGBIbcftAW6m1pffrmRQCL4uJVUsE2I6A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBtUhkO/qvtTkB37XbyyXVTWm3Yrfk3CTi5UDK5Pg47A9ZAneZ
	XByNNVSyP0n9zl82vOrlY1wLZKLdQ3NpPdKiG26SA36AC5djX4zdSUvS
X-Gm-Gg: AZFdTZfJVb7SSyKU/rzVesrnD/UYDOwAP92TdTNfg3O2vbbIiZOIn9lWb4l9/dME/71
	Hn8LzQVJ512kbYeuPmDhJX51CMZJ3six9O1QVwcghtoAeakH6hQFojPr9pBx+FxO7r+4mg1/Fex
	qcezOaHSECDwi6ncOKAc/mlL19YrgGFQU7NjrGguDhqQzIouclOaaZL+I/aHhVnjMESKiAdLZA5
	vG9AhK4dmlBXmKSaweUhwemh51//Y71Inf6wY3MrZ7i/4CSQ2FqBS5sNihf8+8wX6OFfC3rfsN2
	iuN8bzSqVRoI8XmQUXUdRqvzDtPy9OeyoOE8fEJ7ohnqCClQuXlK4KmawlW1zskTWMLJVzKVVwV
	1Iq6Z7OqjcKpcylMXQr3pG+Nscrp4cP4HC09Gy1n6RtHNgWgAAKsx+fnPa0BGS9czfoqxmGvWRb
	wvPGXzMrnWb/jSQG753LUvZ8P4tNMILBCraLDvNQgqfV8cm1OKCg2cQGUtQNhjTlpB1UOC3MJQ6
	lypImJoV51bg8qE91gRsl3nWncIjbQtK0wsfph6G+IKf4XMChTQM+hh50EqyL46BFOmVYH474VZ
	m0yiUZyVNeJ/CiQwCDZ8spTAYkb+PdVQEQlk5sWQ27TdcJ2cD29j/orF89Xzm11141xlVOxq6Zw
	cvLAiybbqrwZqmVF251cUil1/LbzYfg==
X-Received: by 2002:a17:90b:268f:b0:3b4:22d:e066 with SMTP id 98e67ed59e1d1-3b8e03f7823mr6296167a91.5.1797275217784;
        Mon, 14 Dec 2026 11:06:57 -0800 (PST)
Received: from Inspiron-14-5420.. ([2402:e280:21c6:671:86e6:5008:374c:ddd9])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8eed2ba55basm746871b3a.22.2026.12.14.11.06.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:06:57 -0800 (PST)
From: "Hemendra M. Naik" <hemendranaik@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: ast@fiberby.net,
	davem@davemloft.net,
	donald.hunter@gmail.com,
	edumazet@kernel.org,
	hemendranaik@gmail.com,
	horms@kernel.org,
	j.koeppeler@tu-berlin.de,
	jhs@mojatatu.com,
	jiri@resnulli.us,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	liuhangbin@kylinos.cn,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org,
	tahiliani@nitk.edu.in,
	toke@redhat.com,
	vishy0777@gmail.com
Subject: Re: [PATCH net-next v11 1/4] net/sched: sch_fq_pie: add per-flow statistics via class ops
Date: Tue, 15 Dec 2026 00:36:48 +0530
Message-Id: <20261214190648.9946-1-hemendranaik@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <179649826042.3148.1503525650306575001@kernel.org>
References: <179649826042.3148.1503525650306575001@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

Please find our reply to the review comment below.

> Would clamping with min_t(u64, READ_ONCE(flow->vars.prob), MAX_PROB)
> before the shift be enough here? Or should pie_calculate_probability()
> cap prob at MAX_PROB itself? That would also cover pie_dump_stats() in
> sch_pie.c, which appears to use the same shift.

Confirmed - pie_dump_stats() does this exact unclamped shift today, so
fixing only fq_pie's new path would diverge from pie's established,
shipped behavior for the same computation. We'd rather propose the
clamp against sch_pie.c directly and mirror it into fq_pie once that
lands, rather than fork the two apart in this series.

The rest of the comments will be addressed in v12.

Thanks,
Hemendra
