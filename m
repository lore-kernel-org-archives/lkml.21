Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864522;
	b=FEiqXDn5k6z/G/1WIUurd4C6H4Sd2CKB6WlVhYOTMy7ah7pc7ma0R5Zy+vPgxbs2ebiL
	 Nn995DsATbL2Vnu1+7ZOvgouDFpPl12pXfowuRoz2b17JiLAHsUMgxajlAEWuc/iGgSag
	 Io+gkC11hjaJyqqNcSyW9Tcf9r0m4igceMK0osrCb3xPXXvNwC0ckbUqsP+M1AF+UlCVc
	 rqoARqLPGIFe5fqhfBbedDn54hwgvkAeSSQ8z5tNk+5ZyMeRGH1SpNPBu1snu7Vm2A2XG
	 9SRI3f0xK24uwn7IQ5cbjLdS8zvKWLK8sak/dpoozNRtiKN1a4uYuB7aYPNQozBjgxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=zQBrY0frJpL6aSLfxZoSftaREGWQ2ja4mjJjBE1Cw5I=;
	b=pBb0uFSB8ZyjjxddHE4PpMRnK9UVPuuRWQGkB79iW85ZzUazYG3TSq6AXSVNbcjsRMcw
	 7dh29cy4H4J5vDW551EZWXIC3DUbpJY6v/zDJTAZZLthf8bAeqZOeyzYVnrlrmGwC4Hmo
	 3BXOhuFsdsDaf0APegk0U2sntQ1iHfwvlhmDX/5hXVRMKhH1XslWRRG9mQm5KBfJIiVhI
	 WmV+rumST3T+gRDPsZDO3wF/QuEX5V/+cHHq6Vy8kB6rrB7kYEiPI62nNRNlUILSPMDbD
	 dhWIMLoLqFRwkdb9cSe5fNrHh9KixqLycTIcl+XeDJwQLdnUu7LEJlyowJeiht23zQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=sZ3gU606;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43804606A68A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:48:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43804606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=sZ3gU606
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso40897775e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:48:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797864521; x=1798469321; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zQBrY0frJpL6aSLfxZoSftaREGWQ2ja4mjJjBE1Cw5I=;
        b=sZ3gU606AoSmw3mQ3uFga+t8dGa1oDwGRAlms0rhexP6tnOrR/ZHQiAFTvYtS0qwCc
         OhQ40P3/37l/T75ZodCNic1AqlzOKOSa/KTrsCDdczzbeEtoQDZV87kfslQHppPxFCsK
         OuF0ezZ5jcFAh1L2fkLUX5ogBgK1MBthVbjPY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864521; x=1798469321;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zQBrY0frJpL6aSLfxZoSftaREGWQ2ja4mjJjBE1Cw5I=;
        b=mMmzF8qJ0fpJBYC4ofj8LCNSyAI1t5ktyGVGzILpal+fNQDL2oCmX7Aue7owE7CEqu
         Mb6allmxKQNw26THuwf1uLmNndhY9l3BvZ0HAhUHMMbVxEgkMGVP9lsLg0sFmx07CYHq
         3TBTKQBqTlvcpyb6dzt3zjd2AjFULyG/ykF9gCSAn4ftUHyh/p65ICqmL/TI3JGw9Wfe
         SfcWdHSh4DY8vnQnUNa7FKPMG08h9DLyy6GXb9nTj0TAMhAJS2lr4XrmqT8IaBhz0ML7
         5fTMYNz4AE38JvROwNN1wcMuhWh4TNZi5GVOXNHUIL6WwiDoZE3TGPnZ2HNV4kk2phrw
         xzDQ==
X-Forwarded-Encrypted: i=1; AL+hErHhLhXAgzNqPhAemnZXv0rDU6lI/APATXsytY1kDaJG83J5s+eRzx/5ehcifSNNVVmVvRbYudWbjkt7M0k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeJ/WMO5Xj9TUUydnI65+cTpxT3TmluAXH8vLVTeBNQ4T1ji/x
	6CRI1ajviM0OxQBy/QYoH6bhsJPyXiDIpFKcjeR92n8HMnPLBUiYu9jwLOMwWHiRFbg=
X-Gm-Gg: AZFdTZcmthbp9aMuBsWiLn/5FN/4+f18EB1JklEBfmOW7yw3c8Sj5eEeWJYq57/4idK
	OphS7P/cW6PI6+V2vloGvNbLTmUhngNf4R9LWlNcqxGI8uy75e1+rsDf4XTLdNo/ZZjB0ype90a
	dryM1H4qDhG/iXoIHyIXDsPFCeC15njcSnTF7QlX5mRRmzHM4Pzcf9sa8v1yglF4PJ/YN45lYL6
	jaHn3Feg74U8AU3NZ9Jr0EXyHanMY0QacmrgaQtnkZonfpWnYKrLNRBRasOTNJ1BKWHRKshjPgp
	SNgWQp733ubTiPnIxfgosVzrf5C33W/N6JLeYi4hiPO6lEE4g0ILVM5QJ7+AgxOtRaJ83/VAarP
	xeQGCAxlA63PrClZ4EChyhHKz4bkU7nbKrBU1PD0AFZwm8tlUJJRdK2dPkjQQEahCZJtMzFEzNB
	imQ1LtTCucyRvvNB6VqrEjeGDb1VsnjdXyukxYQy7lCo+mBWndRr6RwDW49RpUmaSKvWM0Hir6k
	nZ+CCzyuZUG2ImW/FEO+KjPSExga51CsfzszXtD6nkt+MTdjbXcEka+AT2fxHmLsSdpLiL9nt4Q
	lQkPPaf6OwPJVlAYJnMBIWZeqtZIGeEMKWMf1GhA1M8v8fGY0j+EkdK8AphoJ3bT2NTqwAhinN5
	y4WPPVEaD1Fqbx6OycJK59W1LoOWs6BWCOfcLrIp0MKGMTrjSKrFuG9BMZVj/fBMIGfvySGxT3M
	0OjxOi/gqMX3VyEaF06eX82pXVsTDrropuxJrxlsGy+MbOBMC3EJVymPPKweknnoDhsb3dKQgpA
	2z3BfXX5KlnoX9RbfdAnvfcW9zGw6o=
X-Received: by 2002:a05:600c:c171:b0:4bc:2bfe:978c with SMTP id 5b1f17b1804b1-4bdb258b2a6mr105881735e9.26.1797864520602;
        Mon, 21 Dec 2026 06:48:40 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm260144255e9.2.2026.12.21.06.48.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:48:39 -0800 (PST)
Date: Mon, 21 Dec 2026 14:48:37 +0000
From: Chris Down <chris@chrisdown.name>
To: Jiaming Fan <fan.jiaming@hotmail.com>
Cc: miklos@szeredi.hu, gmaglione@redhat.com, vgoyal@redhat.com,
	stefanha@redhat.com, eperezma@redhat.com,
	fuse-devel@lists.linux.dev, virtualization@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	liwang@kylinos.cn, kernel-team@meta.com
Subject: Re: [PATCH] virtiofs: don't allocate with __GFP_NOFAIL when reclaim
 sends a FORGET
Message-ID: <ayk8RbuDZdUL012q@chrisdown.name>
References: <1a943c2043cb8298f7394e2cec553f994bad8d70.1797414657.git.chris@chrisdown.name>
 <OS3PR01MB10251C872AA0E03BEE6F52BD2E75E2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
 <ayLhBzc-b5uZvNlj@chrisdown.name>
 <OS3PR01MB10251BE5282C15DAB7DB74745E75D2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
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
In-Reply-To: <OS3PR01MB10251BE5282C15DAB7DB74745E75D2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Jiaming,

Jiaming Fan writes:
>How about splitting this into two patches?
>
>Keep the minimal fix for stable backports, and then unify the two paths in a follow-up patch.

Sure, that sounds good to me. I'll do it that way in v2.

Thanks!

Chris
