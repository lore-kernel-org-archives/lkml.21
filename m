Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795890474;
	b=RN9v9/wgjQGSLTcJbn6O1weUWjlz4ulb5St5O0WesMT2eMQfWqxG6HWRVPJYqFUF9DwT
	 pVulm2rALv/olFjFQZ1WvhMG9az6HN4Eipn9g6JLQhoAsMZZWZLluHQSZMJh1gxufYweb
	 mt3I6HEXLJveAPM5JIX2tpmGqVkdgk+koMMuUhTKRL/1qoGT8bECv4s0QXrZKzHaOdfWv
	 DAWCwLkqyLfV8l9SGsPcoR9NwFvl2tMH8QlB13CoZ8yOefSAvRUWnk159z15/mHyrcrkg
	 oF2Gw6EJ7I9MLfAz31F7CgG6xsGofc0C2Vsoei0jtq8HBDF71mV+zf32w1afsCIPIYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795890474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=PW6VqNGtt0Xn7Z9rDv8x1cEDI/qhpG4GN81tYMe/l/E=;
	b=fUNxr5FyN66Eu9vt+kMahJEiGH6tSgk5+JhnsvqwBrCNwEYs6b9pV0taorIxI5eY91ri
	 QVOCLJXG1sTkXpkCfLlS1PxP3SihjTq2ZsTbQ6i3KZ4UAGg57dxExgVz+HA1TRRKbGHAI
	 gOpb1GeR8FiTaj4uNvuhhN4/+YqAHzIZvjypSzFb+xk5j54y/QfOCj0CW9hInyaQpcs6a
	 ZmZ9yR7jjRsbw8qc0PSfGf2XJr8I5mTJ6BZoMZ/MmaVx+8O5S9kLt0faX2Di5NpAY87Gi
	 o+s5X4OiDLr511cakoLdHx9ga+95IFaxBb5a8G2VeVUi5UG0kGgnYmfZ7LAGVVkD3sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=i5ph78qm;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44DE3606A326
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 18:27:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44DE3606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=i5ph78qm
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b595601695so14466397b3.3
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 10:27:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795890473; x=1796495273; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PW6VqNGtt0Xn7Z9rDv8x1cEDI/qhpG4GN81tYMe/l/E=;
        b=i5ph78qmR6TS4lDtiPa/uEWjxLt7/sYnXoM8P4ugjRid3t+og6xxwR5T7r9B3WJBlu
         qVIjeYvpPsRCpyvSImvNGhvs0oy15P3XvItx2HsaBqdNkBDzPQlBLEAoScg4dFJpEcCD
         HELWeMDHrOmbKAhaSHblth7pbaJlLfrozG0oY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890473; x=1796495273;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PW6VqNGtt0Xn7Z9rDv8x1cEDI/qhpG4GN81tYMe/l/E=;
        b=HFhvdtZQUB1RCboLnEGvkMPWFf2nI9mS1t9f9LEJGx1o5NfvDO6sG55VF3aPcgssxR
         0rsPvd416SOXNZ91keQWgrP1+cdKRXul+qhD0DmClRCLmC3JRnoO6iNaOtir2HJPkS3G
         1DYPF9rqEnefctMZD/MCNgxKrjV1COV+0YcOpZnapvSwkXCo8hQQuuh4LkbzW2C2FWWJ
         qVOkOSgUQczFyenFvFp66xJWYlA2sf2dxwGTCtN9fkf3n10ok0EBxvPwmh6cj+lm7tj/
         UePRR2lEI+XDuQhwv6dm3qqr9ysSiFsYJTWLmUouRj1UQRUIsG1mq0U2MKRrUt/jq9d+
         G4Kg==
X-Forwarded-Encrypted: i=1; AL+hErF0wcx16LAbyRGzyDMnw03N5qSNHQ93u/5B53wfjsumcTdThw9ceyWbTDtqfR+fqlEDjQzkolH5ASjb6dc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8xc6uVSxae0YoMMnrIR3GNKTJlR3NTIflsfC2dUUKspF0DM7SP
	evQ1T3UXfh0iG1L4/Fy+9IXSTp3WFX/k2ISwkzc9IP9dHxFiUmtRLqU8i9wDp2oKKwo=
X-Gm-Gg: AZFdTZer8jsMxCsV2Hhw0hV+zHw5hxcCxA0ZULGd3BksMaUK6uqWftA7Ef9lRuHL4kS
	sGJ+ML+iFyj/5VVr4dTISbW1Syiybb5Cc76lozVwXK07jjwt2YjnVgyJzYcr4dmfr/AxreNRCci
	aJ67aa1gxgoozEzjyjjVwJurSqKzpbjfeSm7IpoRIN3SbuResX5D8a5LiHU0ER5gwfNlD+M9X9a
	ph2ZVZmPWUqc6/DHu4jgSgKX8lirbDzabDhvWV88CdwoEYdIv9Gt5a6TStY8W7qmF+1RSXCJHMx
	olzBv+OG/5FrIZV1vjCVeB1Y3tPX724AKbSPx1TjsSjSni/764vUK7bGp6MjcFdp2CQonj0sYud
	CLs2ccK3LdwG4b1oCaSV+sLPHoDi57O5NavjtvG+KqnVfzIIRLP1aPmgVXHJs6cBMY3wBAWVzoP
	8eAbSgZzNx6MSJ3ij1hpgnx7XUjaqiqvM+LYlqVNixfzFOjDV7Iwug4Qptxd9rzm6gdZeEp7k0Q
	2T2qgnV7sYHwrduKBVJ1TIKAggZMaZ0f445rhexRguntO1rKwpEyWKc0mxbIk4vxBR6f+ScrCTV
	uCNjAuChEknQriY7/oVDJwh/hwD10C9QJxKEplrzKF4Ekl1IDa82stQZXDBzOkuXQV2KsZoSmAR
	uYy1+JZ5i1zrC786i9ugtUn5qZXizKzdV5Z1OPW8GXEVp8npPlmAr0fglVdQm4ul4BK+g+3fccW
	CYI9Q6uf1lBskoT2ZydA0itwlnRwWiVIlCB9ZxS9Hl9JtXMXcs8jyB7e7OhVcnw7ktxTy2o5s8I
	26ko1ul/uiy6HFFn+ANiVY=
X-Received: by 2002:a05:690c:6213:b0:8b4:dd2b:10dd with SMTP id 00721157ae682-8b52050f0demr78249287b3.64.1795890473377;
        Sat, 28 Nov 2026 10:27:53 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202f90casm107671227b3.28.2026.11.28.10.27.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:27:52 -0800 (PST)
Date: Sat, 28 Nov 2026 10:27:51 -0800
From: Chris Down <chris@chrisdown.name>
To: Pratyush Yadav <pratyush@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Mike Rapoport <rppt@kernel.org>, Alexander Graf <graf@amazon.com>,
	Baoquan He <baoquan.he@linux.dev>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, kexec@lists.infradead.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH 2/9] kho: Make bootmem reservations visible to fleet
	monitoring
In-Reply-To: <2vxz4id3wgu7.fsf@kernel.org>
References: <cover.1794383544.git.chris@chrisdown.name>
	<c41c639fc5f453d60a265ba42a233f2ea5b48319.1794383544.git.chris@chrisdown.name>
	<179443886218.2329176.10742245280418377061.b4-review@b4>
	<20261113003059.056dd036a6546756@chrisdown.name>
	<2vxz4id3wgu7.fsf@kernel.org>
Message-ID: <awsdJ3sKM6Kq28Yi@chrisdown.name>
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

Hi Pratyush,

Pratyush Yadav writes:
>I have a internal bug assigned to me to fix this. It would be great if
>you could fix it for me. I'd owe you a beer ;-)

Deal :-) I'll send it separately from this series.

>Is it really that hard for your collector to sum up the areas. I don't
>mind this change since it is in debugfs and very simple, but I'm curious
>if you really need it.

No, summing them is easy. The point in v1 was that the collector wouldn't
need debugfs at all, and once the total is in debugfs next to bootmem_len,
all it saves is a loop. I'll drop this patch and its selftest from v2, and
we can come back to it once bootmem has settled down enough for sysfs.

Thanks!

Chris
