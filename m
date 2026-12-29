Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553610;
	b=o5fhRBaqkguiCnClaoaLZ1l1BdEw9U/aqEVZDXgqLNiSkbZj2pCDnPEer1dqnT3QwqGs
	 6Z2AhccyzEdqwgxA6Xkul4igZQdYaPBv7b4msTmbHbVsvolwQPV69pJkBS3gzDmoq9ndy
	 2FEnhFrn3OBw1ZOs2oglgpmFWMCUCyFbHkw7WkwSLGwjOGLB0S/FbMNQiLsYmCY9GLYQ0
	 KS46J4PtHAzSuQ7dSo8sY9EfuSLRGqVV3akU3bjB//0Uh+2eowuFe6rT0lkYRvxbjoaTY
	 H9xy3lzl8km8OWjmzEYsIuQ1vUvCJHyg1B1Woaz9LBtsd7F6huBsf/ZsJsFZ8VUm9Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7LmCQPyH5CBOeBIZ2TVPoZYwe1jNDxXLOEO1hOMZIBE=;
	b=dQDpJWducZnLuRC+xGxSQjIio+vQmVTnl09f5JrtI2dAH+z4TSdeIE6CwP1+DlL292UV
	 oz5UXOyP8+E1DGViK0sjS+G/QWKLTiAZeAgKnK7EJH0jX5B8IyIcR8oD8L1LIxvcDZF2U
	 omYMBciAtF19c+IB2Er5HmW+5JU4ebyzoadIJpbMwcy4dlo8pjzASfPRYMCjyrQo93ki1
	 rJaO12JvYV+kpk/VPPOQ81hx3ov3+FJtOWWfBWscC8TN7SPJEAtUvqoEbVzLHLMDpPOwv
	 pb3ORFqu81E31TnUx0jLJrZF2MLHOTMSIRye9zVHnfpNh6aYgy1OC1zJfZ68VMlEHNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XahYlJXF;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E82D7606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 14:13:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E82D7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XahYlJXF
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38adbe81e8dso7631559eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:13:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798553609; x=1799158409; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7LmCQPyH5CBOeBIZ2TVPoZYwe1jNDxXLOEO1hOMZIBE=;
        b=XahYlJXFcZbTRBu39PJQNKV9KMOMtDG883Y9YOXYLi+rfg3FdvDnPT3WPYjIFWY2l9
         j5cWr53GttEmLaNJs6NVkx0pdMf8Kji7wFrlXHUxz1y9vzRqV1xeyzexRS048njvByt1
         9CGms5l8eDq79aAQqXNQ809YTIYmv4O0ZdPZqpnvBLhIS6J1W8TKeY/dDzwf49S5NEZY
         AR+096pKOTkeA+hgDOhBUcp/Q+bNpr7XP8tyDdfvJVzq6z7xIpmLvWah36StMqkmSSFk
         x0aM5ZLI/VS21PAJmRkd9DjibiHuLL2p+iGgSdYhwxaCYmDzeFsluI4jEBp5ctG993d8
         3kZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798553609; x=1799158409;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7LmCQPyH5CBOeBIZ2TVPoZYwe1jNDxXLOEO1hOMZIBE=;
        b=LEXIygGJuZoi1pZsq31oz12Zf/NYF7sw7UeYDW3ujUg5bUas/QriurDOMqAyLKKdfP
         Uj7Tx1tf9iK7Dz0WLRO1LWgSJjFqGF6nWw3IpbJbZJ3EtXu/8y4CKgt9GYHQg7k0TefK
         6GSKxiwwAKOuerMXushsQ4zTQRSyhsgSgeD195suNSNwtFJG6zN8tA/cEMXvcRJnh3aH
         IynnhURLP0GZxirRr7Y/yM2GScgDkO0Aj4RDZ6LrSBrD601PDxf3B4dRfW1nzoK/gyav
         nFSvP4JZ3IKdBXFeM9QYjOqGx7RzIqMMKwG+uo5fT3kA/BhySr1aYoGDe7SgJ7UN5UMc
         reQw==
X-Forwarded-Encrypted: i=1; AL+hErEp20EGvN8I6PVvgh78Lr7hqW9+0BCCT5LUCCrHSAYDMnxi0Ipn/qUUAHyb0C2ijZAg4z/P0KkYgg8c4ag=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZ7DAf0RluGsTN5EZ79oC9TesZ5GUvMkFogFxArFVhKLb9nqK8
	oBDFNQvd+gWKzeF1+/SOb7xC1rqCVR/ZgRs3k54mZWOUaZ+OAssRVx0u
X-Gm-Gg: AZFdTZc5XXNguSkB945kvIBykU51U55N7aNii6OQaC2Ge5fIQyA9wEMkHTEgizEE1Zf
	zrW5gfGRZ3GRnLRLzRz7NuNP0xiGmmhn+EKNWGmeKzZ+j3rGvyPu0Byj9i3ojhqs6xf5Pkg73Ko
	eKEJBdqgabhUb1c3eftdbgulYfQhaCEnTKBz4chamUaMaGHyQCYsdKw6BXH6fmFQL6aix3vhLX0
	D+/m1r48Wd5VxERQCiy9xjRKVbEgv0Xs7zQLjXBVjht3j8KOWurrTBVz+pY/nWK2Ykwli1MYgj4
	hy4FYuD/fF0a1btNYhZ5nBAt5XakN8u1c1G1UwRN96CXcXa54h7g1BQNhlc2T2TXTiteUW2NwFI
	Bt6QgGgoy6zV4Pi7/jBsjfXSV1HQFya5/tgKhrGwjpgFSSGHvUCNrr86R+PX0RSoyUFcDfL5Vfn
	/EvzLkryfal/Z3fPzFVjNrSFJHfuGh6zH8J5C/V4dalV9BFThq4NC0IgpmxEOcD8sgkurGPR8LH
	MMcNjg2cMmUUs1NxahcDmvKvFYStFRk9tq7WKX2KZ2/8HudFQ5QMRXdhodk0ETehDp3kEAxU2kZ
	ZVB5mXUzgIUpa12j+SJY9D7C//7znE57da+GKwwN+1US3MdiJB6OxvNkqC3FsryLdSlYpyF3JTW
	ygWF9iIgPZFnzivAeJrnf+KZm236yiV3gz/M39cOlkOfJNwgXGQ==
X-Received: by 2002:a05:7300:80d6:b0:389:cbf4:eb31 with SMTP id 5a478bee46e88-38b18345007mr32389647eec.8.1798553608887;
        Tue, 29 Dec 2026 06:13:28 -0800 (PST)
Received: from DESKTOP-2E8F1OB ([2804:1830:101:301:1c3a:2bad:37d6:2b21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm49378467eec.7.2026.12.29.06.13.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:13:28 -0800 (PST)
From: Davy Felipe <davyfelipe34@gmail.com>
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] hfs: release allocated blocks when writing the cached extent fails
Date: Tue, 29 Dec 2026 11:12:45 -0300
Message-ID: <20261229141307.781-1-davyfelipe34@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261229135901.763-1-davyfelipe34@gmail.com>
References: <20261229135901.763-1-davyfelipe34@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

Hi Slava,

I did not add Cc: stable to this patch. Commit f278d04be3ac is being
considered for stable (AUTOSEL), so I think this fix should go there
too. Could you add the tag when applying it, or should I send a v2?

Thanks,
Davy=0D
