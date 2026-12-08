Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765902;
	b=E/pFrBvzIJPo7hhbpmpa6sJmWkRWGcKOfZJngtvt9h5OWQs2P1cMfr4Udd+v5EWO/X9f
	 8q/rRIbjiQQ+7Q2+UAnKh0xyz2FE1pJlocGufl04WW35nM4yLyhBboZI+Kvhjk+aQh5nn
	 Zb3FNHBCh6PVFGPZj4EfzcQfBZ2oEw+2xLh/Vb8XmoE3Trss/LWF7jOO0WWxD2NS1kPp1
	 kT1y5y3d+WKlxswMl+Bix8G3BYQ1BKFPV4Y/J36VCW9V3dXR7RM4Dg/ifFeiW/CmjZk3M
	 4YH559olli//ytHgmUjcYX+vkfydnqNTGR8+J4yJUWDaRzhyniNJ5Pnf+NX5KEhK4nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=8eSWFdkkaEOMnS7hznSne9EuMnnU7BEuOo6dOAXbWYc=;
	b=e3Y9vlJpENSbLrxlhifI4olORQTztWDqBnDN7zexx7nE5IN+//WUsFlkRcb0YLruM4lQ
	 Ay1iZck7Hj1jHZa6ijgelt/sKJhXW5OBkMdT+C1z0s+A4PElJfiKpHmrTrzzoWZ9rdQR7
	 ltmKnvGiVHxoROSDqYY0Ca3/4WAxR3d6hhJPuH9sqgzcmgOKNftLBd4pl7xfYIiGvdp/i
	 /oqqRGlxsyPgMk46AKygtEbroEzI8GhrZhJTZDs0GSyAvaPPJSEZ+Jgnq8s+YOm4w40g6
	 5D0Z/nw+Ouf2TpkfKA4x7YMj0KIunt10pH0kr/AZxvHemViiz/8GswJQmMc0JxGLj+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rY8hPYol;
	arc=none smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A665C606A336
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A665C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rY8hPYol
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-677d35fd1d2so340666d50.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:38:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796765901; x=1797370701; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8eSWFdkkaEOMnS7hznSne9EuMnnU7BEuOo6dOAXbWYc=;
        b=rY8hPYolt4rFpFZOo341xR2Z6pl3sikqVWsYAxICjEMMptKnjPV8LhaZ3/dK7+gRcD
         6EZJYzVsgbpvGe5G/qBI7ai/2pqDW/hpttQJURvqFT8EVafZg26Ob+bYGBVOd4Vi/luK
         4gFCtnczEA+Ok8WlGXIK2uAPMzOpqwCf/EWYQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765901; x=1797370701;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8eSWFdkkaEOMnS7hznSne9EuMnnU7BEuOo6dOAXbWYc=;
        b=0tyh/aWu8rpjOB1PPEC9quliNwCEhVt3t7TRwCdCFRa1iTezNTVv2huf4bJl0pxR+x
         YD1U86g8yFRz6Ljwfxc8FkmkylkZqNhP3TmQSMpP7gidzIwIEv88mn0N9tWCTU70L3Mv
         h5Imco4c/zEZhYPj8rsQdT5vrktemrMkeBXnFOpWM38KFhipOxN7tN88GNyo+6+g+P4M
         XnApATHqibzXzcmmpN+lV4tnOqrZ5vNP/+JBmkMp3fpc+DTfP7n44pBN4d8mu9BJyzJn
         JWCE23rexSCwLbzlazv2lzdj13VMe34V+w/URyZJT37g9GgGc/7WtsKjUyVZwBqoZn/2
         uGBQ==
X-Forwarded-Encrypted: i=1; AL+hErGAqikAqW8VOt81ePfkVVCT+VUH/W/ta6qE2qCRHV0EwwbgxWrEyz+DLCbOMBRO0FHK8XTAxOLCZHvvUJA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/K73L17QaERtgMsksxnoADWDHDpPwzUMyehVO1+C/Z2w2/UDx
	0r5xalALN4SjjNBoq8u72MuXU0KSq4/tbocMcc7czz1/z83FjG3Ty7owbgQjfRhYM7c=
X-Gm-Gg: AZFdTZe3jdBwVzohUXChGpgjOCBU8VQW4V3Gz0WAWK7kXc4WQUGSzi5t1W1YTzIytec
	rDaiez7ArA+488DItelqHD13iz4FND/u60USXlry94kJzZKQx0h4YLd1CEjZ9GgUEQ2vemA9GHw
	86aRmZ7TNT3iwb8zdocpeocHgKafO+aErVArqvJu/zy/gkM8dJ5tRshFaNkAX0rCoauK+cg1HBO
	bPAw1YTyoWADM09FkxWglY2STwdZimU/0vZKgDCneQRk8lgV/pl+04TCB4ua6u9Ooo9k1VkFV1i
	xc7sgOKiT1yxM6bgkTfuNUFNC3E4En+TzA0G9JDwsN8a360w530TxhcfA2ZJ+a50xyrJMl4aUGG
	J0Fm0NTyvxZmyJAykX/uwdMcEDmts1BTHWNahOdFhWmDUZR8L7Wt9LZSFZefbxKNw9ud+ZtJxid
	AYywqdFlyZoOiem06Nu2QWmpJTyKWKS8ZUFy/BxeX2LVYq3t+yLRNrpgPeSRb/eHQUcQ1++2F8x
	IbeJQ+lVFMXOZ6/xv7O2AdsaGNKag0+kMc+q2ECaU4JV2zL2mBq2a4/0iRjV2agJXj42j/Ht6sb
	sOzirkxQvshZttp0CyGS5w8Rk277uOKbSd9aW01SID7wfzeI534u1sQgcTuxqrE7yHGE1jRMcJi
	+IetwU1iKjFtJct8lCEqsK0XPViHIsfCxhxpkAqKQlvnxM3yPFXMOkiOds/VwsaFLTwY8AS79Rn
	Yn/kXwowFPdMF4L4c1LJCmf5hjkfPwl0HRys/TVefOh8FXA+5fp9nNe38w8fM78x5uJN3QJt1Kp
	ZNJDqQXhkan2o3QtOs=
X-Received: by 2002:a05:690e:484c:b0:67d:bbf9:11d6 with SMTP id 956f58d0204a3-6802dabb855mr111010d50.60.1796765900603;
        Tue, 08 Dec 2026 13:38:20 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cb14e8csm385862d50.23.2026.12.08.13.38.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:38:20 -0800 (PST)
Date: Tue, 08 Dec 2026 16:38:18 -0500
From: Chris Down <chris@chrisdown.name>
To: Baoquan He <baoquan.he@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, linux-doc@vger.kernel.org,
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
 kernel-team@meta.com, sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] crash: Don't report a misaligned crashkernel
 offset as memory in use
In-Reply-To: <axdes7eMVnwwV0kk@fedora>
References: <cover.1796675686.git.chris@chrisdown.name>
 <aee3971352153a06f24f3c650a1d81d3c8ddec8d.1796675686.git.chris@chrisdown.name>
 <axdes7eMVnwwV0kk@fedora>
Message-ID: <axh4ym1h9uVJWh3q@chrisdown.name>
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

Baoquan He writes:
>Please also take care of non-native native english speaker, I am sure
>they need look it up.

Fair enough :-) I'll use plain wording there in v3, and in the docs patch
too. Thanks for the ack!

Chris
